SELECT DISTINCT r0.element_id as element_id FROM "RESOURCE_INDEX".CT_ANN r0 
	JOIN "RESOURCE_INDEX".CT_ANN r1 ON r0.element_id = r1.element_id 
	WHERE
	((r0.idx >= 2788394 AND r0.idx <= 2788394) OR 
		 (r0.idx >= 2789255 AND r0.idx <= 2789260) OR 
		 (r0.idx >= 2789578 AND r0.idx <= 2789578) OR 
		 (r0.idx >= 2789584 AND r0.idx <= 2789588) OR 
		 (r0.idx >= 2790664 AND r0.idx <= 2790725)) AND 
	((r1.idx >= 2555240 AND r1.idx <= 2555241))'241));