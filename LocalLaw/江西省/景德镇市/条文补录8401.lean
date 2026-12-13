import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《景德镇市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176adbf4e382c37
原文节选
第四条（节选）　市、县（市、区）精神文明建设工作机构具体负责本行政区域内文明行为促进工作的指导协调、督促检查和评估考核。
属地管辖及办理职责核对
-/
def check_1a007cf594d0_4 : Rule :=
  ⟨"市、县（市、区）精神文明建设工作机构", .specific, some "本行政区域内", "文明行为促进工作的指导协调、督促检查和评估考核"⟩
theorem rule_1a007cf594d0_4 (e : Evidence) :
    review check_1a007cf594d0_4 e = .responsible ↔ withinRemit check_1a007cf594d0_4 e :=
  responsible_iff check_1a007cf594d0_4 e
example : tests check_1a007cf594d0_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
