SELECT DISTINCT r0.element_id as element_id FROM 
    RESOURCE_INDEX.CT_ANN r0 JOIN RESOURCE_INDEX.CT_ANN r1 ON r0.element_id = r1.element_id 
                             JOIN RESOURCE_INDEX.CT_ANN r2 ON r1.element_id = r2.element_id 
WHERE
	((r0.idx >= 1783559 AND r0.idx <= 1783657)) AND 
	((r1.idx >= 1782996 AND r1.idx <= 1783029)) AND 
	((r2.idx >= 1783115 AND r2.idx <= 1783253));