import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第五十三条（节选）　违反本条例第二十五条第二款规定，对井（箱）盖、雨箅损坏、丢失、移位未及时采取措施的，由城市管理执法部门责令改正；
明示承办与办理环节
-/
def check_61f000019b6e_53 : Rule :=
  ⟨"违反本条例第二十五条第二款规定，对井（箱）盖、雨箅损坏、丢失、移位未及时采取措施的，", false, .department, "城市管理执法部门", .order, "责令改正"⟩
theorem rule_61f000019b6e_53 (e : Evidence) :
    review check_61f000019b6e_53 e = .matched ↔ confirmed check_61f000019b6e_53 e :=
  matched_iff check_61f000019b6e_53 e
example : tests check_61f000019b6e_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文节选
第四十二条（节选）　违反本条例第十八条第九项规定，破坏、占用公共绿地的，由城市管理部门责令限期退还绿化用地，
明示承办与办理环节
-/
def check_d3719e2a9378_42 : Rule :=
  ⟨"违反本条例第十八条第九项规定，破坏、占用公共绿地的，", false, .department, "城市管理部门", .order, "责令限期退还绿化用地"⟩
theorem rule_d3719e2a9378_42 (e : Evidence) :
    review check_d3719e2a9378_42 e = .matched ↔ confirmed check_d3719e2a9378_42 e :=
  matched_iff check_d3719e2a9378_42 e
example : tests check_d3719e2a9378_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第三十二条（节选）　经市人民代表大会常务委员会会议二次审议即交付表决的地方性法规案，分组会议对地方性法规草案修改稿进行审议后，法制委员会根据市人民代表大会常务委员会组成人员的审议意见进行修改，提出审议结果的报告和地方性法规草案表决稿，再由市人民代表大会常务委员会主任会议决定提请市人民代表大会常务委员会全体会议表决，
明示承办与办理环节
-/
def check_ea03e2b1a720_32 : Rule :=
  ⟨"经市人民代表大会常务委员会会议二次审议即交付表决的地方性法规案，分组会议对地方性法规草案修改稿进行审议后，法制委员会根据市人民代表大会常务委员会组成人员的审议意见进行修改，提出审议结果的报告和地方性法规草案表决稿，再", false, .meeting, "市人民代表大会常务委员会主任会议", .decision, "决定提请市人民代表大会常务委员会全体会议表决"⟩
theorem rule_ea03e2b1a720_32 (e : Evidence) :
    review check_ea03e2b1a720_32 e = .matched ↔ confirmed check_ea03e2b1a720_32 e :=
  matched_iff check_ea03e2b1a720_32 e
example : tests check_ea03e2b1a720_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第三十三条（节选）　法制委员会根据各方面的意见进行修改，提出修改意见的报告和地方性法规草案表决稿，再由市人民代表大会常务委员会主任会议决定提请市人民代表大会常务委员会全体会议表决。
明示承办与办理环节
-/
def check_ea03e2b1a720_33 : Rule :=
  ⟨"法制委员会根据各方面的意见进行修改，提出修改意见的报告和地方性法规草案表决稿，再", false, .meeting, "市人民代表大会常务委员会主任会议", .decision, "决定提请市人民代表大会常务委员会全体会议表决"⟩
theorem rule_ea03e2b1a720_33 (e : Evidence) :
    review check_ea03e2b1a720_33 e = .matched ↔ confirmed check_ea03e2b1a720_33 e :=
  matched_iff check_ea03e2b1a720_33 e
example : tests check_ea03e2b1a720_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第五十四条（节选）　修改或者废止地方性法规的意见和建议，由市人民代表大会常务委员会法制工作机构组织研究，
明示承办与办理环节
-/
def check_ea03e2b1a720_54 : Rule :=
  ⟨"修改或者废止地方性法规的意见和建议，", false, .agency, "市人民代表大会常务委员会法制工作机构", .operation, "组织研究"⟩
theorem rule_ea03e2b1a720_54 (e : Evidence) :
    review check_ea03e2b1a720_54 e = .matched ↔ confirmed check_ea03e2b1a720_54 e :=
  matched_iff check_ea03e2b1a720_54 e
example : tests check_ea03e2b1a720_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
