import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《陕西省中小学保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842c6820240
原文节选
第二十条（节选）　违反本条例规定买卖、非法转让校舍、场地或者在校园内联建家属住宅以及外单位在校园内修建办公楼、家属住宅的，由教育行政主管部门责令学校限期收回；
明示承办与办理环节
-/
def check_4ad3348aae31_20 : Rule :=
  ⟨"违反本条例规定买卖、非法转让校舍、场地或者在校园内联建家属住宅以及外单位在校园内修建办公楼、家属住宅的，", false, .department, "教育行政主管部门", .order, "责令学校限期收回"⟩
theorem rule_4ad3348aae31_20 (e : Evidence) :
    review check_4ad3348aae31_20 e = .matched ↔ confirmed check_4ad3348aae31_20 e :=
  matched_iff check_4ad3348aae31_20 e
example : tests check_4ad3348aae31_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第四十九条（节选）　违反本条例第三十一条第三款规定，工程竣工后未及时清理平整施工现场的，由乡（镇）人民政府责令限期清理；
明示承办与办理环节
-/
def check_8cf4d2f42fa4_49 : Rule :=
  ⟨"违反本条例第三十一条第三款规定，工程竣工后未及时清理平整施工现场的，", false, .government, "乡（镇）人民政府", .order, "责令限期清理"⟩
theorem rule_8cf4d2f42fa4_49 (e : Evidence) :
    review check_8cf4d2f42fa4_49 e = .matched ↔ confirmed check_8cf4d2f42fa4_49 e :=
  matched_iff check_8cf4d2f42fa4_49 e
example : tests check_8cf4d2f42fa4_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第六条（节选）　每届乡镇人民代表大会第一次会议，在本届人民代表大会代表选举完成后的两个月内，由乡镇的上次人民代表大会主席团召集。
明示承办与办理环节
-/
def check_3a51a5bc3d4f_6 : Rule :=
  ⟨"每届乡镇人民代表大会第一次会议，在本届人民代表大会代表选举完成后的两个月内，", false, .presidium, "乡镇的上次人民代表大会主席团", .operation, "召集"⟩
theorem rule_3a51a5bc3d4f_6 (e : Evidence) :
    review check_3a51a5bc3d4f_6 e = .matched ↔ confirmed check_3a51a5bc3d4f_6 e :=
  matched_iff check_3a51a5bc3d4f_6 e
example : tests check_3a51a5bc3d4f_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《陕西省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a4574e13f00
原文节选
第九条（节选）　在常务委员会决定接受省人民检察院检察长的辞职后，由省人民检察院报经最高人民检察院检察长提请全国人民代表大会常务委员会批准。
明示承办与办理环节
-/
def check_c57462ae784f_9 : Rule :=
  ⟨"在常务委员会决定接受省人民检察院检察长的辞职后，", false, .procuratorate, "省人民检察院", .submission, "报经最高人民检察院检察长提请全国人民代表大会常务委员会批准"⟩
theorem rule_c57462ae784f_9 (e : Evidence) :
    review check_c57462ae784f_9 e = .matched ↔ confirmed check_c57462ae784f_9 e :=
  matched_iff check_c57462ae784f_9 e
example : tests check_c57462ae784f_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a4574e13f00
原文节选
第十八条（节选）　撤职案在提请表决前，被提出撤职的人员有权在常务委员会会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发常务委员会会议。
明示承办与办理环节
-/
def check_c57462ae784f_18 : Rule :=
  ⟨"撤职案在提请表决前，被提出撤职的人员有权在常务委员会会议上提出申辩意见，或者书面提出申辩意见，", false, .meeting, "主任会议", .decision, "决定印发常务委员会会议"⟩
theorem rule_c57462ae784f_18 (e : Evidence) :
    review check_c57462ae784f_18 e = .matched ↔ confirmed check_c57462ae784f_18 e :=
  matched_iff check_c57462ae784f_18 e
example : tests check_c57462ae784f_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a4574e13f00
原文节选
第二十条（节选）　省人民代表大会常务委员会组成人员、省人民代表大会专门委员会组成人员，辞去代表职务的请求被接受，或者代表职务被罢免，其常务委员会组成人员、专门委员会组成人员的职务相应终止或撤销，由常务委员会予以公告。
明示承办与办理环节
-/
def check_c57462ae784f_20 : Rule :=
  ⟨"省人民代表大会常务委员会组成人员、省人民代表大会专门委员会组成人员，辞去代表职务的请求被接受，或者代表职务被罢免，其常务委员会组成人员、专门委员会组成人员的职务相应终止或撤销，", false, .standing, "常务委员会", .publication, "予以公告"⟩
theorem rule_c57462ae784f_20 (e : Evidence) :
    review check_c57462ae784f_20 e = .matched ↔ confirmed check_c57462ae784f_20 e :=
  matched_iff check_c57462ae784f_20 e
example : tests check_c57462ae784f_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《陕西省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a4574e13f00
原文节选
第二十一条（节选）　无法使用电子表决器进行表决时，由主任会议决定采用其他表决方式。
明示承办与办理环节
-/
def check_c57462ae784f_21 : Rule :=
  ⟨"无法使用电子表决器进行表决时，", false, .meeting, "主任会议", .decision, "决定采用其他表决方式"⟩
theorem rule_c57462ae784f_21 (e : Evidence) :
    review check_c57462ae784f_21 e = .matched ↔ confirmed check_c57462ae784f_21 e :=
  matched_iff check_c57462ae784f_21 e
example : tests check_c57462ae784f_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a4574e13f00
原文节选
第二十四条（节选）　监票人由会议主持人在出席会议的常务委员会组成人员中提名，
明示承办与办理环节
-/
def check_c57462ae784f_24 : Rule :=
  ⟨"监票人", false, .meeting, "会议", .operation, "主持人在出席会议的常务委员会组成人员中提名"⟩
theorem rule_c57462ae784f_24 (e : Evidence) :
    review check_c57462ae784f_24 e = .matched ↔ confirmed check_c57462ae784f_24 e :=
  matched_iff check_c57462ae784f_24 e
example : tests check_c57462ae784f_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《陕西省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a4574e13f00
原文节选
第二十九条（节选）　常务委员会任免的国家机关工作人员，由常务委员会分别印发任免职通知。
明示承办与办理环节
-/
def check_c57462ae784f_29 : Rule :=
  ⟨"常务委员会任免的国家机关工作人员，", false, .standing, "常务委员会", .publication, "分别印发任免职通知"⟩
theorem rule_c57462ae784f_29 (e : Evidence) :
    review check_c57462ae784f_29 e = .matched ↔ confirmed check_c57462ae784f_29 e :=
  matched_iff check_c57462ae784f_29 e
example : tests check_c57462ae784f_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第五条（节选）　省人民代表大会会议由常务委员会召集。
明示承办与办理环节
-/
def check_39dd36ea59f5_5 : Rule :=
  ⟨"省人民代表大会会议", false, .standing, "常务委员会", .operation, "召集"⟩
theorem rule_39dd36ea59f5_5 (e : Evidence) :
    review check_39dd36ea59f5_5 e = .matched ↔ confirmed check_39dd36ea59f5_5 e :=
  matched_iff check_39dd36ea59f5_5 e
example : tests check_39dd36ea59f5_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第十一条（节选）　预备会议由常务委员会主持。
明示承办与办理环节
-/
def check_39dd36ea59f5_11 : Rule :=
  ⟨"预备会议", false, .standing, "常务委员会", .operation, "主持"⟩
theorem rule_39dd36ea59f5_11 (e : Evidence) :
    review check_39dd36ea59f5_11 e = .matched ↔ confirmed check_39dd36ea59f5_11 e :=
  matched_iff check_39dd36ea59f5_11 e
example : tests check_39dd36ea59f5_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第二十六条（节选）　对不列入会议议程的议案，由主席团决定，
明示承办与办理环节
-/
def check_39dd36ea59f5_26 : Rule :=
  ⟨"对不列入会议议程的议案，", false, .presidium, "主席团", .decision, "决定"⟩
theorem rule_39dd36ea59f5_26 (e : Evidence) :
    review check_39dd36ea59f5_26 e = .matched ↔ confirmed check_39dd36ea59f5_26 e :=
  matched_iff check_39dd36ea59f5_26 e
example : tests check_39dd36ea59f5_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第三十六条（节选）　选举结果，由会议主持人当场宣布。
明示承办与办理环节
-/
def check_39dd36ea59f5_36 : Rule :=
  ⟨"选举结果，", false, .meeting, "会议", .operation, "主持人当场宣布"⟩
theorem rule_39dd36ea59f5_36 (e : Evidence) :
    review check_39dd36ea59f5_36 e = .matched ↔ confirmed check_39dd36ea59f5_36 e :=
  matched_iff check_39dd36ea59f5_36 e
example : tests check_39dd36ea59f5_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第三十七条（节选）　省人民代表大会会议的选举办法，由大会全体会议通过。
明示承办与办理环节
-/
def check_39dd36ea59f5_37 : Rule :=
  ⟨"省人民代表大会会议的选举办法，", false, .meeting, "大会全体会议", .approval, "通过"⟩
theorem rule_39dd36ea59f5_37 (e : Evidence) :
    review check_39dd36ea59f5_37 e = .matched ↔ confirmed check_39dd36ea59f5_37 e :=
  matched_iff check_39dd36ea59f5_37 e
example : tests check_39dd36ea59f5_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第四十一条（节选）　罢免案提请大会全体会议表决前，被提出罢免的人员有权在主席团或者大会全体会议上提出申辩意见，或者书面提出申辩意见，由主席团印发会议。
明示承办与办理环节
-/
def check_39dd36ea59f5_41 : Rule :=
  ⟨"罢免案提请大会全体会议表决前，被提出罢免的人员有权在主席团或者大会全体会议上提出申辩意见，或者书面提出申辩意见，", false, .presidium, "主席团", .publication, "印发会议"⟩
theorem rule_39dd36ea59f5_41 (e : Evidence) :
    review check_39dd36ea59f5_41 e = .matched ↔ confirmed check_39dd36ea59f5_41 e :=
  matched_iff check_39dd36ea59f5_41 e
example : tests check_39dd36ea59f5_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第四十二条（节选）　常务委员会组成人员、专门委员会成员，辞去代表职务的请求被接受的，其常务委员会组成人员、专门委员会成员的职务相应终止，由常务委员会予以公告。
明示承办与办理环节
-/
def check_39dd36ea59f5_42 : Rule :=
  ⟨"常务委员会组成人员、专门委员会成员，辞去代表职务的请求被接受的，其常务委员会组成人员、专门委员会成员的职务相应终止，", false, .standing, "常务委员会", .publication, "予以公告"⟩
theorem rule_39dd36ea59f5_42 (e : Evidence) :
    review check_39dd36ea59f5_42 e = .matched ↔ confirmed check_39dd36ea59f5_42 e :=
  matched_iff check_39dd36ea59f5_42 e
example : tests check_39dd36ea59f5_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第四十六条（节选）　质询案以书面形式答复的，受质询机关的负责人应当签署，由主席团决定印发会议。
明示承办与办理环节
-/
def check_39dd36ea59f5_46 : Rule :=
  ⟨"质询案以书面形式答复的，受质询机关的负责人应当签署，", false, .presidium, "主席团", .decision, "决定印发会议"⟩
theorem rule_39dd36ea59f5_46 (e : Evidence) :
    review check_39dd36ea59f5_46 e = .matched ↔ confirmed check_39dd36ea59f5_46 e :=
  matched_iff check_39dd36ea59f5_46 e
example : tests check_39dd36ea59f5_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第五十七条（节选）　本条第一款规定选举和通过的人员在省人民代表大会会议期间辞职或者被罢免的，接受辞职或者罢免的决定，由省人民代表大会公布。
明示承办与办理环节
-/
def check_39dd36ea59f5_57 : Rule :=
  ⟨"本条第一款规定选举和通过的人员在省人民代表大会会议期间辞职或者被罢免的，接受辞职或者罢免的决定，", false, .assembly, "省人民代表大会", .publication, "公布"⟩
theorem rule_39dd36ea59f5_57 (e : Evidence) :
    review check_39dd36ea59f5_57 e = .matched ↔ confirmed check_39dd36ea59f5_57 e :=
  matched_iff check_39dd36ea59f5_57 e
example : tests check_39dd36ea59f5_57 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文节选
第四十七条（节选）　利用财政资金设立的科技项目的承担者未依照本条例规定提交科技报告、汇交科技成果和相关知识产权信息的，由组织实施项目的政府有关部门、管理机构责令改正；
明示承办与办理环节
-/
def check_5ca6a00e416d_47 : Rule :=
  ⟨"利用财政资金设立的科技项目的承担者未依照本条例规定提交科技报告、汇交科技成果和相关知识产权信息的，", false, .organization, "组织", .operation, "实施项目的政府有关部门、管理机构责令改正"⟩
theorem rule_5ca6a00e416d_47 (e : Evidence) :
    review check_5ca6a00e416d_47 e = .matched ↔ confirmed check_5ca6a00e416d_47 e :=
  matched_iff check_5ca6a00e416d_47 e
example : tests check_5ca6a00e416d_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第三十六条（节选）　县级行政机关未按本条例规定向上级行政机关提供公共信用信息的，由上级行政机关负责催报，
明示承办与办理环节
-/
def check_dc5012fa6e24_36 : Rule :=
  ⟨"县级行政机关未按本条例规定向上级行政机关提供公共信用信息的，", false, .body, "上级行政机关", .operation, "负责催报"⟩
theorem rule_dc5012fa6e24_36 (e : Evidence) :
    review check_dc5012fa6e24_36 e = .matched ↔ confirmed check_dc5012fa6e24_36 e :=
  matched_iff check_dc5012fa6e24_36 e
example : tests check_dc5012fa6e24_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第三十七条（节选）　〔公共组织提供信息责任〕行使管理公共事务职能的组织未按本条例规定提供公共信用信息的，由其行政主管机关负责催报，
明示承办与办理环节
-/
def check_dc5012fa6e24_37 : Rule :=
  ⟨"〔公共组织提供信息责任〕行使管理公共事务职能的组织未按本条例规定提供公共信用信息的，", false, .body, "其行政主管机关", .operation, "负责催报"⟩
theorem rule_dc5012fa6e24_37 (e : Evidence) :
    review check_dc5012fa6e24_37 e = .matched ↔ confirmed check_dc5012fa6e24_37 e :=
  matched_iff check_dc5012fa6e24_37 e
example : tests check_dc5012fa6e24_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第三十八条（节选）　〔违法披露责任〕行政机关、行使管理公共事务职能的组织披露公共信用信息时违反本条例规定的，由本级人民政府通报批评；
明示承办与办理环节
-/
def check_dc5012fa6e24_38 : Rule :=
  ⟨"〔违法披露责任〕行政机关、行使管理公共事务职能的组织披露公共信用信息时违反本条例规定的，", false, .government, "本级人民政府", .publication, "通报批评"⟩
theorem rule_dc5012fa6e24_38 (e : Evidence) :
    review check_dc5012fa6e24_38 e = .matched ↔ confirmed check_dc5012fa6e24_38 e :=
  matched_iff check_dc5012fa6e24_38 e
example : tests check_dc5012fa6e24_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第九条（节选）　申报省级历史文化名城、名镇、名村和传统村落，以及历史文化街区、历史地段应当符合本条例规定的条件，具体实施办法由省人民政府制定。
明示承办与办理环节
-/
def check_d3e0ed22b841_9 : Rule :=
  ⟨"申报省级历史文化名城、名镇、名村和传统村落，以及历史文化街区、历史地段应当符合本条例规定的条件，具体实施办法", false, .government, "省人民政府", .drafting, "制定"⟩
theorem rule_d3e0ed22b841_9 (e : Evidence) :
    review check_d3e0ed22b841_9 e = .matched ↔ confirmed check_d3e0ed22b841_9 e :=
  matched_iff check_d3e0ed22b841_9 e
example : tests check_d3e0ed22b841_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第三十三条（节选）　违反本办法规定，擅自改变土地用途的，由县级以上土地管理部门责令限期补办批准手续，
明示承办与办理环节
-/
def check_550fe6edd2e0_33 : Rule :=
  ⟨"违反本办法规定，擅自改变土地用途的，", false, .department, "县级以上土地管理部门", .order, "责令限期补办批准手续"⟩
theorem rule_550fe6edd2e0_33 (e : Evidence) :
    review check_550fe6edd2e0_33 e = .matched ↔ confirmed check_550fe6edd2e0_33 e :=
  matched_iff check_550fe6edd2e0_33 e
example : tests check_550fe6edd2e0_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第二十二条（节选）　省人民代表大会通过的地方性法规由主席团发布公告予以公布。
明示承办与办理环节
-/
def check_83bf6fcfef56_22 : Rule :=
  ⟨"省人民代表大会通过的地方性法规", false, .presidium, "主席团", .publication, "发布公告予以公布"⟩
theorem rule_83bf6fcfef56_22 (e : Evidence) :
    review check_83bf6fcfef56_22 e = .matched ↔ confirmed check_83bf6fcfef56_22 e :=
  matched_iff check_83bf6fcfef56_22 e
example : tests check_83bf6fcfef56_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第七十八条（节选）　设区的市地方性法规由设区的市人民代表大会常务委员会解释，
明示承办与办理环节
-/
def check_83bf6fcfef56_78 : Rule :=
  ⟨"设区的市地方性法规", false, .standing, "设区的市人民代表大会常务委员会", .response, "解释"⟩
theorem rule_83bf6fcfef56_78 (e : Evidence) :
    review check_83bf6fcfef56_78 e = .matched ↔ confirmed check_83bf6fcfef56_78 e :=
  matched_iff check_83bf6fcfef56_78 e
example : tests check_83bf6fcfef56_78 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第四十三条（节选）　因工程建设等人为活动引发或者可能引发地质灾害，需要实施避灾搬迁的，由县级以上人民政府组织搬迁，
明示承办与办理环节
-/
def check_370b732889c7_43 : Rule :=
  ⟨"因工程建设等人为活动引发或者可能引发地质灾害，需要实施避灾搬迁的，", false, .government, "县级以上人民政府", .operation, "组织搬迁"⟩
theorem rule_370b732889c7_43 (e : Evidence) :
    review check_370b732889c7_43 e = .matched ↔ confirmed check_370b732889c7_43 e :=
  matched_iff check_370b732889c7_43 e
example : tests check_370b732889c7_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第四十四条（节选）　临时便民摊点经营者违反本条例第十九条第二款规定，由城市公共空间主管部门责令改正，
明示承办与办理环节
-/
def check_36bb073df22f_44 : Rule :=
  ⟨"临时便民摊点经营者违反本条例第十九条第二款规定，", false, .department, "城市公共空间主管部门", .order, "责令改正"⟩
theorem rule_36bb073df22f_44 (e : Evidence) :
    review check_36bb073df22f_44 e = .matched ↔ confirmed check_36bb073df22f_44 e :=
  matched_iff check_36bb073df22f_44 e
example : tests check_36bb073df22f_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第二十二条（节选）　占用城市道路，应当向市政公用设施主管部门交纳城市道路占用费，城市道路占用费的收费标准，由省住房城乡建设主管部门提出申请，
明示承办与办理环节
-/
def check_791e915abcf8_22 : Rule :=
  ⟨"占用城市道路，应当向市政公用设施主管部门交纳城市道路占用费，城市道路占用费的收费标准，", false, .department, "省住房城乡建设主管部门", .drafting, "提出申请"⟩
theorem rule_791e915abcf8_22 (e : Evidence) :
    review check_791e915abcf8_22 e = .matched ↔ confirmed check_791e915abcf8_22 e :=
  matched_iff check_791e915abcf8_22 e
example : tests check_791e915abcf8_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第十二条（节选）　房地产开发项目建设应执行《房地产开发项目建设条件意见书》，勘察、设计、施工应由具有相应资质的单位承担，
明示承办与办理环节
-/
def check_08a127f5685d_12 : Rule :=
  ⟨"房地产开发项目建设应执行《房地产开发项目建设条件意见书》，勘察、设计、施工应", false, .unit, "具有相应资质的单位", .operation, "承担"⟩
theorem rule_08a127f5685d_12 (e : Evidence) :
    review check_08a127f5685d_12 e = .matched ↔ confirmed check_08a127f5685d_12 e :=
  matched_iff check_08a127f5685d_12 e
example : tests check_08a127f5685d_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第四十四条（节选）　违反本条例第七条规定，未取得资质证书擅自进行房地产开发或超资质进行开发的，由县级以上建设行政主管部门责令停止开发，
明示承办与办理环节
-/
def check_08a127f5685d_44 : Rule :=
  ⟨"违反本条例第七条规定，未取得资质证书擅自进行房地产开发或超资质进行开发的，", false, .department, "县级以上建设行政主管部门", .order, "责令停止开发"⟩
theorem rule_08a127f5685d_44 (e : Evidence) :
    review check_08a127f5685d_44 e = .matched ↔ confirmed check_08a127f5685d_44 e :=
  matched_iff check_08a127f5685d_44 e
example : tests check_08a127f5685d_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第四十六条（节选）　违反本条例第十七条规定，未取得商品房预售许可证，擅自预售商品房的，由县级以上房产管理部门责令停止销售活动，
明示承办与办理环节
-/
def check_08a127f5685d_46 : Rule :=
  ⟨"违反本条例第十七条规定，未取得商品房预售许可证，擅自预售商品房的，", false, .department, "县级以上房产管理部门", .order, "责令停止销售活动"⟩
theorem rule_08a127f5685d_46 (e : Evidence) :
    review check_08a127f5685d_46 e = .matched ↔ confirmed check_08a127f5685d_46 e :=
  matched_iff check_08a127f5685d_46 e
example : tests check_08a127f5685d_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第五十条（节选）　违反本条例第四十二条规定，未取得资格证书进行房地产价格评估活动的，由县级以上房产管理部门责令停止活动，
明示承办与办理环节
-/
def check_08a127f5685d_50 : Rule :=
  ⟨"违反本条例第四十二条规定，未取得资格证书进行房地产价格评估活动的，", false, .department, "县级以上房产管理部门", .order, "责令停止活动"⟩
theorem rule_08a127f5685d_50 (e : Evidence) :
    review check_08a127f5685d_50 e = .matched ↔ confirmed check_08a127f5685d_50 e :=
  matched_iff check_08a127f5685d_50 e
example : tests check_08a127f5685d_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第五十三条（节选）　违反本条例有关工商管理、广告、物价、税收等规定的，由有关主管部门依法处理。
明示承办与办理环节
-/
def check_08a127f5685d_53 : Rule :=
  ⟨"违反本条例有关工商管理、广告、物价、税收等规定的，", false, .department, "有关主管部门", .response, "依法处理"⟩
theorem rule_08a127f5685d_53 (e : Evidence) :
    review check_08a127f5685d_53 e = .matched ↔ confirmed check_08a127f5685d_53 e :=
  matched_iff check_08a127f5685d_53 e
example : tests check_08a127f5685d_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500e50dd0c04
原文节选
第三十六条（节选）　管辖权发生争议的，由设区的市城市管理综合执法主管部门指定管辖。
明示承办与办理环节
-/
def check_472d861e4bd9_36 : Rule :=
  ⟨"管辖权发生争议的，", false, .department, "设区的市城市管理综合执法主管部门", .decision, "指定管辖"⟩
theorem rule_472d861e4bd9_36 (e : Evidence) :
    review check_472d861e4bd9_36 e = .matched ↔ confirmed check_472d861e4bd9_36 e :=
  matched_iff check_472d861e4bd9_36 e
example : tests check_472d861e4bd9_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第九条（节选）　随着职工个人缴费比例的增长，企业缴费比例应当根据养老保险的实际承受能力适当下调，具体办法由省人民政府制定。
明示承办与办理环节
-/
def check_2445d4f8a228_9 : Rule :=
  ⟨"随着职工个人缴费比例的增长，企业缴费比例应当根据养老保险的实际承受能力适当下调，具体办法", false, .government, "省人民政府", .drafting, "制定"⟩
theorem rule_2445d4f8a228_9 (e : Evidence) :
    review check_2445d4f8a228_9 e = .matched ↔ confirmed check_2445d4f8a228_9 e :=
  matched_iff check_2445d4f8a228_9 e
example : tests check_2445d4f8a228_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第四十四条（节选）　对已参加基本养老保险，无故不缴纳基本养老保险费的，由劳动行政部门责令其限期缴纳；
明示承办与办理环节
-/
def check_2445d4f8a228_44 : Rule :=
  ⟨"对已参加基本养老保险，无故不缴纳基本养老保险费的，", false, .department, "劳动行政部门", .order, "责令其限期缴纳"⟩
theorem rule_2445d4f8a228_44 (e : Evidence) :
    review check_2445d4f8a228_44 e = .matched ↔ confirmed check_2445d4f8a228_44 e :=
  matched_iff check_2445d4f8a228_44 e
example : tests check_2445d4f8a228_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第五十二条（节选）　原经国务院批准实行职工养老保险基金行业统筹的企业，纳入省级统筹后，与本条例衔接的具体办法由省人民政府制定。
明示承办与办理环节
-/
def check_2445d4f8a228_52 : Rule :=
  ⟨"原经国务院批准实行职工养老保险基金行业统筹的企业，纳入省级统筹后，与本条例衔接的具体办法", false, .government, "省人民政府", .drafting, "制定"⟩
theorem rule_2445d4f8a228_52 (e : Evidence) :
    review check_2445d4f8a228_52 e = .matched ↔ confirmed check_2445d4f8a228_52 e :=
  matched_iff check_2445d4f8a228_52 e
example : tests check_2445d4f8a228_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第五十三条（节选）　本条例实施中的具体应用问题，由省劳动行政部门负责解释。
明示承办与办理环节
-/
def check_2445d4f8a228_53 : Rule :=
  ⟨"本条例实施中的具体应用问题，", false, .department, "省劳动行政部门", .response, "负责解释"⟩
theorem rule_2445d4f8a228_53 (e : Evidence) :
    review check_2445d4f8a228_53 e = .matched ↔ confirmed check_2445d4f8a228_53 e :=
  matched_iff check_2445d4f8a228_53 e
example : tests check_2445d4f8a228_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文节选
第三十八条（节选）　违反本条例第三十条规定，擅自砍伐树木的，由城镇绿化主管部门责令补植，
明示承办与办理环节
-/
def check_71781dd3b785_38 : Rule :=
  ⟨"违反本条例第三十条规定，擅自砍伐树木的，", false, .department, "城镇绿化主管部门", .order, "责令补植"⟩
theorem rule_71781dd3b785_38 (e : Evidence) :
    review check_71781dd3b785_38 e = .matched ↔ confirmed check_71781dd3b785_38 e :=
  matched_iff check_71781dd3b785_38 e
example : tests check_71781dd3b785_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434c08bba0020
原文节选
第八条（节选）　居民委员会任期届满时，应当在基层人民政府或者它的派出机关的指导下，由上届居民委员会召集居民会议产生选举委员会。
明示承办与办理环节
-/
def check_2d59d7ef1b29_8 : Rule :=
  ⟨"居民委员会任期届满时，应当在基层人民政府或者它的派出机关的指导下，", false, .committee, "上届居民委员会", .operation, "召集居民会议产生选举委员会"⟩
theorem rule_2d59d7ef1b29_8 (e : Evidence) :
    review check_2d59d7ef1b29_8 e = .matched ↔ confirmed check_2d59d7ef1b29_8 e :=
  matched_iff check_2d59d7ef1b29_8 e
example : tests check_2d59d7ef1b29_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第七十条（节选）　评标委员会成员应当回避而未主动回避的，由行政监督部门取消其担任评标委员会成员的资格，
明示承办与办理环节
-/
def check_cea0dbc5abea_70 : Rule :=
  ⟨"评标委员会成员应当回避而未主动回避的，", false, .department, "行政监督部门", .response, "取消其担任评标委员会成员的资格"⟩
theorem rule_cea0dbc5abea_70 (e : Evidence) :
    review check_cea0dbc5abea_70 e = .matched ↔ confirmed check_cea0dbc5abea_70 e :=
  matched_iff check_cea0dbc5abea_70 e
example : tests check_cea0dbc5abea_70 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第十六条（节选）　依照《母婴保健法》规定施行终止妊娠或者结扎手术的，其手术费用由县级人民政府负责解决。
明示承办与办理环节
-/
def check_9bcc500c60e1_16 : Rule :=
  ⟨"依照《母婴保健法》规定施行终止妊娠或者结扎手术的，其手术费用", false, .government, "县级人民政府", .response, "负责解决"⟩
theorem rule_9bcc500c60e1_16 (e : Evidence) :
    review check_9bcc500c60e1_16 e = .matched ↔ confirmed check_9bcc500c60e1_16 e :=
  matched_iff check_9bcc500c60e1_16 e
example : tests check_9bcc500c60e1_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第三十一条（节选）　征收、征用或者使用草原七十公顷以下的，由省草原行政主管部门审核。
明示承办与办理环节
-/
def check_f7d01ea47b07_31 : Rule :=
  ⟨"征收、征用或者使用草原七十公顷以下的，", false, .department, "省草原行政主管部门", .approval, "审核"⟩
theorem rule_f7d01ea47b07_31 (e : Evidence) :
    review check_f7d01ea47b07_31 e = .matched ↔ confirmed check_f7d01ea47b07_31 e :=
  matched_iff check_f7d01ea47b07_31 e
example : tests check_f7d01ea47b07_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文节选
第二十条（节选）　地方标准项目未按时完成起草任务的，由本级标准化行政主管部门公告终止项目。
明示承办与办理环节
-/
def check_68fd06760ad0_20 : Rule :=
  ⟨"地方标准项目未按时完成起草任务的，", false, .department, "本级标准化行政主管部门", .publication, "公告终止项目"⟩
theorem rule_68fd06760ad0_20 (e : Evidence) :
    review check_68fd06760ad0_20 e = .matched ↔ confirmed check_68fd06760ad0_20 e :=
  matched_iff check_68fd06760ad0_20 e
example : tests check_68fd06760ad0_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文节选
第四十四条（节选）　企业违反本条例第三十条第三款、第四款规定，由县级以上标准化行政主管部门责令限期改正；
明示承办与办理环节
-/
def check_68fd06760ad0_44 : Rule :=
  ⟨"企业违反本条例第三十条第三款、第四款规定，", false, .department, "县级以上标准化行政主管部门", .order, "责令限期改正"⟩
theorem rule_68fd06760ad0_44 (e : Evidence) :
    review check_68fd06760ad0_44 e = .matched ↔ confirmed check_68fd06760ad0_44 e :=
  matched_iff check_68fd06760ad0_44 e
example : tests check_68fd06760ad0_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文节选
第三条（节选）　本条例所称基础测绘成果，是指公共财政投入并由测绘地理信息主管部门组织实施所形成的基础性、公益性测绘成果。
明示承办与办理环节
-/
def check_089c427b2d2f_3 : Rule :=
  ⟨"本条例所称基础测绘成果，是指公共财政投入并", false, .department, "测绘地理信息主管部门", .operation, "组织实施所形成的基础性、公益性测绘成果"⟩
theorem rule_089c427b2d2f_3 (e : Evidence) :
    review check_089c427b2d2f_3 e = .matched ↔ confirmed check_089c427b2d2f_3 e :=
  matched_iff check_089c427b2d2f_3 e
example : tests check_089c427b2d2f_3 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第五十五条（节选）　违反本条例规定，降低测绘资质等级、暂扣测绘资质证书、吊销测绘资质证书的行政处罚，属于省测绘地理信息主管部门颁发的测绘资质证书的，由省测绘地理信息主管部门决定；
明示承办与办理环节
-/
def check_e5abfe534a05_55 : Rule :=
  ⟨"违反本条例规定，降低测绘资质等级、暂扣测绘资质证书、吊销测绘资质证书的行政处罚，属于省测绘地理信息主管部门颁发的测绘资质证书的，", false, .department, "省测绘地理信息主管部门", .decision, "决定"⟩
theorem rule_e5abfe534a05_55 (e : Evidence) :
    review check_e5abfe534a05_55 e = .matched ↔ confirmed check_e5abfe534a05_55 e :=
  matched_iff check_e5abfe534a05_55 e
example : tests check_e5abfe534a05_55 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第三十三条（节选）　渭河水量分配方案由省水行政主管部门制定，
明示承办与办理环节
-/
def check_872bf1468634_33 : Rule :=
  ⟨"渭河水量分配方案", false, .department, "省水行政主管部门", .drafting, "制定"⟩
theorem rule_872bf1468634_33 (e : Evidence) :
    review check_872bf1468634_33 e = .matched ↔ confirmed check_872bf1468634_33 e :=
  matched_iff check_872bf1468634_33 e
example : tests check_872bf1468634_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第四十五条（节选）　因重大自然灾害造成湿地破坏，以及湿地修复责任主体灭失或者无法确定的，由县级以上人民政府组织实施修复。
明示承办与办理环节
-/
def check_ec8e9484c4d5_45 : Rule :=
  ⟨"因重大自然灾害造成湿地破坏，以及湿地修复责任主体灭失或者无法确定的，", false, .government, "县级以上人民政府", .operation, "组织实施修复"⟩
theorem rule_ec8e9484c4d5_45 (e : Evidence) :
    review check_ec8e9484c4d5_45 e = .matched ↔ confirmed check_ec8e9484c4d5_45 e :=
  matched_iff check_ec8e9484c4d5_45 e
example : tests check_ec8e9484c4d5_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第三十五条（节选）　省人民政府自然资源行政主管部门登记发证的探矿权和省、市（地区）、县（市、区）人民政府自然资源行政主管部门登记发证的采矿权的转让，由省人民政府自然资源行政主管部门统一审批。
明示承办与办理环节
-/
def check_eca64a133a9b_35 : Rule :=
  ⟨"省人民政府自然资源行政主管部门登记发证的探矿权和省、市（地区）、县（市、区）人民政府自然资源行政主管部门登记发证的采矿权的转让，", false, .department, "省人民政府自然资源行政主管部门", .approval, "统一审批"⟩
theorem rule_eca64a133a9b_35 (e : Evidence) :
    review check_eca64a133a9b_35 e = .matched ↔ confirmed check_eca64a133a9b_35 e :=
  matched_iff check_eca64a133a9b_35 e
example : tests check_eca64a133a9b_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第五十五条（节选）　违反本条例规定不按期缴纳应缴费用的，由县级以上人民政府税务部门责令限期缴纳，
明示承办与办理环节
-/
def check_eca64a133a9b_55 : Rule :=
  ⟨"违反本条例规定不按期缴纳应缴费用的，", false, .department, "县级以上人民政府税务部门", .order, "责令限期缴纳"⟩
theorem rule_eca64a133a9b_55 (e : Evidence) :
    review check_eca64a133a9b_55 e = .matched ↔ confirmed check_eca64a133a9b_55 e :=
  matched_iff check_eca64a133a9b_55 e
example : tests check_eca64a133a9b_55 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文节选
第三十四条（节选）　涉嫌犯罪的，由司法机关依法处理。
明示承办与办理环节
-/
def check_3a6329e2eed0_34 : Rule :=
  ⟨"涉嫌犯罪的，", false, .body, "司法机关", .response, "依法处理"⟩
theorem rule_3a6329e2eed0_34 (e : Evidence) :
    review check_3a6329e2eed0_34 e = .matched ↔ confirmed check_3a6329e2eed0_34 e :=
  matched_iff check_3a6329e2eed0_34 e
example : tests check_3a6329e2eed0_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第十五条（节选）　未设置信报箱的，由邮政管理部门责令限期设置；
明示承办与办理环节
-/
def check_1dd78c77459d_15 : Rule :=
  ⟨"未设置信报箱的，", false, .department, "邮政管理部门", .order, "责令限期设置"⟩
theorem rule_1dd78c77459d_15 (e : Evidence) :
    review check_1dd78c77459d_15 e = .matched ↔ confirmed check_1dd78c77459d_15 e :=
  matched_iff check_1dd78c77459d_15 e
example : tests check_1dd78c77459d_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第六条（节选）　县级以上人民政府抗震救灾指挥机构负责统一领导、指挥和协调本行政区域的抗震救灾工作，日常工作由应急管理部门承担。
明示承办与办理环节
-/
def check_0e4ea36d8450_6 : Rule :=
  ⟨"县级以上人民政府抗震救灾指挥机构负责统一领导、指挥和协调本行政区域的抗震救灾工作，日常工作", false, .department, "应急管理部门", .operation, "承担"⟩
theorem rule_0e4ea36d8450_6 (e : Evidence) :
    review check_0e4ea36d8450_6 e = .matched ↔ confirmed check_0e4ea36d8450_6 e :=
  matched_iff check_0e4ea36d8450_6 e
example : tests check_0e4ea36d8450_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第五十条（节选）　已取得许可证或登记卡的食品小作坊、小餐饮和食品摊贩在检查中发现不符合本条例规定条件，继续从事食品生产经营的，由县级以上市场监督管理部门责令停产停业，
明示承办与办理环节
-/
def check_24bcf4fbd2f5_50 : Rule :=
  ⟨"已取得许可证或登记卡的食品小作坊、小餐饮和食品摊贩在检查中发现不符合本条例规定条件，继续从事食品生产经营的，", false, .department, "县级以上市场监督管理部门", .order, "责令停产停业"⟩
theorem rule_24bcf4fbd2f5_50 (e : Evidence) :
    review check_24bcf4fbd2f5_50 e = .matched ↔ confirmed check_24bcf4fbd2f5_50 e :=
  matched_iff check_24bcf4fbd2f5_50 e
example : tests check_24bcf4fbd2f5_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第五十六条（节选）　食品小作坊、小餐饮和食品摊贩在一年内累计三次因违反本条例规定受到责令停产停业、吊销许可证以外处罚的，由县级以上市场监督管理部门责令停产停业，
明示承办与办理环节
-/
def check_24bcf4fbd2f5_56 : Rule :=
  ⟨"食品小作坊、小餐饮和食品摊贩在一年内累计三次因违反本条例规定受到责令停产停业、吊销许可证以外处罚的，", false, .department, "县级以上市场监督管理部门", .order, "责令停产停业"⟩
theorem rule_24bcf4fbd2f5_56 (e : Evidence) :
    review check_24bcf4fbd2f5_56 e = .matched ↔ confirmed check_24bcf4fbd2f5_56 e :=
  matched_iff check_24bcf4fbd2f5_56 e
example : tests check_24bcf4fbd2f5_56 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文节选
第三十五条（节选）　情节严重的，责令停产停业，由县级以上盐业主管部门提请省盐业主管部门吊销食盐定点生产企业证书或者食盐定点批发企业证书。
明示承办与办理环节
-/
def check_3dbf31db2e1d_35 : Rule :=
  ⟨"情节严重的，责令停产停业，", false, .department, "县级以上盐业主管部门", .submission, "提请省盐业主管部门吊销食盐定点生产企业证书或者食盐定点批发企业证书"⟩
theorem rule_3dbf31db2e1d_35 (e : Evidence) :
    review check_3dbf31db2e1d_35 e = .matched ↔ confirmed check_3dbf31db2e1d_35 e :=
  matched_iff check_3dbf31db2e1d_35 e
example : tests check_3dbf31db2e1d_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文节选
第十三条（节选）　乡（镇）、村饮用水水源，由所在地乡（镇）人民政府提出意见，
明示承办与办理环节
-/
def check_0d6822fc71dd_13 : Rule :=
  ⟨"乡（镇）、村饮用水水源，", false, .government, "所在地乡（镇）人民政府", .drafting, "提出意见"⟩
theorem rule_0d6822fc71dd_13 (e : Evidence) :
    review check_0d6822fc71dd_13 e = .matched ↔ confirmed check_0d6822fc71dd_13 e :=
  matched_iff check_0d6822fc71dd_13 e
example : tests check_0d6822fc71dd_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第二十七条（节选）　省级高新技术产业开发区的设立，由所在地设区的市人民政府提出申请，
明示承办与办理环节
-/
def check_28b65dc24aef_27 : Rule :=
  ⟨"省级高新技术产业开发区的设立，", false, .government, "所在地设区的市人民政府", .drafting, "提出申请"⟩
theorem rule_28b65dc24aef_27 (e : Evidence) :
    review check_28b65dc24aef_27 e = .matched ↔ confirmed check_28b65dc24aef_27 e :=
  matched_iff check_28b65dc24aef_27 e
example : tests check_28b65dc24aef_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
