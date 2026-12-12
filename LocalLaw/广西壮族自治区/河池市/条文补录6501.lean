import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第十四条（节选）　鼓励所有权人对民间传世铜鼓申请文物认定，经认定为珍贵文物级别的，认定所需费用由县（区）人民政府承担。
明示承办与办理环节
-/
def check_f16056c8603f_14 : Rule :=
  ⟨"鼓励所有权人对民间传世铜鼓申请文物认定，经认定为珍贵文物级别的，认定所需费用", false, .government, "县（区）人民政府", .operation, "承担"⟩
theorem rule_f16056c8603f_14 (e : Evidence) :
    review check_f16056c8603f_14 e = .matched ↔ confirmed check_f16056c8603f_14 e :=
  matched_iff check_f16056c8603f_14 e
example : tests check_f16056c8603f_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
