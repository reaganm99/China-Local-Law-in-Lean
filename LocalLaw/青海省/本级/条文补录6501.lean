import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第二十条（节选）　辞职被接受的，由本级人民代表大会予以公告。
明示承办与办理环节
-/
def check_9b97a36c3f65_20 : Rule :=
  ⟨"辞职被接受的，", false, .assembly, "本级人民代表大会", .publication, "予以公告"⟩
theorem rule_9b97a36c3f65_20 (e : Evidence) :
    review check_9b97a36c3f65_20 e = .matched ↔ confirmed check_9b97a36c3f65_20 e :=
  matched_iff check_9b97a36c3f65_20 e
example : tests check_9b97a36c3f65_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第三十二条（节选）　乡、民族乡、镇人民代表大会主席、副主席的乡级人民代表大会代表职务被罢免的，其主席、副主席职务相应撤销，由主席团予以公告；
明示承办与办理环节
-/
def check_9b97a36c3f65_32 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会主席、副主席的乡级人民代表大会代表职务被罢免的，其主席、副主席职务相应撤销，", false, .presidium, "主席团", .publication, "予以公告"⟩
theorem rule_9b97a36c3f65_32 (e : Evidence) :
    review check_9b97a36c3f65_32 e = .matched ↔ confirmed check_9b97a36c3f65_32 e :=
  matched_iff check_9b97a36c3f65_32 e
example : tests check_9b97a36c3f65_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第四十六条（节选）　本条例由青海省人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_9b97a36c3f65_46 : Rule :=
  ⟨"本条例", false, .standing, "青海省人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_9b97a36c3f65_46 (e : Evidence) :
    review check_9b97a36c3f65_46 e = .matched ↔ confirmed check_9b97a36c3f65_46 e :=
  matched_iff check_9b97a36c3f65_46 e
example : tests check_9b97a36c3f65_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第十四条（节选）　立法规划、立法计划草案由常务委员会法制工作委员会提请主任会议研究，
明示承办与办理环节
-/
def check_e847b4816944_14 : Rule :=
  ⟨"立法规划、立法计划草案", false, .committee, "常务委员会法制工作委员会", .submission, "提请主任会议研究"⟩
theorem rule_e847b4816944_14 (e : Evidence) :
    review check_e847b4816944_14 e = .matched ↔ confirmed check_e847b4816944_14 e :=
  matched_iff check_e847b4816944_14 e
example : tests check_e847b4816944_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第四十七条（节选）　省人民代表大会及其常务委员会制定的地方性法规，如果条文本身需要进一步明确具体含义或者因新的情况需要明确适用依据的，由常务委员会解释。
明示承办与办理环节
-/
def check_e847b4816944_47 : Rule :=
  ⟨"省人民代表大会及其常务委员会制定的地方性法规，如果条文本身需要进一步明确具体含义或者因新的情况需要明确适用依据的，", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_e847b4816944_47 (e : Evidence) :
    review check_e847b4816944_47 e = .matched ↔ confirmed check_e847b4816944_47 e :=
  matched_iff check_e847b4816944_47 e
example : tests check_e847b4816944_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第五十三条（节选）　报请批准的地方性法规和自治条例、单行条例，经有关专门委员会审查，提出审查报告，由主任会议决定列入常务委员会会议议程。
明示承办与办理环节
-/
def check_e847b4816944_53 : Rule :=
  ⟨"报请批准的地方性法规和自治条例、单行条例，经有关专门委员会审查，提出审查报告，", false, .meeting, "主任会议", .decision, "决定列入常务委员会会议议程"⟩
theorem rule_e847b4816944_53 (e : Evidence) :
    review check_e847b4816944_53 e = .matched ↔ confirmed check_e847b4816944_53 e :=
  matched_iff check_e847b4816944_53 e
example : tests check_e847b4816944_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青海省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286165af2081
原文节选
第八条（节选）　常委会组成人员全年出席常委会全体会议、联组会议、分组会议的次数不足百分之八十的，由常委会办公厅通知本人向主任会议作出书面说明。
明示承办与办理环节
-/
def check_d11d357d96b4_8 : Rule :=
  ⟨"常委会组成人员全年出席常委会全体会议、联组会议、分组会议的次数不足百分之八十的，", false, .office, "常委会办公厅", .publication, "通知本人向主任会议作出书面说明"⟩
theorem rule_d11d357d96b4_8 (e : Evidence) :
    review check_d11d357d96b4_8 e = .matched ↔ confirmed check_d11d357d96b4_8 e :=
  matched_iff check_d11d357d96b4_8 e
example : tests check_d11d357d96b4_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第七条（节选）　省人民代表大会会议由省人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_b84ce2eb02a2_7 : Rule :=
  ⟨"省人民代表大会会议", false, .standing, "省人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_b84ce2eb02a2_7 (e : Evidence) :
    review check_b84ce2eb02a2_7 e = .matched ↔ confirmed check_b84ce2eb02a2_7 e :=
  matched_iff check_b84ce2eb02a2_7 e
example : tests check_b84ce2eb02a2_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第四十三条（节选）　选举结果，由会议主持人当场宣布。
明示承办与办理环节
-/
def check_b84ce2eb02a2_43 : Rule :=
  ⟨"选举结果，", false, .meeting, "会议", .operation, "主持人当场宣布"⟩
theorem rule_b84ce2eb02a2_43 (e : Evidence) :
    review check_b84ce2eb02a2_43 e = .matched ↔ confirmed check_b84ce2eb02a2_43 e :=
  matched_iff check_b84ce2eb02a2_43 e
example : tests check_b84ce2eb02a2_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第五十条（节选）　省人民代表大会常务委员会组成人员、专门委员会组成人员，辞去省人民代表大会代表职务的请求被接受的，其省人民代表大会常务委员会组成人员、专门委员会组成人员的职务相应终止，由省人民代表大会常务委员会予以公告。
明示承办与办理环节
-/
def check_b84ce2eb02a2_50 : Rule :=
  ⟨"省人民代表大会常务委员会组成人员、专门委员会组成人员，辞去省人民代表大会代表职务的请求被接受的，其省人民代表大会常务委员会组成人员、专门委员会组成人员的职务相应终止，", false, .standing, "省人民代表大会常务委员会", .publication, "予以公告"⟩
theorem rule_b84ce2eb02a2_50 (e : Evidence) :
    review check_b84ce2eb02a2_50 e = .matched ↔ confirmed check_b84ce2eb02a2_50 e :=
  matched_iff check_b84ce2eb02a2_50 e
example : tests check_b84ce2eb02a2_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第四十条（节选）　本条例应用中的具体问题由省人民政府司法行政部门负责解释。
明示承办与办理环节
-/
def check_b40bb51e2733_40 : Rule :=
  ⟨"本条例应用中的具体问题", false, .department, "省人民政府司法行政部门", .response, "负责解释"⟩
theorem rule_b40bb51e2733_40 (e : Evidence) :
    review check_b40bb51e2733_40 e = .matched ↔ confirmed check_b40bb51e2733_40 e :=
  matched_iff check_b40bb51e2733_40 e
example : tests check_b40bb51e2733_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青海省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863e6a922e3
原文节选
第三十七条（节选）　本条例应用中的具体问题，由省人民政府农牧行政管理部门负责解释。
明示承办与办理环节
-/
def check_1da674b2f354_37 : Rule :=
  ⟨"本条例应用中的具体问题，", false, .department, "省人民政府农牧行政管理部门", .response, "负责解释"⟩
theorem rule_1da674b2f354_37 (e : Evidence) :
    review check_1da674b2f354_37 e = .matched ↔ confirmed check_1da674b2f354_37 e :=
  matched_iff check_1da674b2f354_37 e
example : tests check_1da674b2f354_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青海省地方病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ecf344f29
原文节选
第四十条（节选）　本条例应用中的具体问题由省人民政府负责解释。
明示承办与办理环节
-/
def check_1a5f89e11c3b_40 : Rule :=
  ⟨"本条例应用中的具体问题", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_1a5f89e11c3b_40 (e : Evidence) :
    review check_1a5f89e11c3b_40 e = .matched ↔ confirmed check_1a5f89e11c3b_40 e :=
  matched_iff check_1a5f89e11c3b_40 e
example : tests check_1a5f89e11c3b_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第三十八条（节选）　宗教教职人员担任或者离任宗教活动场所主要教职，由宗教活动场所管理组织提出意见，
明示承办与办理环节
-/
def check_f3c20823b84a_38 : Rule :=
  ⟨"宗教教职人员担任或者离任宗教活动场所主要教职，", false, .organization, "宗教活动场所管理组织", .drafting, "提出意见"⟩
theorem rule_f3c20823b84a_38 (e : Evidence) :
    review check_f3c20823b84a_38 e = .matched ↔ confirmed check_f3c20823b84a_38 e :=
  matched_iff check_f3c20823b84a_38 e
example : tests check_f3c20823b84a_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第四十一条（节选）　年度代表工作计划由主任会议通过，
明示承办与办理环节
-/
def check_934efe060df5_41 : Rule :=
  ⟨"年度代表工作计划", false, .meeting, "主任会议", .approval, "通过"⟩
theorem rule_934efe060df5_41 (e : Evidence) :
    review check_934efe060df5_41 e = .matched ↔ confirmed check_934efe060df5_41 e :=
  matched_iff check_934efe060df5_41 e
example : tests check_934efe060df5_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第四十四条（节选）　县级以上的地方各级人民代表大会在选举上一级人民代表大会的代表时，由本级人民代表大会主席团主持。
明示承办与办理环节
-/
def check_3f133be2ef77_44 : Rule :=
  ⟨"县级以上的地方各级人民代表大会在选举上一级人民代表大会的代表时，", false, .presidium, "本级人民代表大会主席团", .operation, "主持"⟩
theorem rule_3f133be2ef77_44 (e : Evidence) :
    review check_3f133be2ef77_44 e = .matched ↔ confirmed check_3f133be2ef77_44 e :=
  matched_iff check_3f133be2ef77_44 e
example : tests check_3f133be2ef77_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第六十二条（节选）　乡、民族乡、镇人民代表大会主席、副主席的代表职务被罢免的，其主席、副主席的职务相应撤销，由主席团予以公告。
明示承办与办理环节
-/
def check_3f133be2ef77_62 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会主席、副主席的代表职务被罢免的，其主席、副主席的职务相应撤销，", false, .presidium, "主席团", .publication, "予以公告"⟩
theorem rule_3f133be2ef77_62 (e : Evidence) :
    review check_3f133be2ef77_62 e = .matched ↔ confirmed check_3f133be2ef77_62 e :=
  matched_iff check_3f133be2ef77_62 e
example : tests check_3f133be2ef77_62 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第六十四条（节选）　县级以上各级人民代表大会常务委员会组成人员、人民代表大会的专门委员会成员，辞去代表职务的请求被接受的，其常务委员会组成人员、专门委员会成员的职务相应终止，由常务委员会予以公告。
明示承办与办理环节
-/
def check_3f133be2ef77_64 : Rule :=
  ⟨"县级以上各级人民代表大会常务委员会组成人员、人民代表大会的专门委员会成员，辞去代表职务的请求被接受的，其常务委员会组成人员、专门委员会成员的职务相应终止，", false, .standing, "常务委员会", .publication, "予以公告"⟩
theorem rule_3f133be2ef77_64 (e : Evidence) :
    review check_3f133be2ef77_64 e = .matched ↔ confirmed check_3f133be2ef77_64 e :=
  matched_iff check_3f133be2ef77_64 e
example : tests check_3f133be2ef77_64 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第五十三条（节选）　撤职案在提请表决前，被提出撤职的人员有权在常务委员会会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发常务委员会会议。
明示承办与办理环节
-/
def check_29cdf146ee94_53 : Rule :=
  ⟨"撤职案在提请表决前，被提出撤职的人员有权在常务委员会会议上提出申辩意见，或者书面提出申辩意见，", false, .meeting, "主任会议", .decision, "决定印发常务委员会会议"⟩
theorem rule_29cdf146ee94_53 (e : Evidence) :
    review check_29cdf146ee94_53 e = .matched ↔ confirmed check_29cdf146ee94_53 e :=
  matched_iff check_29cdf146ee94_53 e
example : tests check_29cdf146ee94_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第六十三条（节选）　建设单位改变临时建设的建筑物性质的，由城乡规划主管部门责令限期拆除，
明示承办与办理环节
-/
def check_06da40a84176_63 : Rule :=
  ⟨"建设单位改变临时建设的建筑物性质的，", false, .department, "城乡规划主管部门", .order, "责令限期拆除"⟩
theorem rule_06da40a84176_63 (e : Evidence) :
    review check_06da40a84176_63 e = .matched ↔ confirmed check_06da40a84176_63 e :=
  matched_iff check_06da40a84176_63 e
example : tests check_06da40a84176_63 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青海省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7052379266f
原文节选
第十三条（节选）　居民委员会对其出缺的成员，由居民委员会提出候选人名单，
明示承办与办理环节
-/
def check_2e3d8934cd13_13 : Rule :=
  ⟨"居民委员会对其出缺的成员，", false, .committee, "居民委员会", .drafting, "提出候选人名单"⟩
theorem rule_2e3d8934cd13_13 (e : Evidence) :
    review check_2e3d8934cd13_13 e = .matched ↔ confirmed check_2e3d8934cd13_13 e :=
  matched_iff check_2e3d8934cd13_13 e
example : tests check_2e3d8934cd13_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第五十一条（节选）　职工因参加工会活动或者工会工作人员因履行本办法规定的职责而被解除劳动合同的，由县级以上劳动行政部门责令恢复其工作，
明示承办与办理环节
-/
def check_caa763980188_51 : Rule :=
  ⟨"职工因参加工会活动或者工会工作人员因履行本办法规定的职责而被解除劳动合同的，", false, .department, "县级以上劳动行政部门", .order, "责令恢复其工作"⟩
theorem rule_caa763980188_51 (e : Evidence) :
    review check_caa763980188_51 e = .matched ↔ confirmed check_caa763980188_51 e :=
  matched_iff check_caa763980188_51 e
example : tests check_caa763980188_51 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第十三条（节选）　本省行政区域内的全国重点文物保护单位的保护规划，经国务院文物行政部门同意后，由省人民政府批准公布；
明示承办与办理环节
-/
def check_b050fcd417b2_13 : Rule :=
  ⟨"本省行政区域内的全国重点文物保护单位的保护规划，经国务院文物行政部门同意后，", false, .government, "省人民政府", .approval, "批准公布"⟩
theorem rule_b050fcd417b2_13 (e : Evidence) :
    review check_b050fcd417b2_13 e = .matched ↔ confirmed check_b050fcd417b2_13 e :=
  matched_iff check_b050fcd417b2_13 e
example : tests check_b050fcd417b2_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第十七条（节选）　申报历史文化名镇、名村，由所在地县级人民政府提出申请，
明示承办与办理环节
-/
def check_b050fcd417b2_17 : Rule :=
  ⟨"申报历史文化名镇、名村，", false, .government, "所在地县级人民政府", .drafting, "提出申请"⟩
theorem rule_b050fcd417b2_17 (e : Evidence) :
    review check_b050fcd417b2_17 e = .matched ↔ confirmed check_b050fcd417b2_17 e :=
  matched_iff check_b050fcd417b2_17 e
example : tests check_b050fcd417b2_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第二十一条（节选）　文物保护单位的修缮、迁移、重建，应当由取得文物保护工程资质证书的单位承担，
明示承办与办理环节
-/
def check_b050fcd417b2_21 : Rule :=
  ⟨"文物保护单位的修缮、迁移、重建，应当", false, .unit, "取得文物保护工程资质证书的单位", .operation, "承担"⟩
theorem rule_b050fcd417b2_21 (e : Evidence) :
    review check_b050fcd417b2_21 e = .matched ↔ confirmed check_b050fcd417b2_21 e :=
  matched_iff check_b050fcd417b2_21 e
example : tests check_b050fcd417b2_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第二十八条（节选）　本省境内的其他水系、水域的禁渔期、禁渔区，由当地县级人民政府划定公布，
明示承办与办理环节
-/
def check_a0f29f0a6fec_28 : Rule :=
  ⟨"本省境内的其他水系、水域的禁渔期、禁渔区，", false, .government, "当地县级人民政府", .decision, "划定公布"⟩
theorem rule_a0f29f0a6fec_28 (e : Evidence) :
    review check_a0f29f0a6fec_28 e = .matched ↔ confirmed check_a0f29f0a6fec_28 e :=
  matched_iff check_a0f29f0a6fec_28 e
example : tests check_a0f29f0a6fec_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第三十九条（节选）　逾期仍然不具备安全生产条件的，由安全生产监督管理部门提请县级以上人民政府决定责令停产整顿，
明示承办与办理环节
-/
def check_92ee84967417_39 : Rule :=
  ⟨"逾期仍然不具备安全生产条件的，", false, .department, "安全生产监督管理部门", .submission, "提请县级以上人民政府决定责令停产整顿"⟩
theorem rule_92ee84967417_39 (e : Evidence) :
    review check_92ee84967417_39 e = .matched ↔ confirmed check_92ee84967417_39 e :=
  matched_iff check_92ee84967417_39 e
example : tests check_92ee84967417_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文节选
第四十条（节选）　本条例应用中的具体问题由省人民政府建设行政管理部门负责解释。
明示承办与办理环节
-/
def check_37664d9b87a1_40 : Rule :=
  ⟨"本条例应用中的具体问题", false, .department, "省人民政府建设行政管理部门", .response, "负责解释"⟩
theorem rule_37664d9b87a1_40 (e : Evidence) :
    review check_37664d9b87a1_40 e = .matched ↔ confirmed check_37664d9b87a1_40 e :=
  matched_iff check_37664d9b87a1_40 e
example : tests check_37664d9b87a1_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青海省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285edfe21e12
原文节选
第三十条（节选）　本条例的具体应用问题由省工商行政管理机关负责解释。
明示承办与办理环节
-/
def check_0466b24a3275_30 : Rule :=
  ⟨"本条例的具体应用问题", false, .body, "省工商行政管理机关", .response, "负责解释"⟩
theorem rule_0466b24a3275_30 (e : Evidence) :
    review check_0466b24a3275_30 e = .matched ↔ confirmed check_0466b24a3275_30 e :=
  matched_iff check_0466b24a3275_30 e
example : tests check_0466b24a3275_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文节选
第四十四条（节选）　补选由村民委员会主持，
明示承办与办理环节
-/
def check_a93a589f7836_44 : Rule :=
  ⟨"补选", false, .committee, "村民委员会", .operation, "主持"⟩
theorem rule_a93a589f7836_44 (e : Evidence) :
    review check_a93a589f7836_44 e = .matched ↔ confirmed check_a93a589f7836_44 e :=
  matched_iff check_a93a589f7836_44 e
example : tests check_a93a589f7836_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《青海省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fad2a53bae
原文节选
第四十三条（节选）　本条例的具体应用问题由省人民政府负责解释。
明示承办与办理环节
-/
def check_36f94840e319_43 : Rule :=
  ⟨"本条例的具体应用问题", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_36f94840e319_43 (e : Evidence) :
    review check_36f94840e319_43 e = .matched ↔ confirmed check_36f94840e319_43 e :=
  matched_iff check_36f94840e319_43 e
example : tests check_36f94840e319_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青海省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa23013ae8
原文节选
第二十四条（节选）　对不履行本条例规定或者法制宣传教育考核不合格的单位，由司法行政部门责令限期改正；
明示承办与办理环节
-/
def check_f407cb3cd8e6_24 : Rule :=
  ⟨"对不履行本条例规定或者法制宣传教育考核不合格的单位，", false, .department, "司法行政部门", .order, "责令限期改正"⟩
theorem rule_f407cb3cd8e6_24 (e : Evidence) :
    review check_f407cb3cd8e6_24 e = .matched ↔ confirmed check_f407cb3cd8e6_24 e :=
  matched_iff check_f407cb3cd8e6_24 e
example : tests check_f407cb3cd8e6_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第十七条（节选）　产业园区的生态环境保护执法职责由所在地人民政府生态环境主管部门统一负责。
明示承办与办理环节
-/
def check_d11045ed66cf_17 : Rule :=
  ⟨"产业园区的生态环境保护执法职责", false, .department, "所在地人民政府生态环境主管部门", .operation, "统一负责"⟩
theorem rule_d11045ed66cf_17 (e : Evidence) :
    review check_d11045ed66cf_17 e = .matched ↔ confirmed check_d11045ed66cf_17 e :=
  matched_iff check_d11045ed66cf_17 e
example : tests check_d11045ed66cf_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第二十五条（节选）　县级以上人民政府未设立地质矿产主管部门的，采矿许可证的审批登记及颁发工作由其上一级地质矿产主管部门负责。
明示承办与办理环节
-/
def check_06a1ef19c08b_25 : Rule :=
  ⟨"县级以上人民政府未设立地质矿产主管部门的，采矿许可证的审批登记及颁发工作", false, .department, "其上一级地质矿产主管部门", .operation, "负责"⟩
theorem rule_06a1ef19c08b_25 (e : Evidence) :
    review check_06a1ef19c08b_25 e = .matched ↔ confirmed check_06a1ef19c08b_25 e :=
  matched_iff check_06a1ef19c08b_25 e
example : tests check_06a1ef19c08b_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第四十一条（节选）　转让探矿权、采矿权的，由具有审批权限的地质矿产主管部门审批。
明示承办与办理环节
-/
def check_06a1ef19c08b_41 : Rule :=
  ⟨"转让探矿权、采矿权的，", false, .department, "具有审批权限的地质矿产主管部门", .approval, "审批"⟩
theorem rule_06a1ef19c08b_41 (e : Evidence) :
    review check_06a1ef19c08b_41 e = .matched ↔ confirmed check_06a1ef19c08b_41 e :=
  matched_iff check_06a1ef19c08b_41 e
example : tests check_06a1ef19c08b_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第六十二条（节选）　本条例的具体应用问题由省地质矿产主管部门负责解释。
明示承办与办理环节
-/
def check_06a1ef19c08b_62 : Rule :=
  ⟨"本条例的具体应用问题", false, .department, "省地质矿产主管部门", .response, "负责解释"⟩
theorem rule_06a1ef19c08b_62 (e : Evidence) :
    review check_06a1ef19c08b_62 e = .matched ↔ confirmed check_06a1ef19c08b_62 e :=
  matched_iff check_06a1ef19c08b_62 e
example : tests check_06a1ef19c08b_62 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第四十一条（节选）　不按本条例的规定制定绿化规划或者未完成绿化任务的，由上级人民政府予以通报批评，
明示承办与办理环节
-/
def check_485e4db4bdc5_41 : Rule :=
  ⟨"不按本条例的规定制定绿化规划或者未完成绿化任务的，", false, .government, "上级人民政府", .publication, "予以通报批评"⟩
theorem rule_485e4db4bdc5_41 (e : Evidence) :
    review check_485e4db4bdc5_41 e = .matched ↔ confirmed check_485e4db4bdc5_41 e :=
  matched_iff check_485e4db4bdc5_41 e
example : tests check_485e4db4bdc5_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《青海省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe37ad830f0a
原文节选
第十八条（节选）　对涉及重大问题或者行政执法机关未执行行政执法监督督办函、意见书的，由行政执法监督机构提出处理建议，
明示承办与办理环节
-/
def check_5b672b06cc6b_18 : Rule :=
  ⟨"对涉及重大问题或者行政执法机关未执行行政执法监督督办函、意见书的，", false, .agency, "行政执法监督机构", .drafting, "提出处理建议"⟩
theorem rule_5b672b06cc6b_18 (e : Evidence) :
    review check_5b672b06cc6b_18 e = .matched ↔ confirmed check_5b672b06cc6b_18 e :=
  matched_iff check_5b672b06cc6b_18 e
example : tests check_5b672b06cc6b_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青海省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffadc140e9
原文节选
第三十条（节选）　人事部门违反本条例规定，办理超编人员录用、调配手续的，由机构编制工作部门建议有关人民政府或者监察机关撤销违法办理的手续，
明示承办与办理环节
-/
def check_889904a46535_30 : Rule :=
  ⟨"人事部门违反本条例规定，办理超编人员录用、调配手续的，", false, .agency, "机构", .drafting, "编制工作部门建议有关人民政府或者监察机关撤销违法办理的手续"⟩
theorem rule_889904a46535_30 (e : Evidence) :
    review check_889904a46535_30 e = .matched ↔ confirmed check_889904a46535_30 e :=
  matched_iff check_889904a46535_30 e
example : tests check_889904a46535_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青海省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174107d26975e40
原文节选
第二十五条（节选）　新建、改建、扩建饮用水水源工程应当符合水资源综合规划、水功能区划，编制建设项目水资源论证报告书，经有批准权的水行政主管部门审查通过后办理取水许可手续，由县级人民政府向社会公布，
明示承办与办理环节
-/
def check_138ffd036f79_25 : Rule :=
  ⟨"新建、改建、扩建饮用水水源工程应当符合水资源综合规划、水功能区划，编制建设项目水资源论证报告书，经有批准权的水行政主管部门审查通过后办理取水许可手续，", false, .government, "县级人民政府", .publication, "向社会公布"⟩
theorem rule_138ffd036f79_25 (e : Evidence) :
    review check_138ffd036f79_25 e = .matched ↔ confirmed check_138ffd036f79_25 e :=
  matched_iff check_138ffd036f79_25 e
example : tests check_138ffd036f79_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

end LocalLaw.Supplement
