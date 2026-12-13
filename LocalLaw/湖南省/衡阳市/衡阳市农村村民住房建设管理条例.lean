import Std

/- 《衡阳市农村村民住房建设管理条例》
衡阳市人民代表大会常务委员会 · 索引公布日 2020-12-24，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9775c700480
-/

namespace LocalLaw.«湖南省».«衡阳市».«衡阳市农村村民住房建设管理条例»

/- 原文
第六条　村民委员会在乡（镇）人民政府指导下拟定有农村住房建设自治管理内容的村规民约，经村民会议讨论通过后实施；指导村民办理或者为村民代办农村住房建设审批手续，指导村民依法依规开展农村住房建设活动。
-/

/- 村规民约实施程序。村委会在乡镇政府指导下拟定有关村规民约，须经村民会议讨论通过后实施。 -/
def mayImplementVillageRules (draftedUnderGuidance discussed adopted : Bool) : Bool :=
  draftedUnderGuidance && discussed && adopted

theorem mayImplementVillageRules_positive : mayImplementVillageRules true true true = true := by decide

example : mayImplementVillageRules true true true = true := by decide

example : mayImplementVillageRules true true false = false := by decide

/- 原文
第十八条　农村村民建设超过三层以上住房的，应当委托具有相应资质的建筑施工企业施工；建设三层以下（含三层）住房的，也可以委托具有相应建筑技能的农村建筑工匠施工。
建房村民应当与建筑施工企业或者农村建筑工匠订立施工合同，明确双方权利、义务，约定住房保修期限和保修责任。
建筑施工企业或者农村建筑工匠应当严格按照设计图纸、施工技术标准和操作规程施工，确保施工质量和安全。
-/

/- 施工主体资质。超过三层须由有相应资质的施工企业施工，三层及以下可委托有相应技能的农村建筑工匠。 -/
def isEligibleBuilder (floors : Nat) (qualifiedEnterprise skilledCraftsperson : Bool) : Bool :=
  qualifiedEnterprise || (decide (floors ≤ 3) && skilledCraftsperson)

theorem isEligibleBuilder_positive : isEligibleBuilder 3 false true = true := by decide

example : isEligibleBuilder 3 false true = true := by decide

example : isEligibleBuilder 4 false true = false := by decide

/- 原文
第二十四条　违反本条例规定，农村村民未经批准或者采取欺骗手段骗取批准，非法占用土地建设住房的，由市、县（市、区）人民政府农业农村主管部门依照《中华人民共和国土地管理法》《湖南省实施\<中华人民共和国土地管理法\>办法》等法律法规处理。
-/

/- 农业农村主管部门处理条件。未经批准或骗取批准，非法占地建设住房的，由农业农村主管部门依法处理。 -/
def handledByAgricultureDepartment (unapproved deceptiveApproval illegalOccupation buildingHousing : Bool) : Bool :=
  (unapproved || deceptiveApproval) && illegalOccupation && buildingHousing

theorem handledByAgricultureDepartment_positive : handledByAgricultureDepartment false true true true = true := by decide

example : handledByAgricultureDepartment false true true true = true := by decide

example : handledByAgricultureDepartment true false false true = false := by decide

end LocalLaw.«湖南省».«衡阳市».«衡阳市农村村民住房建设管理条例»
