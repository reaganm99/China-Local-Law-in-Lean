import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文节选
第三条（节选）　市、县（市、区）人民政府其他有关部门，按照职责分工负责有关的科学技术进步工作。
机构职责及分工核对
-/
def check_a73b39daba73_3 : Rule :=
  ⟨"市、县（市、区）人民政府其他有关部门", .division, none, "有关的科学技术进步工作"⟩
theorem rule_a73b39daba73_3 (e : Evidence) :
    review check_a73b39daba73_3 e = .responsible ↔ withinRemit check_a73b39daba73_3 e :=
  responsible_iff check_a73b39daba73_3 e
example : tests check_a73b39daba73_3 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .responsible, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
