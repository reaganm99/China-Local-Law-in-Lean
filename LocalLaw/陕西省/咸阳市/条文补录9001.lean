import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第十七条（节选）　建立健全政府性融资担保体系，通过出资新设、增资扩股、引入社会资本等方式发展政府性融资担保机构，
列明手段与对应事项核对
-/
def check_5ba6611f49a4_17 : Rule :=
  ⟨"建立健全政府性融资担保体系，通过", ["出资新设", "增资扩股", "引入社会资本"], "方式", "发展政府性融资担保机构"⟩
theorem rule_5ba6611f49a4_17 (e : Evidence) :
    review check_5ba6611f49a4_17 e = .listed ↔ matched check_5ba6611f49a4_17 e :=
  listed_iff check_5ba6611f49a4_17 e
example : tests check_5ba6611f49a4_17 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
