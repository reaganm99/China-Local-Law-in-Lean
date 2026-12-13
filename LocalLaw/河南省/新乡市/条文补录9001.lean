import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《新乡市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
原文节选
第二十条（节选）　热经营企业应当通过设立便民收费点、开通网络支付等方式为热用户提供便利。
办理要求中的列举方式核对
-/
def check_31d9dd2d0ee7_20 : Rule :=
  ⟨"热经营企业应当通过", ["设立便民收费点", "开通网络支付"], "方式", "为热用户提供便利"⟩
theorem rule_31d9dd2d0ee7_20 (e : Evidence) :
    review check_31d9dd2d0ee7_20 e = .listed ↔ matched check_31d9dd2d0ee7_20 e :=
  listed_iff check_31d9dd2d0ee7_20 e
example : tests check_31d9dd2d0ee7_20 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
