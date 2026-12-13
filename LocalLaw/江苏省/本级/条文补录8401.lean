import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第十一条（节选）　水行政主管部门和其他有关部门按照职责分工负责农村水利专项规划的实施，
机构职责及分工核对
-/
def check_f9e081984c0b_11 : Rule :=
  ⟨"水行政主管部门和其他有关部门", .division, none, "农村水利专项规划的实施"⟩
theorem rule_f9e081984c0b_11 (e : Evidence) :
    review check_f9e081984c0b_11 e = .responsible ↔ withinRemit check_f9e081984c0b_11 e :=
  responsible_iff check_f9e081984c0b_11 e
example : tests check_f9e081984c0b_11 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .responsible, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
