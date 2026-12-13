import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第四条（节选）　自治区国家安全领导机构负责全区国家安全工作的议事协调，
属地管辖及办理职责核对
-/
def check_c64de994d8bc_4 : Rule :=
  ⟨"自治区国家安全领导机构", .ordinary, some "全区", "国家安全工作的议事协调"⟩
theorem rule_c64de994d8bc_4 (e : Evidence) :
    review check_c64de994d8bc_4 e = .responsible ↔ withinRemit check_c64de994d8bc_4 e :=
  responsible_iff check_c64de994d8bc_4 e
example : tests check_c64de994d8bc_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

end LocalLaw.Supplement
