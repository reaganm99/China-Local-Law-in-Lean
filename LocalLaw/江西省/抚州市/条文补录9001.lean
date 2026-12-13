import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《抚州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630baa5c4e2970
原文节选
第十三条（节选）　鼓励单位和个人以提供资金、技术、劳动力、智力成果、媒介资源等方式支持文明行为促进活动。
列明手段与对应事项核对
-/
def check_fa826f46ec5b_13 : Rule :=
  ⟨"鼓励单位和个人以", ["提供资金", "技术", "劳动力", "智力成果", "媒介资源"], "方式", "支持文明行为促进活动"⟩
theorem rule_fa826f46ec5b_13 (e : Evidence) :
    review check_fa826f46ec5b_13 e = .listed ↔ matched check_fa826f46ec5b_13 e :=
  listed_iff check_fa826f46ec5b_13 e
example : tests check_fa826f46ec5b_13 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
