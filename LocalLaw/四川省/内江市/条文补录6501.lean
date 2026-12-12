import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《内江市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee72e2974ab9
原文节选
第十三条（节选）　本条第一款所称乡土乔木树种，由市城市园林绿化行政主管部门提出具体名录，
明示承办与办理环节
-/
def check_01d02694f337_13 : Rule :=
  ⟨"本条第一款所称乡土乔木树种，", false, .department, "市城市园林绿化行政主管部门", .drafting, "提出具体名录"⟩
theorem rule_01d02694f337_13 (e : Evidence) :
    review check_01d02694f337_13 e = .matched ↔ confirmed check_01d02694f337_13 e :=
  matched_iff check_01d02694f337_13 e
example : tests check_01d02694f337_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《内江市甜城湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0429757a4551d
原文节选
第三条（节选）　甜城湖保护范围界线，由市人民政府划定并向社会公布。
明示承办与办理环节
-/
def check_5df02355e17d_3 : Rule :=
  ⟨"甜城湖保护范围界线，", false, .government, "市人民政府", .decision, "划定并向社会公布"⟩
theorem rule_5df02355e17d_3 (e : Evidence) :
    review check_5df02355e17d_3 e = .matched ↔ confirmed check_5df02355e17d_3 e :=
  matched_iff check_5df02355e17d_3 e
example : tests check_5df02355e17d_3 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
