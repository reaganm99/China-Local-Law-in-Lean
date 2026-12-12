import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第六十九条（节选）　违反本条例第二十八条第二款规定的，由同级人民政府或者上级行政主管部门责令限期改正；
机关承办候选逐项核对
-/
def check_a3325c4dc336_69 : Rule :=
  ⟨"违反本条例第二十八条第二款规定的，", "同级人民政府", "上级行政主管部门", "责令限期改正"⟩
theorem rule_a3325c4dc336_69 (e : Evidence) :
    review check_a3325c4dc336_69 e = .found ↔ (e check_a3325c4dc336_69).applicable = .yes ∧
      (documented check_a3325c4dc336_69 e check_a3325c4dc336_69.first ∨ documented check_a3325c4dc336_69 e check_a3325c4dc336_69.second) :=
  found_iff check_a3325c4dc336_69 e
example : tests check_a3325c4dc336_69 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《贵州省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c708ff07df
原文节选
第三十一条（节选）　劳动和社会保障行政部门或者有关部门的工作人员在履行相应职责中，徇私舞弊、滥用职权、玩忽职守，尚不构成犯罪的，由所在单位或者主管机关依法给予行政处分。
机关承办候选逐项核对
-/
def check_6b718a41a3f5_31 : Rule :=
  ⟨"劳动和社会保障行政部门或者有关部门的工作人员在履行相应职责中，徇私舞弊、滥用职权、玩忽职守，尚不构成犯罪的，", "所在单位", "主管机关", "依法给予行政处分"⟩
theorem rule_6b718a41a3f5_31 (e : Evidence) :
    review check_6b718a41a3f5_31 e = .found ↔ (e check_6b718a41a3f5_31).applicable = .yes ∧
      (documented check_6b718a41a3f5_31 e check_6b718a41a3f5_31.first ∨ documented check_6b718a41a3f5_31 e check_6b718a41a3f5_31.second) :=
  found_iff check_6b718a41a3f5_31 e
example : tests check_6b718a41a3f5_31 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《贵州省华侨捐赠公益事业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c36226043e
原文节选
第二十三条（节选）　国家工作人员在华侨捐赠工作中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，由所在单位或者主管部门给予行政处分。
机关承办候选逐项核对
-/
def check_003ff34e21d9_23 : Rule :=
  ⟨"国家工作人员在华侨捐赠工作中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，", "所在单位", "主管部门", "给予行政处分"⟩
theorem rule_003ff34e21d9_23 (e : Evidence) :
    review check_003ff34e21d9_23 e = .found ↔ (e check_003ff34e21d9_23).applicable = .yes ∧
      (documented check_003ff34e21d9_23 e check_003ff34e21d9_23.first ∨ documented check_003ff34e21d9_23 e check_003ff34e21d9_23.second) :=
  found_iff check_003ff34e21d9_23 e
example : tests check_003ff34e21d9_23 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第四十五条（节选）　选出的地方各级人民代表大会的代表，由本级人民代表大会常务委员会代表资格审查委员会或者乡级人民代表大会代表资格审查委员会进行代表资格审查并提出审查报告，
机关承办候选逐项核对
-/
def check_e5d95655f0a8_45 : Rule :=
  ⟨"选出的地方各级人民代表大会的代表，", "本级人民代表大会常务委员会代表资格审查委员会", "乡级人民代表大会代表资格审查委员会", "进行代表资格审查并提出审查报告"⟩
theorem rule_e5d95655f0a8_45 (e : Evidence) :
    review check_e5d95655f0a8_45 e = .found ↔ (e check_e5d95655f0a8_45).applicable = .yes ∧
      (documented check_e5d95655f0a8_45 e check_e5d95655f0a8_45.first ∨ documented check_e5d95655f0a8_45 e check_e5d95655f0a8_45.second) :=
  found_iff check_e5d95655f0a8_45 e
example : tests check_e5d95655f0a8_45 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《贵州省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301699e463e6e6964
原文节选
第二十九条（节选）　国有林场管理机构与其他单位或者个人发生林地、林木权属争议的，由所在地县级以上人民政府或者乡级人民政府依法处理。
机关承办候选逐项核对
-/
def check_d2f6205bd09d_29 : Rule :=
  ⟨"国有林场管理机构与其他单位或者个人发生林地、林木权属争议的，", "所在地县级以上人民政府", "乡级人民政府", "依法处理"⟩
theorem rule_d2f6205bd09d_29 (e : Evidence) :
    review check_d2f6205bd09d_29 e = .found ↔ (e check_d2f6205bd09d_29).applicable = .yes ∧
      (documented check_d2f6205bd09d_29 e check_d2f6205bd09d_29.first ∨ documented check_d2f6205bd09d_29 e check_d2f6205bd09d_29.second) :=
  found_iff check_d2f6205bd09d_29 e
example : tests check_d2f6205bd09d_29 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文节选
第五条（节选）　居民委员会成员的具体名额，根据居民委员会的规模大小、工作任务等情况，在街道办事处指导下，由居民会议或者居民代表会议讨论决定。
会议承办候选逐项核对
-/
def check_4b702b7d787b_5 : Rule :=
  ⟨"居民委员会成员的具体名额，根据居民委员会的规模大小、工作任务等情况，在街道办事处指导下，", "居民会议", "居民代表会议", "讨论决定"⟩
theorem rule_4b702b7d787b_5 (e : Evidence) :
    review check_4b702b7d787b_5 e = .found ↔ (e check_4b702b7d787b_5).applicable = .yes ∧
      (documented check_4b702b7d787b_5 e check_4b702b7d787b_5.first ∨ documented check_4b702b7d787b_5 e check_4b702b7d787b_5.second) :=
  found_iff check_4b702b7d787b_5 e
example : tests check_4b702b7d787b_5 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第七十一条（节选）　对扶贫开发工作可能产生较大影响的重大政策和项目，应当由县级以上人民政府或者省扶贫工作领导机构组织开展贫困影响评估。
机关承办候选逐项核对
-/
def check_fbfe4831ebdb_71 : Rule :=
  ⟨"对扶贫开发工作可能产生较大影响的重大政策和项目，应当", "县级以上人民政府", "省扶贫工作领导机构", "组织开展贫困影响评估"⟩
theorem rule_fbfe4831ebdb_71 (e : Evidence) :
    review check_fbfe4831ebdb_71 e = .found ↔ (e check_fbfe4831ebdb_71).applicable = .yes ∧
      (documented check_fbfe4831ebdb_71 e check_fbfe4831ebdb_71.first ∨ documented check_fbfe4831ebdb_71 e check_fbfe4831ebdb_71.second) :=
  found_iff check_fbfe4831ebdb_71 e
example : tests check_fbfe4831ebdb_71 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《贵州省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7be830895
原文节选
第四十二条（节选）　国家机关违反本规定，不依法履行职责，由其上级国家机关或者监察机关责令改正。
机关承办候选逐项核对
-/
def check_3c5c2a096c79_42 : Rule :=
  ⟨"国家机关违反本规定，不依法履行职责，", "其上级国家机关", "监察机关", "责令改正"⟩
theorem rule_3c5c2a096c79_42 (e : Evidence) :
    review check_3c5c2a096c79_42 e = .found ↔ (e check_3c5c2a096c79_42).applicable = .yes ∧
      (documented check_3c5c2a096c79_42 e check_3c5c2a096c79_42.first ∨ documented check_3c5c2a096c79_42 e check_3c5c2a096c79_42.second) :=
  found_iff check_3c5c2a096c79_42 e
example : tests check_3c5c2a096c79_42 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文节选
第三十八条（节选）　行政机关工作人员在特许经营监督管理工作中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，由其上级机关或者监察机关责令改正，
机关承办候选逐项核对
-/
def check_68dfe638cb55_38 : Rule :=
  ⟨"行政机关工作人员在特许经营监督管理工作中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，", "其上级机关", "监察机关", "责令改正"⟩
theorem rule_68dfe638cb55_38 (e : Evidence) :
    review check_68dfe638cb55_38 e = .found ↔ (e check_68dfe638cb55_38).applicable = .yes ∧
      (documented check_68dfe638cb55_38 e check_68dfe638cb55_38.first ∨ documented check_68dfe638cb55_38 e check_68dfe638cb55_38.second) :=
  found_iff check_68dfe638cb55_38 e
example : tests check_68dfe638cb55_38 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第五十八条（节选）　建设工程的投资估算、设计概算应当由具有编制能力的设计单位或者具有相应资质的工程造价咨询机构编制。
机关承办候选逐项核对
-/
def check_314e16b7b217_58 : Rule :=
  ⟨"建设工程的投资估算、设计概算应当", "具有编制能力的设计单位", "具有相应资质的工程造价咨询机构", "编制"⟩
theorem rule_314e16b7b217_58 (e : Evidence) :
    review check_314e16b7b217_58 e = .found ↔ (e check_314e16b7b217_58).applicable = .yes ∧
      (documented check_314e16b7b217_58 e check_314e16b7b217_58.first ∨ documented check_314e16b7b217_58 e check_314e16b7b217_58.second) :=
  found_iff check_314e16b7b217_58 e
example : tests check_314e16b7b217_58 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第六十二条（节选）　违反本条例规定，由县级以上人民政府住房城乡建设主管部门或者有关部门依法予以处罚。
机关承办候选逐项核对
-/
def check_314e16b7b217_62 : Rule :=
  ⟨"违反本条例规定，", "县级以上人民政府住房城乡建设主管部门", "有关部门", "依法予以处罚"⟩
theorem rule_314e16b7b217_62 (e : Evidence) :
    review check_314e16b7b217_62 e = .found ↔ (e check_314e16b7b217_62).applicable = .yes ∧
      (documented check_314e16b7b217_62 e check_314e16b7b217_62.first ∨ documented check_314e16b7b217_62 e check_314e16b7b217_62.second) :=
  found_iff check_314e16b7b217_62 e
example : tests check_314e16b7b217_62 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《贵州省新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efe488fdd470d
原文节选
第二十五条（节选）　各级住房和城乡建设行政主管部门和其他有关行政主管部门的工作人员违反本条例规定，滥用职权、徇私舞弊、玩忽职守尚不构成犯罪的，由其所在单位或上级主管部门依法给予行政处分。
机关承办候选逐项核对
-/
def check_4a6f1fae5f98_25 : Rule :=
  ⟨"各级住房和城乡建设行政主管部门和其他有关行政主管部门的工作人员违反本条例规定，滥用职权、徇私舞弊、玩忽职守尚不构成犯罪的，", "其所在单位", "上级主管部门", "依法给予行政处分"⟩
theorem rule_4a6f1fae5f98_25 (e : Evidence) :
    review check_4a6f1fae5f98_25 e = .found ↔ (e check_4a6f1fae5f98_25).applicable = .yes ∧
      (documented check_4a6f1fae5f98_25 e check_4a6f1fae5f98_25.first ∨ documented check_4a6f1fae5f98_25 e check_4a6f1fae5f98_25.second) :=
  found_iff check_4a6f1fae5f98_25 e
example : tests check_4a6f1fae5f98_25 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文节选
第五条（节选）　村民委员会成员的具体名额，根据村的规模大小、经济发展等情况，在乡、民族乡、镇的人民政府指导下，由村民会议或者村民代表会议讨论决定。
会议承办候选逐项核对
-/
def check_62ffca8ef43f_5 : Rule :=
  ⟨"村民委员会成员的具体名额，根据村的规模大小、经济发展等情况，在乡、民族乡、镇的人民政府指导下，", "村民会议", "村民代表会议", "讨论决定"⟩
theorem rule_62ffca8ef43f_5 (e : Evidence) :
    review check_62ffca8ef43f_5 e = .found ↔ (e check_62ffca8ef43f_5).applicable = .yes ∧
      (documented check_62ffca8ef43f_5 e check_62ffca8ef43f_5.first ∨ documented check_62ffca8ef43f_5 e check_62ffca8ef43f_5.second) :=
  found_iff check_62ffca8ef43f_5 e
example : tests check_62ffca8ef43f_5 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《贵州省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116caa8d163f
原文节选
第六条（节选）　在林地管理工作中成绩突出的单位和个人，由人民政府或者林业主管部门给予表彰奖励。
机关承办候选逐项核对
-/
def check_8c6fef6b2cdb_6 : Rule :=
  ⟨"在林地管理工作中成绩突出的单位和个人，", "人民政府", "林业主管部门", "给予表彰奖励"⟩
theorem rule_8c6fef6b2cdb_6 (e : Evidence) :
    review check_8c6fef6b2cdb_6 e = .found ↔ (e check_8c6fef6b2cdb_6).applicable = .yes ∧
      (documented check_8c6fef6b2cdb_6 e check_8c6fef6b2cdb_6.first ∨ documented check_8c6fef6b2cdb_6 e check_8c6fef6b2cdb_6.second) :=
  found_iff check_8c6fef6b2cdb_6 e
example : tests check_8c6fef6b2cdb_6 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《贵州省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcee6fb5bd7
原文节选
第二十一条（节选）　气候可行性论证报告或者其篇章应当由经国家有关机构认可的具有相应论证能力的组织或者机构出具。
机关承办候选逐项核对
-/
def check_d084b077a4f8_21 : Rule :=
  ⟨"气候可行性论证报告或者其篇章应当", "经国家有关机构认可的具有相应论证能力的组织", "机构", "出具"⟩
theorem rule_d084b077a4f8_21 (e : Evidence) :
    review check_d084b077a4f8_21 e = .found ↔ (e check_d084b077a4f8_21).applicable = .yes ∧
      (documented check_d084b077a4f8_21 e check_d084b077a4f8_21.first ∨ documented check_d084b077a4f8_21 e check_d084b077a4f8_21.second) :=
  found_iff check_d084b077a4f8_21 e
example : tests check_d084b077a4f8_21 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《贵州省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5b9fcb974164
原文节选
第十二条（节选）　跨部门、跨行业的矛盾纠纷，应当由负有化解职责的国家机关或者具有社会公共事务管理职能的组织协调配合、联动化解。
机关承办候选逐项核对
-/
def check_5c30ecbae853_12 : Rule :=
  ⟨"跨部门、跨行业的矛盾纠纷，应当", "负有化解职责的国家机关", "具有社会公共事务管理职能的组织", "协调配合、联动化解"⟩
theorem rule_5c30ecbae853_12 (e : Evidence) :
    review check_5c30ecbae853_12 e = .found ↔ (e check_5c30ecbae853_12).applicable = .yes ∧
      (documented check_5c30ecbae853_12 e check_5c30ecbae853_12.first ∨ documented check_5c30ecbae853_12 e check_5c30ecbae853_12.second) :=
  found_iff check_5c30ecbae853_12 e
example : tests check_5c30ecbae853_12 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《贵州省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d597631493
原文节选
第三十一条（节选）　克扣、截留、挪用科普经费或者捐赠款物的，由所在单位或者上级行政部门责令改正；
机关承办候选逐项核对
-/
def check_6256590e2fc5_31 : Rule :=
  ⟨"克扣、截留、挪用科普经费或者捐赠款物的，", "所在单位", "上级行政部门", "责令改正"⟩
theorem rule_6256590e2fc5_31 (e : Evidence) :
    review check_6256590e2fc5_31 e = .found ↔ (e check_6256590e2fc5_31).applicable = .yes ∧
      (documented check_6256590e2fc5_31 e check_6256590e2fc5_31.first ∨ documented check_6256590e2fc5_31 e check_6256590e2fc5_31.second) :=
  found_iff check_6256590e2fc5_31 e
example : tests check_6256590e2fc5_31 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《贵州省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d597631493
原文节选
第三十二条（节选）　擅自改变科普场所性质，侵占科普场所、设施的，由所在单位或者上级行政部门责令改正；
机关承办候选逐项核对
-/
def check_6256590e2fc5_32 : Rule :=
  ⟨"擅自改变科普场所性质，侵占科普场所、设施的，", "所在单位", "上级行政部门", "责令改正"⟩
theorem rule_6256590e2fc5_32 (e : Evidence) :
    review check_6256590e2fc5_32 e = .found ↔ (e check_6256590e2fc5_32).applicable = .yes ∧
      (documented check_6256590e2fc5_32 e check_6256590e2fc5_32.first ∨ documented check_6256590e2fc5_32 e check_6256590e2fc5_32.second) :=
  found_iff check_6256590e2fc5_32 e
example : tests check_6256590e2fc5_32 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
