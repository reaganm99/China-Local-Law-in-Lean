import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文节选
第七条（节选）　建立健全物业管理矛盾纠纷多元化解机制，通过人民调解、行政调解、司法调解等方式化解物业管理活动中的矛盾纠纷。
列明手段与对应事项核对
-/
def check_7e556fc8ed1b_7 : Rule :=
  ⟨"建立健全物业管理矛盾纠纷多元化解机制，通过", ["人民调解", "行政调解", "司法调解"], "方式", "化解物业管理活动中的矛盾纠纷"⟩
theorem rule_7e556fc8ed1b_7 (e : Evidence) :
    review check_7e556fc8ed1b_7 e = .listed ↔ matched check_7e556fc8ed1b_7 e :=
  listed_iff check_7e556fc8ed1b_7 e
example : tests check_7e556fc8ed1b_7 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
