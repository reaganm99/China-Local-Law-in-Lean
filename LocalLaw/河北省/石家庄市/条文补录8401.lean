import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《石家庄市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64f38ff80164f3c5276a0034
原文节选
第五条（节选）　市和县（市、区）精神文明建设工作机构具体负责本行政区域内公共文明行为推进工作的指导、协调和督促、检查，
属地管辖及办理职责核对
-/
def check_c660a187536d_5 : Rule :=
  ⟨"市和县（市、区）精神文明建设工作机构", .specific, some "本行政区域内", "公共文明行为推进工作的指导、协调和督促、检查"⟩
theorem rule_c660a187536d_5 (e : Evidence) :
    review check_c660a187536d_5 e = .responsible ↔ withinRemit check_c660a187536d_5 e :=
  responsible_iff check_c660a187536d_5 e
example : tests check_c660a187536d_5 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
