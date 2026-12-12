import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第六十二条（节选）　修改或者废止地方性法规的意见和建议，由法制委员会组织研究论证，
明示承办与办理环节
-/
def check_d1e809aaf680_62 : Rule :=
  ⟨"修改或者废止地方性法规的意见和建议，", false, .committee, "法制委员会", .operation, "组织研究论证"⟩
theorem rule_d1e809aaf680_62 (e : Evidence) :
    review check_d1e809aaf680_62 e = .matched ↔ confirmed check_d1e809aaf680_62 e :=
  matched_iff check_d1e809aaf680_62 e
example : tests check_d1e809aaf680_62 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第五十三条（节选）　关于人事任免的事项，由常务委员会予以公布。
明示承办与办理环节
-/
def check_b1cd00625b3f_53 : Rule :=
  ⟨"关于人事任免的事项，", false, .standing, "常务委员会", .publication, "予以公布"⟩
theorem rule_b1cd00625b3f_53 (e : Evidence) :
    review check_b1cd00625b3f_53 e = .matched ↔ confirmed check_b1cd00625b3f_53 e :=
  matched_iff check_b1cd00625b3f_53 e
example : tests check_b1cd00625b3f_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

end LocalLaw.Supplement
