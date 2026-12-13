import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《博尔塔拉蒙古自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd405e5060806
原文节选
第四条（节选）　自治州、县（市）精神文明建设工作机构具体负责本行政区域内文明行为促进工作的规划、指导、协调、监督和检查，
属地管辖及办理职责核对
-/
def check_2c428dda46f2_4 : Rule :=
  ⟨"自治州、县（市）精神文明建设工作机构", .specific, some "本行政区域内", "文明行为促进工作的规划、指导、协调、监督和检查"⟩
theorem rule_2c428dda46f2_4 (e : Evidence) :
    review check_2c428dda46f2_4 e = .responsible ↔ withinRemit check_2c428dda46f2_4 e :=
  responsible_iff check_2c428dda46f2_4 e
example : tests check_2c428dda46f2_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
