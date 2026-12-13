import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第六条（节选）　市、县（市）、区精神文明建设指导委员会工作机构具体负责本行政区域内文明行为促进工作的指导、协调和督促、检查，
属地管辖及办理职责核对
-/
def check_ff3fe3fcde9a_6 : Rule :=
  ⟨"市、县（市）、区精神文明建设指导委员会工作机构", .specific, some "本行政区域内", "文明行为促进工作的指导、协调和督促、检查"⟩
theorem rule_ff3fe3fcde9a_6 (e : Evidence) :
    review check_ff3fe3fcde9a_6 e = .responsible ↔ withinRemit check_ff3fe3fcde9a_6 e :=
  responsible_iff check_ff3fe3fcde9a_6 e
example : tests check_ff3fe3fcde9a_6 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第六条（节选）　市和相关县（市、区）人民政府负责本行政区域内淮海战役红色资源保护工作，
属地管辖及办理职责核对
-/
def check_735915ceab09_6 : Rule :=
  ⟨"市和相关县（市、区）人民政府", .ordinary, some "本行政区域内", "淮海战役红色资源保护工作"⟩
theorem rule_735915ceab09_6 (e : Evidence) :
    review check_735915ceab09_6 e = .responsible ↔ withinRemit check_735915ceab09_6 e :=
  responsible_iff check_735915ceab09_6 e
example : tests check_735915ceab09_6 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

end LocalLaw.Supplement
