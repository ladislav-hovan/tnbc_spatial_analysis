#!/usr/bin/env python

### Imports ###
import pandas as pd

from pathlib import Path

### Functions ###
def convert_survival_results_to_ranks(
    input_file: Path,
    output_file: Path,
) -> None:
    """
    Converts the survival analysis results into ranks and saves them
    into a file.

    Parameters
    ----------
    input_file : Path
        Path to the survival analysis results file
    output_file : Path
        Path to save the ranked results into
    """

    # Load the survival analysis results
    survival_results = pd.read_table(input_file, index_col=0)
    # Convert the results into ranks
    ranks = survival_results.sort_values(by='z', ascending=False)
    # Save the ranked results into a file
    ranks['z'].to_csv(output_file, header=False, sep='\t')

### Main body ###
if __name__ == '__main__':
    from argparse import ArgumentParser

    parser = ArgumentParser()
    parser.add_argument('-i', '--input', dest='input',
        help='path to the survival analysis results file', metavar='FILE')
    parser.add_argument('-o', '--output', dest='output',
        help='path to save the ranks into', metavar='FILE')
    args = parser.parse_args()

    convert_survival_results_to_ranks(
        input_file=args.input,
        output_file=args.output,
    )