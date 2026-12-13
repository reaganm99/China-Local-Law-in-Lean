import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第六条（节选）　区、县（市）建设主管部门具体负责对本行政区域内历史文化名城保护实施监督管理。
机构职责及分工核对
-/
def check_f480ea87c881_6 : Rule :=
  ⟨"区、县（市）建设主管部门", .specific, none, "对本行政区域内历史文化名城保护实施监督管理"⟩
theorem rule_f480ea87c881_6 (e : Evidence) :
    review check_f480ea87c881_6 e = .responsible ↔ withinRemit check_f480ea87c881_6 e :=
  responsible_iff check_f480ea87c881_6 e
example : tests check_f480ea87c881_6 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
