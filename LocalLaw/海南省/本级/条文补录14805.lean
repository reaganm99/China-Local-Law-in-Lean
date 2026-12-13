import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《海南省劳动保障监察若干规定》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ed638c43b42
原文节选
第二十五条（节选）　用人单位在招用劳动者时或者与劳动者解除、终止劳动合同后扣押劳动者毕业证、学位证、职业资格证等证件的，由劳动保障行政部门责令限期退还劳动者；
明示承办与办理环节
-/
def check_5222498be841_25 : Rule :=
  ⟨"用人单位在招用劳动者时或者与劳动者解除、终止劳动合同后扣押劳动者毕业证、学位证、职业资格证等证件的，", false, .department, "劳动保障行政部门", .order, "责令限期退还劳动者"⟩
theorem rule_5222498be841_25 (e : Evidence) :
    review check_5222498be841_25 e = .matched ↔ confirmed check_5222498be841_25 e :=
  matched_iff check_5222498be841_25 e
example : tests check_5222498be841_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
