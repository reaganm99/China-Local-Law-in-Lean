import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第二十条（节选）　（二）通过召开座谈会、论证会、听证会等形式征求行政管理相对人等有关方面意见，
列明手段与对应事项核对
-/
def check_cc8a510eee99_20 : Rule :=
  ⟨"（二）通过", ["召开座谈会", "论证会", "听证会"], "形式", "征求行政管理相对人等有关方面意见"⟩
theorem rule_cc8a510eee99_20 (e : Evidence) :
    review check_cc8a510eee99_20 e = .listed ↔ matched check_cc8a510eee99_20 e :=
  listed_iff check_cc8a510eee99_20 e
example : tests check_cc8a510eee99_20 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
