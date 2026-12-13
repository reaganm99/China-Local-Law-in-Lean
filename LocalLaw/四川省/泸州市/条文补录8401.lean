import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文节选
第四条（节选）　市、县（区）精神文明建设委员会办事机构具体负责规划实施、指导协调、检查考核和评估通报文明行为促进工作，
机构职责及分工核对
-/
def check_7271edafc76c_4 : Rule :=
  ⟨"市、县（区）精神文明建设委员会办事机构", .specific, none, "规划实施、指导协调、检查考核和评估通报文明行为促进工作"⟩
theorem rule_7271edafc76c_4 (e : Evidence) :
    review check_7271edafc76c_4 e = .responsible ↔ withinRemit check_7271edafc76c_4 e :=
  responsible_iff check_7271edafc76c_4 e
example : tests check_7271edafc76c_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
