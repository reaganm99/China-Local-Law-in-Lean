import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《湛江市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e
原文节选
第三十三条（节选）　违反本条例第九条规定，销售不符合国家标准的电动自行车的，由市场监管部门依照《中华人民共和国产品质量法》等法律法规规定处罚。
同版引条前件
-/
def check_78d00f07eaef_33 : Rule :=
  ⟨⟨"78d00f07eaef", 9, 0, 0⟩, "销售不符合国家标准的电动自行车的，由市场监管部门依照《中华人民共和国产品质量法》等法律法规规定处罚"⟩
theorem rule_78d00f07eaef_33 (e : Evidence) :
    review check_78d00f07eaef_33 e = .triggerMatched ↔
      e.basis = check_78d00f07eaef_33.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_78d00f07eaef_33.remainder = .yes :=
  trigger_iff check_78d00f07eaef_33 e
example : tests check_78d00f07eaef_33 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
