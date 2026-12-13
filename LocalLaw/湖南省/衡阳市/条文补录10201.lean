import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《衡阳市南岳区综合管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186715f81414dc6
原文节选
第二十八条（节选）　违反本条例第十六条第一款规定，在禁止葬坟的区域建坟、修墓、立碑的，由南岳区行政管理综合执法部门依照《殡葬管理条例》、《风景名胜区条例》的有关规定处罚。
同版引款前件
-/
def check_9713ae27cae4_28 : Rule :=
  ⟨⟨"9713ae27cae4", 16, 1, 0⟩, "在禁止葬坟的区域建坟、修墓、立碑的，由南岳区行政管理综合执法部门依照《殡葬管理条例》、《风景名胜区条例》的有关规定处罚"⟩
theorem rule_9713ae27cae4_28 (e : Evidence) :
    review check_9713ae27cae4_28 e = .triggerMatched ↔
      e.basis = check_9713ae27cae4_28.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_9713ae27cae4_28.remainder = .yes :=
  trigger_iff check_9713ae27cae4_28 e
example : tests check_9713ae27cae4_28 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
