import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第六十一条（节选）　违反本条例第二十七条规定的，城镇管理主管部门责令改正，并处以三千元以上一万元以下的罚款。
同版引条前件
-/
def check_0a398d4df8c8_61 : Rule :=
  ⟨⟨"0a398d4df8c8", 27, 0, 0⟩, "城镇管理主管部门责令改正，并处以三千元以上一万元以下的罚款"⟩
theorem rule_0a398d4df8c8_61 (e : Evidence) :
    review check_0a398d4df8c8_61 e = .triggerMatched ↔
      e.basis = check_0a398d4df8c8_61.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_0a398d4df8c8_61.remainder = .yes :=
  trigger_iff check_0a398d4df8c8_61 e
example : tests check_0a398d4df8c8_61 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第六十二条（节选）　违反本条例第二十八条规定的，城镇管理主管部门责令其停止违法行为，并处以三万元的罚款。
同版引条前件
-/
def check_0a398d4df8c8_62 : Rule :=
  ⟨⟨"0a398d4df8c8", 28, 0, 0⟩, "城镇管理主管部门责令其停止违法行为，并处以三万元的罚款"⟩
theorem rule_0a398d4df8c8_62 (e : Evidence) :
    review check_0a398d4df8c8_62 e = .triggerMatched ↔
      e.basis = check_0a398d4df8c8_62.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_0a398d4df8c8_62.remainder = .yes :=
  trigger_iff check_0a398d4df8c8_62 e
example : tests check_0a398d4df8c8_62 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
