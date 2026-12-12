import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《衡阳市三江六岸滨水区域规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172b6ee853b010b
原文节选
第十三条（节选）　对本条例实施前已经取得滨水区域范围内土地使用权、但不符合滨水区域总体规划的项目依法处置，具体办法由市人民政府制定。
明示承办与办理环节
-/
def check_0208da6facf8_13 : Rule :=
  ⟨"对本条例实施前已经取得滨水区域范围内土地使用权、但不符合滨水区域总体规划的项目依法处置，具体办法", false, .government, "市人民政府", .drafting, "制定"⟩
theorem rule_0208da6facf8_13 (e : Evidence) :
    review check_0208da6facf8_13 e = .matched ↔ confirmed check_0208da6facf8_13 e :=
  matched_iff check_0208da6facf8_13 e
example : tests check_0208da6facf8_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文节选
第五条（节选）　规定本市特别重大事项的地方性法规，应当由市人民代表大会制定。
明示承办与办理环节
-/
def check_1085f4ddfce7_5 : Rule :=
  ⟨"规定本市特别重大事项的地方性法规，应当", false, .assembly, "市人民代表大会", .drafting, "制定"⟩
theorem rule_1085f4ddfce7_5 (e : Evidence) :
    review check_1085f4ddfce7_5 e = .matched ↔ confirmed check_1085f4ddfce7_5 e :=
  matched_iff check_1085f4ddfce7_5 e
example : tests check_1085f4ddfce7_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文节选
第三十一条（节选）　地方性法规案经三次市人民代表大会常务委员会会议审议后，仍有重大问题需要进一步研究的，由主任会议决定，
明示承办与办理环节
-/
def check_1085f4ddfce7_31 : Rule :=
  ⟨"地方性法规案经三次市人民代表大会常务委员会会议审议后，仍有重大问题需要进一步研究的，", false, .meeting, "主任会议", .decision, "决定"⟩
theorem rule_1085f4ddfce7_31 (e : Evidence) :
    review check_1085f4ddfce7_31 e = .matched ↔ confirmed check_1085f4ddfce7_31 e :=
  matched_iff check_1085f4ddfce7_31 e
example : tests check_1085f4ddfce7_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
