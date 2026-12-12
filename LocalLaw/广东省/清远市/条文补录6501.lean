import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文节选
第二条（节选）　建成区以外其他实行城市化管理的区域范围，由县级以上人民政府划定并公布。
明示承办与办理环节
-/
def check_e48ce5b602c7_2 : Rule :=
  ⟨"建成区以外其他实行城市化管理的区域范围，", false, .government, "县级以上人民政府", .decision, "划定并公布"⟩
theorem rule_e48ce5b602c7_2 (e : Evidence) :
    review check_e48ce5b602c7_2 e = .matched ↔ confirmed check_e48ce5b602c7_2 e :=
  matched_iff check_e48ce5b602c7_2 e
example : tests check_e48ce5b602c7_2 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
