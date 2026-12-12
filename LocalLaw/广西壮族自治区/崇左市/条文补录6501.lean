import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《崇左市白头叶猴栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08ed90221d46
原文节选
第三条（节选）　具体范围由市人民政府划定并向社会公布。
明示承办与办理环节
-/
def check_719c4c6a3d9c_3 : Rule :=
  ⟨"具体范围", false, .government, "市人民政府", .decision, "划定并向社会公布"⟩
theorem rule_719c4c6a3d9c_3 (e : Evidence) :
    review check_719c4c6a3d9c_3 e = .matched ↔ confirmed check_719c4c6a3d9c_3 e :=
  matched_iff check_719c4c6a3d9c_3 e
example : tests check_719c4c6a3d9c_3 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第七条（节选）　规定本市特别重大事项的地方性法规，应当由市人民代表大会通过。
明示承办与办理环节
-/
def check_95b01c94bf01_7 : Rule :=
  ⟨"规定本市特别重大事项的地方性法规，应当", false, .assembly, "市人民代表大会", .approval, "通过"⟩
theorem rule_95b01c94bf01_7 (e : Evidence) :
    review check_95b01c94bf01_7 e = .matched ↔ confirmed check_95b01c94bf01_7 e :=
  matched_iff check_95b01c94bf01_7 e
example : tests check_95b01c94bf01_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
