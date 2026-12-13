import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文节选
第二十二条（节选）　鼓励和支持单位、个人以提供资金、技术、劳动力、智力成果、媒介资源等形式支持文明行为促进工作。
列明手段与对应事项核对
-/
def check_32969c8180e7_22 : Rule :=
  ⟨"鼓励和支持单位、个人以", ["提供资金", "技术", "劳动力", "智力成果", "媒介资源"], "形式", "支持文明行为促进工作"⟩
theorem rule_32969c8180e7_22 (e : Evidence) :
    review check_32969c8180e7_22 e = .listed ↔ matched check_32969c8180e7_22 e :=
  listed_iff check_32969c8180e7_22 e
example : tests check_32969c8180e7_22 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
