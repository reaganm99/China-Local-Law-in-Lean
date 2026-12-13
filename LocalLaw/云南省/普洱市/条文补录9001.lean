import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《普洱市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749f02c3fd05bb
原文节选
第二十九条（节选）　（二）单位和个人以提供资金、技术、劳动力、智力成果、媒介资源等方式支持文明行为促进活动；
列明手段与对应事项核对
-/
def check_0e8aec98c0c4_29 : Rule :=
  ⟨"（二）单位和个人以", ["提供资金", "技术", "劳动力", "智力成果", "媒介资源"], "方式", "支持文明行为促进活动"⟩
theorem rule_0e8aec98c0c4_29 (e : Evidence) :
    review check_0e8aec98c0c4_29 e = .listed ↔ matched check_0e8aec98c0c4_29 e :=
  listed_iff check_0e8aec98c0c4_29 e
example : tests check_0e8aec98c0c4_29 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
