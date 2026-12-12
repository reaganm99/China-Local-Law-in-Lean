import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第五条（节选）　市人民代表大会会议由常务委员会召集。
明示承办与办理环节
-/
def check_7088bbed4a44_5 : Rule :=
  ⟨"市人民代表大会会议", false, .standing, "常务委员会", .operation, "召集"⟩
theorem rule_7088bbed4a44_5 (e : Evidence) :
    review check_7088bbed4a44_5 e = .matched ↔ confirmed check_7088bbed4a44_5 e :=
  matched_iff check_7088bbed4a44_5 e
example : tests check_7088bbed4a44_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第四十四条（节选）　罢免案提交全体会议表决前，被提出罢免的人员有权在主席团会议或者全体会议上提出申辩意见，或者书面提出申辩意见，由主席团印发会议。
明示承办与办理环节
-/
def check_7088bbed4a44_44 : Rule :=
  ⟨"罢免案提交全体会议表决前，被提出罢免的人员有权在主席团会议或者全体会议上提出申辩意见，或者书面提出申辩意见，", false, .presidium, "主席团", .publication, "印发会议"⟩
theorem rule_7088bbed4a44_44 (e : Evidence) :
    review check_7088bbed4a44_44 e = .matched ↔ confirmed check_7088bbed4a44_44 e :=
  matched_iff check_7088bbed4a44_44 e
example : tests check_7088bbed4a44_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第四十五条（节选）　常务委员会组成人员、专门委员会组成人员，辞去代表职务的请求被接受的，其常务委员会组成人员、专门委员会组成人员的职务相应终止，由常务委员会予以公告。
明示承办与办理环节
-/
def check_7088bbed4a44_45 : Rule :=
  ⟨"常务委员会组成人员、专门委员会组成人员，辞去代表职务的请求被接受的，其常务委员会组成人员、专门委员会组成人员的职务相应终止，", false, .standing, "常务委员会", .publication, "予以公告"⟩
theorem rule_7088bbed4a44_45 (e : Evidence) :
    review check_7088bbed4a44_45 e = .matched ↔ confirmed check_7088bbed4a44_45 e :=
  matched_iff check_7088bbed4a44_45 e
example : tests check_7088bbed4a44_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第五十条（节选）　质询案由主席团决定，
明示承办与办理环节
-/
def check_7088bbed4a44_50 : Rule :=
  ⟨"质询案", false, .presidium, "主席团", .decision, "决定"⟩
theorem rule_7088bbed4a44_50 (e : Evidence) :
    review check_7088bbed4a44_50 e = .matched ↔ confirmed check_7088bbed4a44_50 e :=
  matched_iff check_7088bbed4a44_50 e
example : tests check_7088bbed4a44_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第六十六条（节选）　本规则的解释，在市人民代表大会会议期间，由主席团解释；
明示承办与办理环节
-/
def check_7088bbed4a44_66 : Rule :=
  ⟨"本规则的解释，在市人民代表大会会议期间，", false, .presidium, "主席团", .response, "解释"⟩
theorem rule_7088bbed4a44_66 (e : Evidence) :
    review check_7088bbed4a44_66 e = .matched ↔ confirmed check_7088bbed4a44_66 e :=
  matched_iff check_7088bbed4a44_66 e
example : tests check_7088bbed4a44_66 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第五十五条（节选）　本条例具体应用问题由市人民政府负责解释。
明示承办与办理环节
-/
def check_91a3e2e534f7_55 : Rule :=
  ⟨"本条例具体应用问题", false, .government, "市人民政府", .response, "负责解释"⟩
theorem rule_91a3e2e534f7_55 (e : Evidence) :
    review check_91a3e2e534f7_55 e = .matched ↔ confirmed check_91a3e2e534f7_55 e :=
  matched_iff check_91a3e2e534f7_55 e
example : tests check_91a3e2e534f7_55 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海口市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
原文节选
第五十三条（节选）　本条例具体应用中的问题由市人民政府负责解释。
明示承办与办理环节
-/
def check_46551f9efa12_53 : Rule :=
  ⟨"本条例具体应用中的问题", false, .government, "市人民政府", .response, "负责解释"⟩
theorem rule_46551f9efa12_53 (e : Evidence) :
    review check_46551f9efa12_53 e = .matched ↔ confirmed check_46551f9efa12_53 e :=
  matched_iff check_46551f9efa12_53 e
example : tests check_46551f9efa12_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第六条（节选）　规定属于法定立法权限范围内的特别重大事项的地方性法规，应当由市人民代表大会通过。
明示承办与办理环节
-/
def check_8857ef91bd5b_6 : Rule :=
  ⟨"规定属于法定立法权限范围内的特别重大事项的地方性法规，应当", false, .assembly, "市人民代表大会", .approval, "通过"⟩
theorem rule_8857ef91bd5b_6 (e : Evidence) :
    review check_8857ef91bd5b_6 e = .matched ↔ confirmed check_8857ef91bd5b_6 e :=
  matched_iff check_8857ef91bd5b_6 e
example : tests check_8857ef91bd5b_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第三十九条（节选）　市人大常委会审议的地方性法规案，因各方面对制定该地方性法规案的必要性、可行性等重大问题存在较大意见分歧，由主任会议决定，
明示承办与办理环节
-/
def check_8857ef91bd5b_39 : Rule :=
  ⟨"市人大常委会审议的地方性法规案，因各方面对制定该地方性法规案的必要性、可行性等重大问题存在较大意见分歧，", false, .meeting, "主任会议", .decision, "决定"⟩
theorem rule_8857ef91bd5b_39 (e : Evidence) :
    review check_8857ef91bd5b_39 e = .matched ↔ confirmed check_8857ef91bd5b_39 e :=
  matched_iff check_8857ef91bd5b_39 e
example : tests check_8857ef91bd5b_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第六十一条（节选）　本条例由市人大常委会负责解释。
明示承办与办理环节
-/
def check_8857ef91bd5b_61 : Rule :=
  ⟨"本条例", false, .standing, "市人大常委会", .response, "负责解释"⟩
theorem rule_8857ef91bd5b_61 (e : Evidence) :
    review check_8857ef91bd5b_61 e = .matched ↔ confirmed check_8857ef91bd5b_61 e :=
  matched_iff check_8857ef91bd5b_61 e
example : tests check_8857ef91bd5b_61 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第三十四条（节选）　对已经公布为各级文物保护单位的不可移动文物，按照法律规定的权限由相应的人民政府划定保护范围，
明示承办与办理环节
-/
def check_606fdc3be4c2_34 : Rule :=
  ⟨"对已经公布为各级文物保护单位的不可移动文物，按照法律规定的权限", false, .government, "相应的人民政府", .decision, "划定保护范围"⟩
theorem rule_606fdc3be4c2_34 (e : Evidence) :
    review check_606fdc3be4c2_34 e = .matched ↔ confirmed check_606fdc3be4c2_34 e :=
  matched_iff check_606fdc3be4c2_34 e
example : tests check_606fdc3be4c2_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第五十七条（节选）　违反本条例的规定，在历史建筑上刻划、涂污的，由综合行政执法部门责令恢复原状或者采取其他补救措施，
明示承办与办理环节
-/
def check_606fdc3be4c2_57 : Rule :=
  ⟨"违反本条例的规定，在历史建筑上刻划、涂污的，", false, .department, "综合行政执法部门", .order, "责令恢复原状或者采取其他补救措施"⟩
theorem rule_606fdc3be4c2_57 (e : Evidence) :
    review check_606fdc3be4c2_57 e = .matched ↔ confirmed check_606fdc3be4c2_57 e :=
  matched_iff check_606fdc3be4c2_57 e
example : tests check_606fdc3be4c2_57 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第五十九条（节选）　本条例具体应用问题由市人民政府负责解释。
明示承办与办理环节
-/
def check_606fdc3be4c2_59 : Rule :=
  ⟨"本条例具体应用问题", false, .government, "市人民政府", .response, "负责解释"⟩
theorem rule_606fdc3be4c2_59 (e : Evidence) :
    review check_606fdc3be4c2_59 e = .matched ↔ confirmed check_606fdc3be4c2_59 e :=
  matched_iff check_606fdc3be4c2_59 e
example : tests check_606fdc3be4c2_59 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第十二条（节选）　主城区以外的镇总体规划，由本镇人民政府负责组织编制，
明示承办与办理环节
-/
def check_bfbbf9ab7d58_12 : Rule :=
  ⟨"主城区以外的镇总体规划，", false, .government, "本镇人民政府", .drafting, "负责组织编制"⟩
theorem rule_bfbbf9ab7d58_12 (e : Evidence) :
    review check_bfbbf9ab7d58_12 e = .matched ↔ confirmed check_bfbbf9ab7d58_12 e :=
  matched_iff check_bfbbf9ab7d58_12 e
example : tests check_bfbbf9ab7d58_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第八十七条（节选）　本条例具体应用问题由市人民政府负责解释。
明示承办与办理环节
-/
def check_bfbbf9ab7d58_87 : Rule :=
  ⟨"本条例具体应用问题", false, .government, "市人民政府", .response, "负责解释"⟩
theorem rule_bfbbf9ab7d58_87 (e : Evidence) :
    review check_bfbbf9ab7d58_87 e = .matched ↔ confirmed check_bfbbf9ab7d58_87 e :=
  matched_iff check_bfbbf9ab7d58_87 e
example : tests check_bfbbf9ab7d58_87 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海口市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3
原文节选
第十条（节选）　综合执法部门行使行政处罚权的具体范围，根据国务院或者省人民政府决定，由市人民政府向社会公布。
明示承办与办理环节
-/
def check_d98fb19957b8_10 : Rule :=
  ⟨"综合执法部门行使行政处罚权的具体范围，根据国务院或者省人民政府决定，", false, .government, "市人民政府", .publication, "向社会公布"⟩
theorem rule_d98fb19957b8_10 (e : Evidence) :
    review check_d98fb19957b8_10 e = .matched ↔ confirmed check_d98fb19957b8_10 e :=
  matched_iff check_d98fb19957b8_10 e
example : tests check_d98fb19957b8_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《海口市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3
原文节选
第四十六条（节选）　本条例的具体应用问题由市人民政府负责解释。
明示承办与办理环节
-/
def check_d98fb19957b8_46 : Rule :=
  ⟨"本条例的具体应用问题", false, .government, "市人民政府", .response, "负责解释"⟩
theorem rule_d98fb19957b8_46 (e : Evidence) :
    review check_d98fb19957b8_46 e = .matched ↔ confirmed check_d98fb19957b8_46 e :=
  matched_iff check_d98fb19957b8_46 e
example : tests check_d98fb19957b8_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第五十三条（节选）　本条例具体应用问题由市人民政府负责解释。
明示承办与办理环节
-/
def check_3b0caa63b752_53 : Rule :=
  ⟨"本条例具体应用问题", false, .government, "市人民政府", .response, "负责解释"⟩
theorem rule_3b0caa63b752_53 (e : Evidence) :
    review check_3b0caa63b752_53 e = .matched ↔ confirmed check_3b0caa63b752_53 e :=
  matched_iff check_3b0caa63b752_53 e
example : tests check_3b0caa63b752_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第四十三条（节选）　本条例的具体应用问题由市人民政府负责解释。
明示承办与办理环节
-/
def check_fd2b0c6a2d57_43 : Rule :=
  ⟨"本条例的具体应用问题", false, .government, "市人民政府", .response, "负责解释"⟩
theorem rule_fd2b0c6a2d57_43 (e : Evidence) :
    review check_fd2b0c6a2d57_43 e = .matched ↔ confirmed check_fd2b0c6a2d57_43 e :=
  matched_iff check_fd2b0c6a2d57_43 e
example : tests check_fd2b0c6a2d57_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第六十七条（节选）　本条例具体应用问题由市人民政府负责解释。
明示承办与办理环节
-/
def check_60382a2061a4_67 : Rule :=
  ⟨"本条例具体应用问题", false, .government, "市人民政府", .response, "负责解释"⟩
theorem rule_60382a2061a4_67 (e : Evidence) :
    review check_60382a2061a4_67 e = .matched ↔ confirmed check_60382a2061a4_67 e :=
  matched_iff check_60382a2061a4_67 e
example : tests check_60382a2061a4_67 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文节选
第三十六条（节选）　本条例具体应用问题由市人民政府负责解释。
明示承办与办理环节
-/
def check_817aa7a2d896_36 : Rule :=
  ⟨"本条例具体应用问题", false, .government, "市人民政府", .response, "负责解释"⟩
theorem rule_817aa7a2d896_36 (e : Evidence) :
    review check_817aa7a2d896_36 e = .matched ↔ confirmed check_817aa7a2d896_36 e :=
  matched_iff check_817aa7a2d896_36 e
example : tests check_817aa7a2d896_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海口市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcb562b84ae5
原文节选
第三十四条（节选）　本条例具体应用中的问题由市人民政府负责解释。
明示承办与办理环节
-/
def check_a85441047056_34 : Rule :=
  ⟨"本条例具体应用中的问题", false, .government, "市人民政府", .response, "负责解释"⟩
theorem rule_a85441047056_34 (e : Evidence) :
    review check_a85441047056_34 e = .matched ↔ confirmed check_a85441047056_34 e :=
  matched_iff check_a85441047056_34 e
example : tests check_a85441047056_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第十六条（节选）　具体办法由市人民政府作出规定，
明示承办与办理环节
-/
def check_c6156c519629_16 : Rule :=
  ⟨"具体办法", false, .government, "市人民政府", .decision, "作出规定"⟩
theorem rule_c6156c519629_16 (e : Evidence) :
    review check_c6156c519629_16 e = .matched ↔ confirmed check_c6156c519629_16 e :=
  matched_iff check_c6156c519629_16 e
example : tests check_c6156c519629_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第四十九条（节选）　本条例具体应用问题由市人民政府负责解释。
明示承办与办理环节
-/
def check_beea3571e9a6_49 : Rule :=
  ⟨"本条例具体应用问题", false, .government, "市人民政府", .response, "负责解释"⟩
theorem rule_beea3571e9a6_49 (e : Evidence) :
    review check_beea3571e9a6_49 e = .matched ↔ confirmed check_beea3571e9a6_49 e :=
  matched_iff check_beea3571e9a6_49 e
example : tests check_beea3571e9a6_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海口市防控和处置违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280df4624e63
原文节选
第二十八条（节选）　未依法签订施工合同或者当事人提供的施工合同价明显低于市场价格的，由有资质的造价咨询机构评估确定。
明示承办与办理环节
-/
def check_8ed4966f512e_28 : Rule :=
  ⟨"未依法签订施工合同或者当事人提供的施工合同价明显低于市场价格的，", false, .agency, "有资质的造价咨询机构", .supervision, "评估确定"⟩
theorem rule_8ed4966f512e_28 (e : Evidence) :
    review check_8ed4966f512e_28 e = .matched ↔ confirmed check_8ed4966f512e_28 e :=
  matched_iff check_8ed4966f512e_28 e
example : tests check_8ed4966f512e_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
