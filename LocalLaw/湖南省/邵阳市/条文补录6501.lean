import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文节选
第六条（节选）　规定本市特别重大事项的地方性法规，应当由市人民代表大会制定。
明示承办与办理环节
-/
def check_75fba41cc3e6_6 : Rule :=
  ⟨"规定本市特别重大事项的地方性法规，应当", false, .assembly, "市人民代表大会", .drafting, "制定"⟩
theorem rule_75fba41cc3e6_6 (e : Evidence) :
    review check_75fba41cc3e6_6 e = .matched ↔ confirmed check_75fba41cc3e6_6 e :=
  matched_iff check_75fba41cc3e6_6 e
example : tests check_75fba41cc3e6_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文节选
第三十三条（节选）　地方性法规案经市人民代表大会常务委员会会议三次会议审议后，仍有重大问题需要进一步研究的，由主任会议决定，
明示承办与办理环节
-/
def check_75fba41cc3e6_33 : Rule :=
  ⟨"地方性法规案经市人民代表大会常务委员会会议三次会议审议后，仍有重大问题需要进一步研究的，", false, .meeting, "主任会议", .decision, "决定"⟩
theorem rule_75fba41cc3e6_33 (e : Evidence) :
    review check_75fba41cc3e6_33 e = .matched ↔ confirmed check_75fba41cc3e6_33 e :=
  matched_iff check_75fba41cc3e6_33 e
example : tests check_75fba41cc3e6_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《邵阳市邵水保护条例》
https://flk.npc.gov.cn/detail?id=ff808181831d248b01833f0b785d627e
原文节选
第二条（节选）　本条例所称邵水流域，是指本市境内降雨汇入邵水的区域，具体范围由市人民政府确定并向社会公布。
明示承办与办理环节
-/
def check_324d4842daa0_2 : Rule :=
  ⟨"本条例所称邵水流域，是指本市境内降雨汇入邵水的区域，具体范围", false, .government, "市人民政府", .decision, "确定并向社会公布"⟩
theorem rule_324d4842daa0_2 (e : Evidence) :
    review check_324d4842daa0_2 e = .matched ↔ confirmed check_324d4842daa0_2 e :=
  matched_iff check_324d4842daa0_2 e
example : tests check_324d4842daa0_2 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
