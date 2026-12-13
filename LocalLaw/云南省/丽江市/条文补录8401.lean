import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《丽江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5
原文节选
第四条（节选）　市、县（区）精神文明建设指导委员会办事机构具体负责文明行为促进工作的规划计划、组织协调、检查考核、评估通报。
机构职责及分工核对
-/
def check_7e89b130f6b0_4 : Rule :=
  ⟨"市、县（区）精神文明建设指导委员会办事机构", .specific, none, "文明行为促进工作的规划计划、组织协调、检查考核、评估通报"⟩
theorem rule_7e89b130f6b0_4 (e : Evidence) :
    review check_7e89b130f6b0_4 e = .responsible ↔ withinRemit check_7e89b130f6b0_4 e :=
  responsible_iff check_7e89b130f6b0_4 e
example : tests check_7e89b130f6b0_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

/- 《丽江市漾弓江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198981dfd7b0bdc
原文节选
第四条（节选）　漾弓江流域内乡（镇）人民政府、街道办事处在各自职责范围内负责漾弓江流域水生态环境保护工作。
机构职责及分工核对
-/
def check_05e1837b6982_4 : Rule :=
  ⟨"漾弓江流域内乡（镇）人民政府、街道办事处", .division, none, "漾弓江流域水生态环境保护工作"⟩
theorem rule_05e1837b6982_4 (e : Evidence) :
    review check_05e1837b6982_4 e = .responsible ↔ withinRemit check_05e1837b6982_4 e :=
  responsible_iff check_05e1837b6982_4 e
example : tests check_05e1837b6982_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .responsible, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
