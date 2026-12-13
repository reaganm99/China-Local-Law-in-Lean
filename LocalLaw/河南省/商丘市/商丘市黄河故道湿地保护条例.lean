import Std

/- 《商丘市黄河故道湿地保护条例》
商丘市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807d96381d52
-/

namespace LocalLaw.«河南省».«商丘市».«商丘市黄河故道湿地保护条例»

/- 原文
第一条　为了加强黄河故道湿地保护，维护黄河故道湿地生态功能和生物多样性，促进黄河故道湿地资源可持续发展，根据有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的中的生态功能与可持续发展。维护湿地生态功能并促进湿地资源可持续发展 -/
def wetlandPurpose (preserveEcologicalFunction promoteSustainability : Bool) : Bool :=
  preserveEcologicalFunction && promoteSustainability
theorem wetlandPurposeRequiresSecond (preserveEcologicalFunction promoteSustainability : Bool)
    (h : wetlandPurpose preserveEcologicalFunction promoteSustainability = true) : promoteSustainability = true :=
  (Bool.and_eq_true_iff.mp h).2
example : wetlandPurpose true true = true := by decide
example : wetlandPurpose true false = false := by decide

/- 原文
第三条　本条例所称黄河故道湿地是指位于商丘市民权县、梁园区、虞城县行政区域内黄河故道沿线常年或者季节性积水、适宜野生动植物生存、具有生态调控功能的潮湿地带和水域，包括河流、湖泊、滩涂等自然湿地，以及青头潜鸭、震旦鸦雀、东方白鹳、灰鹤等重点保护野生动物的栖息地和繁殖地、野生植物的原生地等人工湿地。
本条例所称黄河故道湿地资源，是指湿地及依附湿地栖息、繁衍、生存的野生动物资源和各种植物资源。
-/

/- 定义中的地域条件。湿地位于民权县、梁园区、虞城县行政区域内的黄河故道沿线 -/
def wetlandGeography (inMinquanLiangyuanOrYucheng alongOldCourse : Bool) : Bool :=
  inMinquanLiangyuanOrYucheng && alongOldCourse
theorem wetlandGeographyRequiresSecond (inMinquanLiangyuanOrYucheng alongOldCourse : Bool)
    (h : wetlandGeography inMinquanLiangyuanOrYucheng alongOldCourse = true) : alongOldCourse = true :=
  (Bool.and_eq_true_iff.mp h).2
example : wetlandGeography true true = true := by decide
example : wetlandGeography true false = false := by decide

/- 原文
第二十七条　市、县（区）人民政府及其公安、自然资源、生态环境、水利、农业农村、文化广电和旅游、乡村振兴等主管部门应当定期与黄河故道湿地所在地相邻的其他市、县人民政府及其公安、自然资源、生态环境、水利、农业农村、文化广电和旅游、乡村振兴等主管部门互通情况，预防和处置跨行政区域的损害黄河故道湿地生态功能的行为，逐步建立跨行政区域黄河故道湿地保护执法协作机制。
-/

/- 相邻市县协作程序。定期互通情况并预防和处置跨区域损害湿地生态功能的行为 -/
def interjurisdictionalCooperation (regularUpdates crossBoundaryPreventionAndResponse : Bool) : Bool :=
  regularUpdates && crossBoundaryPreventionAndResponse
theorem interjurisdictionalCooperationRequiresSecond (regularUpdates crossBoundaryPreventionAndResponse : Bool)
    (h : interjurisdictionalCooperation regularUpdates crossBoundaryPreventionAndResponse = true) : crossBoundaryPreventionAndResponse = true :=
  (Bool.and_eq_true_iff.mp h).2
example : interjurisdictionalCooperation true true = true := by decide
example : interjurisdictionalCooperation true false = false := by decide

/- 原文
第三十二条　县（区）人民政府自然资源主管部门，可以在其法定权限内，依法委托具备《中华人民共和国行政处罚法》规定条件的湿地管理机构实施行政处罚。
-/

/- 行政处罚委托的权限与对象。县区自然资源主管部门在法定权限内委托，且湿地管理机构须具备法定条件 -/
def penaltyDelegationThreshold (withinAuthority eligibleInstitution : Bool) : Bool :=
  withinAuthority && eligibleInstitution
theorem penaltyDelegationThresholdRequiresSecond (withinAuthority eligibleInstitution : Bool)
    (h : penaltyDelegationThreshold withinAuthority eligibleInstitution = true) : eligibleInstitution = true :=
  (Bool.and_eq_true_iff.mp h).2
example : penaltyDelegationThreshold true true = true := by decide
example : penaltyDelegationThreshold true false = false := by decide

end LocalLaw.«河南省».«商丘市».«商丘市黄河故道湿地保护条例»
