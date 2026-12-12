import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第十一条（节选）　立法规划和立法计划，由市人民代表大会常务委员会法制工作机构提请主任会议通过并向社会公布。
明示承办与办理环节
-/
def check_2dca31dee04a_11 : Rule :=
  ⟨"立法规划和立法计划，", false, .agency, "市人民代表大会常务委员会法制工作机构", .submission, "提请主任会议通过并向社会公布"⟩
theorem rule_2dca31dee04a_11 (e : Evidence) :
    review check_2dca31dee04a_11 e = .matched ↔ confirmed check_2dca31dee04a_11 e :=
  matched_iff check_2dca31dee04a_11 e
example : tests check_2dca31dee04a_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第十三条（节选）　对保护价值较高的历史建筑，由市人民政府报请省人民政府核定公布。
明示承办与办理环节
-/
def check_998ca2410280_13 : Rule :=
  ⟨"对保护价值较高的历史建筑，", false, .government, "市人民政府", .submission, "报请省人民政府核定公布"⟩
theorem rule_998ca2410280_13 (e : Evidence) :
    review check_998ca2410280_13 e = .matched ↔ confirmed check_998ca2410280_13 e :=
  matched_iff check_998ca2410280_13 e
example : tests check_998ca2410280_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第五十条（节选）　依照本条例第十一条、第十四条、第十六条、第二十七条、第二十九条第三款、第三十六条规定扶助残疾人的补贴，由市人民政府制定具体标准并进行动态调整。
明示承办与办理环节
-/
def check_ad368ed28607_50 : Rule :=
  ⟨"依照本条例第十一条、第十四条、第十六条、第二十七条、第二十九条第三款、第三十六条规定扶助残疾人的补贴，", false, .government, "市人民政府", .drafting, "制定具体标准并进行动态调整"⟩
theorem rule_ad368ed28607_50 (e : Evidence) :
    review check_ad368ed28607_50 e = .matched ↔ confirmed check_ad368ed28607_50 e :=
  matched_iff check_ad368ed28607_50 e
example : tests check_ad368ed28607_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
