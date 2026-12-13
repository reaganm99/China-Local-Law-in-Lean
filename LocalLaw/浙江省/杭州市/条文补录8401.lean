import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《杭州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edc8752d8b
原文节选
第十三条（节选）　农业、林业和水行政主管部门按照职责分工负责农民科学素质提升工作的综合协调，
机构职责及分工核对
-/
def check_beb278225c00_13 : Rule :=
  ⟨"农业、林业和水行政主管部门", .division, none, "农民科学素质提升工作的综合协调"⟩
theorem rule_beb278225c00_13 (e : Evidence) :
    review check_beb278225c00_13 e = .responsible ↔ withinRemit check_beb278225c00_13 e :=
  responsible_iff check_beb278225c00_13 e
example : tests check_beb278225c00_13 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .responsible, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
