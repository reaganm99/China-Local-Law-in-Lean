import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第八条（节选）　市人民代表大会及其常务委员会通过五年立法规划、年度立法计划等形式，加强对立法工作的统筹安排。
列明手段与对应事项核对
-/
def check_637dda4ef60e_8 : Rule :=
  ⟨"市人民代表大会及其常务委员会通过", ["五年立法规划", "年度立法计划"], "形式", "加强对立法工作的统筹安排"⟩
theorem rule_637dda4ef60e_8 (e : Evidence) :
    review check_637dda4ef60e_8 e = .listed ↔ matched check_637dda4ef60e_8 e :=
  listed_iff check_637dda4ef60e_8 e
example : tests check_637dda4ef60e_8 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
