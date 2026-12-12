import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第十七条（节选）　市、县（市、区）人民政府应当加强旅游停车设施的规划建设，
加强工作
-/
def check_0c77b42616b3_17 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "旅游停车设施的规划建设"⟩
theorem rule_0c77b42616b3_17 (e : Evidence) :
    review check_0c77b42616b3_17 e = .missing ↔ gap check_0c77b42616b3_17 e :=
  gap_iff check_0c77b42616b3_17 e
example : tests check_0c77b42616b3_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当加强黄河流域生态保护，
加强工作
-/
def check_0c77b42616b3_23 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "黄河流域生态保护"⟩
theorem rule_0c77b42616b3_23 (e : Evidence) :
    review check_0c77b42616b3_23 e = .missing ↔ gap check_0c77b42616b3_23 e :=
  gap_iff check_0c77b42616b3_23 e
example : tests check_0c77b42616b3_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第五十六条（节选）　市、县（市、区）文化和旅游主管部门应当加强大数据分析，
加强工作
-/
def check_0c77b42616b3_56 : Rule := ⟨"市、县（市、区）文化和旅游主管部门", .strengthen, "大数据分析"⟩
theorem rule_0c77b42616b3_56 (e : Evidence) :
    review check_0c77b42616b3_56 e = .missing ↔ gap check_0c77b42616b3_56 e :=
  gap_iff check_0c77b42616b3_56 e
example : tests check_0c77b42616b3_56 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第五十七条（节选）　市、县（市、区）文化和旅游主管部门应当组织实施旅游业的国家标准、行业标准和地方标准。
组织实施事项
-/
def check_0c77b42616b3_57 : Rule := ⟨"市、县（市、区）文化和旅游主管部门", .organizeImplement, "旅游业的国家标准、行业标准和地方标准"⟩
theorem rule_0c77b42616b3_57 (e : Evidence) :
    review check_0c77b42616b3_57 e = .missing ↔ gap check_0c77b42616b3_57 e :=
  gap_iff check_0c77b42616b3_57 e
example : tests check_0c77b42616b3_57 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文节选
第三十二条（节选）　市、相关县（市）、区有关行政主管部门应当加强对出入北山车辆的管理。
加强工作
-/
def check_1083206f7556_32 : Rule := ⟨"市、相关县（市）、区有关行政主管部门", .strengthen, "对出入北山车辆的管理"⟩
theorem rule_1083206f7556_32 (e : Evidence) :
    review check_1083206f7556_32 e = .missing ↔ gap check_1083206f7556_32 e :=
  gap_iff check_1083206f7556_32 e
example : tests check_1083206f7556_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市四大怀药保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3592804646c
原文节选
第四条（节选）　市、县（市）、区人民政府应当加强对怀药保护和发展工作的领导，
加强工作
-/
def check_5e700f32e097_4 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "对怀药保护和发展工作的领导"⟩
theorem rule_5e700f32e097_4 (e : Evidence) :
    review check_5e700f32e097_4 e = .missing ↔ gap check_5e700f32e097_4 e :=
  gap_iff check_5e700f32e097_4 e
example : tests check_5e700f32e097_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市四大怀药保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3592804646c
原文节选
第七条（节选）　农业农村、林业等部门应当加强对怀药种质资源的保护和利用。
加强工作
-/
def check_5e700f32e097_7 : Rule := ⟨"农业农村、林业等部门", .strengthen, "对怀药种质资源的保护和利用"⟩
theorem rule_5e700f32e097_7 (e : Evidence) :
    review check_5e700f32e097_7 e = .missing ↔ gap check_5e700f32e097_7 e :=
  gap_iff check_5e700f32e097_7 e
example : tests check_5e700f32e097_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市四大怀药保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3592804646c
原文节选
第十九条（节选）　市、县（市）、区人民政府应当加强对怀药产业的政策扶持，
加强工作
-/
def check_5e700f32e097_19 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "对怀药产业的政策扶持"⟩
theorem rule_5e700f32e097_19 (e : Evidence) :
    review check_5e700f32e097_19 e = .missing ↔ gap check_5e700f32e097_19 e :=
  gap_iff check_5e700f32e097_19 e
example : tests check_5e700f32e097_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市四大怀药保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3592804646c
原文节选
第二十三条（节选）　市、县（市）、区人民政府应当加强怀药产业专业人才队伍建设，
加强工作
-/
def check_5e700f32e097_23 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "怀药产业专业人才队伍建设"⟩
theorem rule_5e700f32e097_23 (e : Evidence) :
    review check_5e700f32e097_23 e = .missing ↔ gap check_5e700f32e097_23 e :=
  gap_iff check_5e700f32e097_23 e
example : tests check_5e700f32e097_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市四大怀药保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3592804646c
原文节选
第二十五条（节选）　市、县（市）、区人民政府及其有关部门应当加强对怀药文化的宣传推广，
加强工作
-/
def check_5e700f32e097_25 : Rule := ⟨"市、县（市）、区人民政府及其有关部门", .strengthen, "对怀药文化的宣传推广"⟩
theorem rule_5e700f32e097_25 (e : Evidence) :
    review check_5e700f32e097_25 e = .missing ↔ gap check_5e700f32e097_25 e :=
  gap_iff check_5e700f32e097_25 e
example : tests check_5e700f32e097_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第十五条（节选）　市、县（市）自然资源和规划主管部门应当加强对城市风貌的规划设计和控制引导，
加强工作
-/
def check_ad3f4c51018f_15 : Rule := ⟨"市、县（市）自然资源和规划主管部门", .strengthen, "对城市风貌的规划设计和控制引导"⟩
theorem rule_ad3f4c51018f_15 (e : Evidence) :
    review check_ad3f4c51018f_15 e = .missing ↔ gap check_ad3f4c51018f_15 e :=
  gap_iff check_ad3f4c51018f_15 e
example : tests check_ad3f4c51018f_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第二十二条（节选）　自然资源和规划、农业农村部门应当加强对耕地用途管制政策的宣传教育，
加强工作
-/
def check_ad3f4c51018f_22 : Rule := ⟨"自然资源和规划、农业农村部门", .strengthen, "对耕地用途管制政策的宣传教育"⟩
theorem rule_ad3f4c51018f_22 (e : Evidence) :
    review check_ad3f4c51018f_22 e = .missing ↔ gap check_ad3f4c51018f_22 e :=
  gap_iff check_ad3f4c51018f_22 e
example : tests check_ad3f4c51018f_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第三十九条（节选）　市、县（市）、区人民政府应当加强对违法建筑处置工作的领导，
加强工作
-/
def check_ad3f4c51018f_39 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "对违法建筑处置工作的领导"⟩
theorem rule_ad3f4c51018f_39 (e : Evidence) :
    review check_ad3f4c51018f_39 e = .missing ↔ gap check_ad3f4c51018f_39 e :=
  gap_iff check_ad3f4c51018f_39 e
example : tests check_ad3f4c51018f_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第五十八条（节选）　市人民代表大会常务委员会工作机构、办事机构应当加强立法宣传工作，
加强工作
-/
def check_2171a2ca3155_58 : Rule := ⟨"市人民代表大会常务委员会工作机构、办事机构", .strengthen, "立法宣传工作"⟩
theorem rule_2171a2ca3155_58 (e : Evidence) :
    review check_2171a2ca3155_58 e = .missing ↔ gap check_2171a2ca3155_58 e :=
  gap_iff check_2171a2ca3155_58 e
example : tests check_2171a2ca3155_58 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第三十六条（节选）　市、县（市）、区人大常委会应当加强对城乡社区治理工作的监督，
加强工作
-/
def check_0adaa575d7d1_36 : Rule := ⟨"市、县（市）、区人大常委会", .strengthen, "对城乡社区治理工作的监督"⟩
theorem rule_0adaa575d7d1_36 (e : Evidence) :
    review check_0adaa575d7d1_36 e = .missing ↔ gap check_0adaa575d7d1_36 e :=
  gap_iff check_0adaa575d7d1_36 e
example : tests check_0adaa575d7d1_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对城市市容和环境卫生工作的领导，
加强工作
-/
def check_207f9aafe634_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对城市市容和环境卫生工作的领导"⟩
theorem rule_207f9aafe634_4 (e : Evidence) :
    review check_207f9aafe634_4 e = .missing ↔ gap check_207f9aafe634_4 e :=
  gap_iff check_207f9aafe634_4 e
example : tests check_207f9aafe634_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第六条（节选）　市、县（市、区）人民政府应当加强城市市容和环境卫生信息化建设，
加强工作
-/
def check_207f9aafe634_6 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "城市市容和环境卫生信息化建设"⟩
theorem rule_207f9aafe634_6 (e : Evidence) :
    review check_207f9aafe634_6 e = .missing ↔ gap check_207f9aafe634_6 e :=
  gap_iff check_207f9aafe634_6 e
example : tests check_207f9aafe634_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文节选
第八条（节选）　市、县（市、区）人民政府应当组织开展义务植树活动。
组织开展活动
-/
def check_49d37d16ddd2_8 : Rule := ⟨"市、县（市、区）人民政府", .organizeConduct, "义务植树活动"⟩
theorem rule_49d37d16ddd2_8 (e : Evidence) :
    review check_49d37d16ddd2_8 e = .missing ↔ gap check_49d37d16ddd2_8 e :=
  gap_iff check_49d37d16ddd2_8 e
example : tests check_49d37d16ddd2_8 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《焦作市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当加强对煤炭运输、仓储、加工、配送、交易企业的管理，
加强工作
-/
def check_0abe56a7124d_28 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对煤炭运输、仓储、加工、配送、交易企业的管理"⟩
theorem rule_0abe56a7124d_28 (e : Evidence) :
    review check_0abe56a7124d_28 e = .missing ↔ gap check_0abe56a7124d_28 e :=
  gap_iff check_0abe56a7124d_28 e
example : tests check_0abe56a7124d_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文节选
第二十四条（节选）　市、沿河县（区）人民政府应当加强大沙河岸线管理，
加强工作
-/
def check_dbc64dfbe1ad_24 : Rule := ⟨"市、沿河县（区）人民政府", .strengthen, "大沙河岸线管理"⟩
theorem rule_dbc64dfbe1ad_24 (e : Evidence) :
    review check_dbc64dfbe1ad_24 e = .missing ↔ gap check_dbc64dfbe1ad_24 e :=
  gap_iff check_dbc64dfbe1ad_24 e
example : tests check_dbc64dfbe1ad_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文节选
第三十六条（节选）　市、沿河县（区）人民政府应当加强对大沙河保护管理区内旅游、休闲、文化、体育、餐饮以及其他经营活动的管理。
加强工作
-/
def check_dbc64dfbe1ad_36 : Rule := ⟨"市、沿河县（区）人民政府", .strengthen, "对大沙河保护管理区内旅游、休闲、文化、体育、餐饮以及其他经营活动的管理"⟩
theorem rule_dbc64dfbe1ad_36 (e : Evidence) :
    review check_dbc64dfbe1ad_36 e = .missing ↔ gap check_dbc64dfbe1ad_36 e :=
  gap_iff check_dbc64dfbe1ad_36 e
example : tests check_dbc64dfbe1ad_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市太极拳保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1ac88c54db0
原文节选
第十一条（节选）　市、温县人民政府应当加强太极拳文化生态保护区建设，
加强工作
-/
def check_39c6edf11b33_11 : Rule := ⟨"市、温县人民政府", .strengthen, "太极拳文化生态保护区建设"⟩
theorem rule_39c6edf11b33_11 (e : Evidence) :
    review check_39c6edf11b33_11 e = .missing ↔ gap check_39c6edf11b33_11 e :=
  gap_iff check_39c6edf11b33_11 e
example : tests check_39c6edf11b33_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市太极拳保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1ac88c54db0
原文节选
第二十九条（节选）　市、温县人民政府应当加强太极拳文化交流传播，
加强工作
-/
def check_39c6edf11b33_29 : Rule := ⟨"市、温县人民政府", .strengthen, "太极拳文化交流传播"⟩
theorem rule_39c6edf11b33_29 (e : Evidence) :
    review check_39c6edf11b33_29 e = .missing ↔ gap check_39c6edf11b33_29 e :=
  gap_iff check_39c6edf11b33_29 e
example : tests check_39c6edf11b33_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838318c6b45623
原文节选
第二十一条（节选）　市、县（市）、区人民政府及有关部门应当加强公共图书馆、中小学图书馆、社区（村）图书室、城市书房等全民阅读设施建设，
加强工作
-/
def check_9d349b93e0eb_21 : Rule := ⟨"市、县（市）、区人民政府及有关部门", .strengthen, "公共图书馆、中小学图书馆、社区（村）图书室、城市书房等全民阅读设施建设"⟩
theorem rule_9d349b93e0eb_21 (e : Evidence) :
    review check_9d349b93e0eb_21 e = .missing ↔ gap check_9d349b93e0eb_21 e :=
  gap_iff check_9d349b93e0eb_21 e
example : tests check_9d349b93e0eb_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第三十七条（节选）　市、县（市、区）人民政府及其有关部门应当加强生活垃圾分类的宣传教育，
加强工作
-/
def check_a155eacb85eb_37 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "生活垃圾分类的宣传教育"⟩
theorem rule_a155eacb85eb_37 (e : Evidence) :
    review check_a155eacb85eb_37 e = .missing ↔ gap check_a155eacb85eb_37 e :=
  gap_iff check_a155eacb85eb_37 e
example : tests check_a155eacb85eb_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
