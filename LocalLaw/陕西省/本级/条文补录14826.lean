import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《陕西省封山禁牧条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201743438e3467a63
原文节选
第十三条（节选）　通过承包、租赁、拍卖等形式获得使用权的林地、草地，
列明手段与对应事项核对
-/
def check_75cde207c4a6_13 : Rule :=
  ⟨"通过", ["承包", "租赁", "拍卖"], "形式", "获得使用权的林地、草地"⟩
theorem rule_75cde207c4a6_13 (e : Evidence) :
    review check_75cde207c4a6_13 e = .listed ↔ matched check_75cde207c4a6_13 e :=
  listed_iff check_75cde207c4a6_13 e
example : tests check_75cde207c4a6_13 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
