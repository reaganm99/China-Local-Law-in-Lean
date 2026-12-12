import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《运城市盐湖保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780182dce11e26
原文节选
第十条（节选）　核心保护区和一般保护区的具体范围由市人民政府划定并公布。
明示承办与办理环节
-/
def check_4e761cd0c6ec_10 : Rule :=
  ⟨"核心保护区和一般保护区的具体范围", false, .government, "市人民政府", .decision, "划定并公布"⟩
theorem rule_4e761cd0c6ec_10 (e : Evidence) :
    review check_4e761cd0c6ec_10 e = .matched ↔ confirmed check_4e761cd0c6ec_10 e :=
  matched_iff check_4e761cd0c6ec_10 e
example : tests check_4e761cd0c6ec_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
