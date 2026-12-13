import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第十五条（节选）　市、县（市、区）人民政府采取投资建设、资金补助、购买服务等方式，建立健全居家社区养老服务体系，
列明手段与对应事项核对
-/
def check_76b65bc62918_15 : Rule :=
  ⟨"市、县（市、区）人民政府采取", ["投资建设", "资金补助", "购买服务"], "方式", "建立健全居家社区养老服务体系"⟩
theorem rule_76b65bc62918_15 (e : Evidence) :
    review check_76b65bc62918_15 e = .listed ↔ matched check_76b65bc62918_15 e :=
  listed_iff check_76b65bc62918_15 e
example : tests check_76b65bc62918_15 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
