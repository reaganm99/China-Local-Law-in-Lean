import Std

/- 《开封市贾鲁河保护条例》
开封市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
-/

namespace LocalLaw.«河南省».«开封市».«开封市贾鲁河保护条例»

/- 原文
第一条　为了加强贾鲁河流域生态环境保护，防治水灾害，推进水资源节约集约利用，推动经济社会高质量发展，实现人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。核对流域生态环境保护与水灾害防治两项立法目的。 -/
def jalouPurposesRule (ecologicalProtection disasterPrevention : Bool) : Bool := ecologicalProtection && disasterPrevention
theorem jalouPurposes (disasterPrevention : Bool) (h : jalouPurposesRule false disasterPrevention = true) : False := by
  simp [jalouPurposesRule] at h
example : jalouPurposesRule true true = true := by decide
example : jalouPurposesRule true false = false := by decide

/- 原文
第六条　贾鲁河保护实行河长制。贾鲁河流域各级河长分级分段负责贾鲁河流域的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复和执法监督等工作。
-/

/- 河长制。河长职责按层级和河段划分。 -/
def riverChiefAssignmentRule (byLevel bySegment : Bool) : Bool := byLevel && bySegment
theorem riverChiefAssignment (bySegment : Bool) (h : riverChiefAssignmentRule false bySegment = true) : False := by
  simp [riverChiefAssignmentRule] at h
example : riverChiefAssignmentRule true true = true := by decide
example : riverChiefAssignmentRule true false = false := by decide

/- 原文
第十四条　市人民政府应当与郑州市、许昌市、周口市人民政府建立健全贾鲁河生态环境保护联合预防预警机制和应急处置联动机制，发现重大隐患和问题的，应当采取措施及时协调处置；发生突发生态环境事件时，协同采取措施控制污染，共同推动生态环境治理和修复工作。
-/

/- 跨市联动。重大隐患和问题触发及时协调处置要求。 -/
def coordinateMajorIssuesRule (majorIssue timelyCoordination : Bool) : Bool := !majorIssue || timelyCoordination
theorem coordinateMajorIssues (timelyCoordination : Bool) (h : coordinateMajorIssuesRule true timelyCoordination = true) : timelyCoordination = true := by
  simpa [coordinateMajorIssuesRule] using h
example : coordinateMajorIssuesRule false false = true := by decide
example : coordinateMajorIssuesRule true false = false := by decide

/- 原文
第三十二条　市、尉氏县、祥符区人民政府应当根据城镇发展实际，统筹规划建设城镇污水收集和处理设施。处理设施的建设、规模、工艺、排放标准应当与贾鲁河水质控制目标要求相适应。
尉氏县、祥符区人民政府应当结合经济社会发展实际，因地制宜，采取措施对农村生活污水进行收集处理，鼓励对尾水进行资源化利用。农村生活污水收集处理应当与贾鲁河相应河段的水质控制目标相适应，与农村改厕用水相衔接。
新建工业园区应当统筹规划建设污水收集管网和集中处理设施。已设立的工业园区未实现污水集中处理的，应当制定改造方案，配套建设污水集中处理设施。
鼓励有条件的城镇、农村和工业园区在建设污水处理设施时，配套建设尾水湿地，通过水生植物和微生物作用等净化水质、修复水生态环境。
-/

/- 已设立工业园区。尚未集中处理污水的已设工业园区应制定改造方案。 -/
def parkRetrofitPlanRule (existingParkWithoutTreatment retrofitPlan : Bool) : Bool := !existingParkWithoutTreatment || retrofitPlan
theorem parkRetrofitPlan (retrofitPlan : Bool) (h : parkRetrofitPlanRule true retrofitPlan = true) : retrofitPlan = true := by
  simpa [parkRetrofitPlanRule] using h
example : parkRetrofitPlanRule false false = true := by decide
example : parkRetrofitPlanRule true false = false := by decide

end LocalLaw.«河南省».«开封市».«开封市贾鲁河保护条例»
