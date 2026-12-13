import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第七条（节选）　街道办事处、乡镇人民政府负责本辖区住房租赁的日常监督管理，
属地管辖及办理职责核对
-/
def check_c9246deba8e8_7 : Rule :=
  ⟨"街道办事处、乡镇人民政府", .ordinary, some "本辖区", "住房租赁的日常监督管理"⟩
theorem rule_c9246deba8e8_7 (e : Evidence) :
    review check_c9246deba8e8_7 e = .responsible ↔ withinRemit check_c9246deba8e8_7 e :=
  responsible_iff check_c9246deba8e8_7 e
example : tests check_c9246deba8e8_7 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

end LocalLaw.Supplement
