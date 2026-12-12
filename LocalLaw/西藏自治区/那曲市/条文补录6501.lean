import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第二条（节选）　建成区以外实行城市化管理的区域范围，由县（区）人民政府划定并及时向社会公布。
明示承办与办理环节
-/
def check_758078a36296_2 : Rule :=
  ⟨"建成区以外实行城市化管理的区域范围，", false, .government, "县（区）人民政府", .decision, "划定并及时向社会公布"⟩
theorem rule_758078a36296_2 (e : Evidence) :
    review check_758078a36296_2 e = .matched ↔ confirmed check_758078a36296_2 e :=
  matched_iff check_758078a36296_2 e
example : tests check_758078a36296_2 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
