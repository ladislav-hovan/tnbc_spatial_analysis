#!/usr/bin/env python

### Imports ###
from pandas import read_feather
from pathlib import Path
from stoat import Stoat
from stoat.modules.utils import save_df_into_filelike

### Functions ###
def annotate_and_aggregate_expression(
    zarr_path: Path,
    classification_path: Path,
    expression_path: Path,
    min_spots: int = 0,
    min_counts_per_spot: float = 0.0,
    prob_threshold: float = 0.0,
) -> None:
    """
    Annotates spots with region classification information and
    aggregates expression data for the regions.

    Parameters
    ----------
    zarr_path : Path
        Path to the zarr input
    classification_path : Path
        Path to the file containing the spot classifications
    expression_path : Path
        Path to save the aggregated expression data into
    min_spots : int, optional
        Minimum number of spots for a region to be kept, by default 0
    min_counts_per_spot : float, optional
        Minimum number of counts for a spot to be kept, by default 0.0
    prob_threshold : float, optional
        Threshold for the probability of a spot belonging to a region,
        the rest are annotated as 'Other', by default 0.0
    """

    # Loading zarr
    stoat_obj = Stoat()
    stoat_obj.load_zarr(zarr_path)
    # Filtering genes and spots
    stoat_obj.filter_genes(drop_deprecated=True, min_counts=1)
    stoat_obj.filter_spots(min_counts=min_counts_per_spot)
    # Assigning regions based on provided classifications
    df = read_feather(classification_path)
    df[['array_x', 'array_y']] = df[['array_x', 'array_y']].astype(int)
    df['index_col'] = df[['array_x', 'array_y']].apply(
        lambda row: 'x'.join([str(x) for x in row]), axis=1)
    df_idx = df.set_index('index_col')
    df_idx = df_idx.drop(columns=['array_x', 'array_y'])
    max_annotation = df_idx.idxmax(axis=1)
    df_idx['region_annotation'] = max_annotation.where(
        df_idx.max(axis=1) >= prob_threshold, 'Other')
    stoat_obj.assign_regions(mapping=df_idx['region_annotation'])
    # Remove regions with less than min_spots
    st = stoat_obj.spatial[stoat_obj.table]
    spot_counts = st.obs[st.obs['in_tissue']]['region_id'].value_counts()
    count_filter = (spot_counts >= min_spots)
    df_dense = st.varm['collapsed'].sparse.to_dense()
    df_dense = df_dense.loc[:, count_filter]
    # Remove regions without any expression
    df_dense = df_dense[~((df_dense > 0).mean(axis=1) == 0)]
    # Save aggregated expression data
    save_df_into_filelike(df_dense, expression_path, 'feather')

### Main body ###
if __name__ == '__main__':
    from argparse import ArgumentParser

    parser = ArgumentParser()
    parser.add_argument('-i', '--input', dest='input',
        help='path to the zarr input', metavar='ZARR')
    parser.add_argument('-cp', '--classification_path', dest='classification',
        help='path to load the spot classifications from', metavar='FILE')
    parser.add_argument('-ep', '--expression_path', dest='expression',
        help='path to save the aggregated expression data into',
        metavar='FILE')
    parser.add_argument('-ms', '--min_spots', dest='min_spots',
        help='minimum number of spots for a region to be kept', type=int,
        default=0)
    parser.add_argument('-mc', '--min_counts', dest='min_counts',
        help='minimum number of counts for a spot to be kept', type=float,
        default=0.0)
    parser.add_argument('-pt', '--prob_threshold', dest='prob_threshold',
        help='threshold for the probability of a spot belonging to a region',
        type=float, default=0.0)

    args = parser.parse_args()

    annotate_and_aggregate_expression(
        zarr_path = args.input,
        classification_path = args.classification,
        expression_path = args.expression,
        min_spots=args.min_spots,
        min_counts_per_spot=args.min_counts,
        prob_threshold=args.prob_threshold,
    )