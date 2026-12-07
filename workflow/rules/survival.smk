rule get_survival_associations:
    input:
        script = join('<scripts>', 'get_survival_associations.py'),
        clinical = CLINICAL_DATA,
        lioness = LIONESS_OUTPUT,
    output:
        results = SURVIVAL_RESULTS,
    shell:
        """
        {input.script} \
        -c {input.clinical} \
        -i {input.lioness} \
        -n {wildcards.classification} \
        -o {output.results}
        """

rule convert_survival_results_to_ranks:
    input:
        script = join('<scripts>', 'convert_survival_results_to_ranks.py'),
        results = SURVIVAL_RESULTS,
    output:
        ranks = SURVIVAL_RANKS,
    shell:
        """
        {input.script} \
        -i {input.results} \
        -o {output.ranks}
        """

rule run_gsea_on_survival_associations:
    input:
        script = join('<scripts>', 'fill_out_template.py'),
        template = join('<templates>', 'gsea_template.yaml'),
        ranks = SURVIVAL_RANKS,
        gmt_file = lambda wildcards: config['gene_sets'].get(
            wildcards.geneset_name),
    output:
        config = SURVIVAL_GSEA_CONFIG,
        t_gsea = temp(T_SURVIVAL_GSEA_RESULTS),
        t_enrich_plot = temp(T_SURVIVAL_GSEA_ENRICHMENT),
        t_dotplot = temp(T_SURVIVAL_GSEA_DOTPLOT),
    conda:
        join('..', 'envs', 'sisana_env.yaml')
    params:
        gsea_dir = subpath(output.t_gsea, parent=True),
    shell:
        """
        {input.script} \
        -t {input.template} \
        -o {output.config} \
        -s genefile {input.ranks} \
        -s gmtfile {input.gmt_file} \
        -s geneset_name {wildcards.geneset_name} \
        -s output_dir {params.gsea_dir}

        sisana gsea {output.config} || touch {output.t_dotplot}

        cd {params.gsea_dir}
        rm -rf prerank
        rm -f *.log
        rm -f gene_sets.gmt
        rm -f prerank_data.rnk
        """

rule rename_survival_gsea_files:
    input:
        t_gsea = T_SURVIVAL_GSEA_RESULTS,
        t_enrich_plot = T_SURVIVAL_GSEA_ENRICHMENT,
        t_dotplot = T_SURVIVAL_GSEA_DOTPLOT,
    output:
        gsea = SURVIVAL_GSEA_RESULTS,
        enrich_plot = SURVIVAL_GSEA_ENRICHMENT,
        dotplot = SURVIVAL_GSEA_DOTPLOT,
    params:
        gsea_dir = subpath(output.gsea, parent=True),
    shell:
        """
        mv {input.t_gsea} {output.gsea}
        mv {input.t_enrich_plot} {output.enrich_plot}
        mv {input.t_dotplot} {output.dotplot}
        """