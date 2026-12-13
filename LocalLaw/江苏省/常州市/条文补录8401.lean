import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第四十六条（节选）　市、辖市（区）人民政府统一负责旅游安全工作，
机构职责及分工核对
-/
def check_e3a47bcb1548_46 : Rule :=
  ⟨"市、辖市（区）人民政府", .unified, none, "旅游安全工作"⟩
theorem rule_e3a47bcb1548_46 (e : Evidence) :
    review check_e3a47bcb1548_46 e = .responsible ↔ withinRemit check_e3a47bcb1548_46 e :=
  responsible_iff check_e3a47bcb1548_46 e
example : tests check_e3a47bcb1548_46 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
