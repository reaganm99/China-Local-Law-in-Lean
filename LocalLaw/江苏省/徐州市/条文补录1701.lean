import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《徐州市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc4f380c9f
原文节选
第十九条（节选）　市、县（市）、区人民政府应当组织体育、城乡规划、国土资源、建设、园林、公安、教育、城管、卫生等部门建立公共体育设施监督检查联席会议制度。
组织活动
-/
def check_92fbde378dae_19 : Rule := ⟨"市、县（市）、区人民政府", .organize, "体育、城乡规划、国土资源、建设、园林、公安、教育、城管、卫生等部门建立公共体育设施监督检查联席会议制度"⟩
theorem rule_92fbde378dae_19 (e : Evidence) :
    review check_92fbde378dae_19 e = .missing ↔ gap check_92fbde378dae_19 e :=
  gap_iff check_92fbde378dae_19 e
example : tests check_92fbde378dae_19 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对养犬管理工作的领导，
加强工作
-/
def check_eec5fca10179_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对养犬管理工作的领导"⟩
theorem rule_eec5fca10179_4 (e : Evidence) :
    review check_eec5fca10179_4 e = .missing ↔ gap check_eec5fca10179_4 e :=
  gap_iff check_eec5fca10179_4 e
example : tests check_eec5fca10179_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cb4fc53553b
原文节选
第四条（节选）　市、县（市）、区人民政府应当加强对农业机械安全监督管理工作的领导，
加强工作
-/
def check_98023ace6ed6_4 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "对农业机械安全监督管理工作的领导"⟩
theorem rule_98023ace6ed6_4 (e : Evidence) :
    review check_98023ace6ed6_4 e = .missing ↔ gap check_98023ace6ed6_4 e :=
  gap_iff check_98023ace6ed6_4 e
example : tests check_98023ace6ed6_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第六十六条（节选）　专门委员会、常务委员会工作机构应当加强立法宣传工作，
加强工作
-/
def check_c2deb917b3d7_66 : Rule := ⟨"专门委员会、常务委员会工作机构", .strengthen, "立法宣传工作"⟩
theorem rule_c2deb917b3d7_66 (e : Evidence) :
    review check_c2deb917b3d7_66 e = .missing ↔ gap check_c2deb917b3d7_66 e :=
  gap_iff check_c2deb917b3d7_66 e
example : tests check_c2deb917b3d7_66 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第十三条（节选）　市、县（市、区）人民政府应当组织住房和城乡建设、文化和旅游（文物）、工业和信息化、自然资源和规划、民政、农业农村、水务等保护对象主管部门，
组织活动
-/
def check_ce53811ab09c_13 : Rule := ⟨"市、县（市、区）人民政府", .organize, "住房和城乡建设、文化和旅游（文物）、工业和信息化、自然资源和规划、民政、农业农村、水务等保护对象主管部门"⟩
theorem rule_ce53811ab09c_13 (e : Evidence) :
    review check_ce53811ab09c_13 e = .missing ↔ gap check_ce53811ab09c_13 e :=
  gap_iff check_ce53811ab09c_13 e
example : tests check_ce53811ab09c_13 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当组织文化和旅游（文物）部门对历史文化名城保护范围内的地下文物埋藏情况进行勘查，
组织活动
-/
def check_ce53811ab09c_32 : Rule := ⟨"市、县（市、区）人民政府", .organize, "文化和旅游（文物）部门对历史文化名城保护范围内的地下文物埋藏情况进行勘查"⟩
theorem rule_ce53811ab09c_32 (e : Evidence) :
    review check_ce53811ab09c_32 e = .missing ↔ gap check_ce53811ab09c_32 e :=
  gap_iff check_ce53811ab09c_32 e
example : tests check_ce53811ab09c_32 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当加强对传统技艺、民俗活动等非物质文化遗产的保护和利用，
加强工作
-/
def check_ce53811ab09c_37 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对传统技艺、民俗活动等非物质文化遗产的保护和利用"⟩
theorem rule_ce53811ab09c_37 (e : Evidence) :
    review check_ce53811ab09c_37 e = .missing ↔ gap check_ce53811ab09c_37 e :=
  gap_iff check_ce53811ab09c_37 e
example : tests check_ce53811ab09c_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第四十五条（节选）　市、县（市、区）人民政府应当加强引导和扶持，
加强工作
-/
def check_ce53811ab09c_45 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "引导和扶持"⟩
theorem rule_ce53811ab09c_45 (e : Evidence) :
    review check_ce53811ab09c_45 e = .missing ↔ gap check_ce53811ab09c_45 e :=
  gap_iff check_ce53811ab09c_45 e
example : tests check_ce53811ab09c_45 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第四十七条（节选）　市、县（市、区）人民政府应当加强汉楚王墓群等古墓葬、古遗址的保护和利用，
加强工作
-/
def check_ce53811ab09c_47 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "汉楚王墓群等古墓葬、古遗址的保护和利用"⟩
theorem rule_ce53811ab09c_47 (e : Evidence) :
    review check_ce53811ab09c_47 e = .missing ↔ gap check_ce53811ab09c_47 e :=
  gap_iff check_ce53811ab09c_47 e
example : tests check_ce53811ab09c_47 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第五十一条（节选）　市、县（市、区）人民政府及其相关部门应当加强历史文化名城保护专业人才队伍培育，
加强工作
-/
def check_ce53811ab09c_51 : Rule := ⟨"市、县（市、区）人民政府及其相关部门", .strengthen, "历史文化名城保护专业人才队伍培育"⟩
theorem rule_ce53811ab09c_51 (e : Evidence) :
    review check_ce53811ab09c_51 e = .missing ↔ gap check_ce53811ab09c_51 e :=
  gap_iff check_ce53811ab09c_51 e
example : tests check_ce53811ab09c_51 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第五十二条（节选）　市、县（市、区）人民政府及其相关部门应当加强协同管理和服务，
加强工作
-/
def check_ce53811ab09c_52 : Rule := ⟨"市、县（市、区）人民政府及其相关部门", .strengthen, "协同管理和服务"⟩
theorem rule_ce53811ab09c_52 (e : Evidence) :
    review check_ce53811ab09c_52 e = .missing ↔ gap check_ce53811ab09c_52 e :=
  gap_iff check_ce53811ab09c_52 e
example : tests check_ce53811ab09c_52 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074594d0f96
原文节选
第五条（节选）　市、县（市）、铜山区、贾汪区人民政府应当加强地下水资源监测站网的建设和管理。
加强工作
-/
def check_72edbd6f5322_5 : Rule := ⟨"市、县（市）、铜山区、贾汪区人民政府", .strengthen, "地下水资源监测站网的建设和管理"⟩
theorem rule_72edbd6f5322_5 (e : Evidence) :
    review check_72edbd6f5322_5 e = .missing ↔ gap check_72edbd6f5322_5 e :=
  gap_iff check_72edbd6f5322_5 e
example : tests check_72edbd6f5322_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc2e3f3234d1
原文节选
第二十条（节选）　市、县（市）、区网格化机构应当加强网格化服务管理的信息化建设，
加强工作
-/
def check_82a0736ffbda_20 : Rule := ⟨"市、县（市）、区网格化机构", .strengthen, "网格化服务管理的信息化建设"⟩
theorem rule_82a0736ffbda_20 (e : Evidence) :
    review check_82a0736ffbda_20 e = .missing ↔ gap check_82a0736ffbda_20 e :=
  gap_iff check_82a0736ffbda_20 e
example : tests check_82a0736ffbda_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc2e3f3234d1
原文节选
第二十二条（节选）　网格化机构应当加强网格化信息安全管理，
加强工作
-/
def check_82a0736ffbda_22 : Rule := ⟨"网格化机构", .strengthen, "网格化信息安全管理"⟩
theorem rule_82a0736ffbda_22 (e : Evidence) :
    review check_82a0736ffbda_22 e = .missing ↔ gap check_82a0736ffbda_22 e :=
  gap_iff check_82a0736ffbda_22 e
example : tests check_82a0736ffbda_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第三条（节选）　市、县（市）人民政府应当加强对城乡规划的领导，
加强工作
-/
def check_759c76a728db_3 : Rule := ⟨"市、县（市）人民政府", .strengthen, "对城乡规划的领导"⟩
theorem rule_759c76a728db_3 (e : Evidence) :
    review check_759c76a728db_3 e = .missing ↔ gap check_759c76a728db_3 e :=
  gap_iff check_759c76a728db_3 e
example : tests check_759c76a728db_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第四十一条（节选）　市、县（市）人民政府及其自然资源和规划主管部门应当加强对城乡规划制定、实施和修改的监督检查。
加强工作
-/
def check_759c76a728db_41 : Rule := ⟨"市、县（市）人民政府及其自然资源和规划主管部门", .strengthen, "对城乡规划制定、实施和修改的监督检查"⟩
theorem rule_759c76a728db_41 (e : Evidence) :
    review check_759c76a728db_41 e = .missing ↔ gap check_759c76a728db_41 e :=
  gap_iff check_759c76a728db_41 e
example : tests check_759c76a728db_41 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文节选
第三十四条（节选）　市、区人民政府应当加强对城市绿地系统规划、城市绿地控制线划定以及实施情况的监督检查。
加强工作
-/
def check_8d4a2f4ec2d1_34 : Rule := ⟨"市、区人民政府", .strengthen, "对城市绿地系统规划、城市绿地控制线划定以及实施情况的监督检查"⟩
theorem rule_8d4a2f4ec2d1_34 (e : Evidence) :
    review check_8d4a2f4ec2d1_34 e = .missing ↔ gap check_8d4a2f4ec2d1_34 e :=
  gap_iff check_8d4a2f4ec2d1_34 e
example : tests check_8d4a2f4ec2d1_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第十二条（节选）　市、县（市）、区人民政府应当加强优质基础教育资源建设，
加强工作
-/
def check_66676db82969_12 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "优质基础教育资源建设"⟩
theorem rule_66676db82969_12 (e : Evidence) :
    review check_66676db82969_12 e = .missing ↔ gap check_66676db82969_12 e :=
  gap_iff check_66676db82969_12 e
example : tests check_66676db82969_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第十八条（节选）　市、县（市）、区教育主管部门应当开展义务教育学校教师交流轮岗工作。
开展活动
-/
def check_66676db82969_18 : Rule := ⟨"市、县（市）、区教育主管部门", .conduct, "义务教育学校教师交流轮岗工作"⟩
theorem rule_66676db82969_18 (e : Evidence) :
    review check_66676db82969_18 e = .missing ↔ gap check_66676db82969_18 e :=
  gap_iff check_66676db82969_18 e
example : tests check_66676db82969_18 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对安全生产工作的领导，
加强工作
-/
def check_5de143724a26_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对安全生产工作的领导"⟩
theorem rule_5de143724a26_5 (e : Evidence) :
    review check_5de143724a26_5 e = .missing ↔ gap check_5de143724a26_5 e :=
  gap_iff check_5de143724a26_5 e
example : tests check_5de143724a26_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市山林资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288713c03e8c
原文节选
第二十条（节选）　林业主管部门应当组织专家对开发活动可能造成的森林生态功能影响进行评估并出具意见，
组织活动
-/
def check_3c4888a1fbf9_20 : Rule := ⟨"林业主管部门", .organize, "专家对开发活动可能造成的森林生态功能影响进行评估并出具意见"⟩
theorem rule_3c4888a1fbf9_20 (e : Evidence) :
    review check_3c4888a1fbf9_20 e = .missing ↔ gap check_3c4888a1fbf9_20 e :=
  gap_iff check_3c4888a1fbf9_20 e
example : tests check_3c4888a1fbf9_20 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文节选
第七条（节选）　市、县（市、区）、镇人民政府、街道办事处、有关部门和单位应当加强市容和环境卫生知识宣传，
加强工作
-/
def check_8f2932b79cb1_7 : Rule := ⟨"市、县（市、区）、镇人民政府、街道办事处、有关部门和单位", .strengthen, "市容和环境卫生知识宣传"⟩
theorem rule_8f2932b79cb1_7 (e : Evidence) :
    review check_8f2932b79cb1_7 e = .missing ↔ gap check_8f2932b79cb1_7 e :=
  gap_iff check_8f2932b79cb1_7 e
example : tests check_8f2932b79cb1_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807183a71c1b
原文节选
第四条（节选）　市、县（市）、区人民政府应当加强对建筑垃圾管理工作的领导，
加强工作
-/
def check_9489090903e0_4 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "对建筑垃圾管理工作的领导"⟩
theorem rule_9489090903e0_4 (e : Evidence) :
    review check_9489090903e0_4 e = .missing ↔ gap check_9489090903e0_4 e :=
  gap_iff check_9489090903e0_4 e
example : tests check_9489090903e0_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce
原文节选
第七条（节选）　建筑装饰装修行业协会应当加强行业自律，
加强工作
-/
def check_b363c780c26b_7 : Rule := ⟨"建筑装饰装修行业协会", .strengthen, "行业自律"⟩
theorem rule_b363c780c26b_7 (e : Evidence) :
    review check_b363c780c26b_7 e = .missing ↔ gap check_b363c780c26b_7 e :=
  gap_iff check_b363c780c26b_7 e
example : tests check_b363c780c26b_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第十九条（节选）　公安、城市管理、交通运输和邮政管理等部门应当加强协调配合，
加强工作
-/
def check_6d93102ff9e3_19 : Rule := ⟨"公安、城市管理、交通运输和邮政管理等部门", .strengthen, "协调配合"⟩
theorem rule_6d93102ff9e3_19 (e : Evidence) :
    review check_6d93102ff9e3_19 e = .missing ↔ gap check_6d93102ff9e3_19 e :=
  gap_iff check_6d93102ff9e3_19 e
example : tests check_6d93102ff9e3_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文节选
第十八条（节选）　市、县（市、区）人民政府应当加强城市低洼区域、排涝不畅区域、人工地下区域的排水综合治理，
加强工作
-/
def check_a5a38bfea25f_18 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "城市低洼区域、排涝不畅区域、人工地下区域的排水综合治理"⟩
theorem rule_a5a38bfea25f_18 (e : Evidence) :
    review check_a5a38bfea25f_18 e = .missing ↔ gap check_a5a38bfea25f_18 e :=
  gap_iff check_a5a38bfea25f_18 e
example : tests check_a5a38bfea25f_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对数据工作的领导，
加强工作
-/
def check_bbd1aecc70a7_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对数据工作的领导"⟩
theorem rule_bbd1aecc70a7_4 (e : Evidence) :
    review check_bbd1aecc70a7_4 e = .missing ↔ gap check_bbd1aecc70a7_4 e :=
  gap_iff check_bbd1aecc70a7_4 e
example : tests check_bbd1aecc70a7_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当加强数据产业规划布局，
加强工作
-/
def check_bbd1aecc70a7_29 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "数据产业规划布局"⟩
theorem rule_bbd1aecc70a7_29 (e : Evidence) :
    review check_bbd1aecc70a7_29 e = .missing ↔ gap check_bbd1aecc70a7_29 e :=
  gap_iff check_bbd1aecc70a7_29 e
example : tests check_bbd1aecc70a7_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第三十二条（节选）　行政执法部门应当加强人员培训与管理，
加强工作
-/
def check_ff3fe3fcde9a_32 : Rule := ⟨"行政执法部门", .strengthen, "人员培训与管理"⟩
theorem rule_ff3fe3fcde9a_32 (e : Evidence) :
    review check_ff3fe3fcde9a_32 e = .missing ↔ gap check_ff3fe3fcde9a_32 e :=
  gap_iff check_ff3fe3fcde9a_32 e
example : tests check_ff3fe3fcde9a_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c8bd8af54c3
原文节选
第二条（节选）　市、县（市）、区人民政府应当加强对残疾人工作的领导，
加强工作
-/
def check_77dfcd2e29d2_2 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "对残疾人工作的领导"⟩
theorem rule_77dfcd2e29d2_2 (e : Evidence) :
    review check_77dfcd2e29d2_2 e = .missing ↔ gap check_77dfcd2e29d2_2 e :=
  gap_iff check_77dfcd2e29d2_2 e
example : tests check_77dfcd2e29d2_2 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文节选
第四条（节选）　市、县（市）、铜山区、贾汪区人民政府应当加强对水路交通运输工作的领导，
加强工作
-/
def check_ce61188afabf_4 : Rule := ⟨"市、县（市）、铜山区、贾汪区人民政府", .strengthen, "对水路交通运输工作的领导"⟩
theorem rule_ce61188afabf_4 (e : Evidence) :
    review check_ce61188afabf_4 e = .missing ↔ gap check_ce61188afabf_4 e :=
  gap_iff check_ce61188afabf_4 e
example : tests check_ce61188afabf_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文节选
第三十一条（节选）　市、县（市）、区人民政府应当加强水上搜救工作的领导，
加强工作
-/
def check_ce61188afabf_31 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "水上搜救工作的领导"⟩
theorem rule_ce61188afabf_31 (e : Evidence) :
    review check_ce61188afabf_31 e = .missing ↔ gap check_ce61188afabf_31 e :=
  gap_iff check_ce61188afabf_31 e
example : tests check_ce61188afabf_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文节选
第四条（节选）　市、县（市）、区人民政府应当加强对河湖管理工作的领导，
加强工作
-/
def check_1e49854159e3_4 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "对河湖管理工作的领导"⟩
theorem rule_1e49854159e3_4 (e : Evidence) :
    review check_1e49854159e3_4 e = .missing ↔ gap check_1e49854159e3_4 e :=
  gap_iff check_1e49854159e3_4 e
example : tests check_1e49854159e3_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文节选
第三十九条（节选）　市、县（市）、区人民政府应当加强对具有重要历史文化价值河湖及其附属水工程设施的保护，
加强工作
-/
def check_1e49854159e3_39 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "对具有重要历史文化价值河湖及其附属水工程设施的保护"⟩
theorem rule_1e49854159e3_39 (e : Evidence) :
    review check_1e49854159e3_39 e = .missing ↔ gap check_1e49854159e3_39 e :=
  gap_iff check_1e49854159e3_39 e
example : tests check_1e49854159e3_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文节选
第四十一条（节选）　市、县（市）、区人民政府应当加强水域保护工作，
加强工作
-/
def check_1e49854159e3_41 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "水域保护工作"⟩
theorem rule_1e49854159e3_41 (e : Evidence) :
    review check_1e49854159e3_41 e = .missing ↔ gap check_1e49854159e3_41 e :=
  gap_iff check_1e49854159e3_41 e
example : tests check_1e49854159e3_41 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d279a311d0
原文节选
第三条（节选）　市、县（市）人民政府应当加强对本行政区域内河道采砂管理工作的组织协调、监督检查。
加强工作
-/
def check_0080b88d8c11_3 : Rule := ⟨"市、县（市）人民政府", .strengthen, "对本行政区域内河道采砂管理工作的组织协调、监督检查"⟩
theorem rule_0080b88d8c11_3 (e : Evidence) :
    review check_0080b88d8c11_3 e = .missing ↔ gap check_0080b88d8c11_3 e :=
  gap_iff check_0080b88d8c11_3 e
example : tests check_0080b88d8c11_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市消防救援条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对本行政区域内消防救援工作的领导，
加强工作
-/
def check_352ab8a51149_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对本行政区域内消防救援工作的领导"⟩
theorem rule_352ab8a51149_4 (e : Evidence) :
    review check_352ab8a51149_4 e = .missing ↔ gap check_352ab8a51149_4 e :=
  gap_iff check_352ab8a51149_4 e
example : tests check_352ab8a51149_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对本行政区域内电梯安全管理工作的领导，
加强工作
-/
def check_5df0436db855_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对本行政区域内电梯安全管理工作的领导"⟩
theorem rule_5df0436db855_3 (e : Evidence) :
    review check_5df0436db855_3 e = .missing ↔ gap check_5df0436db855_3 e :=
  gap_iff check_5df0436db855_3 e
example : tests check_5df0436db855_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第十条（节选）　国家机关、人民团体、行业协会商会、新闻媒体以及其他企业事业单位和组织应当加强法治宣传教育，
加强工作
-/
def check_a94ebaa7eec6_10 : Rule := ⟨"国家机关、人民团体、行业协会商会、新闻媒体以及其他企业事业单位和组织", .strengthen, "法治宣传教育"⟩
theorem rule_a94ebaa7eec6_10 (e : Evidence) :
    review check_a94ebaa7eec6_10 e = .missing ↔ gap check_a94ebaa7eec6_10 e :=
  gap_iff check_a94ebaa7eec6_10 e
example : tests check_a94ebaa7eec6_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第十五条（节选）　宣传、网信等有关部门应当加强网络文明建设和舆情引导，
加强工作
-/
def check_2dc5c7b23265_15 : Rule := ⟨"宣传、网信等有关部门", .strengthen, "网络文明建设和舆情引导"⟩
theorem rule_2dc5c7b23265_15 (e : Evidence) :
    review check_2dc5c7b23265_15 e = .missing ↔ gap check_2dc5c7b23265_15 e :=
  gap_iff check_2dc5c7b23265_15 e
example : tests check_2dc5c7b23265_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第十九条（节选）　人力资源社会保障、工会等部门和单位应当加强产业工人队伍建设，
加强工作
-/
def check_2dc5c7b23265_19 : Rule := ⟨"人力资源社会保障、工会等部门和单位", .strengthen, "产业工人队伍建设"⟩
theorem rule_2dc5c7b23265_19 (e : Evidence) :
    review check_2dc5c7b23265_19 e = .missing ↔ gap check_2dc5c7b23265_19 e :=
  gap_iff check_2dc5c7b23265_19 e
example : tests check_2dc5c7b23265_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第二十一条（节选）　人力资源社会保障、交通运输、市场监督管理、数据等部门应当加强对新就业形态青年的支持，
加强工作
-/
def check_2dc5c7b23265_21 : Rule := ⟨"人力资源社会保障、交通运输、市场监督管理、数据等部门", .strengthen, "对新就业形态青年的支持"⟩
theorem rule_2dc5c7b23265_21 (e : Evidence) :
    review check_2dc5c7b23265_21 e = .missing ↔ gap check_2dc5c7b23265_21 e :=
  gap_iff check_2dc5c7b23265_21 e
example : tests check_2dc5c7b23265_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文节选
第十八条（节选）　市人民政府、相关县级人民政府应当组织生态环境、水行政、安全监管、交通运输、公安、农业农村、卫生健康、气象、应急管理等部门编制骆马湖水污染事故应急预案，
组织活动
-/
def check_1933e621584d_18 : Rule := ⟨"市人民政府、相关县级人民政府", .organize, "生态环境、水行政、安全监管、交通运输、公安、农业农村、卫生健康、气象、应急管理等部门编制骆马湖水污染事故应急预案"⟩
theorem rule_1933e621584d_18 (e : Evidence) :
    review check_1933e621584d_18 e = .missing ↔ gap check_1933e621584d_18 e :=
  gap_iff check_1933e621584d_18 e
example : tests check_1933e621584d_18 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
