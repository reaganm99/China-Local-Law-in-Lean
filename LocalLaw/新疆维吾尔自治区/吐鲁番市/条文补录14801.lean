import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《吐鲁番市林木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de1547a64fa
原文节选
第二十六条（节选）　违反本条例第二十条规定盗伐林木的，以立木材积计算不足0.5立方米或者幼树不足二十株的，由区（县）级以上人民政府林业主管部门责令补种采伐株数十倍的树木，
明示承办与办理环节
-/
def check_25ff0a544b86_26 : Rule :=
  ⟨"违反本条例第二十条规定盗伐林木的，以立木材积计算不足0.5立方米或者幼树不足二十株的，", false, .department, "区（县）级以上人民政府林业主管部门", .order, "责令补种采伐株数十倍的树木"⟩
theorem rule_25ff0a544b86_26 (e : Evidence) :
    review check_25ff0a544b86_26 e = .matched ↔ confirmed check_25ff0a544b86_26 e :=
  matched_iff check_25ff0a544b86_26 e
example : tests check_25ff0a544b86_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
