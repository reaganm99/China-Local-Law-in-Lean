import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《辽阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
原文节选
第六条（节选）　街道办事处、乡（镇）人民政府负责本辖区内生活垃圾分类管理的日常工作，
属地管辖及办理职责核对
-/
def check_83e6d764a761_6 : Rule :=
  ⟨"街道办事处、乡（镇）人民政府", .ordinary, some "本辖区内", "生活垃圾分类管理的日常工作"⟩
theorem rule_83e6d764a761_6 (e : Evidence) :
    review check_83e6d764a761_6 e = .responsible ↔ withinRemit check_83e6d764a761_6 e :=
  responsible_iff check_83e6d764a761_6 e
example : tests check_83e6d764a761_6 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

end LocalLaw.Supplement
