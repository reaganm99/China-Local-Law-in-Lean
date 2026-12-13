import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第十条（节选）　市人民代表大会常务委员会通过立法项目库、年度立法计划等形式，统筹安排本市制定地方性法规工作。
列明手段与对应事项核对
-/
def check_7ec086671e9d_10 : Rule :=
  ⟨"市人民代表大会常务委员会通过", ["立法项目库", "年度立法计划"], "形式", "统筹安排本市制定地方性法规工作"⟩
theorem rule_7ec086671e9d_10 (e : Evidence) :
    review check_7ec086671e9d_10 e = .listed ↔ matched check_7ec086671e9d_10 e :=
  listed_iff check_7ec086671e9d_10 e
example : tests check_7ec086671e9d_10 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
