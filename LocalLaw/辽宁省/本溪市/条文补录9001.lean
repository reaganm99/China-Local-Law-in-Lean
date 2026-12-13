import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《本溪市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8e59b4f08db
原文节选
第二十一条（节选）　市人大常委会可以运用执法检查、听取审议工作报告、专题询问、组织代表视察和专题调研等形式，监督检查决定、决议的贯彻实施情况，
可选手段及所属事项核对
-/
def check_e38eebb4a9e8_21 : Rule :=
  ⟨"市人大常委会可以运用", ["执法检查", "听取审议工作报告", "专题询问", "组织代表视察和专题调研"], "形式", "监督检查决定、决议的贯彻实施情况"⟩
theorem rule_e38eebb4a9e8_21 (e : Evidence) :
    review check_e38eebb4a9e8_21 e = .listed ↔ matched check_e38eebb4a9e8_21 e :=
  listed_iff check_e38eebb4a9e8_21 e
example : tests check_e38eebb4a9e8_21 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
