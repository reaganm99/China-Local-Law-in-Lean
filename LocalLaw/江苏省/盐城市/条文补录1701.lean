import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第四十三条（节选）　市、县（市、区）人民政府应当加强建设生态优美、城市文明、社会平安稳定、公共设施完备，
加强工作
-/
def check_6933ba02e798_43 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "建设生态优美、城市文明、社会平安稳定、公共设施完备"⟩
theorem rule_6933ba02e798_43 (e : Evidence) :
    review check_6933ba02e798_43 e = .missing ↔ gap check_6933ba02e798_43 e :=
  gap_iff check_6933ba02e798_43 e
example : tests check_6933ba02e798_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第六十一条（节选）　市、县（市、区）人民政府应当加强公共法律服务体系建设，
加强工作
-/
def check_6933ba02e798_61 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "公共法律服务体系建设"⟩
theorem rule_6933ba02e798_61 (e : Evidence) :
    review check_6933ba02e798_61 e = .missing ↔ gap check_6933ba02e798_61 e :=
  gap_iff check_6933ba02e798_61 e
example : tests check_6933ba02e798_61 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强停车管理工作的组织领导，
加强工作
-/
def check_03b784ddc9c4_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "停车管理工作的组织领导"⟩
theorem rule_03b784ddc9c4_4 (e : Evidence) :
    review check_03b784ddc9c4_4 e = .missing ↔ gap check_03b784ddc9c4_4 e :=
  gap_iff check_03b784ddc9c4_4 e
example : tests check_03b784ddc9c4_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门、基层组织应当开展依法、文明、科学养犬宣传教育。
开展活动
-/
def check_4fa7f10b09c5_7 : Rule := ⟨"市、县（市、区）人民政府及其有关部门、基层组织", .conduct, "依法、文明、科学养犬宣传教育"⟩
theorem rule_4fa7f10b09c5_7 (e : Evidence) :
    review check_4fa7f10b09c5_7 e = .missing ↔ gap check_4fa7f10b09c5_7 e :=
  gap_iff check_4fa7f10b09c5_7 e
example : tests check_4fa7f10b09c5_7 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第六十五条（节选）　专门委员会、常务委员会工作机构应当加强立法宣传工作，
加强工作
-/
def check_3cc0e546483a_65 : Rule := ⟨"专门委员会、常务委员会工作机构", .strengthen, "立法宣传工作"⟩
theorem rule_3cc0e546483a_65 (e : Evidence) :
    review check_3cc0e546483a_65 e = .missing ↔ gap check_3cc0e546483a_65 e :=
  gap_iff check_3cc0e546483a_65 e
example : tests check_3cc0e546483a_65 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市反食品浪费规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93d288da2ed4
原文节选
第五条（节选）　机关、人民团体、国有企业事业单位应当加强公务接待、会议、培训等公务活动用餐管理，
加强工作
-/
def check_fed31ad9f2e7_5 : Rule := ⟨"机关、人民团体、国有企业事业单位", .strengthen, "公务接待、会议、培训等公务活动用餐管理"⟩
theorem rule_fed31ad9f2e7_5 (e : Evidence) :
    review check_fed31ad9f2e7_5 e = .missing ↔ gap check_fed31ad9f2e7_5 e :=
  gap_iff check_fed31ad9f2e7_5 e
example : tests check_fed31ad9f2e7_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市反食品浪费规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93d288da2ed4
原文节选
第八条（节选）　学校应当加强学校食堂餐饮服务管理，
加强工作
-/
def check_fed31ad9f2e7_8 : Rule := ⟨"学校", .strengthen, "学校食堂餐饮服务管理"⟩
theorem rule_fed31ad9f2e7_8 (e : Evidence) :
    review check_fed31ad9f2e7_8 e = .missing ↔ gap check_fed31ad9f2e7_8 e :=
  gap_iff check_fed31ad9f2e7_8 e
example : tests check_fed31ad9f2e7_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第四条（节选）　市、县（市）人民政府应当加强规划管理机构建设，
加强工作
-/
def check_28c886dec12c_4 : Rule := ⟨"市、县（市）人民政府", .strengthen, "规划管理机构建设"⟩
theorem rule_28c886dec12c_4 (e : Evidence) :
    review check_28c886dec12c_4 e = .missing ↔ gap check_28c886dec12c_4 e :=
  gap_iff check_28c886dec12c_4 e
example : tests check_28c886dec12c_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第四十三条（节选）　市、县（市）人民政府及其城乡规划主管部门应当加强对城乡规划制定、修改、实施的监督检查。
加强工作
-/
def check_28c886dec12c_43 : Rule := ⟨"市、县（市）人民政府及其城乡规划主管部门", .strengthen, "对城乡规划制定、修改、实施的监督检查"⟩
theorem rule_28c886dec12c_43 (e : Evidence) :
    review check_28c886dec12c_43 e = .missing ↔ gap check_28c886dec12c_43 e :=
  gap_iff check_28c886dec12c_43 e
example : tests check_28c886dec12c_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对安全生产工作的领导，
加强工作
-/
def check_0919c8706069_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对安全生产工作的领导"⟩
theorem rule_0919c8706069_5 (e : Evidence) :
    review check_0919c8706069_5 e = .missing ↔ gap check_0919c8706069_5 e :=
  gap_iff check_0919c8706069_5 e
example : tests check_0919c8706069_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当加强渔港安全生产基础设施建设，
加强工作
-/
def check_0919c8706069_32 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "渔港安全生产基础设施建设"⟩
theorem rule_0919c8706069_32 (e : Evidence) :
    review check_0919c8706069_32 e = .missing ↔ gap check_0919c8706069_32 e :=
  gap_iff check_0919c8706069_32 e
example : tests check_0919c8706069_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第四十七条（节选）　市、县（市、区）人民政府负有安全生产监督管理职责的部门应当加强对承担安全评价、认证、检测、检验的安全生产技术服务机构的监督管理，
加强工作
-/
def check_0919c8706069_47 : Rule := ⟨"市、县（市、区）人民政府负有安全生产监督管理职责的部门", .strengthen, "对承担安全评价、认证、检测、检验的安全生产技术服务机构的监督管理"⟩
theorem rule_0919c8706069_47 (e : Evidence) :
    review check_0919c8706069_47 e = .missing ↔ gap check_0919c8706069_47 e :=
  gap_iff check_0919c8706069_47 e
example : tests check_0919c8706069_47 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对排水工作的领导，
加强工作
-/
def check_3f62efd9da1e_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对排水工作的领导"⟩
theorem rule_3f62efd9da1e_5 (e : Evidence) :
    review check_3f62efd9da1e_5 e = .missing ↔ gap check_3f62efd9da1e_5 e :=
  gap_iff check_3f62efd9da1e_5 e
example : tests check_3f62efd9da1e_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第三十九条（节选）　商务、市场监管等行政主管部门应当加强协调配合，
加强工作
-/
def check_cee220edd7db_39 : Rule := ⟨"商务、市场监管等行政主管部门", .strengthen, "协调配合"⟩
theorem rule_cee220edd7db_39 (e : Evidence) :
    review check_cee220edd7db_39 e = .missing ↔ gap check_cee220edd7db_39 e :=
  gap_iff check_cee220edd7db_39 e
example : tests check_cee220edd7db_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第七条（节选）　旅游行业组织应当加强行业自律，
加强工作
-/
def check_823df23ae0bf_7 : Rule := ⟨"旅游行业组织", .strengthen, "行业自律"⟩
theorem rule_823df23ae0bf_7 (e : Evidence) :
    review check_823df23ae0bf_7 e = .missing ↔ gap check_823df23ae0bf_7 e :=
  gap_iff check_823df23ae0bf_7 e
example : tests check_823df23ae0bf_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第十八条（节选）　市、县（市、区）人民政府及其有关部门应当加强城市休闲街区、慢行系统、滨水空间、城市绿道、节点绿化等项目建设，
加强工作
-/
def check_823df23ae0bf_18 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "城市休闲街区、慢行系统、滨水空间、城市绿道、节点绿化等项目建设"⟩
theorem rule_823df23ae0bf_18 (e : Evidence) :
    review check_823df23ae0bf_18 e = .missing ↔ gap check_823df23ae0bf_18 e :=
  gap_iff check_823df23ae0bf_18 e
example : tests check_823df23ae0bf_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第十五条（节选）　市、县（市、区）人民政府应当加强交通安全、建筑施工安全、医疗及公共安全、生产安全、环境保护、食品药品安全、校园安全等管理工作，
加强工作
-/
def check_2b8fd40a3316_15 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "交通安全、建筑施工安全、医疗及公共安全、生产安全、环境保护、食品药品安全、校园安全等管理工作"⟩
theorem rule_2b8fd40a3316_15 (e : Evidence) :
    review check_2b8fd40a3316_15 e = .missing ↔ gap check_2b8fd40a3316_15 e :=
  gap_iff check_2b8fd40a3316_15 e
example : tests check_2b8fd40a3316_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第九条（节选）　市、县（市、区）人民政府及其有关部门应当加强海洋知识宣传，
加强工作
-/
def check_a50627bafb6b_9 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "海洋知识宣传"⟩
theorem rule_a50627bafb6b_9 (e : Evidence) :
    review check_a50627bafb6b_9 e = .missing ↔ gap check_a50627bafb6b_9 e :=
  gap_iff check_a50627bafb6b_9 e
example : tests check_a50627bafb6b_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第三十一条（节选）　市、县（市、区）人民政府及其有关部门应当加强海洋生态保护，
加强工作
-/
def check_a50627bafb6b_31 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "海洋生态保护"⟩
theorem rule_a50627bafb6b_31 (e : Evidence) :
    review check_a50627bafb6b_31 e = .missing ↔ gap check_a50627bafb6b_31 e :=
  gap_iff check_a50627bafb6b_31 e
example : tests check_a50627bafb6b_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对淮剧保护工作的领导，
加强工作
-/
def check_d3e36e1a80fc_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对淮剧保护工作的领导"⟩
theorem rule_d3e36e1a80fc_5 (e : Evidence) :
    review check_d3e36e1a80fc_5 e = .missing ↔ gap check_d3e36e1a80fc_5 e :=
  gap_iff check_d3e36e1a80fc_5 e
example : tests check_d3e36e1a80fc_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对本行政区域内电梯安全工作的领导，
加强工作
-/
def check_47ce0af61449_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对本行政区域内电梯安全工作的领导"⟩
theorem rule_47ce0af61449_3 (e : Evidence) :
    review check_47ce0af61449_3 e = .missing ↔ gap check_47ce0af61449_3 e :=
  gap_iff check_47ce0af61449_3 e
example : tests check_47ce0af61449_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文节选
第十条（节选）　畜禽养殖协会应当加强行业自律和诚信建设，
加强工作
-/
def check_7429da386683_10 : Rule := ⟨"畜禽养殖协会", .strengthen, "行业自律和诚信建设"⟩
theorem rule_7429da386683_10 (e : Evidence) :
    review check_7429da386683_10 e = .missing ↔ gap check_7429da386683_10 e :=
  gap_iff check_7429da386683_10 e
example : tests check_7429da386683_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当加强对畜禽养殖污染严重区域的综合治理，
加强工作
-/
def check_7429da386683_26 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对畜禽养殖污染严重区域的综合治理"⟩
theorem rule_7429da386683_26 (e : Evidence) :
    review check_7429da386683_26 e = .missing ↔ gap check_7429da386683_26 e :=
  gap_iff check_7429da386683_26 e
example : tests check_7429da386683_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
