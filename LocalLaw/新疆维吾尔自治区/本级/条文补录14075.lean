import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第五条（节选）　县级以上人民政府信息化主管部门负责统筹规划、指导协调和监督管理本行政区域内的信息化工作。
直接负责事项
-/
def check_1ac8ba9c4060_5 : Rule := ⟨.direct, "县级以上人民政府信息化主管部门", "统筹规划、指导协调和监督管理本行政区域内的信息化工作"⟩
theorem rule_1ac8ba9c4060_5 (x : Record) :
    assess check_1ac8ba9c4060_5 x = .missing ↔
      x.inScope check_1ac8ba9c4060_5.office check_1ac8ba9c4060_5.matter = .yes ∧
      allocation check_1ac8ba9c4060_5 x = .yes ∧ x.performed check_1ac8ba9c4060_5.office check_1ac8ba9c4060_5.matter = .no :=
  missing_iff _ _
example : tests check_1ac8ba9c4060_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第六条（节选）　县级以上人民政府农业机械化主管部门负责本行政区域内的农业机械化促进工作。
直接负责事项
-/
def check_1feeab2ab626_6 : Rule := ⟨.direct, "县级以上人民政府农业机械化主管部门", "本行政区域内的农业机械化促进工作"⟩
theorem rule_1feeab2ab626_6 (x : Record) :
    assess check_1feeab2ab626_6 x = .missing ↔
      x.inScope check_1feeab2ab626_6.office check_1feeab2ab626_6.matter = .yes ∧
      allocation check_1feeab2ab626_6 x = .yes ∧ x.performed check_1feeab2ab626_6.office check_1feeab2ab626_6.matter = .no :=
  missing_iff _ _
example : tests check_1feeab2ab626_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第七条（节选）　县级以上人民政府文化和旅游主管部门负责本行政区域内旅游业发展的指导、协调、服务和监督管理。
直接负责事项
-/
def check_75d03c0d81c4_7 : Rule := ⟨.direct, "县级以上人民政府文化和旅游主管部门", "本行政区域内旅游业发展的指导、协调、服务和监督管理"⟩
theorem rule_75d03c0d81c4_7 (x : Record) :
    assess check_75d03c0d81c4_7 x = .missing ↔
      x.inScope check_75d03c0d81c4_7.office check_75d03c0d81c4_7.matter = .yes ∧
      allocation check_75d03c0d81c4_7 x = .yes ∧ x.performed check_75d03c0d81c4_7.office check_75d03c0d81c4_7.matter = .no :=
  missing_iff _ _
example : tests check_75d03c0d81c4_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
