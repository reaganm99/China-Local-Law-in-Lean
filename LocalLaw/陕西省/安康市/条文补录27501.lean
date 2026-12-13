import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《安康市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5a39a1af1
原文节选
第八条（节选）　由市人民政府确定并公告
原句承办机关与指定办理环节
-/
def check_47d8b8d954ee_8 : Rule :=
  ⟨"", false, .government, "市人民政府", .decision, "确定并公告"⟩
theorem rule_47d8b8d954ee_8 (e : Evidence) :
    review check_47d8b8d954ee_8 e = .matched ↔ confirmed check_47d8b8d954ee_8 e :=
  matched_iff check_47d8b8d954ee_8 e
example : tests check_47d8b8d954ee_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
