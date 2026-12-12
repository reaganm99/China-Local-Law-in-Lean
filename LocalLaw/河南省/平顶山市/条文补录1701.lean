import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《平顶山市农村自建住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101945d94fc3e57b4
原文节选
第四条（节选）　市、县（市）、区人民政府应当加强对本行政区域内农村自建住房建设管理工作的领导，
加强工作
-/
def check_c797a636dfcc_4 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "对本行政区域内农村自建住房建设管理工作的领导"⟩
theorem rule_c797a636dfcc_4 (e : Evidence) :
    review check_c797a636dfcc_4 e = .missing ↔ gap check_c797a636dfcc_4 e :=
  gap_iff check_c797a636dfcc_4 e
example : tests check_c797a636dfcc_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文节选
第九条（节选）　城乡规划主管部门、乡（镇）人民政府应当加强对城乡规划行政许可实施情况的监督检查，
加强工作
-/
def check_fc9e81568cf3_9 : Rule := ⟨"城乡规划主管部门、乡（镇）人民政府", .strengthen, "对城乡规划行政许可实施情况的监督检查"⟩
theorem rule_fc9e81568cf3_9 (e : Evidence) :
    review check_fc9e81568cf3_9 e = .missing ↔ gap check_fc9e81568cf3_9 e :=
  gap_iff check_fc9e81568cf3_9 e
example : tests check_fc9e81568cf3_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文节选
第十七条（节选）　市、县（市）、石龙区人民政府应当组织交通运输和公安机关交通管理等部门，
组织活动
-/
def check_010104d99d63_17 : Rule := ⟨"市、县（市）、石龙区人民政府", .organize, "交通运输和公安机关交通管理等部门"⟩
theorem rule_010104d99d63_17 (e : Evidence) :
    review check_010104d99d63_17 e = .missing ↔ gap check_010104d99d63_17 e :=
  gap_iff check_010104d99d63_17 e
example : tests check_010104d99d63_17 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对城市市容和环境卫生工作的领导，
加强工作
-/
def check_f98936faa82b_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对城市市容和环境卫生工作的领导"⟩
theorem rule_f98936faa82b_4 (e : Evidence) :
    review check_f98936faa82b_4 e = .missing ↔ gap check_f98936faa82b_4 e :=
  gap_iff check_f98936faa82b_4 e
example : tests check_f98936faa82b_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文节选
第七条（节选）　市、县（市、区）人民政府应当加强城市市容和环境卫生知识的宣传教育，
加强工作
-/
def check_f98936faa82b_7 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "城市市容和环境卫生知识的宣传教育"⟩
theorem rule_f98936faa82b_7 (e : Evidence) :
    review check_f98936faa82b_7 e = .missing ↔ gap check_f98936faa82b_7 e :=
  gap_iff check_f98936faa82b_7 e
example : tests check_f98936faa82b_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对城市绿化工作的领导，
加强工作
-/
def check_64d87ce544c6_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对城市绿化工作的领导"⟩
theorem rule_64d87ce544c6_3 (e : Evidence) :
    review check_64d87ce544c6_3 e = .missing ↔ gap check_64d87ce544c6_3 e :=
  gap_iff check_64d87ce544c6_3 e
example : tests check_64d87ce544c6_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《平顶山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19417844b9c
原文节选
第六条（节选）　市、县（市）、区人民政府应当加强对本行政区域内消防安全工作的领导，
加强工作
-/
def check_9665922ead78_6 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "对本行政区域内消防安全工作的领导"⟩
theorem rule_9665922ead78_6 (e : Evidence) :
    review check_9665922ead78_6 e = .missing ↔ gap check_9665922ead78_6 e :=
  gap_iff check_9665922ead78_6 e
example : tests check_9665922ead78_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《平顶山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19417844b9c
原文节选
第二十四条（节选）　市、县（市）、区人民政府应当组织消防救援、公安、住房城乡建设、应急管理等部门建立居民住宅区消防监督检查、火灾隐患核查、违法行为处罚、信息共享等方面的协作机制。
组织活动
-/
def check_9665922ead78_24 : Rule := ⟨"市、县（市）、区人民政府", .organize, "消防救援、公安、住房城乡建设、应急管理等部门建立居民住宅区消防监督检查、火灾隐患核查、违法行为处罚、信息共享等方面的协作机制"⟩
theorem rule_9665922ead78_24 (e : Evidence) :
    review check_9665922ead78_24 e = .missing ↔ gap check_9665922ead78_24 e :=
  gap_iff check_9665922ead78_24 e
example : tests check_9665922ead78_24 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
原文节选
第二十九条（节选）　市、县（市、区）人民政府及有关部门应当加强文明城市、文明社区、文明村镇、文明单位、文明校园、文明家庭等建设。
加强工作
-/
def check_050614f793e3_29 : Rule := ⟨"市、县（市、区）人民政府及有关部门", .strengthen, "文明城市、文明社区、文明村镇、文明单位、文明校园、文明家庭等建设"⟩
theorem rule_050614f793e3_29 (e : Evidence) :
    review check_050614f793e3_29 e = .missing ↔ gap check_050614f793e3_29 e :=
  gap_iff check_050614f793e3_29 e
example : tests check_050614f793e3_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《平顶山市汝瓷文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184d2351b322711
原文节选
第七条（节选）　市、县（市）、区人民政府应当加强对汝瓷产业发展的引导，
加强工作
-/
def check_501c16c9925d_7 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "对汝瓷产业发展的引导"⟩
theorem rule_501c16c9925d_7 (e : Evidence) :
    review check_501c16c9925d_7 e = .missing ↔ gap check_501c16c9925d_7 e :=
  gap_iff check_501c16c9925d_7 e
example : tests check_501c16c9925d_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文节选
第十六条（节选）　市、县（市、区）人民政府及其有关部门应当加强沿河及河流上游截污导污工程建设，
加强工作
-/
def check_64c74ade5b74_16 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "沿河及河流上游截污导污工程建设"⟩
theorem rule_64c74ade5b74_16 (e : Evidence) :
    review check_64c74ade5b74_16 e = .missing ↔ gap check_64c74ade5b74_16 e :=
  gap_iff check_64c74ade5b74_16 e
example : tests check_64c74ade5b74_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《平顶山市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bec9e1249c1
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当加强农业用水管理，
加强工作
-/
def check_e66fd5f03f7b_21 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "农业用水管理"⟩
theorem rule_e66fd5f03f7b_21 (e : Evidence) :
    review check_e66fd5f03f7b_21 e = .missing ↔ gap check_e66fd5f03f7b_21 e :=
  gap_iff check_e66fd5f03f7b_21 e
example : tests check_e66fd5f03f7b_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《平顶山市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bec9e1249c1
原文节选
第二十三条（节选）　供水、用水单位应当加强对供水、用水设施、设备、器具的日常巡查、维修和保养，
加强工作
-/
def check_e66fd5f03f7b_23 : Rule := ⟨"供水、用水单位", .strengthen, "对供水、用水设施、设备、器具的日常巡查、维修和保养"⟩
theorem rule_e66fd5f03f7b_23 (e : Evidence) :
    review check_e66fd5f03f7b_23 e = .missing ↔ gap check_e66fd5f03f7b_23 e :=
  gap_iff check_e66fd5f03f7b_23 e
example : tests check_e66fd5f03f7b_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
