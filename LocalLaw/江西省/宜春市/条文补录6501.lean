import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文节选
第四十四条（节选）　房屋交付前的物业费，由开发建设单位承担。
明示承办与办理环节
-/
def check_a7d2d527fada_44 : Rule :=
  ⟨"房屋交付前的物业费，", false, .unit, "开发建设单位", .operation, "承担"⟩
theorem rule_a7d2d527fada_44 (e : Evidence) :
    review check_a7d2d527fada_44 e = .matched ↔ confirmed check_a7d2d527fada_44 e :=
  matched_iff check_a7d2d527fada_44 e
example : tests check_a7d2d527fada_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
