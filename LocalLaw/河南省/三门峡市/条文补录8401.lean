import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《三门峡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
原文节选
第五条（节选）　市、县（市、区）精神文明建设办事机构具体负责本行政区域内文明行为促进工作的规划、指导、协调、监督和检查。
属地管辖及办理职责核对
-/
def check_dfe6c882ef56_5 : Rule :=
  ⟨"市、县（市、区）精神文明建设办事机构", .specific, some "本行政区域内", "文明行为促进工作的规划、指导、协调、监督和检查"⟩
theorem rule_dfe6c882ef56_5 (e : Evidence) :
    review check_dfe6c882ef56_5 e = .responsible ↔ withinRemit check_dfe6c882ef56_5 e :=
  responsible_iff check_dfe6c882ef56_5 e
example : tests check_dfe6c882ef56_5 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
