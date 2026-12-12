import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《云冈石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d
原文节选
第十四条（节选）　对在环境协调区内有碍历史文化遗迹保护、利用的建筑、墓地等，应当由有关主管部门实施拆迁、迁移。
明示承办与办理环节
-/
def check_200a2db448db_14 : Rule :=
  ⟨"对在环境协调区内有碍历史文化遗迹保护、利用的建筑、墓地等，应当", false, .department, "有关主管部门", .operation, "实施拆迁、迁移"⟩
theorem rule_200a2db448db_14 (e : Evidence) :
    review check_200a2db448db_14 e = .matched ↔ confirmed check_200a2db448db_14 e :=
  matched_iff check_200a2db448db_14 e
example : tests check_200a2db448db_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第十二条（节选）　乡、镇人民代表大会每次会议举行预备会议，由上次会议主席团主持。
明示承办与办理环节
-/
def check_5b8472ceeae1_12 : Rule :=
  ⟨"乡、镇人民代表大会每次会议举行预备会议，", false, .presidium, "上次会议主席团", .operation, "主持"⟩
theorem rule_5b8472ceeae1_12 (e : Evidence) :
    review check_5b8472ceeae1_12 e = .matched ↔ confirmed check_5b8472ceeae1_12 e :=
  matched_iff check_5b8472ceeae1_12 e
example : tests check_5b8472ceeae1_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第二十四条（节选）　由主席团主持会议，
明示承办与办理环节
-/
def check_5b8472ceeae1_24 : Rule :=
  ⟨"", false, .presidium, "主席团", .operation, "主持会议"⟩
theorem rule_5b8472ceeae1_24 (e : Evidence) :
    review check_5b8472ceeae1_24 e = .matched ↔ confirmed check_5b8472ceeae1_24 e :=
  matched_iff check_5b8472ceeae1_24 e
example : tests check_5b8472ceeae1_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第四十六条（节选）　乡、镇人民代表大会主席、副主席的代表职务被罢免的，其主席、副主席的职务相应撤销，由主席团予以公告。
明示承办与办理环节
-/
def check_5b8472ceeae1_46 : Rule :=
  ⟨"乡、镇人民代表大会主席、副主席的代表职务被罢免的，其主席、副主席的职务相应撤销，", false, .presidium, "主席团", .publication, "予以公告"⟩
theorem rule_5b8472ceeae1_46 (e : Evidence) :
    review check_5b8472ceeae1_46 e = .matched ↔ confirmed check_5b8472ceeae1_46 e :=
  matched_iff check_5b8472ceeae1_46 e
example : tests check_5b8472ceeae1_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文节选
第二十三条（节选）　经市人大常委会决定任命的市人民政府组成人员，如其任职机构名称改变而业务范围未变动的，由市人民政府提请市人大常委会重新任命，
明示承办与办理环节
-/
def check_9fe493ce44e8_23 : Rule :=
  ⟨"经市人大常委会决定任命的市人民政府组成人员，如其任职机构名称改变而业务范围未变动的，", false, .government, "市人民政府", .submission, "提请市人大常委会重新任命"⟩
theorem rule_9fe493ce44e8_23 (e : Evidence) :
    review check_9fe493ce44e8_23 e = .matched ↔ confirmed check_9fe493ce44e8_23 e :=
  matched_iff check_9fe493ce44e8_23 e
example : tests check_9fe493ce44e8_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文节选
第二十四条（节选）　由市人大常委会决定任命、任命、批准任命的地方国家机关工作人员，
明示承办与办理环节
-/
def check_9fe493ce44e8_24 : Rule :=
  ⟨"", false, .standing, "市人大常委会", .decision, "决定任命、任命、批准任命的地方国家机关工作人员"⟩
theorem rule_9fe493ce44e8_24 (e : Evidence) :
    review check_9fe493ce44e8_24 e = .matched ↔ confirmed check_9fe493ce44e8_24 e :=
  matched_iff check_9fe493ce44e8_24 e
example : tests check_9fe493ce44e8_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文节选
第二十七条（节选）　由市人大常委会决定任免、任免、批准任免的地方国家机关工作人员，
明示承办与办理环节
-/
def check_9fe493ce44e8_27 : Rule :=
  ⟨"", false, .standing, "市人大常委会", .decision, "决定任免、任免、批准任免的地方国家机关工作人员"⟩
theorem rule_9fe493ce44e8_27 (e : Evidence) :
    review check_9fe493ce44e8_27 e = .matched ↔ confirmed check_9fe493ce44e8_27 e :=
  matched_iff check_9fe493ce44e8_27 e
example : tests check_9fe493ce44e8_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文节选
第三十七条（节选）　经市人大常委会决定任免、任免、批准任免、接受辞职、撤职、罢免的地方国家机关工作人员名单，由市人大常委会予以公布。
明示承办与办理环节
-/
def check_9fe493ce44e8_37 : Rule :=
  ⟨"经市人大常委会决定任免、任免、批准任免、接受辞职、撤职、罢免的地方国家机关工作人员名单，", false, .standing, "市人大常委会", .publication, "予以公布"⟩
theorem rule_9fe493ce44e8_37 (e : Evidence) :
    review check_9fe493ce44e8_37 e = .matched ↔ confirmed check_9fe493ce44e8_37 e :=
  matched_iff check_9fe493ce44e8_37 e
example : tests check_9fe493ce44e8_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第三条（节选）　市人民代表大会常务委员会主任会议负责日常监督工作，监督工作中的重大问题由主任会议提请常务委员会审议决定。
明示承办与办理环节
-/
def check_d204bd00ac2f_3 : Rule :=
  ⟨"市人民代表大会常务委员会主任会议负责日常监督工作，监督工作中的重大问题", false, .meeting, "主任会议", .submission, "提请常务委员会审议决定"⟩
theorem rule_d204bd00ac2f_3 (e : Evidence) :
    review check_d204bd00ac2f_3 e = .matched ↔ confirmed check_d204bd00ac2f_3 e :=
  matched_iff check_d204bd00ac2f_3 e
example : tests check_d204bd00ac2f_3 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第三十九条（节选）　必要时，由主任会议决定提请常务委员会审议，
明示承办与办理环节
-/
def check_d204bd00ac2f_39 : Rule :=
  ⟨"必要时，", false, .meeting, "主任会议", .decision, "决定提请常务委员会审议"⟩
theorem rule_d204bd00ac2f_39 (e : Evidence) :
    review check_d204bd00ac2f_39 e = .matched ↔ confirmed check_d204bd00ac2f_39 e :=
  matched_iff check_d204bd00ac2f_39 e
example : tests check_d204bd00ac2f_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第四十一条（节选）　报送市人民代表大会常务委员会备案的规范性文件，由常务委员会办公厅负责登记接收。
明示承办与办理环节
-/
def check_d204bd00ac2f_41 : Rule :=
  ⟨"报送市人民代表大会常务委员会备案的规范性文件，", false, .office, "常务委员会办公厅", .operation, "负责登记接收"⟩
theorem rule_d204bd00ac2f_41 (e : Evidence) :
    review check_d204bd00ac2f_41 e = .matched ↔ confirmed check_d204bd00ac2f_41 e :=
  matched_iff check_d204bd00ac2f_41 e
example : tests check_d204bd00ac2f_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
原文节选
第二十条（节选）　提请批准的市本级决算草案、预算调整方案草案的议案，应当在常务委员会举行全体会议审查的三十日前，交财政经济委员会进行初步审查，由财政经济委员会提出审查结果报告。
明示承办与办理环节
-/
def check_37b178b023ed_20 : Rule :=
  ⟨"提请批准的市本级决算草案、预算调整方案草案的议案，应当在常务委员会举行全体会议审查的三十日前，交财政经济委员会进行初步审查，", false, .committee, "财政经济委员会", .drafting, "提出审查结果报告"⟩
theorem rule_37b178b023ed_20 (e : Evidence) :
    review check_37b178b023ed_20 e = .matched ↔ confirmed check_37b178b023ed_20 e :=
  matched_iff check_37b178b023ed_20 e
example : tests check_37b178b023ed_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第七条（节选）　代表大会会议由常务委员会召集。
明示承办与办理环节
-/
def check_c1021ec9d121_7 : Rule :=
  ⟨"代表大会会议", false, .standing, "常务委员会", .operation, "召集"⟩
theorem rule_c1021ec9d121_7 (e : Evidence) :
    review check_c1021ec9d121_7 e = .matched ↔ confirmed check_c1021ec9d121_7 e :=
  matched_iff check_c1021ec9d121_7 e
example : tests check_c1021ec9d121_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第十二条（节选）　预备会议由常务委员会主持。
明示承办与办理环节
-/
def check_c1021ec9d121_12 : Rule :=
  ⟨"预备会议", false, .standing, "常务委员会", .operation, "主持"⟩
theorem rule_c1021ec9d121_12 (e : Evidence) :
    review check_c1021ec9d121_12 e = .matched ↔ confirmed check_c1021ec9d121_12 e :=
  matched_iff check_c1021ec9d121_12 e
example : tests check_c1021ec9d121_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第三十一条（节选）　不符合议案提出条件的议案，由主席团决定转为建议、批评和意见办理。
明示承办与办理环节
-/
def check_c1021ec9d121_31 : Rule :=
  ⟨"不符合议案提出条件的议案，", false, .presidium, "主席团", .decision, "决定转为建议、批评和意见办理"⟩
theorem rule_c1021ec9d121_31 (e : Evidence) :
    review check_c1021ec9d121_31 e = .matched ↔ confirmed check_c1021ec9d121_31 e :=
  matched_iff check_c1021ec9d121_31 e
example : tests check_c1021ec9d121_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第四十二条（节选）　如果提名的候选人人数符合选举办法规定的差额数，由主席团提交代表酝酿、讨论后进行选举。
明示承办与办理环节
-/
def check_c1021ec9d121_42 : Rule :=
  ⟨"如果提名的候选人人数符合选举办法规定的差额数，", false, .presidium, "主席团", .submission, "提交代表酝酿、讨论后进行选举"⟩
theorem rule_c1021ec9d121_42 (e : Evidence) :
    review check_c1021ec9d121_42 e = .matched ↔ confirmed check_c1021ec9d121_42 e :=
  matched_iff check_c1021ec9d121_42 e
example : tests check_c1021ec9d121_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第四十七条（节选）　选举结果由会议主持人当场宣布。
明示承办与办理环节
-/
def check_c1021ec9d121_47 : Rule :=
  ⟨"选举结果", false, .meeting, "会议", .operation, "主持人当场宣布"⟩
theorem rule_c1021ec9d121_47 (e : Evidence) :
    review check_c1021ec9d121_47 e = .matched ↔ confirmed check_c1021ec9d121_47 e :=
  matched_iff check_c1021ec9d121_47 e
example : tests check_c1021ec9d121_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第六十七条（节选）　表决结果由会议主持人当场宣布。
明示承办与办理环节
-/
def check_c1021ec9d121_67 : Rule :=
  ⟨"表决结果", false, .meeting, "会议", .operation, "主持人当场宣布"⟩
theorem rule_c1021ec9d121_67 (e : Evidence) :
    review check_c1021ec9d121_67 e = .matched ↔ confirmed check_c1021ec9d121_67 e :=
  matched_iff check_c1021ec9d121_67 e
example : tests check_c1021ec9d121_67 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第十八条（节选）　经大会主席团决定交付大会表决的，由大会全体会议表决。
明示承办与办理环节
-/
def check_d7a4c312e6e7_18 : Rule :=
  ⟨"经大会主席团决定交付大会表决的，", false, .meeting, "大会全体会议", .approval, "表决"⟩
theorem rule_d7a4c312e6e7_18 (e : Evidence) :
    review check_d7a4c312e6e7_18 e = .matched ↔ confirmed check_d7a4c312e6e7_18 e :=
  matched_iff check_d7a4c312e6e7_18 e
example : tests check_d7a4c312e6e7_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第二十二条（节选）　代表议案办理情况的报告，由市人民代表大会常务委员会主任会议提请市人民代表大会常务委员会审议通过。
明示承办与办理环节
-/
def check_d7a4c312e6e7_22 : Rule :=
  ⟨"代表议案办理情况的报告，", false, .meeting, "市人民代表大会常务委员会主任会议", .submission, "提请市人民代表大会常务委员会审议通过"⟩
theorem rule_d7a4c312e6e7_22 (e : Evidence) :
    review check_d7a4c312e6e7_22 e = .matched ↔ confirmed check_d7a4c312e6e7_22 e :=
  matched_iff check_d7a4c312e6e7_22 e
example : tests check_d7a4c312e6e7_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第三十二条（节选）　列入常务委员会会议议程的重要的地方性法规案，在法制委员会统一审议后，经主任会议同意，由法制委员会向社会公布，
明示承办与办理环节
-/
def check_96651660d287_32 : Rule :=
  ⟨"列入常务委员会会议议程的重要的地方性法规案，在法制委员会统一审议后，经主任会议同意，", false, .committee, "法制委员会", .publication, "向社会公布"⟩
theorem rule_96651660d287_32 (e : Evidence) :
    review check_96651660d287_32 e = .matched ↔ confirmed check_96651660d287_32 e :=
  matched_iff check_96651660d287_32 e
example : tests check_96651660d287_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文节选
第三十七条（节选）　违反本办法规定，共享交通工具经营者未及时清理妨碍市容和公共交通秩序的共享交通工具，由城市市容和环境卫生主管部门责令限时清理，
明示承办与办理环节
-/
def check_c4f271ab3711_37 : Rule :=
  ⟨"违反本办法规定，共享交通工具经营者未及时清理妨碍市容和公共交通秩序的共享交通工具，", false, .department, "城市市容和环境卫生主管部门", .order, "责令限时清理"⟩
theorem rule_c4f271ab3711_37 (e : Evidence) :
    review check_c4f271ab3711_37 e = .matched ↔ confirmed check_c4f271ab3711_37 e :=
  matched_iff check_c4f271ab3711_37 e
example : tests check_c4f271ab3711_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《大同市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444
原文节选
第四十条（节选）　本条例由市人民政府负责解释。
明示承办与办理环节
-/
def check_f0669015943f_40 : Rule :=
  ⟨"本条例", false, .government, "市人民政府", .response, "负责解释"⟩
theorem rule_f0669015943f_40 (e : Evidence) :
    review check_f0669015943f_40 e = .matched ↔ confirmed check_f0669015943f_40 e :=
  matched_iff check_f0669015943f_40 e
example : tests check_f0669015943f_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《大同市户外广告管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433f01a2f7c66
原文节选
第十八条（节选）　户外广告载体空置时，其所有人或广告经营者应当代置公益广告，公益广告的内容由市人民政府确定。
明示承办与办理环节
-/
def check_bb825c5980f3_18 : Rule :=
  ⟨"户外广告载体空置时，其所有人或广告经营者应当代置公益广告，公益广告的内容", false, .government, "市人民政府", .decision, "确定"⟩
theorem rule_bb825c5980f3_18 (e : Evidence) :
    review check_bb825c5980f3_18 e = .matched ↔ confirmed check_bb825c5980f3_18 e :=
  matched_iff check_bb825c5980f3_18 e
example : tests check_bb825c5980f3_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《大同市村民讨论决定重大事项条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280674f34827
原文节选
第六条（节选）　村民联名或者村民代表联名提出的议题，由村民委员会受理，
明示承办与办理环节
-/
def check_4fa1d4f2493f_6 : Rule :=
  ⟨"村民联名或者村民代表联名提出的议题，", false, .committee, "村民委员会", .operation, "受理"⟩
theorem rule_4fa1d4f2493f_6 (e : Evidence) :
    review check_4fa1d4f2493f_6 e = .matched ↔ confirmed check_4fa1d4f2493f_6 e :=
  matched_iff check_4fa1d4f2493f_6 e
example : tests check_4fa1d4f2493f_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第二十九条（节选）　尚未出售或者已出售但尚未交给物业买受人的物业，物业服务费用由建设单位承担。
明示承办与办理环节
-/
def check_e3545483c009_29 : Rule :=
  ⟨"尚未出售或者已出售但尚未交给物业买受人的物业，物业服务费用", false, .unit, "建设单位", .operation, "承担"⟩
theorem rule_e3545483c009_29 (e : Evidence) :
    review check_e3545483c009_29 e = .matched ↔ confirmed check_e3545483c009_29 e :=
  matched_iff check_e3545483c009_29 e
example : tests check_e3545483c009_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
