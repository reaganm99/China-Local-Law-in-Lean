import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第七十三条（节选）　由市、县(市)人民政府确定并公布
原句承办机关与指定办理环节
-/
def check_df9634484fae_73 : Rule :=
  ⟨"", false, .government, "市、县(市)人民政府", .decision, "确定并公布"⟩
theorem rule_df9634484fae_73 (e : Evidence) :
    review check_df9634484fae_73 e = .matched ↔ confirmed check_df9634484fae_73 e :=
  matched_iff check_df9634484fae_73 e
example : tests check_df9634484fae_73 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
