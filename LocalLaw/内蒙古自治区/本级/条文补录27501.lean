import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第十条（节选）　由常务委员会主任会议审定
原句承办机关与指定办理环节
-/
def check_da16ed88b4cb_10 : Rule :=
  ⟨"", false, .meeting, "常务委员会主任会议", .approval, "审定"⟩
theorem rule_da16ed88b4cb_10 (e : Evidence) :
    review check_da16ed88b4cb_10 e = .matched ↔ confirmed check_da16ed88b4cb_10 e :=
  matched_iff check_da16ed88b4cb_10 e
example : tests check_da16ed88b4cb_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第三十七条（节选）　由大会全体会议作出相应的决议
原句承办机关与指定办理环节
-/
def check_f3c0ede61e6b_37 : Rule :=
  ⟨"", false, .meeting, "大会全体会议", .decision, "作出相应的决议"⟩
theorem rule_f3c0ede61e6b_37 (e : Evidence) :
    review check_f3c0ede61e6b_37 e = .matched ↔ confirmed check_f3c0ede61e6b_37 e :=
  matched_iff check_f3c0ede61e6b_37 e
example : tests check_f3c0ede61e6b_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第十三条（节选）　由自治区人民政府农牧主管部门予以公告
原句承办机关与指定办理环节
-/
def check_f5708e579131_13 : Rule :=
  ⟨"", false, .department, "自治区人民政府农牧主管部门", .publication, "予以公告"⟩
theorem rule_f5708e579131_13 (e : Evidence) :
    review check_f5708e579131_13 e = .matched ↔ confirmed check_f5708e579131_13 e :=
  matched_iff check_f5708e579131_13 e
example : tests check_f5708e579131_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第二十七条（节选）　由自治区人民政府农牧主管部门认定
原句承办机关与指定办理环节
-/
def check_5ece0de69ede_27 : Rule :=
  ⟨"", false, .department, "自治区人民政府农牧主管部门", .decision, "认定"⟩
theorem rule_5ece0de69ede_27 (e : Evidence) :
    review check_5ece0de69ede_27 e = .matched ↔ confirmed check_5ece0de69ede_27 e :=
  matched_iff check_5ece0de69ede_27 e
example : tests check_5ece0de69ede_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第十五条（节选）　由驻地各该级人民代表大会常务委员会决定
原句承办机关与指定办理环节
-/
def check_7af522fa468a_15 : Rule :=
  ⟨"", false, .standing, "驻地各该级人民代表大会常务委员会", .decision, "决定"⟩
theorem rule_7af522fa468a_15 (e : Evidence) :
    review check_7af522fa468a_15 e = .matched ↔ confirmed check_7af522fa468a_15 e :=
  matched_iff check_7af522fa468a_15 e
example : tests check_7af522fa468a_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第六十七条（节选）　由本级人民代表大会常务委员会予以公告
原句承办机关与指定办理环节
-/
def check_527de15b9cc5_67 : Rule :=
  ⟨"", false, .standing, "本级人民代表大会常务委员会", .publication, "予以公告"⟩
theorem rule_527de15b9cc5_67 (e : Evidence) :
    review check_527de15b9cc5_67 e = .matched ↔ confirmed check_527de15b9cc5_67 e :=
  matched_iff check_527de15b9cc5_67 e
example : tests check_527de15b9cc5_67 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第三十条（节选）　由自治区人民政府测绘行政主管部门审核
原句承办机关与指定办理环节
-/
def check_4b2772e0d3f8_30 : Rule :=
  ⟨"", false, .department, "自治区人民政府测绘行政主管部门", .approval, "审核"⟩
theorem rule_4b2772e0d3f8_30 (e : Evidence) :
    review check_4b2772e0d3f8_30 e = .matched ↔ confirmed check_4b2772e0d3f8_30 e :=
  matched_iff check_4b2772e0d3f8_30 e
example : tests check_4b2772e0d3f8_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
