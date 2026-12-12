import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第四十四条（节选）　乡镇人民代表大会主席、副主席的代表职务被罢免的，其主席、副主席的职务相应撤销，由主席团予以公告。
明示承办与办理环节
-/
def check_c2c6ff74b783_44 : Rule :=
  ⟨"乡镇人民代表大会主席、副主席的代表职务被罢免的，其主席、副主席的职务相应撤销，", false, .presidium, "主席团", .publication, "予以公告"⟩
theorem rule_c2c6ff74b783_44 (e : Evidence) :
    review check_c2c6ff74b783_44 e = .matched ↔ confirmed check_c2c6ff74b783_44 e :=
  matched_iff check_c2c6ff74b783_44 e
example : tests check_c2c6ff74b783_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《安徽省人民代表大会及其常务委员会会议公民旁听办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bea140abc
原文节选
第七条（节选）　《旁听须知》由省人大常委会办公厅制定。
明示承办与办理环节
-/
def check_0d81353fb96d_7 : Rule :=
  ⟨"《旁听须知》", false, .office, "省人大常委会办公厅", .drafting, "制定"⟩
theorem rule_0d81353fb96d_7 (e : Evidence) :
    review check_0d81353fb96d_7 e = .matched ↔ confirmed check_0d81353fb96d_7 e :=
  matched_iff check_0d81353fb96d_7 e
example : tests check_0d81353fb96d_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省人民代表大会及其常务委员会会议公民旁听办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bea140abc
原文节选
第九条（节选）　本办法具体应用中的问题由省人大常委会法制工作委员会解释。
明示承办与办理环节
-/
def check_0d81353fb96d_9 : Rule :=
  ⟨"本办法具体应用中的问题", false, .committee, "省人大常委会法制工作委员会", .response, "解释"⟩
theorem rule_0d81353fb96d_9 (e : Evidence) :
    review check_0d81353fb96d_9 e = .matched ↔ confirmed check_0d81353fb96d_9 e :=
  matched_iff check_0d81353fb96d_9 e
example : tests check_0d81353fb96d_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第三十二条（节选）　专门委员会或者工作委员会对法规草案的重要问题意见不一致的，法制委员会应当进行协调，经协调后仍不一致的，应当向主任会议报告，由主任会议作出处理决定。
明示承办与办理环节
-/
def check_f6f074ff7291_32 : Rule :=
  ⟨"专门委员会或者工作委员会对法规草案的重要问题意见不一致的，法制委员会应当进行协调，经协调后仍不一致的，应当向主任会议报告，", false, .meeting, "主任会议", .decision, "作出处理决定"⟩
theorem rule_f6f074ff7291_32 (e : Evidence) :
    review check_f6f074ff7291_32 e = .matched ↔ confirmed check_f6f074ff7291_32 e :=
  matched_iff check_f6f074ff7291_32 e
example : tests check_f6f074ff7291_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第五十八条（节选）　报请批准的法规经省人民代表大会常务委员会批准后，由制定机关公布施行，
明示承办与办理环节
-/
def check_f6f074ff7291_58 : Rule :=
  ⟨"报请批准的法规经省人民代表大会常务委员会批准后，", false, .body, "制定机关", .publication, "公布施行"⟩
theorem rule_f6f074ff7291_58 (e : Evidence) :
    review check_f6f074ff7291_58 e = .matched ↔ confirmed check_f6f074ff7291_58 e :=
  matched_iff check_f6f074ff7291_58 e
example : tests check_f6f074ff7291_58 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第五十九条（节选）　省人民代表大会及其常务委员会制定的法规，由省人民代表大会常务委员会解释。
明示承办与办理环节
-/
def check_f6f074ff7291_59 : Rule :=
  ⟨"省人民代表大会及其常务委员会制定的法规，", false, .standing, "省人民代表大会常务委员会", .response, "解释"⟩
theorem rule_f6f074ff7291_59 (e : Evidence) :
    review check_f6f074ff7291_59 e = .matched ↔ confirmed check_f6f074ff7291_59 e :=
  matched_iff check_f6f074ff7291_59 e
example : tests check_f6f074ff7291_59 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第六十四条（节选）　设区的市制定的地方性法规，由该市的人民代表大会常务委员会解释，
明示承办与办理环节
-/
def check_f6f074ff7291_64 : Rule :=
  ⟨"设区的市制定的地方性法规，", false, .standing, "该市的人民代表大会常务委员会", .response, "解释"⟩
theorem rule_f6f074ff7291_64 (e : Evidence) :
    review check_f6f074ff7291_64 e = .matched ↔ confirmed check_f6f074ff7291_64 e :=
  matched_iff check_f6f074ff7291_64 e
example : tests check_f6f074ff7291_64 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省人民代表大会常务委员会听取和审议专项工作报告及满意度测评办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df26841dfe
原文节选
第十六条（节选）　测评结果由会议主持人当场公布。
明示承办与办理环节
-/
def check_00c214b84e8b_16 : Rule :=
  ⟨"测评结果", false, .meeting, "会议", .operation, "主持人当场公布"⟩
theorem rule_00c214b84e8b_16 (e : Evidence) :
    review check_00c214b84e8b_16 e = .matched ↔ confirmed check_00c214b84e8b_16 e :=
  matched_iff check_00c214b84e8b_16 e
example : tests check_00c214b84e8b_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《安徽省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975214eb6b3a11
原文节选
第二十二条（节选）　必要时，也可以由联组会议审议。
可选承办与办理环节
-/
def check_2ae63ddb6c9a_22 : Rule :=
  ⟨"必要时，也可以", true, .meeting, "联组会议", .approval, "审议"⟩
theorem rule_2ae63ddb6c9a_22 (e : Evidence) :
    review check_2ae63ddb6c9a_22 e = .matched ↔ confirmed check_2ae63ddb6c9a_22 e :=
  matched_iff check_2ae63ddb6c9a_22 e
example : tests check_2ae63ddb6c9a_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .unused, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《安徽省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975214eb6b3a11
原文节选
第三十一条（节选）　表决结果由会议主持人当场宣布。
明示承办与办理环节
-/
def check_2ae63ddb6c9a_31 : Rule :=
  ⟨"表决结果", false, .meeting, "会议", .operation, "主持人当场宣布"⟩
theorem rule_2ae63ddb6c9a_31 (e : Evidence) :
    review check_2ae63ddb6c9a_31 e = .matched ↔ confirmed check_2ae63ddb6c9a_31 e :=
  matched_iff check_2ae63ddb6c9a_31 e
example : tests check_2ae63ddb6c9a_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第八条（节选）　省人民代表大会会议由省人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_718df954bca4_8 : Rule :=
  ⟨"省人民代表大会会议", false, .standing, "省人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_718df954bca4_8 (e : Evidence) :
    review check_718df954bca4_8 e = .matched ↔ confirmed check_718df954bca4_8 e :=
  matched_iff check_718df954bca4_8 e
example : tests check_718df954bca4_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第三十七条（节选）　列入会议议程的代表议案，由主席团提交各代表团进行审议，
明示承办与办理环节
-/
def check_718df954bca4_37 : Rule :=
  ⟨"列入会议议程的代表议案，", false, .presidium, "主席团", .submission, "提交各代表团进行审议"⟩
theorem rule_718df954bca4_37 (e : Evidence) :
    review check_718df954bca4_37 e = .matched ↔ confirmed check_718df954bca4_37 e :=
  matched_iff check_718df954bca4_37 e
example : tests check_718df954bca4_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第五十九条（节选）　省人民代表大会会议选举的具体办法，由大会全体会议通过。
明示承办与办理环节
-/
def check_718df954bca4_59 : Rule :=
  ⟨"省人民代表大会会议选举的具体办法，", false, .meeting, "大会全体会议", .approval, "通过"⟩
theorem rule_718df954bca4_59 (e : Evidence) :
    review check_718df954bca4_59 e = .matched ↔ confirmed check_718df954bca4_59 e :=
  matched_iff check_718df954bca4_59 e
example : tests check_718df954bca4_59 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第六十四条（节选）　省人民代表大会常务委员会组成人员、专门委员会组成人员，辞去代表职务的请求被接受的，其省人民代表大会常务委员会组成人员、专门委员会组成人员的职务相应终止，由省人民代表大会常务委员会予以公告。
明示承办与办理环节
-/
def check_718df954bca4_64 : Rule :=
  ⟨"省人民代表大会常务委员会组成人员、专门委员会组成人员，辞去代表职务的请求被接受的，其省人民代表大会常务委员会组成人员、专门委员会组成人员的职务相应终止，", false, .standing, "省人民代表大会常务委员会", .publication, "予以公告"⟩
theorem rule_718df954bca4_64 (e : Evidence) :
    review check_718df954bca4_64 e = .matched ↔ confirmed check_718df954bca4_64 e :=
  matched_iff check_718df954bca4_64 e
example : tests check_718df954bca4_64 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第六十八条（节选）　质询案以书面答复的，受质询机关的负责人应当签署，由主席团印发会议或者印发提质询案的代表。
明示承办与办理环节
-/
def check_718df954bca4_68 : Rule :=
  ⟨"质询案以书面答复的，受质询机关的负责人应当签署，", false, .presidium, "主席团", .publication, "印发会议或者印发提质询案的代表"⟩
theorem rule_718df954bca4_68 (e : Evidence) :
    review check_718df954bca4_68 e = .matched ↔ confirmed check_718df954bca4_68 e :=
  matched_iff check_718df954bca4_68 e
example : tests check_718df954bca4_68 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第五十条（节选）　政府有关部门及其工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊的，由有关机关依法处理。
明示承办与办理环节
-/
def check_a57eea822575_50 : Rule :=
  ⟨"政府有关部门及其工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊的，", false, .body, "有关机关", .response, "依法处理"⟩
theorem rule_a57eea822575_50 (e : Evidence) :
    review check_a57eea822575_50 e = .matched ↔ confirmed check_a57eea822575_50 e :=
  matched_iff check_a57eea822575_50 e
example : tests check_a57eea822575_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文节选
第十五条（节选）　符合条件的，由省人民政府予以认定，
明示承办与办理环节
-/
def check_83b51928d353_15 : Rule :=
  ⟨"符合条件的，", false, .government, "省人民政府", .decision, "予以认定"⟩
theorem rule_83b51928d353_15 (e : Evidence) :
    review check_83b51928d353_15 e = .matched ↔ confirmed check_83b51928d353_15 e :=
  matched_iff check_83b51928d353_15 e
example : tests check_83b51928d353_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dde477d5b
原文节选
第二十一条（节选）　本条例具体运用中的问题由省绿化委员会负责解释。
明示承办与办理环节
-/
def check_79391f39f5c7_21 : Rule :=
  ⟨"本条例具体运用中的问题", false, .committee, "省绿化委员会", .response, "负责解释"⟩
theorem rule_79391f39f5c7_21 (e : Evidence) :
    review check_79391f39f5c7_21 e = .matched ↔ confirmed check_79391f39f5c7_21 e :=
  matched_iff check_79391f39f5c7_21 e
example : tests check_79391f39f5c7_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ececb3b0308ca
原文节选
第二十四条（节选）　有关环境监测机构应当加强对农田灌溉水质和渔业水体的监测，发现水质不符合农田灌溉水质标准和渔业水质标准的，应当及时报告本级人民政府，并通报农业行政主管部门和渔业部门，由县级以上人民政府责令排污单位限期治理。
明示承办与办理环节
-/
def check_41386f0ad75b_24 : Rule :=
  ⟨"有关环境监测机构应当加强对农田灌溉水质和渔业水体的监测，发现水质不符合农田灌溉水质标准和渔业水质标准的，应当及时报告本级人民政府，并通报农业行政主管部门和渔业部门，", false, .government, "县级以上人民政府", .order, "责令排污单位限期治理"⟩
theorem rule_41386f0ad75b_24 (e : Evidence) :
    review check_41386f0ad75b_24 e = .matched ↔ confirmed check_41386f0ad75b_24 e :=
  matched_iff check_41386f0ad75b_24 e
example : tests check_41386f0ad75b_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文节选
第四十四条（节选）　违反本条例第二十三条第二款规定，农产品生产企业和农民专业合作社、家庭农场以及其他农民专业合作经济组织未召回农产品的，由县级以上人民政府农业农村主管部门责令召回农产品，
明示承办与办理环节
-/
def check_a962fe5dc407_44 : Rule :=
  ⟨"违反本条例第二十三条第二款规定，农产品生产企业和农民专业合作社、家庭农场以及其他农民专业合作经济组织未召回农产品的，", false, .department, "县级以上人民政府农业农村主管部门", .order, "责令召回农产品"⟩
theorem rule_a962fe5dc407_44 (e : Evidence) :
    review check_a962fe5dc407_44 e = .matched ↔ confirmed check_a962fe5dc407_44 e :=
  matched_iff check_a962fe5dc407_44 e
example : tests check_a962fe5dc407_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846541d0574
原文节选
第三十八条（节选）　本条例具体应用中的问题，由省人民政府农村能源主管部门负责解释。
明示承办与办理环节
-/
def check_4d620c48defe_38 : Rule :=
  ⟨"本条例具体应用中的问题，", false, .department, "省人民政府农村能源主管部门", .response, "负责解释"⟩
theorem rule_4d620c48defe_38 (e : Evidence) :
    review check_4d620c48defe_38 e = .matched ↔ confirmed check_4d620c48defe_38 e :=
  matched_iff check_4d620c48defe_38 e
example : tests check_4d620c48defe_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省办理人民代表大会代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b26a0b0a6c
原文节选
第十四条（节选）　承办单位将人大代表建议、批评和意见交所属部门或者下属机构办理的，仍由原承办单位答复人大代表，
明示承办与办理环节
-/
def check_ae8044a84025_14 : Rule :=
  ⟨"承办单位将人大代表建议、批评和意见交所属部门或者下属机构办理的，仍", false, .unit, "原承办单位", .response, "答复人大代表"⟩
theorem rule_ae8044a84025_14 (e : Evidence) :
    review check_ae8044a84025_14 e = .matched ↔ confirmed check_ae8044a84025_14 e :=
  matched_iff check_ae8044a84025_14 e
example : tests check_ae8044a84025_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第二十八条（节选）　省、设区的市的人民代表大会的代表候选人，由下一级人民代表大会提名产生。
明示承办与办理环节
-/
def check_8238333422ae_28 : Rule :=
  ⟨"省、设区的市的人民代表大会的代表候选人，", false, .assembly, "下一级人民代表大会", .submission, "提名产生"⟩
theorem rule_8238333422ae_28 (e : Evidence) :
    review check_8238333422ae_28 e = .matched ↔ confirmed check_8238333422ae_28 e :=
  matched_iff check_8238333422ae_28 e
example : tests check_8238333422ae_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第五十二条（节选）　乡、民族乡、镇的人民代表大会主席、副主席的代表职务被罢免的，其主席、副主席的职务相应撤销，由主席团予以公告。
明示承办与办理环节
-/
def check_8238333422ae_52 : Rule :=
  ⟨"乡、民族乡、镇的人民代表大会主席、副主席的代表职务被罢免的，其主席、副主席的职务相应撤销，", false, .presidium, "主席团", .publication, "予以公告"⟩
theorem rule_8238333422ae_52 (e : Evidence) :
    review check_8238333422ae_52 e = .matched ↔ confirmed check_8238333422ae_52 e :=
  matched_iff check_8238333422ae_52 e
example : tests check_8238333422ae_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第五十四条（节选）　县级以上的各级人民代表大会常务委员会组成人员，县级以上的各级人民代表大会的专门委员会成员，辞去代表职务的请求被接受的，其常务委员会组成人员、专门委员会成员的职务相应终止，由常务委员会予以公告。
明示承办与办理环节
-/
def check_8238333422ae_54 : Rule :=
  ⟨"县级以上的各级人民代表大会常务委员会组成人员，县级以上的各级人民代表大会的专门委员会成员，辞去代表职务的请求被接受的，其常务委员会组成人员、专门委员会成员的职务相应终止，", false, .standing, "常务委员会", .publication, "予以公告"⟩
theorem rule_8238333422ae_54 (e : Evidence) :
    review check_8238333422ae_54 e = .matched ↔ confirmed check_8238333422ae_54 e :=
  matched_iff check_8238333422ae_54 e
example : tests check_8238333422ae_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第三十九条（节选）　处理土地权属争议案件的文书格式，由省自然资源部门统一制定。
明示承办与办理环节
-/
def check_a790cf29f769_39 : Rule :=
  ⟨"处理土地权属争议案件的文书格式，", false, .department, "省自然资源部门", .drafting, "统一制定"⟩
theorem rule_a790cf29f769_39 (e : Evidence) :
    review check_a790cf29f769_39 e = .matched ↔ confirmed check_a790cf29f769_39 e :=
  matched_iff check_a790cf29f769_39 e
example : tests check_a790cf29f769_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6f1072619
原文节选
第六条（节选）　省、设区的市、县（市、区）地方志书、地方综合年鉴，由本级人民政府地方志工作机构组织编纂，
明示承办与办理环节
-/
def check_bb83bd2a6dde_6 : Rule :=
  ⟨"省、设区的市、县（市、区）地方志书、地方综合年鉴，", false, .agency, "本级人民政府地方志工作机构", .operation, "组织编纂"⟩
theorem rule_bb83bd2a6dde_6 (e : Evidence) :
    review check_bb83bd2a6dde_6 e = .matched ↔ confirmed check_bb83bd2a6dde_6 e :=
  matched_iff check_bb83bd2a6dde_6 e
example : tests check_bb83bd2a6dde_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《安徽省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6f1072619
原文节选
第十九条（节选）　违反本条例第六条第一款规定，擅自编纂出版地方志书、地方综合年鉴的，由本级人民政府地方志工作机构提请本级人民政府出版行政部门依法查处。
明示承办与办理环节
-/
def check_bb83bd2a6dde_19 : Rule :=
  ⟨"违反本条例第六条第一款规定，擅自编纂出版地方志书、地方综合年鉴的，", false, .agency, "本级人民政府地方志工作机构", .submission, "提请本级人民政府出版行政部门依法查处"⟩
theorem rule_bb83bd2a6dde_19 (e : Evidence) :
    review check_bb83bd2a6dde_19 e = .matched ↔ confirmed check_bb83bd2a6dde_19 e :=
  matched_iff check_bb83bd2a6dde_19 e
example : tests check_bb83bd2a6dde_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6f1072619
原文节选
第二十条（节选）　违反本条例第八条第二款规定，不按照编纂方案的规定承担和完成编纂任务的，由本级人民政府责令限期改正，
明示承办与办理环节
-/
def check_bb83bd2a6dde_20 : Rule :=
  ⟨"违反本条例第八条第二款规定，不按照编纂方案的规定承担和完成编纂任务的，", false, .government, "本级人民政府", .order, "责令限期改正"⟩
theorem rule_bb83bd2a6dde_20 (e : Evidence) :
    review check_bb83bd2a6dde_20 e = .matched ↔ confirmed check_bb83bd2a6dde_20 e :=
  matched_iff check_bb83bd2a6dde_20 e
example : tests check_bb83bd2a6dde_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文节选
第十一条（节选）　城市公共汽车站点的命名应当指位明确、导向无误，一般以传统地名或者所在道路、标志性建筑物、公共设施、历史文化景点或者公共服务机构的名称命名，由道路运输管理机构确定。
明示承办与办理环节
-/
def check_6a7ae0dcc4db_11 : Rule :=
  ⟨"城市公共汽车站点的命名应当指位明确、导向无误，一般以传统地名或者所在道路、标志性建筑物、公共设施、历史文化景点或者公共服务机构的名称命名，", false, .agency, "道路运输管理机构", .decision, "确定"⟩
theorem rule_6a7ae0dcc4db_11 (e : Evidence) :
    review check_6a7ae0dcc4db_11 e = .matched ↔ confirmed check_6a7ae0dcc4db_11 e :=
  matched_iff check_6a7ae0dcc4db_11 e
example : tests check_6a7ae0dcc4db_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第四十五条（节选）　违反第二十九条第一款规定，在市区内饲养家畜家禽，影响市容和环境卫生的，由城市人民政府市容环境卫生行政主管部门责令限期处理或者予以没收，
明示承办与办理环节
-/
def check_1c86b9f9bc44_45 : Rule :=
  ⟨"违反第二十九条第一款规定，在市区内饲养家畜家禽，影响市容和环境卫生的，", false, .department, "城市人民政府市容环境卫生行政主管部门", .order, "责令限期处理或者予以没收"⟩
theorem rule_1c86b9f9bc44_45 (e : Evidence) :
    review check_1c86b9f9bc44_45 e = .matched ↔ confirmed check_1c86b9f9bc44_45 e :=
  matched_iff check_1c86b9f9bc44_45 e
example : tests check_1c86b9f9bc44_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第五十一条（节选）　本条例具体应用中的问题，由省人民政府建设行政主管部门负责解释。
明示承办与办理环节
-/
def check_1c86b9f9bc44_51 : Rule :=
  ⟨"本条例具体应用中的问题，", false, .department, "省人民政府建设行政主管部门", .response, "负责解释"⟩
theorem rule_1c86b9f9bc44_51 (e : Evidence) :
    review check_1c86b9f9bc44_51 e = .matched ↔ confirmed check_1c86b9f9bc44_51 e :=
  matched_iff check_1c86b9f9bc44_51 e
example : tests check_1c86b9f9bc44_51 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f52045e21b6
原文节选
第三十二条（节选）　本条例具体应用中的问题由省土地管理部门负责解释。
明示承办与办理环节
-/
def check_65c0a827f5db_32 : Rule :=
  ⟨"本条例具体应用中的问题", false, .department, "省土地管理部门", .response, "负责解释"⟩
theorem rule_65c0a827f5db_32 (e : Evidence) :
    review check_65c0a827f5db_32 e = .matched ↔ confirmed check_65c0a827f5db_32 e :=
  matched_iff check_65c0a827f5db_32 e
example : tests check_65c0a827f5db_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第四十二条（节选）　乡、民族乡、镇人民代表大会代表资格的终止，由本级人民代表大会予以公告。
明示承办与办理环节
-/
def check_18ed021294cb_42 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会代表资格的终止，", false, .assembly, "本级人民代表大会", .publication, "予以公告"⟩
theorem rule_18ed021294cb_42 (e : Evidence) :
    review check_18ed021294cb_42 e = .matched ↔ confirmed check_18ed021294cb_42 e :=
  matched_iff check_18ed021294cb_42 e
example : tests check_18ed021294cb_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第十二条（节选）　企业、事业单位、机关工会委员会专职工作人员的工资、奖励、补贴，由所在单位支付。
明示承办与办理环节
-/
def check_62a0a78be093_12 : Rule :=
  ⟨"企业、事业单位、机关工会委员会专职工作人员的工资、奖励、补贴，", false, .unit, "所在单位", .response, "支付"⟩
theorem rule_62a0a78be093_12 (e : Evidence) :
    review check_62a0a78be093_12 e = .matched ↔ confirmed check_62a0a78be093_12 e :=
  matched_iff check_62a0a78be093_12 e
example : tests check_62a0a78be093_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284319cb0292
原文节选
第九条（节选）　取得教师资格的，由教师资格认定部门颁发相应的教师资格证书。
明示承办与办理环节
-/
def check_1c27c6e89571_9 : Rule :=
  ⟨"取得教师资格的，", false, .department, "教师资格认定部门", .operation, "颁发相应的教师资格证书"⟩
theorem rule_1c27c6e89571_9 (e : Evidence) :
    review check_1c27c6e89571_9 e = .matched ↔ confirmed check_1c27c6e89571_9 e :=
  matched_iff check_1c27c6e89571_9 e
example : tests check_1c27c6e89571_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《安徽省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284319cb0292
原文节选
第二十八条（节选）　违反本办法第十七条、第十八条规定，造成拖欠教师工资的，由上一级人民政府责令其限期改正；
明示承办与办理环节
-/
def check_1c27c6e89571_28 : Rule :=
  ⟨"违反本办法第十七条、第十八条规定，造成拖欠教师工资的，", false, .government, "上一级人民政府", .order, "责令其限期改正"⟩
theorem rule_1c27c6e89571_28 (e : Evidence) :
    review check_1c27c6e89571_28 e = .matched ↔ confirmed check_1c27c6e89571_28 e :=
  matched_iff check_1c27c6e89571_28 e
example : tests check_1c27c6e89571_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf5788bc0fa7
原文节选
第十二条（节选）　未定级不可移动文物由县级人民政府文物行政部门作出标志说明，
明示承办与办理环节
-/
def check_13b2d9a92c3e_12 : Rule :=
  ⟨"未定级不可移动文物", false, .department, "县级人民政府文物行政部门", .decision, "作出标志说明"⟩
theorem rule_13b2d9a92c3e_12 (e : Evidence) :
    review check_13b2d9a92c3e_12 e = .matched ↔ confirmed check_13b2d9a92c3e_12 e :=
  matched_iff check_13b2d9a92c3e_12 e
example : tests check_13b2d9a92c3e_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180744e1e8d0d4c
原文节选
第十七条（节选）　本省范围内的重要江河、湖泊的捕捞限额总量，由省人民政府渔业行政主管部门提出方案，
明示承办与办理环节
-/
def check_8d566647e2ed_17 : Rule :=
  ⟨"本省范围内的重要江河、湖泊的捕捞限额总量，", false, .department, "省人民政府渔业行政主管部门", .drafting, "提出方案"⟩
theorem rule_8d566647e2ed_17 (e : Evidence) :
    review check_8d566647e2ed_17 e = .matched ↔ confirmed check_8d566647e2ed_17 e :=
  matched_iff check_8d566647e2ed_17 e
example : tests check_8d566647e2ed_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第二十九条（节选）　电力管理部门组织供电企业每年根据用户特点和电网安全运行需要，编制超电网供电能力限电序位表、紧急事故拉限电序位表和紧急事故拉停设备名单，报本级人民政府批准后，由电网调度机构执行。
明示承办与办理环节
-/
def check_b06286f3bb1d_29 : Rule :=
  ⟨"电力管理部门组织供电企业每年根据用户特点和电网安全运行需要，编制超电网供电能力限电序位表、紧急事故拉限电序位表和紧急事故拉停设备名单，报本级人民政府批准后，", false, .agency, "电网调度机构", .operation, "执行"⟩
theorem rule_b06286f3bb1d_29 (e : Evidence) :
    review check_b06286f3bb1d_29 e = .matched ↔ confirmed check_b06286f3bb1d_29 e :=
  matched_iff check_b06286f3bb1d_29 e
example : tests check_b06286f3bb1d_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第三十五条（节选）　在汛期，当堤防、闸坝等防洪工程的水位达到设防水位时，由其水管单位负责日夜巡逻；
明示承办与办理环节
-/
def check_e15fc4cfeab0_35 : Rule :=
  ⟨"在汛期，当堤防、闸坝等防洪工程的水位达到设防水位时，", false, .unit, "其水管单位", .operation, "负责日夜巡逻"⟩
theorem rule_e15fc4cfeab0_35 (e : Evidence) :
    review check_e15fc4cfeab0_35 e = .matched ↔ confirmed check_e15fc4cfeab0_35 e :=
  matched_iff check_e15fc4cfeab0_35 e
example : tests check_e15fc4cfeab0_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《安徽省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b301d7a9e
原文节选
第二十七条（节选）　本条例具体应用中的问题由省科学技术行政部门负责解释。
明示承办与办理环节
-/
def check_ddacd40fa304_27 : Rule :=
  ⟨"本条例具体应用中的问题", false, .department, "省科学技术行政部门", .response, "负责解释"⟩
theorem rule_ddacd40fa304_27 (e : Evidence) :
    review check_ddacd40fa304_27 e = .matched ↔ confirmed check_ddacd40fa304_27 e :=
  matched_iff check_ddacd40fa304_27 e
example : tests check_ddacd40fa304_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文节选
第六条（节选）　林地和林地上的森林、林木的所有权、使用权以及林地经营权，由不动产所在地登记机构统一登记造册，
明示承办与办理环节
-/
def check_bad1e7055965_6 : Rule :=
  ⟨"林地和林地上的森林、林木的所有权、使用权以及林地经营权，", false, .agency, "不动产所在地登记机构", .operation, "统一登记造册"⟩
theorem rule_bad1e7055965_6 (e : Evidence) :
    review check_bad1e7055965_6 e = .matched ↔ confirmed check_bad1e7055965_6 e :=
  matched_iff check_bad1e7055965_6 e
example : tests check_bad1e7055965_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
原文节选
第四十八条（节选）　违反本条例第二十四条第三款规定，用人单位虚报安排残疾人就业人数，骗取税收优惠待遇的，由税务机关依法处理。
明示承办与办理环节
-/
def check_37b92f9c4313_48 : Rule :=
  ⟨"违反本条例第二十四条第三款规定，用人单位虚报安排残疾人就业人数，骗取税收优惠待遇的，", false, .body, "税务机关", .response, "依法处理"⟩
theorem rule_37b92f9c4313_48 (e : Evidence) :
    review check_37b92f9c4313_48 e = .matched ↔ confirmed check_37b92f9c4313_48 e :=
  matched_iff check_37b92f9c4313_48 e
example : tests check_37b92f9c4313_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
原文节选
第五十一条（节选）　违反本条例第四十三条第一款规定，新建、改建、扩建建筑物、道路、交通设施，未按照国家工程建设标准建设无障碍设施的，由住房和城乡建设等有关主管部门依法处理。
明示承办与办理环节
-/
def check_37b92f9c4313_51 : Rule :=
  ⟨"违反本条例第四十三条第一款规定，新建、改建、扩建建筑物、道路、交通设施，未按照国家工程建设标准建设无障碍设施的，", false, .department, "住房和城乡建设等有关主管部门", .response, "依法处理"⟩
theorem rule_37b92f9c4313_51 (e : Evidence) :
    review check_37b92f9c4313_51 e = .matched ↔ confirmed check_37b92f9c4313_51 e :=
  matched_iff check_37b92f9c4313_51 e
example : tests check_37b92f9c4313_51 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
原文节选
第三十一条（节选）　因工程建设致使水文测站改建的，改建所需费用由建设单位承担。
明示承办与办理环节
-/
def check_bca1ff00ceb9_31 : Rule :=
  ⟨"因工程建设致使水文测站改建的，改建所需费用", false, .unit, "建设单位", .operation, "承担"⟩
theorem rule_bca1ff00ceb9_31 (e : Evidence) :
    review check_bca1ff00ceb9_31 e = .matched ↔ confirmed check_bca1ff00ceb9_31 e :=
  matched_iff check_bca1ff00ceb9_31 e
example : tests check_bca1ff00ceb9_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第三十二条（节选）　经业主委员会或者百分之二十以上的业主提议增减或者调整业主委员会成员的，由业主大会会议作出决定，
明示承办与办理环节
-/
def check_4e5abe519af4_32 : Rule :=
  ⟨"经业主委员会或者百分之二十以上的业主提议增减或者调整业主委员会成员的，", false, .meeting, "业主大会会议", .decision, "作出决定"⟩
theorem rule_4e5abe519af4_32 (e : Evidence) :
    review check_4e5abe519af4_32 e = .matched ↔ confirmed check_4e5abe519af4_32 e :=
  matched_iff check_4e5abe519af4_32 e
example : tests check_4e5abe519af4_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第一百零四条（节选）　违反本条例第二十八条、第三十六条第二款、第九十三条第二款规定，业主委员会未公开或公布相关情况和资料的，由县级人民政府物业管理主管部门责令限期改正。
明示承办与办理环节
-/
def check_4e5abe519af4_104 : Rule :=
  ⟨"违反本条例第二十八条、第三十六条第二款、第九十三条第二款规定，业主委员会未公开或公布相关情况和资料的，", false, .department, "县级人民政府物业管理主管部门", .order, "责令限期改正"⟩
theorem rule_4e5abe519af4_104 (e : Evidence) :
    review check_4e5abe519af4_104 e = .matched ↔ confirmed check_4e5abe519af4_104 e :=
  matched_iff check_4e5abe519af4_104 e
example : tests check_4e5abe519af4_104 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第一百零六条（节选）　违反本条例第六十九条规定，物业服务企业占用、挪用物业费中单列用于物业共用部位、共用设施设备维修养护的专项资金的，由县级人民政府物业管理主管部门责令退还。
明示承办与办理环节
-/
def check_4e5abe519af4_106 : Rule :=
  ⟨"违反本条例第六十九条规定，物业服务企业占用、挪用物业费中单列用于物业共用部位、共用设施设备维修养护的专项资金的，", false, .department, "县级人民政府物业管理主管部门", .order, "责令退还"⟩
theorem rule_4e5abe519af4_106 (e : Evidence) :
    review check_4e5abe519af4_106 e = .matched ↔ confirmed check_4e5abe519af4_106 e :=
  matched_iff check_4e5abe519af4_106 e
example : tests check_4e5abe519af4_106 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第三十五条（节选）　违反本条例第八条规定，生产、销售不符合保障人体健康和人身、财产安全的国家标准、行业标准的电动自行车及蓄电池等相关产品的，由市场监督管理部门责令停止生产、销售，
明示承办与办理环节
-/
def check_8b0b2a698710_35 : Rule :=
  ⟨"违反本条例第八条规定，生产、销售不符合保障人体健康和人身、财产安全的国家标准、行业标准的电动自行车及蓄电池等相关产品的，", false, .department, "市场监督管理部门", .order, "责令停止生产、销售"⟩
theorem rule_8b0b2a698710_35 (e : Evidence) :
    review check_8b0b2a698710_35 e = .matched ↔ confirmed check_8b0b2a698710_35 e :=
  matched_iff check_8b0b2a698710_35 e
example : tests check_8b0b2a698710_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省矿区生态保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ecf4a49295e9d
原文节选
第十四条（节选）　责任人灭失或者无法确认的，由所在地县级以上人民政府组织开展矿区生态修复，
明示承办与办理环节
-/
def check_113bc7058f59_14 : Rule :=
  ⟨"责任人灭失或者无法确认的，", false, .government, "所在地县级以上人民政府", .operation, "组织开展矿区生态修复"⟩
theorem rule_113bc7058f59_14 (e : Evidence) :
    review check_113bc7058f59_14 e = .matched ↔ confirmed check_113bc7058f59_14 e :=
  matched_iff check_113bc7058f59_14 e
example : tests check_113bc7058f59_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《安徽省禁止义务教育阶段乱收费条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284beee00ac1
原文节选
第十二条（节选）　违反本条例第五条、第六条规定的，由教育行政部门责令退还所收费用，
明示承办与办理环节
-/
def check_6a0d08999792_12 : Rule :=
  ⟨"违反本条例第五条、第六条规定的，", false, .department, "教育行政部门", .order, "责令退还所收费用"⟩
theorem rule_6a0d08999792_12 (e : Evidence) :
    review check_6a0d08999792_12 e = .matched ↔ confirmed check_6a0d08999792_12 e :=
  matched_iff check_6a0d08999792_12 e
example : tests check_6a0d08999792_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省禁止义务教育阶段乱收费条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284beee00ac1
原文节选
第十三条（节选）　违反规定向学校或者通过学校向学生收取行政性、事业性、公益性费用，或者通过评比、竞赛等活动形式向学校和学生收取费用的，由上级机关责令退还所收费用，
明示承办与办理环节
-/
def check_6a0d08999792_13 : Rule :=
  ⟨"违反规定向学校或者通过学校向学生收取行政性、事业性、公益性费用，或者通过评比、竞赛等活动形式向学校和学生收取费用的，", false, .body, "上级机关", .order, "责令退还所收费用"⟩
theorem rule_6a0d08999792_13 (e : Evidence) :
    review check_6a0d08999792_13 e = .matched ↔ confirmed check_6a0d08999792_13 e :=
  matched_iff check_6a0d08999792_13 e
example : tests check_6a0d08999792_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省禁止义务教育阶段乱收费条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284beee00ac1
原文节选
第十六条（节选）　不及时拨付学校事业性收费收入的，由上级机关责令其限期拨付，
明示承办与办理环节
-/
def check_6a0d08999792_16 : Rule :=
  ⟨"不及时拨付学校事业性收费收入的，", false, .body, "上级机关", .order, "责令其限期拨付"⟩
theorem rule_6a0d08999792_16 (e : Evidence) :
    review check_6a0d08999792_16 e = .matched ↔ confirmed check_6a0d08999792_16 e :=
  matched_iff check_6a0d08999792_16 e
example : tests check_6a0d08999792_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省禁止义务教育阶段乱收费条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284beee00ac1
原文节选
第十八条（节选）　本条例具体应用中的问题，由省人大常委会教育科学文化卫生工作委员会负责解释。
明示承办与办理环节
-/
def check_6a0d08999792_18 : Rule :=
  ⟨"本条例具体应用中的问题，", false, .committee, "省人大常委会教育科学文化卫生工作委员会", .response, "负责解释"⟩
theorem rule_6a0d08999792_18 (e : Evidence) :
    review check_6a0d08999792_18 e = .matched ↔ confirmed check_6a0d08999792_18 e :=
  matched_iff check_6a0d08999792_18 e
example : tests check_6a0d08999792_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文节选
第三十七条（节选）　擅自将有钉螺地带、水体中的植物向无钉螺地带、水体移植，或者将有钉螺地带的泥沙向无钉螺地带运输的，由县级以上人民政府卫生行政部门责令其消除危害或者承担消除危害的费用。
明示承办与办理环节
-/
def check_8719fa7cbd7e_37 : Rule :=
  ⟨"擅自将有钉螺地带、水体中的植物向无钉螺地带、水体移植，或者将有钉螺地带的泥沙向无钉螺地带运输的，", false, .department, "县级以上人民政府卫生行政部门", .order, "责令其消除危害或者承担消除危害的费用"⟩
theorem rule_8719fa7cbd7e_37 (e : Evidence) :
    review check_8719fa7cbd7e_37 e = .matched ↔ confirmed check_8719fa7cbd7e_37 e :=
  matched_iff check_8719fa7cbd7e_37 e
example : tests check_8719fa7cbd7e_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文节选
第四十一条（节选）　本条例应用中的具体问题由省人民政府卫生行政部门负责解释。
明示承办与办理环节
-/
def check_8719fa7cbd7e_41 : Rule :=
  ⟨"本条例应用中的具体问题", false, .department, "省人民政府卫生行政部门", .response, "负责解释"⟩
theorem rule_8719fa7cbd7e_41 (e : Evidence) :
    review check_8719fa7cbd7e_41 e = .matched ↔ confirmed check_8719fa7cbd7e_41 e :=
  matched_iff check_8719fa7cbd7e_41 e
example : tests check_8719fa7cbd7e_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d2d17941
原文节选
第四十一条（节选）　违反本条例第十五条第二款规定，承担地震安全性评价工作的单位未办理项目备案手续的，由县级以上人民政府地震工作主管部门责令限期改正。
明示承办与办理环节
-/
def check_ef08af2fbc0a_41 : Rule :=
  ⟨"违反本条例第十五条第二款规定，承担地震安全性评价工作的单位未办理项目备案手续的，", false, .department, "县级以上人民政府地震工作主管部门", .order, "责令限期改正"⟩
theorem rule_ef08af2fbc0a_41 (e : Evidence) :
    review check_ef08af2fbc0a_41 e = .matched ↔ confirmed check_ef08af2fbc0a_41 e :=
  matched_iff check_ef08af2fbc0a_41 e
example : tests check_ef08af2fbc0a_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省非煤矿山管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ce3c069c
原文节选
第六条（节选）　列入国务院《政府核准的投资项目目录》的项目，应当由项目核准机关核准，
明示承办与办理环节
-/
def check_9a6a6185dab3_6 : Rule :=
  ⟨"列入国务院《政府核准的投资项目目录》的项目，应当", false, .body, "项目核准机关", .approval, "核准"⟩
theorem rule_9a6a6185dab3_6 (e : Evidence) :
    review check_9a6a6185dab3_6 e = .matched ↔ confirmed check_9a6a6185dab3_6 e :=
  matched_iff check_9a6a6185dab3_6 e
example : tests check_9a6a6185dab3_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《安徽省非煤矿山管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ce3c069c
原文节选
第十五条（节选）　非煤矿山建设工程的设计、施工和监理，应当由具备相应资质等级的单位承担。
明示承办与办理环节
-/
def check_9a6a6185dab3_15 : Rule :=
  ⟨"非煤矿山建设工程的设计、施工和监理，应当", false, .unit, "具备相应资质等级的单位", .operation, "承担"⟩
theorem rule_9a6a6185dab3_15 (e : Evidence) :
    review check_9a6a6185dab3_15 e = .matched ↔ confirmed check_9a6a6185dab3_15 e :=
  matched_iff check_9a6a6185dab3_15 e
example : tests check_9a6a6185dab3_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《安徽省非煤矿山管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ce3c069c
原文节选
第四十条（节选）　违反本条例第十八条规定，非煤矿山企业超出设计文件确定的生产能力、生产强度和生产定员组织生产的，由县级以上人民政府非煤矿山行业主管部门责令停产整顿，
明示承办与办理环节
-/
def check_9a6a6185dab3_40 : Rule :=
  ⟨"违反本条例第十八条规定，非煤矿山企业超出设计文件确定的生产能力、生产强度和生产定员组织生产的，", false, .department, "县级以上人民政府非煤矿山行业主管部门", .order, "责令停产整顿"⟩
theorem rule_9a6a6185dab3_40 (e : Evidence) :
    review check_9a6a6185dab3_40 e = .matched ↔ confirmed check_9a6a6185dab3_40 e :=
  matched_iff check_9a6a6185dab3_40 e
example : tests check_9a6a6185dab3_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文节选
第四十五条（节选）　违反本条例规定，在申报代表性项目的过程中弄虚作假的，由认定机关撤销已认定的代表性项目，
明示承办与办理环节
-/
def check_68013b865e6c_45 : Rule :=
  ⟨"违反本条例规定，在申报代表性项目的过程中弄虚作假的，", false, .body, "认定机关", .response, "撤销已认定的代表性项目"⟩
theorem rule_68013b865e6c_45 (e : Evidence) :
    review check_68013b865e6c_45 e = .matched ↔ confirmed check_68013b865e6c_45 e :=
  matched_iff check_68013b865e6c_45 e
example : tests check_68013b865e6c_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文节选
第四十六条（节选）　违反本条例规定，在申报传承人的过程中弄虚作假，或者滥用和过度开发代表性项目的，由认定机关撤销对传承人的认定，
明示承办与办理环节
-/
def check_68013b865e6c_46 : Rule :=
  ⟨"违反本条例规定，在申报传承人的过程中弄虚作假，或者滥用和过度开发代表性项目的，", false, .body, "认定机关", .response, "撤销对传承人的认定"⟩
theorem rule_68013b865e6c_46 (e : Evidence) :
    review check_68013b865e6c_46 e = .matched ↔ confirmed check_68013b865e6c_46 e :=
  matched_iff check_68013b865e6c_46 e
example : tests check_68013b865e6c_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第九十条（节选）　食品小作坊、小餐饮、食品摊贩在一年内累计三次因违反本条例受到责令停产停业、吊销食品小作坊登记证以外处罚的，由县级以上人民政府食品安全监督管理部门责令停产停业，
明示承办与办理环节
-/
def check_fc44524b33ec_90 : Rule :=
  ⟨"食品小作坊、小餐饮、食品摊贩在一年内累计三次因违反本条例受到责令停产停业、吊销食品小作坊登记证以外处罚的，", false, .department, "县级以上人民政府食品安全监督管理部门", .order, "责令停产停业"⟩
theorem rule_fc44524b33ec_90 (e : Evidence) :
    review check_fc44524b33ec_90 e = .matched ↔ confirmed check_fc44524b33ec_90 e :=
  matched_iff check_fc44524b33ec_90 e
example : tests check_fc44524b33ec_90 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb4f050ba3
原文节选
第九条（节选）　乡镇及以下的饮用水水源保护区的划定，由所在地乡镇人民政府提出划定方案，
明示承办与办理环节
-/
def check_18b619e11c8a_9 : Rule :=
  ⟨"乡镇及以下的饮用水水源保护区的划定，", false, .government, "所在地乡镇人民政府", .drafting, "提出划定方案"⟩
theorem rule_18b619e11c8a_9 (e : Evidence) :
    review check_18b619e11c8a_9 e = .matched ↔ confirmed check_18b619e11c8a_9 e :=
  matched_iff check_18b619e11c8a_9 e
example : tests check_18b619e11c8a_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
