import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第十六条（节选）　（二）通过召开座谈会、论证会、听证会等形式征求行政管理相对人等有关方面意见，
列明手段与对应事项核对
-/
def check_fa1053320658_16 : Rule :=
  ⟨"（二）通过", ["召开座谈会", "论证会", "听证会"], "形式", "征求行政管理相对人等有关方面意见"⟩
theorem rule_fa1053320658_16 (e : Evidence) :
    review check_fa1053320658_16 e = .listed ↔ matched check_fa1053320658_16 e :=
  listed_iff check_fa1053320658_16 e
example : tests check_fa1053320658_16 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
