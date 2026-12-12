import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文节选
第六条（节选）　规定本市特别重大事项的地方性法规，应当由市人民代表大会制定。
明示承办与办理环节
-/
def check_0cdb35d78054_6 : Rule :=
  ⟨"规定本市特别重大事项的地方性法规，应当", false, .assembly, "市人民代表大会", .drafting, "制定"⟩
theorem rule_0cdb35d78054_6 (e : Evidence) :
    review check_0cdb35d78054_6 e = .matched ↔ confirmed check_0cdb35d78054_6 e :=
  matched_iff check_0cdb35d78054_6 e
example : tests check_0cdb35d78054_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文节选
第三十二条（节选）　地方性法规案经三次市人民代表大会常务委员会会议审议后，仍有重大问题需要进一步研究的，由主任会议决定，
明示承办与办理环节
-/
def check_0cdb35d78054_32 : Rule :=
  ⟨"地方性法规案经三次市人民代表大会常务委员会会议审议后，仍有重大问题需要进一步研究的，", false, .meeting, "主任会议", .decision, "决定"⟩
theorem rule_0cdb35d78054_32 (e : Evidence) :
    review check_0cdb35d78054_32 e = .matched ↔ confirmed check_0cdb35d78054_32 e :=
  matched_iff check_0cdb35d78054_32 e
example : tests check_0cdb35d78054_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《岳阳市铁山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84e338d95652
原文节选
第二十一条（节选）　本条例规定的行政处罚，在岳阳县区域范围内由综合行政执法机构实施；
明示承办与办理环节
-/
def check_827314f744c9_21 : Rule :=
  ⟨"本条例规定的行政处罚，在岳阳县区域范围内", false, .agency, "综合行政执法机构", .operation, "实施"⟩
theorem rule_827314f744c9_21 (e : Evidence) :
    review check_827314f744c9_21 e = .matched ↔ confirmed check_827314f744c9_21 e :=
  matched_iff check_827314f744c9_21 e
example : tests check_827314f744c9_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
