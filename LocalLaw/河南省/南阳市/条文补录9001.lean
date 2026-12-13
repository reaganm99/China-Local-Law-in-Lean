import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文节选
第四十三条（节选）　市、县(市）、区人民代表大会常务委员会可以通过听取和审议专项工作报告、执法检查、规范性文件备案审查、专题询问、质询、特定问题调查等方式，加强对优化营商环境工作的监督，
可选手段及所属事项核对
-/
def check_17ce3eecf48b_43 : Rule :=
  ⟨"市、县(市）、区人民代表大会常务委员会可以通过", ["听取和审议专项工作报告", "执法检查", "规范性文件备案审查", "专题询问", "质询", "特定问题调查"], "方式", "加强对优化营商环境工作的监督"⟩
theorem rule_17ce3eecf48b_43 (e : Evidence) :
    review check_17ce3eecf48b_43 e = .listed ↔ matched check_17ce3eecf48b_43 e :=
  listed_iff check_17ce3eecf48b_43 e
example : tests check_17ce3eecf48b_43 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
