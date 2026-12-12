import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《宿迁市产业工人服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5663eda3b3d
原文节选
第九条（节选）　市、县（区）人民政府应当加强产业工人职业教育和技能培训，
加强工作
-/
def check_9dd47e6b6c41_9 : Rule := ⟨"市、县（区）人民政府", .strengthen, "产业工人职业教育和技能培训"⟩
theorem rule_9dd47e6b6c41_9 (e : Evidence) :
    review check_9dd47e6b6c41_9 e = .missing ↔ gap check_9dd47e6b6c41_9 e :=
  gap_iff check_9dd47e6b6c41_9 e
example : tests check_9dd47e6b6c41_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第三条（节选）　市人民政府应当加强对物业管理工作的组织领导，
加强工作
-/
def check_9df7081475d8_3 : Rule := ⟨"市人民政府", .strengthen, "对物业管理工作的组织领导"⟩
theorem rule_9df7081475d8_3 (e : Evidence) :
    review check_9df7081475d8_3 e = .missing ↔ gap check_9df7081475d8_3 e :=
  gap_iff check_9df7081475d8_3 e
example : tests check_9df7081475d8_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第二十条（节选）　街道办事处（乡镇人民政府）、居（村）民委员会应当加强对业主委员会换届选举的指导。
加强工作
-/
def check_9df7081475d8_20 : Rule := ⟨"街道办事处（乡镇人民政府）、居（村）民委员会", .strengthen, "对业主委员会换届选举的指导"⟩
theorem rule_9df7081475d8_20 (e : Evidence) :
    review check_9df7081475d8_20 e = .missing ↔ gap check_9df7081475d8_20 e :=
  gap_iff check_9df7081475d8_20 e
example : tests check_9df7081475d8_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿迁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea
原文节选
第七条（节选）　市、县（区）人民政府及其相关部门应当开展文明养犬、狂犬病防治知识的宣传教育活动。
开展活动
-/
def check_c80d78761488_7 : Rule := ⟨"市、县（区）人民政府及其相关部门", .conduct, "文明养犬、狂犬病防治知识的宣传教育活动"⟩
theorem rule_c80d78761488_7 (e : Evidence) :
    review check_c80d78761488_7 e = .missing ↔ gap check_c80d78761488_7 e :=
  gap_iff check_c80d78761488_7 e
example : tests check_c80d78761488_7 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《宿迁市农村水体管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bf2bf5283d
原文节选
第九条（节选）　市、县（区）人民政府及其相关部门应当加强农村水体管护的宣传教育。
加强工作
-/
def check_29418b13b1a1_9 : Rule := ⟨"市、县（区）人民政府及其相关部门", .strengthen, "农村水体管护的宣传教育"⟩
theorem rule_29418b13b1a1_9 (e : Evidence) :
    review check_29418b13b1a1_9 e = .missing ↔ gap check_29418b13b1a1_9 e :=
  gap_iff check_29418b13b1a1_9 e
example : tests check_29418b13b1a1_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿迁市农村水体管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bf2bf5283d
原文节选
第十条（节选）　县（区）人民政府应当组织相关部门、乡镇人民政府、街道办事处对农村水体进行普查，
组织活动
-/
def check_29418b13b1a1_10 : Rule := ⟨"县（区）人民政府", .organize, "相关部门、乡镇人民政府、街道办事处对农村水体进行普查"⟩
theorem rule_29418b13b1a1_10 (e : Evidence) :
    review check_29418b13b1a1_10 e = .missing ↔ gap check_29418b13b1a1_10 e :=
  gap_iff check_29418b13b1a1_10 e
example : tests check_29418b13b1a1_10 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第六十八条（节选）　市人民代表大会常务委员会应当加强基层立法联系点建设，
加强工作
-/
def check_293e5007a7be_68 : Rule := ⟨"市人民代表大会常务委员会", .strengthen, "基层立法联系点建设"⟩
theorem rule_293e5007a7be_68 (e : Evidence) :
    review check_293e5007a7be_68 e = .missing ↔ gap check_293e5007a7be_68 e :=
  gap_iff check_293e5007a7be_68 e
example : tests check_293e5007a7be_68 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第七十一条（节选）　专门委员会、常务委员会工作机构应当加强立法宣传工作，
加强工作
-/
def check_293e5007a7be_71 : Rule := ⟨"专门委员会、常务委员会工作机构", .strengthen, "立法宣传工作"⟩
theorem rule_293e5007a7be_71 (e : Evidence) :
    review check_293e5007a7be_71 e = .missing ↔ gap check_293e5007a7be_71 e :=
  gap_iff check_293e5007a7be_71 e
example : tests check_293e5007a7be_71 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿迁市古黄河马陵河西民便河水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08509cbd61121
原文节选
第十八条（节选）　市、有关县（区）人民政府应当组织开展古黄河、马陵河、西民便河的干流、支流等地表水体的黑臭水体调查和治理工作，
组织开展活动
-/
def check_5dc8c9ed18b2_18 : Rule := ⟨"市、有关县（区）人民政府", .organizeConduct, "古黄河、马陵河、西民便河的干流、支流等地表水体的黑臭水体调查和治理工作"⟩
theorem rule_5dc8c9ed18b2_18 (e : Evidence) :
    review check_5dc8c9ed18b2_18 e = .missing ↔ gap check_5dc8c9ed18b2_18 e :=
  gap_iff check_5dc8c9ed18b2_18 e
example : tests check_5dc8c9ed18b2_18 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文节选
第三十九条（节选）　市、县（区）人民政府应当加强对城市绿地系统规划、城市绿线管理以及实施情况的监督检查。
加强工作
-/
def check_bd5ad874cf01_39 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对城市绿地系统规划、城市绿线管理以及实施情况的监督检查"⟩
theorem rule_bd5ad874cf01_39 (e : Evidence) :
    review check_bd5ad874cf01_39 e = .missing ↔ gap check_bd5ad874cf01_39 e :=
  gap_iff check_bd5ad874cf01_39 e
example : tests check_bd5ad874cf01_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿迁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4d2928a4f3f
原文节选
第二十九条（节选）　市、县（区）人民政府及其有关部门应当加强大运河文化保护、传承和利用数字化建设，
加强工作
-/
def check_d5a0f0e57234_29 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "大运河文化保护、传承和利用数字化建设"⟩
theorem rule_d5a0f0e57234_29 (e : Evidence) :
    review check_d5a0f0e57234_29 e = .missing ↔ gap check_d5a0f0e57234_29 e :=
  gap_iff check_d5a0f0e57234_29 e
example : tests check_d5a0f0e57234_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第七条（节选）　负有安全生产监督管理职责的部门应当加强协调配合、齐抓共管，
加强工作
-/
def check_e7605cb52c4c_7 : Rule := ⟨"负有安全生产监督管理职责的部门", .strengthen, "协调配合、齐抓共管"⟩
theorem rule_e7605cb52c4c_7 (e : Evidence) :
    review check_e7605cb52c4c_7 e = .missing ↔ gap check_e7605cb52c4c_7 e :=
  gap_iff check_e7605cb52c4c_7 e
example : tests check_e7605cb52c4c_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第六条（节选）　旅游行业组织应当加强行业自律，
加强工作
-/
def check_7bd1d74e24e6_6 : Rule := ⟨"旅游行业组织", .strengthen, "行业自律"⟩
theorem rule_7bd1d74e24e6_6 (e : Evidence) :
    review check_7bd1d74e24e6_6 e = .missing ↔ gap check_7bd1d74e24e6_6 e :=
  gap_iff check_7bd1d74e24e6_6 e
example : tests check_7bd1d74e24e6_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿迁市洋河双沟酒产区地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08508c9761103
原文节选
第七条（节选）　市、县（区）人民政府及相关主管部门应当加强地下水节约和保护的宣传教育，
加强工作
-/
def check_ec398fad8ef5_7 : Rule := ⟨"市、县（区）人民政府及相关主管部门", .strengthen, "地下水节约和保护的宣传教育"⟩
theorem rule_ec398fad8ef5_7 (e : Evidence) :
    review check_ec398fad8ef5_7 e = .missing ↔ gap check_ec398fad8ef5_7 e :=
  gap_iff check_ec398fad8ef5_7 e
example : tests check_ec398fad8ef5_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿迁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27
原文节选
第三十三条（节选）　市、县（区）人民政府应当加强生活垃圾分类管理工作的宣传教育。
加强工作
-/
def check_3d363891cc18_33 : Rule := ⟨"市、县（区）人民政府", .strengthen, "生活垃圾分类管理工作的宣传教育"⟩
theorem rule_3d363891cc18_33 (e : Evidence) :
    review check_3d363891cc18_33 e = .missing ↔ gap check_3d363891cc18_33 e :=
  gap_iff check_3d363891cc18_33 e
example : tests check_3d363891cc18_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第六条（节选）　市、县（区）、乡镇人民政府应当加强政务诚信建设。
加强工作
-/
def check_5079ded6f420_6 : Rule := ⟨"市、县（区）、乡镇人民政府", .strengthen, "政务诚信建设"⟩
theorem rule_5079ded6f420_6 (e : Evidence) :
    review check_5079ded6f420_6 e = .missing ↔ gap check_5079ded6f420_6 e :=
  gap_iff check_5079ded6f420_6 e
example : tests check_5079ded6f420_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
