import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《克孜勒苏柯尔克孜自治州防范和治理拖欠中小企业款项和农民工工资条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3aa108f1424c
原文节选
第十五条（节选）　自治州、县（市）人民代表大会及其常务委员会通过听取和审议工作报告、专题询问、执法检查、组织代表视察、专题调研等方式，加强对防范和治理拖欠中小企业款项和农民工工资工作的监督检查。
列明手段与对应事项核对
-/
def check_dc6cc4a09377_15 : Rule :=
  ⟨"自治州、县（市）人民代表大会及其常务委员会通过", ["听取和审议工作报告", "专题询问", "执法检查", "组织代表视察", "专题调研"], "方式", "加强对防范和治理拖欠中小企业款项和农民工工资工作的监督检查"⟩
theorem rule_dc6cc4a09377_15 (e : Evidence) :
    review check_dc6cc4a09377_15 e = .listed ↔ matched check_dc6cc4a09377_15 e :=
  listed_iff check_dc6cc4a09377_15 e
example : tests check_dc6cc4a09377_15 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
