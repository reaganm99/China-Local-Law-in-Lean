import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文节选
第十四条（节选）　市、县级人民政府应当加强对乡村民宿管理工作的领导，
加强工作
-/
def check_3a90b009dca9_14 : Rule := ⟨"市、县级人民政府", .strengthen, "对乡村民宿管理工作的领导"⟩
theorem rule_3a90b009dca9_14 (e : Evidence) :
    review check_3a90b009dca9_14 e = .missing ↔ gap check_3a90b009dca9_14 e :=
  gap_iff check_3a90b009dca9_14 e
example : tests check_3a90b009dca9_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《承德市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca1f57e47481
原文节选
第九条（节选）　市、县级人民政府应当加强区域功能、产业发展规划和建设项目布局论证，
加强工作
-/
def check_4d5eaad957ba_9 : Rule := ⟨"市、县级人民政府", .strengthen, "区域功能、产业发展规划和建设项目布局论证"⟩
theorem rule_4d5eaad957ba_9 (e : Evidence) :
    review check_4d5eaad957ba_9 e = .missing ↔ gap check_4d5eaad957ba_9 e :=
  gap_iff check_4d5eaad957ba_9 e
example : tests check_4d5eaad957ba_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《承德市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca1f57e47481
原文节选
第十三条（节选）　尾矿库运营、管理单位应当加强尾矿库的安全管理，
加强工作
-/
def check_4d5eaad957ba_13 : Rule := ⟨"尾矿库运营、管理单位", .strengthen, "尾矿库的安全管理"⟩
theorem rule_4d5eaad957ba_13 (e : Evidence) :
    review check_4d5eaad957ba_13 e = .missing ↔ gap check_4d5eaad957ba_13 e :=
  gap_iff check_4d5eaad957ba_13 e
example : tests check_4d5eaad957ba_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《承德市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca1f57e47481
原文节选
第十九条（节选）　各级人民政府及其有关部门应当加强对未污染土壤、未利用地的保护，
加强工作
-/
def check_4d5eaad957ba_19 : Rule := ⟨"各级人民政府及其有关部门", .strengthen, "对未污染土壤、未利用地的保护"⟩
theorem rule_4d5eaad957ba_19 (e : Evidence) :
    review check_4d5eaad957ba_19 e = .missing ↔ gap check_4d5eaad957ba_19 e :=
  gap_iff check_4d5eaad957ba_19 e
example : tests check_4d5eaad957ba_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第二十七条（节选）　物业服务人应当组织从业人员参加职业技能培训,提高从业人员素质、技能水平和应对突发事件处置能力。
组织活动
-/
def check_cde8c0d8a177_27 : Rule := ⟨"物业服务人", .organize, "从业人员参加职业技能培训,提高从业人员素质、技能水平和应对突发事件处置能力"⟩
theorem rule_cde8c0d8a177_27 (e : Evidence) :
    review check_cde8c0d8a177_27 e = .missing ↔ gap check_cde8c0d8a177_27 e :=
  gap_iff check_cde8c0d8a177_27 e
example : tests check_cde8c0d8a177_27 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当加强对物业管理的领导，
加强工作
-/
def check_cde8c0d8a177_38 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对物业管理的领导"⟩
theorem rule_cde8c0d8a177_38 (e : Evidence) :
    review check_cde8c0d8a177_38 e = .missing ↔ gap check_cde8c0d8a177_38 e :=
  gap_iff check_cde8c0d8a177_38 e
example : tests check_cde8c0d8a177_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《承德市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门应当加强对工业遗产保护与利用的宣传教育，
加强工作
-/
def check_0e2179c0ff4c_8 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "对工业遗产保护与利用的宣传教育"⟩
theorem rule_0e2179c0ff4c_8 (e : Evidence) :
    review check_0e2179c0ff4c_8 e = .missing ↔ gap check_0e2179c0ff4c_8 e :=
  gap_iff check_0e2179c0ff4c_8 e
example : tests check_0e2179c0ff4c_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《承德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1
原文节选
第二十一条（节选）　设施经营管理单位应当加强日常检查、维护管理，
加强工作
-/
def check_f63ef00251ed_21 : Rule := ⟨"设施经营管理单位", .strengthen, "日常检查、维护管理"⟩
theorem rule_f63ef00251ed_21 (e : Evidence) :
    review check_f63ef00251ed_21 e = .missing ↔ gap check_f63ef00251ed_21 e :=
  gap_iff check_f63ef00251ed_21 e
example : tests check_f63ef00251ed_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《承德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1
原文节选
第二十八条（节选）　市、县（市、区）人民政府及有关部门应当加强农村环境整治和保护，
加强工作
-/
def check_f63ef00251ed_28 : Rule := ⟨"市、县（市、区）人民政府及有关部门", .strengthen, "农村环境整治和保护"⟩
theorem rule_f63ef00251ed_28 (e : Evidence) :
    review check_f63ef00251ed_28 e = .missing ↔ gap check_f63ef00251ed_28 e :=
  gap_iff check_f63ef00251ed_28 e
example : tests check_f63ef00251ed_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《承德市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51c2a0552f1
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对爱国卫生工作的领导，
加强工作
-/
def check_aab4eb1745e5_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对爱国卫生工作的领导"⟩
theorem rule_aab4eb1745e5_4 (e : Evidence) :
    review check_aab4eb1745e5_4 e = .missing ↔ gap check_aab4eb1745e5_4 e :=
  gap_iff check_aab4eb1745e5_4 e
example : tests check_aab4eb1745e5_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《承德市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51c2a0552f1
原文节选
第十五条（节选）　市、县（市、区）人民政府及其有关部门应当加强生活垃圾和污水处理设施建设，
加强工作
-/
def check_aab4eb1745e5_15 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "生活垃圾和污水处理设施建设"⟩
theorem rule_aab4eb1745e5_15 (e : Evidence) :
    review check_aab4eb1745e5_15 e = .missing ↔ gap check_aab4eb1745e5_15 e :=
  gap_iff check_aab4eb1745e5_15 e
example : tests check_aab4eb1745e5_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《承德市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916919262f31ac
原文节选
第十六条（节选）　市、县级人民政府及相关部门应当加强农业节水管理，
加强工作
-/
def check_3a026e843f07_16 : Rule := ⟨"市、县级人民政府及相关部门", .strengthen, "农业节水管理"⟩
theorem rule_3a026e843f07_16 (e : Evidence) :
    review check_3a026e843f07_16 e = .missing ↔ gap check_3a026e843f07_16 e :=
  gap_iff check_3a026e843f07_16 e
example : tests check_3a026e843f07_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
