import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《湖州市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b28a66c329e
原文节选
第二十六条（节选）　市、区县人民代表大会常务委员会依法通过听取和审议专项工作报告、执法检查、规范性文件备案审查、询问、专题询问、质询、特定问题调查等方式，加强对大气污染防治工作的监督。
列明手段与对应事项核对
-/
def check_7dcdbfa21c99_26 : Rule :=
  ⟨"市、区县人民代表大会常务委员会依法通过", ["听取和审议专项工作报告", "执法检查", "规范性文件备案审查", "询问", "专题询问", "质询", "特定问题调查"], "方式", "加强对大气污染防治工作的监督"⟩
theorem rule_7dcdbfa21c99_26 (e : Evidence) :
    review check_7dcdbfa21c99_26 e = .listed ↔ matched check_7dcdbfa21c99_26 e :=
  listed_iff check_7dcdbfa21c99_26 e
example : tests check_7dcdbfa21c99_26 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
