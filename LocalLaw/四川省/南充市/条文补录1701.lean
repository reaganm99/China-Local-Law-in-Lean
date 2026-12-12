import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《南充市《四川省嘉陵江流域生态环境保护条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5503e296d95
原文节选
第十八条（节选）　住房和城乡建设、城镇排水主管部门应当加强对排污主干网、次干网、支管网、排污入户细管网连接施工和质量验收的监督管理，
加强工作
-/
def check_ca9bca9bef45_18 : Rule := ⟨"住房和城乡建设、城镇排水主管部门", .strengthen, "对排污主干网、次干网、支管网、排污入户细管网连接施工和质量验收的监督管理"⟩
theorem rule_ca9bca9bef45_18 (e : Evidence) :
    review check_ca9bca9bef45_18 e = .missing ↔ gap check_ca9bca9bef45_18 e :=
  gap_iff check_ca9bca9bef45_18 e
example : tests check_ca9bca9bef45_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当加强传统地方戏剧基础设施建设，
加强工作
-/
def check_4b4f180cab7f_21 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "传统地方戏剧基础设施建设"⟩
theorem rule_4b4f180cab7f_21 (e : Evidence) :
    review check_4b4f180cab7f_21 e = .missing ↔ gap check_4b4f180cab7f_21 e :=
  gap_iff check_4b4f180cab7f_21 e
example : tests check_4b4f180cab7f_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当加强对传统地方戏剧保护工作的宣传，
加强工作
-/
def check_4b4f180cab7f_33 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对传统地方戏剧保护工作的宣传"⟩
theorem rule_4b4f180cab7f_33 (e : Evidence) :
    review check_4b4f180cab7f_33 e = .missing ↔ gap check_4b4f180cab7f_33 e :=
  gap_iff check_4b4f180cab7f_33 e
example : tests check_4b4f180cab7f_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南充市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
原文节选
第九条（节选）　市、县（市、区）人民政府应当组织城乡规划主管部门和城市园林绿化主管部门依据国土空间规划共同编制城市绿地系统规划和自然山体保护规划、城市绿道系统规划、城市公园绿地规划、城市道路绿化规划等绿化专项规划。
组织活动
-/
def check_76e0923632b9_9 : Rule := ⟨"市、县（市、区）人民政府", .organize, "城乡规划主管部门和城市园林绿化主管部门依据国土空间规划共同编制城市绿地系统规划和自然山体保护规划、城市绿道系统规划、城市公园绿地规划、城市道路绿化规划等绿化专项规划"⟩
theorem rule_76e0923632b9_9 (e : Evidence) :
    review check_76e0923632b9_9 e = .missing ↔ gap check_76e0923632b9_9 e :=
  gap_iff check_76e0923632b9_9 e
example : tests check_76e0923632b9_9 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《南充市城市道路车辆通行管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee67ceff4a8a
原文节选
第二十四条（节选）　公安机关交通管理部门应当加强路面巡逻检查，
加强工作
-/
def check_6e3f3fc1d996_24 : Rule := ⟨"公安机关交通管理部门", .strengthen, "路面巡逻检查"⟩
theorem rule_6e3f3fc1d996_24 (e : Evidence) :
    review check_6e3f3fc1d996_24 e = .missing ↔ gap check_6e3f3fc1d996_24 e :=
  gap_iff check_6e3f3fc1d996_24 e
example : tests check_6e3f3fc1d996_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南充市城市道路车辆通行管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee67ceff4a8a
原文节选
第二十七条（节选）　公安机关交通管理、城市管理等部门应当加强执法指导和监督，
加强工作
-/
def check_6e3f3fc1d996_27 : Rule := ⟨"公安机关交通管理、城市管理等部门", .strengthen, "执法指导和监督"⟩
theorem rule_6e3f3fc1d996_27 (e : Evidence) :
    review check_6e3f3fc1d996_27 e = .missing ↔ gap check_6e3f3fc1d996_27 e :=
  gap_iff check_6e3f3fc1d996_27 e
example : tests check_6e3f3fc1d996_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南充市朱德纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1539df6df3a89
原文节选
第二十一条（节选）　朱德纪念地管理机构应当加强红色资源保护传承专业人才队伍建设，
加强工作
-/
def check_2e0867b974c7_21 : Rule := ⟨"朱德纪念地管理机构", .strengthen, "红色资源保护传承专业人才队伍建设"⟩
theorem rule_2e0867b974c7_21 (e : Evidence) :
    review check_2e0867b974c7_21 e = .missing ↔ gap check_2e0867b974c7_21 e :=
  gap_iff check_2e0867b974c7_21 e
example : tests check_2e0867b974c7_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文节选
第三十七条（节选）　建筑物及其附属设施的维修资金申请人应当组织业主委员会、相关业主代表、物业服务人对工程范围、工程数量、施工质量等进行现场核实监督和现场验收，
组织活动
-/
def check_9f4dbcbcf9e2_37 : Rule := ⟨"建筑物及其附属设施的维修资金申请人", .organize, "业主委员会、相关业主代表、物业服务人对工程范围、工程数量、施工质量等进行现场核实监督和现场验收"⟩
theorem rule_9f4dbcbcf9e2_37 (e : Evidence) :
    review check_9f4dbcbcf9e2_37 e = .missing ↔ gap check_9f4dbcbcf9e2_37 e :=
  gap_iff check_9f4dbcbcf9e2_37 e
example : tests check_9f4dbcbcf9e2_37 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《南充市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a
原文节选
第三十条（节选）　车站、公园、商场及公交、出租车等经营管理单位应当开展生活垃圾分类公益宣传。
开展活动
-/
def check_5c8363c90964_30 : Rule := ⟨"车站、公园、商场及公交、出租车等经营管理单位", .conduct, "生活垃圾分类公益宣传"⟩
theorem rule_5c8363c90964_30 (e : Evidence) :
    review check_5c8363c90964_30 e = .missing ↔ gap check_5c8363c90964_30 e :=
  gap_iff check_5c8363c90964_30 e
example : tests check_5c8363c90964_30 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文节选
第二十条（节选）　市、县（市、区）人民政府应当加强石刻红色资源风化、水蚀、裂隙等病害的监测和风险评估，
加强工作
-/
def check_fc50e20508c1_20 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "石刻红色资源风化、水蚀、裂隙等病害的监测和风险评估"⟩
theorem rule_fc50e20508c1_20 (e : Evidence) :
    review check_fc50e20508c1_20 e = .missing ↔ gap check_fc50e20508c1_20 e :=
  gap_iff check_fc50e20508c1_20 e
example : tests check_fc50e20508c1_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
