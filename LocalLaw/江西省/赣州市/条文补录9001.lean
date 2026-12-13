import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第二十二条（节选）　矛盾纠纷多元化解工作应当构建以人民调解为基础，人民调解、行政调解、司法调解、行业性专业性调解、商事调解等各类调解协调联动的工作体系，综合运用纠纷调处、心理疏导、法律援助等形式，发挥平安建设责任单位以及联户干部、法律工作者等在矛盾纠纷多元化解中的作用，
列明手段与对应事项核对
-/
def check_12aaa2da370d_22 : Rule :=
  ⟨"矛盾纠纷多元化解工作应当构建以人民调解为基础，人民调解、行政调解、司法调解、行业性专业性调解、商事调解等各类调解协调联动的工作体系，综合运用", ["纠纷调处", "心理疏导", "法律援助"], "形式", "发挥平安建设责任单位以及联户干部、法律工作者等在矛盾纠纷多元化解中的作用"⟩
theorem rule_12aaa2da370d_22 (e : Evidence) :
    review check_12aaa2da370d_22 e = .listed ↔ matched check_12aaa2da370d_22 e :=
  listed_iff check_12aaa2da370d_22 e
example : tests check_12aaa2da370d_22 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
