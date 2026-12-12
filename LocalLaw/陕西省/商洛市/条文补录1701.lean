import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第四条（节选）　市、县（区）人民政府应当加强对物业管理工作的组织领导，
加强工作
-/
def check_fce4f4cb8ec2_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对物业管理工作的组织领导"⟩
theorem rule_fce4f4cb8ec2_4 (e : Evidence) :
    review check_fce4f4cb8ec2_4 e = .missing ↔ gap check_fce4f4cb8ec2_4 e :=
  gap_iff check_fce4f4cb8ec2_4 e
example : tests check_fce4f4cb8ec2_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文节选
第十条（节选）　市、县（区）人民政府应当组织编制饮水水源地保护总体规划和重点饮水水源地保护详细规划。
组织活动
-/
def check_fa45f9e20bd7_10 : Rule := ⟨"市、县（区）人民政府", .organize, "编制饮水水源地保护总体规划和重点饮水水源地保护详细规划"⟩
theorem rule_fa45f9e20bd7_10 (e : Evidence) :
    review check_fa45f9e20bd7_10 e = .missing ↔ gap check_fa45f9e20bd7_10 e :=
  gap_iff check_fa45f9e20bd7_10 e
example : tests check_fa45f9e20bd7_10 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《商洛市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada49ad7fcf
原文节选
第五条（节选）　市、县（区）人民政府应当加强对城市排水管理工作的领导，
加强工作
-/
def check_25738959af5e_5 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对城市排水管理工作的领导"⟩
theorem rule_25738959af5e_5 (e : Evidence) :
    review check_25738959af5e_5 e = .missing ↔ gap check_25738959af5e_5 e :=
  gap_iff check_25738959af5e_5 e
example : tests check_25738959af5e_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第十二条（节选）　市人民政府生态环境主管部门应当加强排污许可的监督管理。
加强工作
-/
def check_b5e6b62656eb_12 : Rule := ⟨"市人民政府生态环境主管部门", .strengthen, "排污许可的监督管理"⟩
theorem rule_b5e6b62656eb_12 (e : Evidence) :
    review check_b5e6b62656eb_12 e = .missing ↔ gap check_b5e6b62656eb_12 e :=
  gap_iff check_b5e6b62656eb_12 e
example : tests check_b5e6b62656eb_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《商洛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193491d02ef445d
原文节选
第三十一条（节选）　市、县（区）精神文明建设工作机构应当开展社会主义核心价值观教育、中华优秀传统文化教育、爱国主义教育和社会公德、职业道德、家庭美德、个人品德以及法律法规宣传教育，
开展活动
-/
def check_230b6b215b5e_31 : Rule := ⟨"市、县（区）精神文明建设工作机构", .conduct, "社会主义核心价值观教育、中华优秀传统文化教育、爱国主义教育和社会公德、职业道德、家庭美德、个人品德以及法律法规宣传教育"⟩
theorem rule_230b6b215b5e_31 (e : Evidence) :
    review check_230b6b215b5e_31 e = .missing ↔ gap check_230b6b215b5e_31 e :=
  gap_iff check_230b6b215b5e_31 e
example : tests check_230b6b215b5e_31 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《商洛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54926a9a3a09
原文节选
第十四条（节选）　建设单位应当组织对建设工程项目中海绵城市建设内容进行专项验收，
组织活动
-/
def check_1b6df95c55ff_14 : Rule := ⟨"建设单位", .organize, "对建设工程项目中海绵城市建设内容进行专项验收"⟩
theorem rule_1b6df95c55ff_14 (e : Evidence) :
    review check_1b6df95c55ff_14 e = .missing ↔ gap check_1b6df95c55ff_14 e :=
  gap_iff check_1b6df95c55ff_14 e
example : tests check_1b6df95c55ff_14 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《商洛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54926a9a3a09
原文节选
第二十四条（节选）　市、县（区）住房和城乡建设部门应当组织建立海绵城市建设专家库，
组织活动
-/
def check_1b6df95c55ff_24 : Rule := ⟨"市、县（区）住房和城乡建设部门", .organize, "建立海绵城市建设专家库"⟩
theorem rule_1b6df95c55ff_24 (e : Evidence) :
    review check_1b6df95c55ff_24 e = .missing ↔ gap check_1b6df95c55ff_24 e :=
  gap_iff check_1b6df95c55ff_24 e
example : tests check_1b6df95c55ff_24 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《商洛市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ab208994bb0
原文节选
第五条（节选）　市、县（区）人民政府应当加强陕南民歌保护传承发展工作的组织领导，
加强工作
-/
def check_b5ce8fb7e257_5 : Rule := ⟨"市、县（区）人民政府", .strengthen, "陕南民歌保护传承发展工作的组织领导"⟩
theorem rule_b5ce8fb7e257_5 (e : Evidence) :
    review check_b5ce8fb7e257_5 e = .missing ↔ gap check_b5ce8fb7e257_5 e :=
  gap_iff check_b5ce8fb7e257_5 e
example : tests check_b5ce8fb7e257_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《商洛市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ab208994bb0
原文节选
第十六条（节选）　市、县（区）人民政府应当加强陕南民歌相关的基础设施建设，
加强工作
-/
def check_b5ce8fb7e257_16 : Rule := ⟨"市、县（区）人民政府", .strengthen, "陕南民歌相关的基础设施建设"⟩
theorem rule_b5ce8fb7e257_16 (e : Evidence) :
    review check_b5ce8fb7e257_16 e = .missing ↔ gap check_b5ce8fb7e257_16 e :=
  gap_iff check_b5ce8fb7e257_16 e
example : tests check_b5ce8fb7e257_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《商洛市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ab208994bb0
原文节选
第十九条（节选）　市、县（区）人民政府应当组织陕南民歌宣传推广，
组织活动
-/
def check_b5ce8fb7e257_19 : Rule := ⟨"市、县（区）人民政府", .organize, "陕南民歌宣传推广"⟩
theorem rule_b5ce8fb7e257_19 (e : Evidence) :
    review check_b5ce8fb7e257_19 e = .missing ↔ gap check_b5ce8fb7e257_19 e :=
  gap_iff check_b5ce8fb7e257_19 e
example : tests check_b5ce8fb7e257_19 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《商洛市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ab670144ffc
原文节选
第二十四条（节选）　市、县（区）文化主管部门应当组织非物质文化遗产代表性传承人开展学习培训、交流研讨和展示表演等活动。
组织活动
-/
def check_3a9cfdb4771e_24 : Rule := ⟨"市、县（区）文化主管部门", .organize, "非物质文化遗产代表性传承人开展学习培训、交流研讨和展示表演等活动"⟩
theorem rule_3a9cfdb4771e_24 (e : Evidence) :
    review check_3a9cfdb4771e_24 e = .missing ↔ gap check_3a9cfdb4771e_24 e :=
  gap_iff check_3a9cfdb4771e_24 e
example : tests check_3a9cfdb4771e_24 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
