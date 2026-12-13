import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《果洛藏族自治州全域无垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee
原文节选
第十三条（节选）　单位自行管理的，由单位负责；
明示承办与办理环节
-/
def check_1710a407b6c0_13 : Rule :=
  ⟨"单位自行管理的，", false, .unit, "单位", .operation, "负责"⟩
theorem rule_1710a407b6c0_13 (e : Evidence) :
    review check_1710a407b6c0_13 e = .matched ↔ confirmed check_1710a407b6c0_13 e :=
  matched_iff check_1710a407b6c0_13 e
example : tests check_1710a407b6c0_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
