import Std

/- 《普洱市河道采砂管理条例》
普洱市人民代表大会常务委员会 · 索引公布日 2019-10-09，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5acadb963637
-/

namespace LocalLaw.«云南省».«普洱市».«普洱市河道采砂管理条例»

/- 原文
第一条　为了规范河道采砂行为，加强采砂管理，维护河势稳定，保障河道安全，保护河道生态环境，根据《中华人民共和国水法》《中华人民共和国防洪法》和《中华人民共和国河道管理条例》等法律法规，结合本市实际，制定本条例。
-/

/- 立法目的。列示行为规范、采砂管理、河势稳定、河道安全和生态环境保护五项目的。 -/
def coversSandMiningPurposes (conduct management riverStability safety ecology : Bool) : Bool :=
  conduct && management && riverStability && safety && ecology

theorem coversSandMiningPurposesBoundary : coversSandMiningPurposes true true true true true = true := by decide

example : coversSandMiningPurposes true true true true true = true := by decide
example : coversSandMiningPurposes true true false true true = false := by decide

/- 原文
第八条　河道采砂规划应当与国民经济和社会发展规划相适应，服从国土空间、生态环境保护、流域综合、饮用水水源保护、水生生物资源保护等规划，并与河道整治、旅游发展、水运发展等专业规划相衔接，符合河道防洪、通航、涉河工程安全以及河势稳定的要求。
-/

/- 规划协调与安全要求。采砂规划须适应经济社会发展规划、服从相关上位规划、衔接专业规划，并符合四项河道要求。 -/
def sandPlanMeetsRequirements (development superiorPlans sectorPlans flood navigation works riverStability : Bool) : Bool :=
  development && superiorPlans && sectorPlans && flood && navigation && works && riverStability

theorem sandPlanMeetsRequirementsBoundary : sandPlanMeetsRequirements true true true true true true true = true := by decide

example : sandPlanMeetsRequirements true true true true true true true = true := by decide
example : sandPlanMeetsRequirements true true true true false true true = false := by decide

/- 原文
第十条　下列区域为禁采区：
（一）河道防洪工程、河道和航道整治工程、水库枢纽、水文监测设施、水环境监测设施、涵闸和取水、排水等工程及其附属设施的安全保护范围；
（二）桥梁、港口、码头、浮桥、渡口、道路、水电站水工建筑物和构筑物、过河电缆、管道、航道、隧道等工程及其附属设施的安全保护范围；
（三）生态保护红线范围内涉及河道管理的区域；
（四）河道安全事故多发区域；
（五）法律、法规规定禁止采砂的其他区域。
-/

/- 禁采区。任一所列区域成立即为禁采区，两类工程均以安全保护范围为准。 -/
def isSandMiningProhibitedArea (riverWorks otherWorks ecologicalRedline accidentProne statutory : Bool) : Bool :=
  riverWorks || otherWorks || ecologicalRedline || accidentProne || statutory

theorem isSandMiningProhibitedAreaBoundary : isSandMiningProhibitedArea false false true false false = true := by decide

example : isSandMiningProhibitedArea false false true false false = true := by decide
example : isSandMiningProhibitedArea false false false false false = false := by decide

/- 原文
第十一条　下列时段为禁采期：
（一）水位达到或者超过防洪警戒水位时；
（二）影响水体生态环境功能时；
（三）法律、法规规定禁止采砂的其他时段。
-/

/- 禁采期。水位达到或超过防洪警戒水位、影响水体生态功能或有其他法定禁采情形时，为禁采期。 -/
def isSandMiningProhibitedPeriod (waterLevel alertLevel : Nat) (ecologicalImpact statutory : Bool) : Bool :=
  decide (alertLevel ≤ waterLevel) || ecologicalImpact || statutory

theorem isSandMiningProhibitedPeriodBoundary : isSandMiningProhibitedPeriod 10 10 false false = true := by decide

example : isSandMiningProhibitedPeriod 10 10 false false = true := by decide
example : isSandMiningProhibitedPeriod 9 10 false false = false := by decide

/- 原文
第十五条　县（区）人民政府水行政主管部门应当与中标人或者买受人订立河道采砂权出让合同，作出行政许可决定，办理河道采砂许可证，许可内容应当与采砂规划相衔接。
-/

/- 采砂权出让与许可。县区水行政部门与中标人或买受人订立合同、作出许可决定、办理许可证，并使许可内容衔接规划。 -/
def meetsSandPermitRequirements (countyWaterAuthority winner buyer contract decision permit planAlignment : Bool) : Bool :=
  countyWaterAuthority && (winner || buyer) && contract && decision && permit && planAlignment

theorem meetsSandPermitRequirementsBoundary : meetsSandPermitRequirements true false true true true true true = true := by decide

example : meetsSandPermitRequirements true false true true true true true = true := by decide
example : meetsSandPermitRequirements true true false true true true false = false := by decide

/- 原文
第二十四条　县（区）人民政府水行政主管部门可以会同公安、自然资源、生态环境、交通运输、农业农村、应急管理、市场监管、林业和草原等相关行政主管部门及海事管理机构开展河道采砂管理联合执法，及时查处违法采砂行为，维护河道采砂秩序。
-/

/- 联合执法权限。县区水行政部门可与相关行政部门或海事管理机构联合开展采砂管理执法。 -/
def mayConductJointSandEnforcement (countyWaterAuthority relatedAgency maritimeAgency : Bool) : Bool :=
  countyWaterAuthority && (relatedAgency || maritimeAgency)

theorem mayConductJointSandEnforcementBoundary : mayConductJointSandEnforcement true false true = true := by decide

example : mayConductJointSandEnforcement true false true = true := by decide
example : mayConductJointSandEnforcement false true true = false := by decide

/- 原文
第三十四条　违反本条例规定的违法行为，本条例未作处罚规定的，依照有关法律法规的规定予以处罚。
-/

/- 处罚衔接。违反条例且本条例未作处罚规定时，依有关法律法规处罚。 -/
def usesExternalSandPenaltyRules (violatesOrdinance ordinancePenalty : Bool) : Bool :=
  violatesOrdinance && !ordinancePenalty

theorem usesExternalSandPenaltyRulesBoundary : usesExternalSandPenaltyRules true false = true := by decide

example : usesExternalSandPenaltyRules true false = true := by decide
example : usesExternalSandPenaltyRules true true = false := by decide

end LocalLaw.«云南省».«普洱市».«普洱市河道采砂管理条例»
