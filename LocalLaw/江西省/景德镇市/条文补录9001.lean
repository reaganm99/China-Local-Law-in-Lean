import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《景德镇市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176adbf4e382c37
原文节选
第十六条（节选）　鼓励单位和个人以提供资金、场所、技术、人力资源、智力成果、媒介资源等方式支持文明行为促进活动。
列明手段与对应事项核对
-/
def check_1a007cf594d0_16 : Rule :=
  ⟨"鼓励单位和个人以", ["提供资金", "场所", "技术", "人力资源", "智力成果", "媒介资源"], "方式", "支持文明行为促进活动"⟩
theorem rule_1a007cf594d0_16 (e : Evidence) :
    review check_1a007cf594d0_16 e = .listed ↔ matched check_1a007cf594d0_16 e :=
  listed_iff check_1a007cf594d0_16 e
example : tests check_1a007cf594d0_16 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
