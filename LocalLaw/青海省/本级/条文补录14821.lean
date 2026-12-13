import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第二十三条（节选）　工会通过走访慰问、困难帮扶、健康关爱等方式，为新就业形态劳动者提供帮助。
列明手段与对应事项核对
-/
def check_caa763980188_23 : Rule :=
  ⟨"工会通过", ["走访慰问", "困难帮扶", "健康关爱"], "方式", "为新就业形态劳动者提供帮助"⟩
theorem rule_caa763980188_23 (e : Evidence) :
    review check_caa763980188_23 e = .listed ↔ matched check_caa763980188_23 e :=
  listed_iff check_caa763980188_23 e
example : tests check_caa763980188_23 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
