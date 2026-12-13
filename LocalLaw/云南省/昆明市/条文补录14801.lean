import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
原文节选
第七条（节选）　涉及降低资质等级或者吊销行政许可证件的行政处罚，由有关行政管理部门依法实施。
明示承办与办理环节
-/
def check_e0b7f11ad147_7 : Rule :=
  ⟨"涉及降低资质等级或者吊销行政许可证件的行政处罚，", false, .department, "有关行政管理部门", .operation, "依法实施"⟩
theorem rule_e0b7f11ad147_7 (e : Evidence) :
    review check_e0b7f11ad147_7 e = .matched ↔ confirmed check_e0b7f11ad147_7 e :=
  matched_iff check_e0b7f11ad147_7 e
example : tests check_e0b7f11ad147_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
