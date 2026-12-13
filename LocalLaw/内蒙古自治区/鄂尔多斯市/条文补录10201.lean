import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第六十一条（节选）　违反本条例第四十五条第二款规定，供水、供电、供气、供热相关企业对养老机构未按照居民生活类价格标准收费的，由旗区人民政府价格主管部门依照有关法律法规规定处罚。
同版引款前件
-/
def check_9f28d338bd12_61 : Rule :=
  ⟨⟨"9f28d338bd12", 45, 2, 0⟩, "供水、供电、供气、供热相关企业对养老机构未按照居民生活类价格标准收费的，由旗区人民政府价格主管部门依照有关法律法规规定处罚"⟩
theorem rule_9f28d338bd12_61 (e : Evidence) :
    review check_9f28d338bd12_61 e = .triggerMatched ↔
      e.basis = check_9f28d338bd12_61.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_9f28d338bd12_61.remainder = .yes :=
  trigger_iff check_9f28d338bd12_61 e
example : tests check_9f28d338bd12_61 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
