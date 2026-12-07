### Preprocessing ###
# Format conversion
INPUT_RDS = join('<counts>', 'TNBC{patient_id}.RDS')
CONVERTED_COUNTS = join('<results>', 'converted_feather', '{patient_id}',
    'counts.feather')
CONVERTED_SPOTS = join('<results>', 'converted_feather', '{patient_id}',
    'spots.feather')
CONVERTED_ZARR = join('<results>', 'converted_zarr', '{patient_id}',
    '{slide}.zarr')
# Quality control
QC_PLOT = join('<results>', 'qc', '{patient_id}', '{slide}', 'qc_plot.png')
JOINT_QC_PLOT = join('<results>', 'qc', '{patient_id}', '{slide}',
    'joint_qc_plot.png')
QC_DATA = join('<results>', 'qc', '{patient_id}', '{slide}', 'data.tsv')
COLLATED_QC_DATA = join('<results>', 'qc', 'collated_data.tsv')
BEST_SLIDES = join('<results>', 'qc', 'best_slides.tsv')
# Expression clustering
# TODO: Adjust these paths to include new variables
CLUSTERED_DIR =  join('<results>', 'agg_expression', 'clustered',
    'min_{min_counts}_counts', 'resolution_{resolution}')
CLUSTERED_AGG_EXPRESSION = join(CLUSTERED_DIR, '{patient_id}', '{slide}',
    'agg_expression.feather')
CLUSTERED_AGG_EXPRESSION_ALT = join('<results>', 'agg_expression', 'clustered',
    'min_{{min_counts}}_counts', 'resolution_{{resolution}}', '{patient_id}',
    '{slide}', 'agg_expression.feather')
CLUSTERED_CLASSIFICATION = join(CLUSTERED_DIR, '{patient_id}', '{slide}',
    'classification.feather')
COLLATED_CLUSTERED_AGG_EXPRESSION = join(CLUSTERED_DIR,
    'collated_agg_expression.feather')
FN_COLLATED_CLUSTERED_AGG_EXPRESSION = join(CLUSTERED_DIR,
    'ratio_threshold_{ratio_threshold}', 'fn_collated_agg_expression.feather')
# Cluster annotation from reference
ALL_ANNOTATIONS = join('<resources>', 'classifAll.RDS')
ANNOTATED_CLASSIFICATION = join('<results>', 'classification', 'original',
    '{patient_id}', '{slide}', 'classification.feather')
ANNOTATED_DIR = join('<results>', 'agg_expression', 'annotated',
    'min_{min_counts}_counts', 'min_{min_spots}_spots',
    'prob_threshold_{prob_threshold}')
ANNOTATED_AGG_EXPRESSION = join(ANNOTATED_DIR, '{patient_id}', '{slide}',
    'agg_expression.feather')
ANNOTATED_AGG_EXPRESSION_ALT = join('<results>', 'agg_expression', 'annotated',
    'min_{{min_counts}}_counts', 'min_{{min_spots}}_spots',
    'prob_threshold_{{prob_threshold}}', '{patient_id}', '{slide}',
    'agg_expression.feather')
COLLATED_ANNOTATED_AGG_EXPRESSION = join(ANNOTATED_DIR,
    'collated_agg_expression.feather')
FN_COLLATED_ANNOTATED_AGG_EXPRESSION = join(ANNOTATED_DIR,
    'ratio_threshold_{ratio_threshold}', 'fn_collated_agg_expression.feather')

### Network generation ###
# Priors
MOTIF_PRIOR = join('<priors>', 'motif_prior.tsv')
PPI_PRIOR = join('<priors>', 'ppi_prior.tsv')
# Spot-specific
SPOT_DIR = join('<results>', 'networks', 'spot_specific',
    'min_{min_counts}_counts', '{patient_id}', '{slide}')
SPOT_INDEGREES = join(SPOT_DIR, 'indegrees.feather')
SPOT_INDEGREES_ALT = join('<results>', 'networks', 'spot_specific',
    'min_{{min_counts}}_counts', '{patient_id}', '{slide}',
    'indegrees.feather')
SPOT_OUTDEGREES = join(SPOT_DIR, 'outdegrees.feather')
# Region-specific
REGION_DIR = join('<results>', 'networks', 'region_specific', 'clustered',
    'min_{min_counts}_counts', 'resolution_{resolution}',
    'ratio_threshold_{ratio_threshold}')
REGION_EXPRESSION = join(REGION_DIR, 'expression.feather')
REGION_INDEGREES = join(REGION_DIR, 'indegrees.feather')
REGION_OUTDEGREES = join(REGION_DIR, 'outdegrees.feather')
# Annotated region-specific
ANNOTATED_REGION_DIR = join('<results>', 'networks', 'region_specific',
    'annotated', 'min_{min_counts}_counts', 'min_{min_spots}_spots',
    'prob_threshold_{prob_threshold}', 'ratio_threshold_{ratio_threshold}')
ANNOTATED_REGION_INDEGREES = join(ANNOTATED_REGION_DIR, 'indegrees.feather')
ANNOTATED_REGION_OUTDEGREES = join(ANNOTATED_REGION_DIR, 'outdegrees.feather')
# Copying expression
ANY_AGG_EXPRESSION = join('<results>', 'agg_expression', '{agg_type}',
    '{specification}', 'fn_collated_agg_expression.feather')
ANY_REGION_EXPRESSION = join('<results>', 'networks', 'region_specific',
    '{agg_type}', '{specification}', 'expression.feather')

### Group comparison ###
LIONESS_OUTPUT = join('<results>', 'networks', 'region_specific', 'annotated',
    'min_{min_counts}_counts', 'min_{min_spots}_spots',
    'prob_threshold_{prob_threshold}', 'ratio_threshold_{ratio_threshold}',
    '{modality}.feather')
CONVERTED_LIONESS_OUTPUT = join('<results>', 'networks', 'region_specific',
    'annotated', 'min_{min_counts}_counts', 'min_{min_spots}_spots',
    'prob_threshold_{prob_threshold}', 'ratio_threshold_{ratio_threshold}',
    '{modality}.tsv')
MAPFILE = join('<results>', 'comparisons', 'min_{min_counts}_counts',
    'min_{min_spots}_spots', 'prob_threshold_{prob_threshold}',
    'ratio_threshold_{ratio_threshold}', '{column}', 'groups.csv')
RESTRICTED_MAPFILE = join('<results>', 'comparisons',
    'min_{min_counts}_counts', 'min_{min_spots}_spots',
    'prob_threshold_{prob_threshold}', 'ratio_threshold_{ratio_threshold}',
    '{select_column}={select_value}__{column}', 'groups.csv')
COMPARE_DIR = join('<results>', 'comparisons', 'min_{min_counts}_counts',
    'min_{min_spots}_spots', 'prob_threshold_{prob_threshold}',
    'ratio_threshold_{ratio_threshold}', '{column}', '{groupA}_{groupB}',
    '{modality}', '{test}', '{metric}')
COMPARE_CONFIG = join(COMPARE_DIR, 'config.yaml')
T_COMPARE_FILE = join(COMPARE_DIR, 'comparison_{test}_between_{groupA}_'
    '{groupB}_{modality}.txt')
COMPARE_FILE = join(COMPARE_DIR, 'comparison.txt')
T_COMPARE_RANKS = join(COMPARE_DIR, 'comparison_{test}_between_{groupA}_'
    '{groupB}_{modality}_ranked_{metric}.rnk')
COMPARE_RANKS = join(COMPARE_DIR, 'comparison.rnk')

### Volcano plots ###
VOLCANO_DIR = join(COMPARE_DIR, 'volcano', '{pval}')
VOLCANO_CONFIG = join(VOLCANO_DIR, 'config.yaml')
T_VOLCANO_PLOT = join(VOLCANO_DIR, 'volcano_plot_adjp_{pval}_top_15.png')
VOLCANO_PLOT = join(VOLCANO_DIR, 'volcano_plot.png')

### Paired group comparison ###
PAIRED_DIR = join('<results>', 'paired_comparisons',
    'min_{min_counts}_counts', 'min_{min_spots}_spots',
    'prob_threshold_{prob_threshold}', 'ratio_threshold_{ratio_threshold}',
    '{pairing}', '{column}', '{groupA}_{groupB}')
RESTRICTED_PAIRED_DIR = join('<results>', 'comparisons',
    'min_{min_counts}_counts', 'min_{min_spots}_spots',
    'prob_threshold_{prob_threshold}', 'ratio_threshold_{ratio_threshold}',
    '{pairing}', '{select_column}={select_value}__{column}',
    '{groupA}_{groupB}')
PAIRED_MAPFILE = join(PAIRED_DIR, 'groups.csv')
RESTRICTED_PAIRED_MAPFILE = join(RESTRICTED_PAIRED_DIR, 'groups.csv')
ADJUSTMENT_FILE = join(PAIRED_DIR, 'adjustment.csv')
RESTRICTED_ADJUSTMENT_FILE = join(RESTRICTED_PAIRED_DIR, 'adjustment.csv')
ADJUSTED_LIONESS_OUTPUT = join(PAIRED_DIR, '{modality}', 'adjusted.tsv')
PAIRED_COMPARE_DIR = join(PAIRED_DIR, '{modality}', '{test}')
PAIRED_COMPARE_CONFIG = join(PAIRED_COMPARE_DIR, 'config.yaml')
T_PAIRED_COMPARE_FILE = join(PAIRED_COMPARE_DIR, 'comparison_{test}_'
    '{modality}.txt')
PAIRED_COMPARE_FILE = join(PAIRED_COMPARE_DIR, 'comparison.txt')
T_PAIRED_COMPARE_RANKS = join(PAIRED_COMPARE_DIR, 'comparison_{test}_'
    '{modality}_ranked_mediandiff.rnk')
PAIRED_COMPARE_RANKS = join(PAIRED_COMPARE_DIR, 'comparison.rnk')

### Paired volcano plots ###
PAIRED_VOLCANO_DIR = join(PAIRED_COMPARE_DIR, 'volcano', '{pval}')
PAIRED_VOLCANO_CONFIG = join(PAIRED_VOLCANO_DIR, 'config.yaml')
T_PAIRED_VOLCANO_PLOT = join(PAIRED_VOLCANO_DIR,
    'volcano_plot_adjp_{pval}_top_15.png')
PAIRED_VOLCANO_PLOT = join(PAIRED_VOLCANO_DIR, 'volcano_plot.png')

### Paired GSEA ###
PAIRED_GSEA_DIR = join(PAIRED_DIR, '{modality}', '{test}', 'gsea',
    '{geneset_name}')
PAIRED_GSEA_CONFIG = join(PAIRED_GSEA_DIR, 'config.yaml')
T_PAIRED_GSEA_RESULTS = join(PAIRED_GSEA_DIR,
    'comparison_prerank_GSEA_{geneset_name}_results.txt')
PAIRED_GSEA_RESULTS = join(PAIRED_GSEA_DIR, 'GSEA_results.txt')
T_PAIRED_GSEA_ENRICHMENT = join(PAIRED_GSEA_DIR,
    'comparison_GSEA_{geneset_name}_basic_enrichment_plot.png')
PAIRED_GSEA_ENRICHMENT = join(PAIRED_GSEA_DIR, 'enrichment_plot.png')
T_PAIRED_GSEA_DOTPLOT = join(PAIRED_GSEA_DIR,
    'comparison_GSEA_{geneset_name}_basic_enrichment_dotplot.png')
PAIRED_GSEA_DOTPLOT = join(PAIRED_GSEA_DIR, 'dotplot.png')

### Limma comparison ###
METADATA_FILE = join(ANNOTATED_DIR, 'ratio_threshold_{ratio_threshold}',
    'fn_collated_metadata.tsv')
TARGETS_FILE = join('<results>', 'limma', 'min_{min_counts}_counts',
    'ratio_threshold_{ratio_threshold}', '{pairing}', '{column}',
    'targets.tsv')
RESTRICTED_TARGETS_FILE = join('<results>', 'limma', 'min_{min_counts}_counts',
    'ratio_threshold_{ratio_threshold}', '{pairing}',
    '{select_column}={select_value}__{column}', 'targets.tsv')
LIONESS_OUTPUT = join(ANNOTATED_REGION_DIR, '{modality}.feather')
LIMMA_DIR = join('<results>', 'limma', 'min_{min_counts}_counts',
    'ratio_threshold_{ratio_threshold}', '{pairing}', '{column}',
    '{groupA}_{groupB}')
LIMMA_RESULTS = join(LIMMA_DIR, '{modality}', 'results.tsv')
LIMMA_RANKS = join(LIMMA_DIR, '{modality}', 'comparison.rnk')

### Limma volcano plots ###
LIMMA_VOLCANO_RESULTS = join(LIMMA_DIR, '{modality}', 'results_volcano.tsv')
LIMMA_VOLCANO_DIR = join(LIMMA_DIR, '{modality}', 'volcano', '{pval}')
LIMMA_VOLCANO_CONFIG = join(LIMMA_VOLCANO_DIR, 'config.yaml')
T_LIMMA_VOLCANO_PLOT = join(LIMMA_VOLCANO_DIR,
    'volcano_plot_adjp_{pval}_top_15.png')
LIMMA_VOLCANO_PLOT = join(LIMMA_VOLCANO_DIR, 'volcano_plot.png')

### Limma GSEA ###
LIMMA_GSEA_DIR = join(LIMMA_DIR, '{modality}', 'gsea', '{geneset_name}')
LIMMA_GSEA_CONFIG = join(LIMMA_GSEA_DIR, 'config.yaml')
T_LIMMA_GSEA_RESULTS = join(LIMMA_GSEA_DIR,
    'comparison_prerank_GSEA_{geneset_name}_results.txt')
LIMMA_GSEA_RESULTS = join(LIMMA_GSEA_DIR, 'GSEA_results.txt')
T_LIMMA_GSEA_ENRICHMENT = join(LIMMA_GSEA_DIR,
    'comparison_GSEA_{geneset_name}_basic_enrichment_plot.png')
LIMMA_GSEA_ENRICHMENT = join(LIMMA_GSEA_DIR, 'enrichment_plot.png')
T_LIMMA_GSEA_DOTPLOT = join(LIMMA_GSEA_DIR,
    'comparison_GSEA_{geneset_name}_basic_enrichment_dotplot.png')
LIMMA_GSEA_DOTPLOT = join(LIMMA_GSEA_DIR, 'dotplot.png')

### Survival analysis ###
CLINICAL_DATA = join('<resources>', 'clinical.feather')
SURVIVAL_DIR = join('<results>', 'survival', 'min_{min_counts}_counts',
    'ratio_threshold_{ratio_threshold}', '{modality}', '{classification}')
SURVIVAL_RESULTS = join(SURVIVAL_DIR, 'survival_results.tsv')

### Survival GSEA ###
SURVIVAL_RANKS = join(SURVIVAL_DIR, 'survival.rnk')
SURVIVAL_GSEA_DIR = join(SURVIVAL_DIR, 'gsea', '{geneset_name}')
SURVIVAL_GSEA_CONFIG = join(SURVIVAL_GSEA_DIR, 'config.yaml')
T_SURVIVAL_GSEA_RESULTS = join(SURVIVAL_GSEA_DIR,
    'survival_prerank_GSEA_{geneset_name}_results.txt')
SURVIVAL_GSEA_RESULTS = join(SURVIVAL_GSEA_DIR, 'GSEA_results.txt')
T_SURVIVAL_GSEA_ENRICHMENT = join(SURVIVAL_GSEA_DIR,
    'survival_GSEA_{geneset_name}_basic_enrichment_plot.png')
SURVIVAL_GSEA_ENRICHMENT = join(SURVIVAL_GSEA_DIR, 'enrichment_plot.png')
T_SURVIVAL_GSEA_DOTPLOT = join(SURVIVAL_GSEA_DIR,
    'survival_GSEA_{geneset_name}_basic_enrichment_dotplot.png')
SURVIVAL_GSEA_DOTPLOT = join(SURVIVAL_GSEA_DIR, 'dotplot.png')