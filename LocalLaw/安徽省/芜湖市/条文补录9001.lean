import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《芜湖铁画保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfcb491ead
原文节选
第十一条（节选）　（二）采取助学、奖学等方式，资助代表性传承人的学徒学习技艺；
列明手段与对应事项核对
-/
def check_6c5f913967a1_11 : Rule :=
  ⟨"（二）采取", ["助学", "奖学"], "方式", "资助代表性传承人的学徒学习技艺"⟩
theorem rule_6c5f913967a1_11 (e : Evidence) :
    review check_6c5f913967a1_11 e = .listed ↔ matched check_6c5f913967a1_11 e :=
  listed_iff check_6c5f913967a1_11 e
example : tests check_6c5f913967a1_11 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
