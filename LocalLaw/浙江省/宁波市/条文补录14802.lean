import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第六条（节选）　经法定程序，本市对违反城市市容和环境卫生管理规定的行为实行综合行政执法的，本条例规定的相关行政处罚权及与行政处罚权相关的行政监督检查由综合行政执法部门实施。
明示承办与办理环节
-/
def check_df9634484fae_6 : Rule :=
  ⟨"经法定程序，本市对违反城市市容和环境卫生管理规定的行为实行综合行政执法的，本条例规定的相关行政处罚权及与行政处罚权相关的行政监督检查", false, .department, "综合行政执法部门", .operation, "实施"⟩
theorem rule_df9634484fae_6 (e : Evidence) :
    review check_df9634484fae_6 e = .matched ↔ confirmed check_df9634484fae_6 e :=
  matched_iff check_df9634484fae_6 e
example : tests check_df9634484fae_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
