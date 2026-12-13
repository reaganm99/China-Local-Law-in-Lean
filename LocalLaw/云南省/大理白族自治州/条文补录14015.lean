import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《大理白族自治州民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297
原文节选
第二十七条（节选）　在充分尊重农村集体经济组织成员意愿的前提下，鼓励和引导农村集体经济组织及其成员采取自营、入股、联营、租赁等方式，依法盘活利用农村闲置住宅等发展民宿。
列明手段与对应事项核对
-/
def check_49f3d306932f_27 : Rule :=
  ⟨"在充分尊重农村集体经济组织成员意愿的前提下，鼓励和引导农村集体经济组织及其成员采取", ["自营", "入股", "联营", "租赁"], "方式", "依法盘活利用农村闲置住宅等发展民宿"⟩
theorem rule_49f3d306932f_27 (e : Evidence) :
    review check_49f3d306932f_27 e = .listed ↔ matched check_49f3d306932f_27 e :=
  listed_iff check_49f3d306932f_27 e
example : tests check_49f3d306932f_27 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
