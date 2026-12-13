import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《洛阳市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f123b730ea
原文节选
第三十四条（节选）　违反本条例第二十五条规定，广告主未提供有效专利证明文件，广告发布者为其发布专利广告的，由市、县（市）区人民政府有关行政主管部门对广告发布者责令改正，并依法给予处罚。
同版引条前件
-/
def check_a1bbd7e17e95_34 : Rule :=
  ⟨⟨"a1bbd7e17e95", 25, 0, 0⟩, "广告主未提供有效专利证明文件，广告发布者为其发布专利广告的，由市、县（市）区人民政府有关行政主管部门对广告发布者责令改正，并依法给予处罚"⟩
theorem rule_a1bbd7e17e95_34 (e : Evidence) :
    review check_a1bbd7e17e95_34 e = .triggerMatched ↔
      e.basis = check_a1bbd7e17e95_34.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_a1bbd7e17e95_34.remainder = .yes :=
  trigger_iff check_a1bbd7e17e95_34 e
example : tests check_a1bbd7e17e95_34 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
