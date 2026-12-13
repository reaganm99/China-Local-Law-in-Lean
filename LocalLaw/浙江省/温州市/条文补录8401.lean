import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文节选
第七条（节选）　乡镇人民政府、街道办事处负责本行政区域内居家养老服务工作，
属地管辖及办理职责核对
-/
def check_bbae76bc49ab_7 : Rule :=
  ⟨"乡镇人民政府、街道办事处", .ordinary, some "本行政区域内", "居家养老服务工作"⟩
theorem rule_bbae76bc49ab_7 (e : Evidence) :
    review check_bbae76bc49ab_7 e = .responsible ↔ withinRemit check_bbae76bc49ab_7 e :=
  responsible_iff check_bbae76bc49ab_7 e
example : tests check_bbae76bc49ab_7 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

end LocalLaw.Supplement
