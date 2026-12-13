import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《双鸭山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018ab1645efd5d08
原文节选
第四条（节选）　市、县（区）精神文明建设指导委员会工作机构负责本行政区域内文明行为促进工作的组织协调、推进落实和督促检查等工作。
属地管辖及办理职责核对
-/
def check_bfd708fa97c9_4 : Rule :=
  ⟨"市、县（区）精神文明建设指导委员会工作机构", .ordinary, some "本行政区域内", "文明行为促进工作的组织协调、推进落实和督促检查等工作"⟩
theorem rule_bfd708fa97c9_4 (e : Evidence) :
    review check_bfd708fa97c9_4 e = .responsible ↔ withinRemit check_bfd708fa97c9_4 e :=
  responsible_iff check_bfd708fa97c9_4 e
example : tests check_bfd708fa97c9_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

end LocalLaw.Supplement
