import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文节选
第十九条（节选）　公共信用信息通过依法公开、政务共享、查询等方式，免费向社会披露。
列明手段与对应事项核对
-/
def check_7d8aeb5944ad_19 : Rule :=
  ⟨"公共信用信息通过", ["依法公开", "政务共享", "查询"], "方式", "免费向社会披露"⟩
theorem rule_7d8aeb5944ad_19 (e : Evidence) :
    review check_7d8aeb5944ad_19 e = .listed ↔ matched check_7d8aeb5944ad_19 e :=
  listed_iff check_7d8aeb5944ad_19 e
example : tests check_7d8aeb5944ad_19 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
