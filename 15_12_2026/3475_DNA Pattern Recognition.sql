--3475. DNA Pattern Recognition 
select sample_id, dna_sequence, species,
sum(case when dna_sequence like 'ATG%' then 1 else 0 end) as has_start,
sum(case when (dna_sequence like '%TAA' or dna_sequence like '%TAG' or dna_sequence like '%TGA') then 1 else 0 end) has_stop,
sum(case when dna_sequence like '%ATAT%' then 1 else 0 end) as has_atat,
sum(case when dna_sequence like '%GGG%' then 1 else 0 end) as has_ggg from samples
group by sample_id, dna_sequence, species
order by sample_id