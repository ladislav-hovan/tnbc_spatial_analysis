#!/usr/bin/env python

### Imports ###
import lifelines

import pandas as pd

from pathlib import Path
from scipy.stats import false_discovery_control

### Functions ###
def get_survival_associations(
    clinical_data: Path,
    input_data: Path,
    group_name: str,
    output_file: Path,
) -> None:
    """
    Performs survival analysis on the provided input data and
    saves the results into a file.

    Parameters
    ----------
    clinical_data : Path
        Path to the clinical data file
    input_data : Path
        Path to the input data file
    group_name : str
        Name of the group for analysis
    output_file : Path
        Path to save the survival analysis results into
    """

    # Load the clinical features
    clinical_df = pd.read_feather(clinical_data).set_index('ST_TNBC_ID')
    cox_data = clinical_df[['Age_at_diagnosis', 'Grade', 'OS.time',
        'OS.status']].dropna()
    cox_data['Age_at_diagnosis'] = cox_data['Age_at_diagnosis'].astype(int)
    cox_data['OS.time'] = cox_data['OS.time'].astype(float)
    cox_data['OS.status'] = cox_data['OS.status'].astype(float)
    cox_data['OS.status'] = cox_data['OS.status'].astype(int)
    mask = (cox_data['Grade'] != 'nd')
    cox_data = cox_data[mask]
    cox_data['Grade'] = cox_data['Grade'].astype(int)
    # Load the input data
    input_df = pd.read_feather(input_data)
    input_df = input_df.set_index(input_df.columns[0])
    relevant_tumours = [(x.split('_')[0] in cox_data.index and
        x.split('_')[-1] == group_name) for x in input_df.columns]
    input_df_sel = input_df.loc[:, relevant_tumours]
    input_df_sel.columns = [x.split('_')[0] for x in input_df_sel.columns]
    cph = lifelines.CoxPHFitter()
    results = []
    for gene in input_df_sel.index:
        cox_data_plus = cox_data.copy()
        cox_data_plus[gene] = input_df_sel.T[gene]
        cox_data_plus = cox_data_plus.dropna()
        try:
            cph.fit(cox_data_plus, duration_col='OS.time',
                event_col='OS.status')
        except lifelines.exceptions.ConvergenceError:
            print ('Convergence error was raised')
            continue
        results.append(cph.summary.T[gene])
    res_df = pd.concat(results, axis=1).T
    p_corr = false_discovery_control(res_df['p'])
    res_df['p_corr'] = p_corr
    res_df.to_csv(output_file, sep='\t', index=True)

### Main body ###
if __name__ == '__main__':
    from argparse import ArgumentParser

    parser = ArgumentParser()
    parser.add_argument('-c', '--clinical', dest='clinical',
        help='path to the clinical data file', metavar='FILE')
    parser.add_argument('-i', '--input', dest='input',
        help='path to the input data file', metavar='FILE')
    parser.add_argument('-n', '--name', dest='name',
        help='name of the group for analysis')
    parser.add_argument('-o', '--output', dest='output',
        help='path to save the survival analysis results into',
        metavar='FILE')
    args = parser.parse_args()

    get_survival_associations(
        clinical_data=args.clinical,
        input_data=args.input,
        group_name=args.name,
        output_file=args.output,
    )