import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《辽宁省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd1c93fd54abb
原文节选
第八条（节选）　乡、镇人民代表大会每届第一次会议，在本届人民代表大会代表选举完成后的两个月内，由上届本级人民代表大会主席团召集。
明示承办与办理环节
-/
def check_645dd113abd4_8 : Rule :=
  ⟨"乡、镇人民代表大会每届第一次会议，在本届人民代表大会代表选举完成后的两个月内，", false, .presidium, "上届本级人民代表大会主席团", .operation, "召集"⟩
theorem rule_645dd113abd4_8 (e : Evidence) :
    review check_645dd113abd4_8 e = .matched ↔ confirmed check_645dd113abd4_8 e :=
  matched_iff check_645dd113abd4_8 e
example : tests check_645dd113abd4_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《辽宁省人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d971c4e0b
原文节选
第十二条（节选）　列入本次代表大会会议议程的代表议案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，
明示承办与办理环节
-/
def check_a0b54798f6c9_12 : Rule :=
  ⟨"列入本次代表大会会议议程的代表议案，在审议中有重大问题需要进一步研究的，经主席团提出，", false, .meeting, "大会全体会议", .decision, "决定"⟩
theorem rule_a0b54798f6c9_12 (e : Evidence) :
    review check_a0b54798f6c9_12 e = .matched ↔ confirmed check_a0b54798f6c9_12 e :=
  matched_iff check_a0b54798f6c9_12 e
example : tests check_a0b54798f6c9_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第七十八条（节选）　立法规划和年度立法计划由主任会议讨论通过，
明示承办与办理环节
-/
def check_98337048664b_78 : Rule :=
  ⟨"立法规划和年度立法计划", false, .meeting, "主任会议", .approval, "讨论通过"⟩
theorem rule_98337048664b_78 (e : Evidence) :
    review check_98337048664b_78 e = .matched ↔ confirmed check_98337048664b_78 e :=
  matched_iff check_98337048664b_78 e
example : tests check_98337048664b_78 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
原文节选
第十八条（节选）　前三款所列人员的职务相应撤销或者终止，由常务委员会予以公告。
明示承办与办理环节
-/
def check_8b1f4985a375_18 : Rule :=
  ⟨"前三款所列人员的职务相应撤销或者终止，", false, .standing, "常务委员会", .publication, "予以公告"⟩
theorem rule_8b1f4985a375_18 (e : Evidence) :
    review check_8b1f4985a375_18 e = .matched ↔ confirmed check_8b1f4985a375_18 e :=
  matched_iff check_8b1f4985a375_18 e
example : tests check_8b1f4985a375_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《辽宁省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
原文节选
第二十一条（节选）　常务委员会任命的省人民政府秘书长、厅长、委员会（办公室）主任，省监察委员会副主任、委员，人民法院院长、副院长、审判委员会委员、庭长、副庭长、审判员，人民检察院检察长、副检察长、检察委员会委员、检察员，由常务委员会颁发任命书。
明示承办与办理环节
-/
def check_8b1f4985a375_21 : Rule :=
  ⟨"常务委员会任命的省人民政府秘书长、厅长、委员会（办公室）主任，省监察委员会副主任、委员，人民法院院长、副院长、审判委员会委员、庭长、副庭长、审判员，人民检察院检察长、副检察长、检察委员会委员、检察员，", false, .standing, "常务委员会", .operation, "颁发任命书"⟩
theorem rule_8b1f4985a375_21 (e : Evidence) :
    review check_8b1f4985a375_21 e = .matched ↔ confirmed check_8b1f4985a375_21 e :=
  matched_iff check_8b1f4985a375_21 e
example : tests check_8b1f4985a375_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《辽宁省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
原文节选
第二十四条（节选）　省人民检察院检察长的辞职，须由省人民检察院报经最高人民检察院检察长提请全国人民代表大会常务委员会批准。
明示承办与办理环节
-/
def check_8b1f4985a375_24 : Rule :=
  ⟨"省人民检察院检察长的辞职，须", false, .procuratorate, "省人民检察院", .submission, "报经最高人民检察院检察长提请全国人民代表大会常务委员会批准"⟩
theorem rule_8b1f4985a375_24 (e : Evidence) :
    review check_8b1f4985a375_24 e = .matched ↔ confirmed check_8b1f4985a375_24 e :=
  matched_iff check_8b1f4985a375_24 e
example : tests check_8b1f4985a375_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
原文节选
第二十九条（节选）　撤职案提交表决前，被提出撤职的人员有权在常务委员会会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发常务委员会会议。
明示承办与办理环节
-/
def check_8b1f4985a375_29 : Rule :=
  ⟨"撤职案提交表决前，被提出撤职的人员有权在常务委员会会议上提出申辩意见，或者书面提出申辩意见，", false, .meeting, "主任会议", .decision, "决定印发常务委员会会议"⟩
theorem rule_8b1f4985a375_29 (e : Evidence) :
    review check_8b1f4985a375_29 e = .matched ↔ confirmed check_8b1f4985a375_29 e :=
  matched_iff check_8b1f4985a375_29 e
example : tests check_8b1f4985a375_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
原文节选
第三十五条（节选）　常务委员会会议通过的人事任免事项，由常务委员会予以公布，
明示承办与办理环节
-/
def check_8b1f4985a375_35 : Rule :=
  ⟨"常务委员会会议通过的人事任免事项，", false, .standing, "常务委员会", .publication, "予以公布"⟩
theorem rule_8b1f4985a375_35 (e : Evidence) :
    review check_8b1f4985a375_35 e = .matched ↔ confirmed check_8b1f4985a375_35 e :=
  matched_iff check_8b1f4985a375_35 e
example : tests check_8b1f4985a375_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第三十一条（节选）　罢免案经常务委员会会议审议后，由主任会议提请全体会议表决。
明示承办与办理环节
-/
def check_fce6857bffaa_31 : Rule :=
  ⟨"罢免案经常务委员会会议审议后，", false, .meeting, "主任会议", .submission, "提请全体会议表决"⟩
theorem rule_fce6857bffaa_31 (e : Evidence) :
    review check_fce6857bffaa_31 e = .matched ↔ confirmed check_fce6857bffaa_31 e :=
  matched_iff check_fce6857bffaa_31 e
example : tests check_fce6857bffaa_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第七条（节选）　省人民代表大会会议由省人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_43e1d2b81e64_7 : Rule :=
  ⟨"省人民代表大会会议", false, .standing, "省人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_43e1d2b81e64_7 (e : Evidence) :
    review check_43e1d2b81e64_7 e = .matched ↔ confirmed check_43e1d2b81e64_7 e :=
  matched_iff check_43e1d2b81e64_7 e
example : tests check_43e1d2b81e64_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第十二条（节选）　预备会议由省人民代表大会常务委员会主持。
明示承办与办理环节
-/
def check_43e1d2b81e64_12 : Rule :=
  ⟨"预备会议", false, .standing, "省人民代表大会常务委员会", .operation, "主持"⟩
theorem rule_43e1d2b81e64_12 (e : Evidence) :
    review check_43e1d2b81e64_12 e = .matched ↔ confirmed check_43e1d2b81e64_12 e :=
  matched_iff check_43e1d2b81e64_12 e
example : tests check_43e1d2b81e64_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第四十七条（节选）　选举结果，由会议主持人当场宣布。
明示承办与办理环节
-/
def check_43e1d2b81e64_47 : Rule :=
  ⟨"选举结果，", false, .meeting, "会议", .operation, "主持人当场宣布"⟩
theorem rule_43e1d2b81e64_47 (e : Evidence) :
    review check_43e1d2b81e64_47 e = .matched ↔ confirmed check_43e1d2b81e64_47 e :=
  matched_iff check_43e1d2b81e64_47 e
example : tests check_43e1d2b81e64_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第五十二条（节选）　省人民代表大会常务委员会组成人员、专门委员会组成人员的省人民代表大会代表职务被原选举单位罢免的，其常务委员会组成人员、专门委员会组成人员的职务相应撤销，由主席团予以公告；
明示承办与办理环节
-/
def check_43e1d2b81e64_52 : Rule :=
  ⟨"省人民代表大会常务委员会组成人员、专门委员会组成人员的省人民代表大会代表职务被原选举单位罢免的，其常务委员会组成人员、专门委员会组成人员的职务相应撤销，", false, .presidium, "主席团", .publication, "予以公告"⟩
theorem rule_43e1d2b81e64_52 (e : Evidence) :
    review check_43e1d2b81e64_52 e = .matched ↔ confirmed check_43e1d2b81e64_52 e :=
  matched_iff check_43e1d2b81e64_52 e
example : tests check_43e1d2b81e64_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第五十三条（节选）　省人民代表大会常务委员会组成人员、专门委员会组成人员，辞去省人民代表大会代表职务的请求被接受的，其常务委员会组成人员、专门委员会组成人员的职务相应终止，由省人民代表大会常务委员会予以公告。
明示承办与办理环节
-/
def check_43e1d2b81e64_53 : Rule :=
  ⟨"省人民代表大会常务委员会组成人员、专门委员会组成人员，辞去省人民代表大会代表职务的请求被接受的，其常务委员会组成人员、专门委员会组成人员的职务相应终止，", false, .standing, "省人民代表大会常务委员会", .publication, "予以公告"⟩
theorem rule_43e1d2b81e64_53 (e : Evidence) :
    review check_43e1d2b81e64_53 e = .matched ↔ confirmed check_43e1d2b81e64_53 e :=
  matched_iff check_43e1d2b81e64_53 e
example : tests check_43e1d2b81e64_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《辽宁省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3
原文节选
第三十七条（节选）　各级机关和有关单位及其工作人员对侵害企业合法权益的行为不及时查处，对提出投诉举报的单位和个人进行打击报复的，由有权机关责令改正；
明示承办与办理环节
-/
def check_53e4e1419acc_37 : Rule :=
  ⟨"各级机关和有关单位及其工作人员对侵害企业合法权益的行为不及时查处，对提出投诉举报的单位和个人进行打击报复的，", false, .body, "有权机关", .order, "责令改正"⟩
theorem rule_53e4e1419acc_37 (e : Evidence) :
    review check_53e4e1419acc_37 e = .matched ↔ confirmed check_53e4e1419acc_37 e :=
  matched_iff check_53e4e1419acc_37 e
example : tests check_53e4e1419acc_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文节选
第二十条（节选）　省动物卫生监督机构具体负责风险评估工作，具体办法由省兽医主管部门制定。
明示承办与办理环节
-/
def check_5f807ff1a5ba_20 : Rule :=
  ⟨"省动物卫生监督机构具体负责风险评估工作，具体办法", false, .department, "省兽医主管部门", .drafting, "制定"⟩
theorem rule_5f807ff1a5ba_20 (e : Evidence) :
    review check_5f807ff1a5ba_20 e = .matched ↔ confirmed check_5f807ff1a5ba_20 e :=
  matched_iff check_5f807ff1a5ba_20 e
example : tests check_5f807ff1a5ba_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文节选
第二十六条（节选）　在江河、湖泊、水库等水域发现的病死动物，由所在地县人民政府组织收集处理；
明示承办与办理环节
-/
def check_5f807ff1a5ba_26 : Rule :=
  ⟨"在江河、湖泊、水库等水域发现的病死动物，", false, .government, "所在地县人民政府", .operation, "组织收集处理"⟩
theorem rule_5f807ff1a5ba_26 (e : Evidence) :
    review check_5f807ff1a5ba_26 e = .matched ↔ confirmed check_5f807ff1a5ba_26 e :=
  matched_iff check_5f807ff1a5ba_26 e
example : tests check_5f807ff1a5ba_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文节选
第四十五条（节选）　违反本条例规定，动物饲养场和隔离场所、动物屠宰加工场所的无害化处理设施不符合国家和省兽医主管部门规定，或者未保证设施正常运转，由动物卫生监督机构责令限期改正；
明示承办与办理环节
-/
def check_5f807ff1a5ba_45 : Rule :=
  ⟨"违反本条例规定，动物饲养场和隔离场所、动物屠宰加工场所的无害化处理设施不符合国家和省兽医主管部门规定，或者未保证设施正常运转，", false, .agency, "动物卫生监督机构", .order, "责令限期改正"⟩
theorem rule_5f807ff1a5ba_45 (e : Evidence) :
    review check_5f807ff1a5ba_45 e = .matched ↔ confirmed check_5f807ff1a5ba_45 e :=
  matched_iff check_5f807ff1a5ba_45 e
example : tests check_5f807ff1a5ba_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866c70f258d
原文节选
第九条（节选）　对劳动监察管辖发生争议的，由其共同的上一级劳动保障行政部门指定管辖。
明示承办与办理环节
-/
def check_507fe8d4dca0_9 : Rule :=
  ⟨"对劳动监察管辖发生争议的，", false, .department, "其共同的上一级劳动保障行政部门", .decision, "指定管辖"⟩
theorem rule_507fe8d4dca0_9 (e : Evidence) :
    review check_507fe8d4dca0_9 e = .matched ↔ confirmed check_507fe8d4dca0_9 e :=
  matched_iff check_507fe8d4dca0_9 e
example : tests check_507fe8d4dca0_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75de75fd78ec
原文节选
第六条（节选）　街道人大工委主任、副主任和委员，由县级人大常委会主任会议提请县级人大常委会任免。
明示承办与办理环节
-/
def check_d6cbd0c27456_6 : Rule :=
  ⟨"街道人大工委主任、副主任和委员，", false, .meeting, "县级人大常委会主任会议", .submission, "提请县级人大常委会任免"⟩
theorem rule_d6cbd0c27456_6 (e : Evidence) :
    review check_d6cbd0c27456_6 e = .matched ↔ confirmed check_d6cbd0c27456_6 e :=
  matched_iff check_d6cbd0c27456_6 e
example : tests check_d6cbd0c27456_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省古生物化石保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0adb1b508bd
原文节选
第二十五条（节选）　本条例中重点保护化石和非重点保护化石的名录及其调整，由省国土资源行政管理部门制定并定期向社会公布。
明示承办与办理环节
-/
def check_936531c486b1_25 : Rule :=
  ⟨"本条例中重点保护化石和非重点保护化石的名录及其调整，", false, .department, "省国土资源行政管理部门", .drafting, "制定并定期向社会公布"⟩
theorem rule_936531c486b1_25 (e : Evidence) :
    review check_936531c486b1_25 e = .matched ↔ confirmed check_936531c486b1_25 e :=
  matched_iff check_936531c486b1_25 e
example : tests check_936531c486b1_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ed8e12d0b
原文节选
第十一条（节选）　山脉、河流、岛礁、沙滩、海湾、洞、泉、沟峪等自然地理实体的命名、更名，由所在地的县民政部门提出申请，
明示承办与办理环节
-/
def check_30a7c90e68c7_11 : Rule :=
  ⟨"山脉、河流、岛礁、沙滩、海湾、洞、泉、沟峪等自然地理实体的命名、更名，", false, .department, "所在地的县民政部门", .drafting, "提出申请"⟩
theorem rule_30a7c90e68c7_11 (e : Evidence) :
    review check_30a7c90e68c7_11 e = .matched ↔ confirmed check_30a7c90e68c7_11 e :=
  matched_iff check_30a7c90e68c7_11 e
example : tests check_30a7c90e68c7_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ed8e12d0b
原文节选
第十二条（节选）　机场、铁路（线、站）、港口、公路、隧道、桥梁的命名、更名，由其主管部门提出申请，
明示承办与办理环节
-/
def check_30a7c90e68c7_12 : Rule :=
  ⟨"机场、铁路（线、站）、港口、公路、隧道、桥梁的命名、更名，", false, .department, "其主管部门", .drafting, "提出申请"⟩
theorem rule_30a7c90e68c7_12 (e : Evidence) :
    review check_30a7c90e68c7_12 e = .matched ↔ confirmed check_30a7c90e68c7_12 e :=
  matched_iff check_30a7c90e68c7_12 e
example : tests check_30a7c90e68c7_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ed8e12d0b
原文节选
第十三条（节选）　开发区、示范区、特区、保税区、实验区、农场、林场、盐场、牧场、水库、灌渠、河堤、水闸，名胜古迹、纪念地，公园、旅游度假区、风景名胜区、自然保护区等命名、更名，由其主管部门提出申请，
明示承办与办理环节
-/
def check_30a7c90e68c7_13 : Rule :=
  ⟨"开发区、示范区、特区、保税区、实验区、农场、林场、盐场、牧场、水库、灌渠、河堤、水闸，名胜古迹、纪念地，公园、旅游度假区、风景名胜区、自然保护区等命名、更名，", false, .department, "其主管部门", .drafting, "提出申请"⟩
theorem rule_30a7c90e68c7_13 (e : Evidence) :
    review check_30a7c90e68c7_13 e = .matched ↔ confirmed check_30a7c90e68c7_13 e :=
  matched_iff check_30a7c90e68c7_13 e
example : tests check_30a7c90e68c7_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文节选
第十五条（节选）　燃气设施建设工程的勘察、设计、施工和监理，应当由具有相应资质的单位承担。
明示承办与办理环节
-/
def check_94644be9d427_15 : Rule :=
  ⟨"燃气设施建设工程的勘察、设计、施工和监理，应当", false, .unit, "具有相应资质的单位", .operation, "承担"⟩
theorem rule_94644be9d427_15 (e : Evidence) :
    review check_94644be9d427_15 e = .matched ↔ confirmed check_94644be9d427_15 e :=
  matched_iff check_94644be9d427_15 e
example : tests check_94644be9d427_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文节选
第四十一条（节选）　违反本条例规定，擅自占用绿地、临时占用绿地不按期退还的，由城镇绿化行政主管部门责令限期归还、恢复原状，
明示承办与办理环节
-/
def check_6dc80aa549da_41 : Rule :=
  ⟨"违反本条例规定，擅自占用绿地、临时占用绿地不按期退还的，", false, .department, "城镇绿化行政主管部门", .order, "责令限期归还、恢复原状"⟩
theorem rule_6dc80aa549da_41 (e : Evidence) :
    review check_6dc80aa549da_41 e = .matched ↔ confirmed check_6dc80aa549da_41 e :=
  matched_iff check_6dc80aa549da_41 e
example : tests check_6dc80aa549da_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省大伙房饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee1907fb08ba
原文节选
第二十八条（节选）　违反本条例规定，造成水源污染事故的，由生态环境主管部门责令限期治理，
明示承办与办理环节
-/
def check_0d76753d5ac8_28 : Rule :=
  ⟨"违反本条例规定，造成水源污染事故的，", false, .department, "生态环境主管部门", .order, "责令限期治理"⟩
theorem rule_0d76753d5ac8_28 (e : Evidence) :
    review check_0d76753d5ac8_28 e = .matched ↔ confirmed check_0d76753d5ac8_28 e :=
  matched_iff check_0d76753d5ac8_28 e
example : tests check_0d76753d5ac8_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128641e392311
原文节选
第十条（节选）　使用省调剂金，由市劳动和社会保障行政部门提出申请，
明示承办与办理环节
-/
def check_3aadb7c6210c_10 : Rule :=
  ⟨"使用省调剂金，", false, .department, "市劳动和社会保障行政部门", .drafting, "提出申请"⟩
theorem rule_3aadb7c6210c_10 (e : Evidence) :
    review check_3aadb7c6210c_10 e = .matched ↔ confirmed check_3aadb7c6210c_10 e :=
  matched_iff check_3aadb7c6210c_10 e
example : tests check_3aadb7c6210c_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第四十四条（节选）　跟踪检查结束后，有关专门委员会或者常务委员会有关工作机构应当提出跟踪检查报告，由主任会议决定印发常务委员会组成人员或者提请常务委员会审议。
明示承办与办理环节
-/
def check_2f9819b82902_44 : Rule :=
  ⟨"跟踪检查结束后，有关专门委员会或者常务委员会有关工作机构应当提出跟踪检查报告，", false, .meeting, "主任会议", .decision, "决定印发常务委员会组成人员或者提请常务委员会审议"⟩
theorem rule_2f9819b82902_44 (e : Evidence) :
    review check_2f9819b82902_44 e = .matched ↔ confirmed check_2f9819b82902_44 e :=
  matched_iff check_2f9819b82902_44 e
example : tests check_2f9819b82902_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f004e35f86c47
原文节选
第九条（节选）　补贴标准和办法由村民会议讨论决定，
明示承办与办理环节
-/
def check_c28e43681fd5_9 : Rule :=
  ⟨"补贴标准和办法", false, .meeting, "村民会议", .approval, "讨论决定"⟩
theorem rule_c28e43681fd5_9 (e : Evidence) :
    review check_c28e43681fd5_9 e = .matched ↔ confirmed check_c28e43681fd5_9 e :=
  matched_iff check_c28e43681fd5_9 e
example : tests check_c28e43681fd5_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e474f2f2ce4
原文节选
第七条（节选）　年度献血计划由无偿献血办事机构编制，
明示承办与办理环节
-/
def check_cb6714bc0a13_7 : Rule :=
  ⟨"年度献血计划", false, .agency, "无偿献血办事机构", .drafting, "编制"⟩
theorem rule_cb6714bc0a13_7 (e : Evidence) :
    review check_cb6714bc0a13_7 e = .matched ↔ confirmed check_cb6714bc0a13_7 e :=
  matched_iff check_cb6714bc0a13_7 e
example : tests check_cb6714bc0a13_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第十条（节选）　建设项目安全设施的设计，应当由具有设计资格的单位承担。
明示承办与办理环节
-/
def check_8b7aaf407bf8_10 : Rule :=
  ⟨"建设项目安全设施的设计，应当", false, .unit, "具有设计资格的单位", .operation, "承担"⟩
theorem rule_8b7aaf407bf8_10 (e : Evidence) :
    review check_8b7aaf407bf8_10 e = .matched ↔ confirmed check_8b7aaf407bf8_10 e :=
  matched_iff check_8b7aaf407bf8_10 e
example : tests check_8b7aaf407bf8_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第四十七条（节选）　科学技术三项经费（中间试验、新产品试制和重大科学研究项目补助费）在各级财政年度支出预算中所占的具体比例由各级人民政府予以规定。
明示承办与办理环节
-/
def check_6624395082bc_47 : Rule :=
  ⟨"科学技术三项经费（中间试验、新产品试制和重大科学研究项目补助费）在各级财政年度支出预算中所占的具体比例", false, .government, "各级人民政府", .decision, "予以规定"⟩
theorem rule_6624395082bc_47 (e : Evidence) :
    review check_6624395082bc_47 e = .matched ↔ confirmed check_6624395082bc_47 e :=
  matched_iff check_6624395082bc_47 e
example : tests check_6624395082bc_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723a6467775954
原文节选
第四十四条（节选）　第十条第一款和第十七条第二款有关市、县水行政主管部门的具体权限划分，由市人民政府确定。
明示承办与办理环节
-/
def check_74cae7631d21_44 : Rule :=
  ⟨"第十条第一款和第十七条第二款有关市、县水行政主管部门的具体权限划分，", false, .government, "市人民政府", .decision, "确定"⟩
theorem rule_74cae7631d21_44 (e : Evidence) :
    review check_74cae7631d21_44 e = .matched ↔ confirmed check_74cae7631d21_44 e :=
  matched_iff check_74cae7631d21_44 e
example : tests check_74cae7631d21_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文节选
第五十四条（节选）　违反本条例规定，出租汽车经营者未按照规定为乘客投保承运人责任险的，由道路运输管理机构责令限期投保；
明示承办与办理环节
-/
def check_88b55be550a7_54 : Rule :=
  ⟨"违反本条例规定，出租汽车经营者未按照规定为乘客投保承运人责任险的，", false, .agency, "道路运输管理机构", .order, "责令限期投保"⟩
theorem rule_88b55be550a7_54 (e : Evidence) :
    review check_88b55be550a7_54 e = .matched ↔ confirmed check_88b55be550a7_54 e :=
  matched_iff check_88b55be550a7_54 e
example : tests check_88b55be550a7_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
原文节选
第四十一条（节选）　本条例应用中的具体问题由省人民政府建设行政主管部门负责解释。
明示承办与办理环节
-/
def check_af4bfef039e4_41 : Rule :=
  ⟨"本条例应用中的具体问题", false, .department, "省人民政府建设行政主管部门", .response, "负责解释"⟩
theorem rule_af4bfef039e4_41 (e : Evidence) :
    review check_af4bfef039e4_41 e = .matched ↔ confirmed check_af4bfef039e4_41 e :=
  matched_iff check_af4bfef039e4_41 e
example : tests check_af4bfef039e4_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
原文节选
第四十三条（节选）　本条例应用中的具体问题由省人民政府负责解释。
明示承办与办理环节
-/
def check_9b8b0c46fd08_43 : Rule :=
  ⟨"本条例应用中的具体问题", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_9b8b0c46fd08_43 (e : Evidence) :
    review check_9b8b0c46fd08_43 e = .matched ↔ confirmed check_9b8b0c46fd08_43 e :=
  matched_iff check_9b8b0c46fd08_43 e
example : tests check_9b8b0c46fd08_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省机关团体企业事业单位治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128612cb2204b
原文节选
第二十条（节选）　本条例应用中的具体问题由省人民政府负责解释。
明示承办与办理环节
-/
def check_6d71afaefa2a_20 : Rule :=
  ⟨"本条例应用中的具体问题", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_6d71afaefa2a_20 (e : Evidence) :
    review check_6d71afaefa2a_20 e = .matched ↔ confirmed check_6d71afaefa2a_20 e :=
  matched_iff check_6d71afaefa2a_20 e
example : tests check_6d71afaefa2a_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省机动车污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee0acc98082a
原文节选
第二十九条（节选）　违反本条例规定，在用机动车经生态环境主管部门监督抽测达不到排放标准的，由生态环境主管部门责令限期维修、复检；
明示承办与办理环节
-/
def check_0d77b392756f_29 : Rule :=
  ⟨"违反本条例规定，在用机动车经生态环境主管部门监督抽测达不到排放标准的，", false, .department, "生态环境主管部门", .order, "责令限期维修、复检"⟩
theorem rule_0d77b392756f_29 (e : Evidence) :
    review check_0d77b392756f_29 e = .matched ↔ confirmed check_0d77b392756f_29 e :=
  matched_iff check_0d77b392756f_29 e
example : tests check_0d77b392756f_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第四十八条（节选）　本条例应用中的具体问题，由省卫生行政部门负责解释。
明示承办与办理环节
-/
def check_e4c371b8f299_48 : Rule :=
  ⟨"本条例应用中的具体问题，", false, .department, "省卫生行政部门", .response, "负责解释"⟩
theorem rule_e4c371b8f299_48 (e : Evidence) :
    review check_e4c371b8f299_48 e = .matched ↔ confirmed check_e4c371b8f299_48 e :=
  matched_iff check_e4c371b8f299_48 e
example : tests check_e4c371b8f299_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省水文条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c599ac32bf
原文节选
第二十五条（节选）　因工程建设致使水文测站改建的，所需费用由建设单位承担。
明示承办与办理环节
-/
def check_5448d1d67fce_25 : Rule :=
  ⟨"因工程建设致使水文测站改建的，所需费用", false, .unit, "建设单位", .operation, "承担"⟩
theorem rule_5448d1d67fce_25 (e : Evidence) :
    review check_5448d1d67fce_25 e = .matched ↔ confirmed check_5448d1d67fce_25 e :=
  matched_iff check_5448d1d67fce_25 e
example : tests check_5448d1d67fce_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《辽宁省流动人口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d80e41cb9
原文节选
第二十一条（节选）　本条例应用中的具体问题由省人民政府负责解释。
明示承办与办理环节
-/
def check_b3c01b660b25_21 : Rule :=
  ⟨"本条例应用中的具体问题", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_b3c01b660b25_21 (e : Evidence) :
    review check_b3c01b660b25_21 e = .matched ↔ confirmed check_b3c01b660b25_21 e :=
  matched_iff check_b3c01b660b25_21 e
example : tests check_b3c01b660b25_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省海洋渔业船舶安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094cc4510099d
原文节选
第十一条（节选）　海洋渔业船舶应当结合作业类型、场所和期限等进行编组作业，具体办法由省渔业渔政主管部门制定。
明示承办与办理环节
-/
def check_5b40b9fb44f8_11 : Rule :=
  ⟨"海洋渔业船舶应当结合作业类型、场所和期限等进行编组作业，具体办法", false, .department, "省渔业渔政主管部门", .drafting, "制定"⟩
theorem rule_5b40b9fb44f8_11 (e : Evidence) :
    review check_5b40b9fb44f8_11 e = .matched ↔ confirmed check_5b40b9fb44f8_11 e :=
  matched_iff check_5b40b9fb44f8_11 e
example : tests check_5b40b9fb44f8_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省渔业船舶监督检验条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859368a1898
原文节选
第十条（节选）　对检验合格的渔业船舶，由渔业船舶检验机构签发国家渔业船舶检验局统一印制的渔业船舶检验证书。
明示承办与办理环节
-/
def check_31a9e93aeb2b_10 : Rule :=
  ⟨"对检验合格的渔业船舶，", false, .agency, "渔业船舶检验机构", .operation, "签发国家渔业船舶检验局统一印制的渔业船舶检验证书"⟩
theorem rule_31a9e93aeb2b_10 (e : Evidence) :
    review check_31a9e93aeb2b_10 e = .matched ↔ confirmed check_31a9e93aeb2b_10 e :=
  matched_iff check_31a9e93aeb2b_10 e
example : tests check_31a9e93aeb2b_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《辽宁省渔港管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da7551ce1
原文节选
第七条（节选）　渔港由县渔业行政主管部门提出申请，
明示承办与办理环节
-/
def check_6749f98a0a72_7 : Rule :=
  ⟨"渔港", false, .department, "县渔业行政主管部门", .drafting, "提出申请"⟩
theorem rule_6749f98a0a72_7 (e : Evidence) :
    review check_6749f98a0a72_7 e = .matched ↔ confirmed check_6749f98a0a72_7 e :=
  matched_iff check_6749f98a0a72_7 e
example : tests check_6749f98a0a72_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
原文节选
第八条（节选）　卫生许可的具体办理办法，由省卫生计生行政主管部门制定。
明示承办与办理环节
-/
def check_cbdfd8f27e8b_8 : Rule :=
  ⟨"卫生许可的具体办理办法，", false, .department, "省卫生计生行政主管部门", .drafting, "制定"⟩
theorem rule_cbdfd8f27e8b_8 (e : Evidence) :
    review check_cbdfd8f27e8b_8 e = .matched ↔ confirmed check_cbdfd8f27e8b_8 e :=
  matched_iff check_cbdfd8f27e8b_8 e
example : tests check_cbdfd8f27e8b_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f832b01882f7b
原文节选
第二十一条（节选）　无上级主管单位或者出资人不明确的，由应急管理部门提请县级以上人民政府指定管理单位。
明示承办与办理环节
-/
def check_df5549b40c7b_21 : Rule :=
  ⟨"无上级主管单位或者出资人不明确的，", false, .department, "应急管理部门", .submission, "提请县级以上人民政府指定管理单位"⟩
theorem rule_df5549b40c7b_21 (e : Evidence) :
    review check_df5549b40c7b_21 e = .matched ↔ confirmed check_df5549b40c7b_21 e :=
  matched_iff check_df5549b40c7b_21 e
example : tests check_df5549b40c7b_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128610bd3202d
原文节选
第四条（节选）　也可以由大会主席团提出意见，
可选承办与办理环节
-/
def check_9fd599223f74_4 : Rule :=
  ⟨"也可以", true, .presidium, "大会主席团", .drafting, "提出意见"⟩
theorem rule_9fd599223f74_4 (e : Evidence) :
    review check_9fd599223f74_4 e = .matched ↔ confirmed check_9fd599223f74_4 e :=
  matched_iff check_9fd599223f74_4 e
example : tests check_9fd599223f74_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .unused, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d
原文节选
第二十五条（节选）　国家对行政执法文书的格式无统一规定的，由省人民政府所属行政执法部门制作本系统的统一文书格式，
明示承办与办理环节
-/
def check_3c0159d4cd24_25 : Rule :=
  ⟨"国家对行政执法文书的格式无统一规定的，", false, .department, "省人民政府所属行政执法部门", .drafting, "制作本系统的统一文书格式"⟩
theorem rule_3c0159d4cd24_25 (e : Evidence) :
    review check_3c0159d4cd24_25 e = .matched ↔ confirmed check_3c0159d4cd24_25 e :=
  matched_iff check_3c0159d4cd24_25 e
example : tests check_3c0159d4cd24_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第四十五条（节选）　本条例应用中的具体问题由省计量行政部门负责解释。
明示承办与办理环节
-/
def check_f7b27afeea21_45 : Rule :=
  ⟨"本条例应用中的具体问题", false, .department, "省计量行政部门", .response, "负责解释"⟩
theorem rule_f7b27afeea21_45 (e : Evidence) :
    review check_f7b27afeea21_45 e = .matched ↔ confirmed check_f7b27afeea21_45 e :=
  matched_iff check_f7b27afeea21_45 e
example : tests check_f7b27afeea21_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省风景名胜保护管理暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c942e2af9
原文节选
第十二条（节选）　省、市、县级风景名胜区的开发建设规划，由隶属地方人民政府审查同意，
明示承办与办理环节
-/
def check_0fb4fa168b77_12 : Rule :=
  ⟨"省、市、县级风景名胜区的开发建设规划，", false, .government, "隶属地方人民政府", .approval, "审查同意"⟩
theorem rule_0fb4fa168b77_12 (e : Evidence) :
    review check_0fb4fa168b77_12 e = .matched ↔ confirmed check_0fb4fa168b77_12 e :=
  matched_iff check_0fb4fa168b77_12 e
example : tests check_0fb4fa168b77_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第五十二条（节选）　禁止经营的食品目录由市市场监督管理部门制定，
明示承办与办理环节
-/
def check_7eb974fe22eb_52 : Rule :=
  ⟨"禁止经营的食品目录", false, .department, "市市场监督管理部门", .drafting, "制定"⟩
theorem rule_7eb974fe22eb_52 (e : Evidence) :
    review check_7eb974fe22eb_52 e = .matched ↔ confirmed check_7eb974fe22eb_52 e :=
  matched_iff check_7eb974fe22eb_52 e
example : tests check_7eb974fe22eb_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第八十条（节选）　食品小作坊、小餐饮、小食杂店、食品摊贩在十二个月内累计三次因违反本条例规定受到责令停产停业、吊销许可证、注销登记备案卡以外处罚的，由市场监督管理部门责令停产停业，
明示承办与办理环节
-/
def check_7eb974fe22eb_80 : Rule :=
  ⟨"食品小作坊、小餐饮、小食杂店、食品摊贩在十二个月内累计三次因违反本条例规定受到责令停产停业、吊销许可证、注销登记备案卡以外处罚的，", false, .department, "市场监督管理部门", .order, "责令停产停业"⟩
theorem rule_7eb974fe22eb_80 (e : Evidence) :
    review check_7eb974fe22eb_80 e = .matched ↔ confirmed check_7eb974fe22eb_80 e :=
  matched_iff check_7eb974fe22eb_80 e
example : tests check_7eb974fe22eb_80 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
