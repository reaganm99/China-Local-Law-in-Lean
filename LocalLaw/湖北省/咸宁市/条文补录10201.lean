import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第五十三条（节选）　违反本条例第三十条第三款规定，在陆水水域利用船舶或者浮动设施提供除成品快餐之外的餐饮服务的，由市场监督管理部门责令停止违法行为，处5千元以上2万元以下罚款。
同版引款前件
-/
def check_4f9ed77475b2_53 : Rule :=
  ⟨⟨"4f9ed77475b2", 30, 3, 0⟩, "在陆水水域利用船舶或者浮动设施提供除成品快餐之外的餐饮服务的，由市场监督管理部门责令停止违法行为，处5千元以上2万元以下罚款"⟩
theorem rule_4f9ed77475b2_53 (e : Evidence) :
    review check_4f9ed77475b2_53 e = .triggerMatched ↔
      e.basis = check_4f9ed77475b2_53.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_4f9ed77475b2_53.remainder = .yes :=
  trigger_iff check_4f9ed77475b2_53 e
example : tests check_4f9ed77475b2_53 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
