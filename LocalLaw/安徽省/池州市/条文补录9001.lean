import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《池州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
原文节选
第三十四条（节选）　在充分保障农村村民宅基地合法权益的前提下，鼓励农村集体经济组织及其成员盘活利用闲置宅基地和闲置住宅，通过自主经营、合作经营、委托经营等方式，依法依规发展农家乐、民宿、乡村旅游等。
列明手段与对应事项核对
-/
def check_ae117bee136b_34 : Rule :=
  ⟨"在充分保障农村村民宅基地合法权益的前提下，鼓励农村集体经济组织及其成员盘活利用闲置宅基地和闲置住宅，通过", ["自主经营", "合作经营", "委托经营"], "方式", "依法依规发展农家乐、民宿、乡村旅游等"⟩
theorem rule_ae117bee136b_34 (e : Evidence) :
    review check_ae117bee136b_34 e = .listed ↔ matched check_ae117bee136b_34 e :=
  listed_iff check_ae117bee136b_34 e
example : tests check_ae117bee136b_34 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
