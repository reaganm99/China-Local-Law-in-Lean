import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第三十七条（节选）　违反本条例第十条规定，无证养犬的，由城市管理综合执法部门责令改正，拒不改正的，对养犬人处二百元以上五百元以下罚款。
同版引条前件
-/
def check_abde26052107_37 : Rule :=
  ⟨⟨"abde26052107", 10, 0, 0⟩, "无证养犬的，由城市管理综合执法部门责令改正，拒不改正的，对养犬人处二百元以上五百元以下罚款"⟩
theorem rule_abde26052107_37 (e : Evidence) :
    review check_abde26052107_37 e = .triggerMatched ↔
      e.basis = check_abde26052107_37.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_abde26052107_37.remainder = .yes :=
  trigger_iff check_abde26052107_37 e
example : tests check_abde26052107_37 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第四十条（节选）　违反本条例第十九条第一款规定，虐待、遗弃犬只的，由城市管理综合执法部门责令改正，拒不改正的，对养犬人处二百元以上五百元以下罚款，并吊销养犬登记证。
同版引款前件
-/
def check_abde26052107_40 : Rule :=
  ⟨⟨"abde26052107", 19, 1, 0⟩, "虐待、遗弃犬只的，由城市管理综合执法部门责令改正，拒不改正的，对养犬人处二百元以上五百元以下罚款，并吊销养犬登记证"⟩
theorem rule_abde26052107_40 (e : Evidence) :
    review check_abde26052107_40 e = .triggerMatched ↔
      e.basis = check_abde26052107_40.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_abde26052107_40.remainder = .yes :=
  trigger_iff check_abde26052107_40 e
example : tests check_abde26052107_40 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
