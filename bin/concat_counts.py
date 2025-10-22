#!/usr/bin/env python

import argparse
import pandas as pd
import os

#Parse arguments
parser = argparse.ArgumentParser()

parser.add_argument("-i", "--input", nargs="+", help="VERSE exon count files", dest="input", required=True)
parser.add_argument("-o", "--output", help="Combined counts matrix (csv)", dest="output", required=True)

args = parser.parse_args()

# Read and concatenate all VERSE outputs
dfs = []
for infile in args.input:
    #Gets rid of the exon.txt label from the file name
    sample_name = os.path.basename(infile).split('.')[0]
    #Read with header: gene, count
    df = pd.read_csv(infile, sep='\t', header=0)
    #Rename sample_name to 'count'
    df.rename(columns={'count': sample_name}, inplace=True)
    #Name the index 'gene'
    df.set_index('gene', inplace=True)
    dfs.append(df)

#Concatenate along columns (genes = rows)
concat = pd.concat(dfs, axis=1)
#Save as csv file
concat.to_csv(args.output)

