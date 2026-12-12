import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第四条（节选）　市、县（区）人民政府应当加强对临沂商城国际化促进工作的组织领导，
加强工作
-/
def check_83876447cc30_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对临沂商城国际化促进工作的组织领导"⟩
theorem rule_83876447cc30_4 (e : Evidence) :
    review check_83876447cc30_4 e = .missing ↔ gap check_83876447cc30_4 e :=
  gap_iff check_83876447cc30_4 e
example : tests check_83876447cc30_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第四十条（节选）　市、县（区）人民政府应当加强对外贸易监测预警，
加强工作
-/
def check_83876447cc30_40 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对外贸易监测预警"⟩
theorem rule_83876447cc30_40 (e : Evidence) :
    review check_83876447cc30_40 e = .missing ↔ gap check_83876447cc30_40 e :=
  gap_iff check_83876447cc30_40 e
example : tests check_83876447cc30_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第六条（节选）　市、县（区）人民政府应当加强热线工作保障，
加强工作
-/
def check_40881c0ebe39_6 : Rule := ⟨"市、县（区）人民政府", .strengthen, "热线工作保障"⟩
theorem rule_40881c0ebe39_6 (e : Evidence) :
    review check_40881c0ebe39_6 e = .missing ↔ gap check_40881c0ebe39_6 e :=
  gap_iff check_40881c0ebe39_6 e
example : tests check_40881c0ebe39_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第五十条（节选）　市、县（区）人民政府应当加强全民健康信息平台建设，
加强工作
-/
def check_a2182ab675fe_50 : Rule := ⟨"市、县（区）人民政府", .strengthen, "全民健康信息平台建设"⟩
theorem rule_a2182ab675fe_50 (e : Evidence) :
    review check_a2182ab675fe_50 e = .missing ↔ gap check_a2182ab675fe_50 e :=
  gap_iff check_a2182ab675fe_50 e
example : tests check_a2182ab675fe_50 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第五十二条（节选）　市、县（区）人民政府应当开展健康学校建设，
开展活动
-/
def check_a2182ab675fe_52 : Rule := ⟨"市、县（区）人民政府", .conduct, "健康学校建设"⟩
theorem rule_a2182ab675fe_52 (e : Evidence) :
    review check_a2182ab675fe_52 e = .missing ↔ gap check_a2182ab675fe_52 e :=
  gap_iff check_a2182ab675fe_52 e
example : tests check_a2182ab675fe_52 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第五十七条（节选）　市、县（区）人民政府应当开展养老服务职业技能提升行动，
开展活动
-/
def check_dfa819ccc36d_57 : Rule := ⟨"市、县（区）人民政府", .conduct, "养老服务职业技能提升行动"⟩
theorem rule_dfa819ccc36d_57 (e : Evidence) :
    review check_dfa819ccc36d_57 e = .missing ↔ gap check_dfa819ccc36d_57 e :=
  gap_iff check_dfa819ccc36d_57 e
example : tests check_dfa819ccc36d_57 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第五十九条（节选）　市、县（区）人民政府应当组织推行长期护理保险制度，
组织活动
-/
def check_dfa819ccc36d_59 : Rule := ⟨"市、县（区）人民政府", .organize, "推行长期护理保险制度"⟩
theorem rule_dfa819ccc36d_59 (e : Evidence) :
    review check_dfa819ccc36d_59 e = .missing ↔ gap check_dfa819ccc36d_59 e :=
  gap_iff check_dfa819ccc36d_59 e
example : tests check_dfa819ccc36d_59 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文节选
第四条（节选）　市、县（区）人民政府应当加强对城镇容貌和环境卫生管理工作的领导，
加强工作
-/
def check_0321c164980a_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对城镇容貌和环境卫生管理工作的领导"⟩
theorem rule_0321c164980a_4 (e : Evidence) :
    review check_0321c164980a_4 e = .missing ↔ gap check_0321c164980a_4 e :=
  gap_iff check_0321c164980a_4 e
example : tests check_0321c164980a_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文节选
第二十二条（节选）　市、县（区）人民政府民政部门以及乡镇人民政府、街道办事处、村民委员会应当加强对农村红白理事会及其成员的指导监督和培训教育。
加强工作
-/
def check_5697bfb4a235_22 : Rule := ⟨"市、县（区）人民政府民政部门以及乡镇人民政府、街道办事处、村民委员会", .strengthen, "对农村红白理事会及其成员的指导监督和培训教育"⟩
theorem rule_5697bfb4a235_22 (e : Evidence) :
    review check_5697bfb4a235_22 e = .missing ↔ gap check_5697bfb4a235_22 e :=
  gap_iff check_5697bfb4a235_22 e
example : tests check_5697bfb4a235_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文节选
第四十一条（节选）　乡镇人民政府、街道办事处和村民委员会应当组织开展形式多样的群众性文化体育、传统节日民俗等活动，
组织开展活动
-/
def check_5697bfb4a235_41 : Rule := ⟨"乡镇人民政府、街道办事处和村民委员会", .organizeConduct, "形式多样的群众性文化体育、传统节日民俗等活动"⟩
theorem rule_5697bfb4a235_41 (e : Evidence) :
    review check_5697bfb4a235_41 e = .missing ↔ gap check_5697bfb4a235_41 e :=
  gap_iff check_5697bfb4a235_41 e
example : tests check_5697bfb4a235_41 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文节选
第三十四条（节选）　商务、文化和旅游、市场监督管理等主管部门应当加强协调配合，
加强工作
-/
def check_73eaa93fea6d_34 : Rule := ⟨"商务、文化和旅游、市场监督管理等主管部门", .strengthen, "协调配合"⟩
theorem rule_73eaa93fea6d_34 (e : Evidence) :
    review check_73eaa93fea6d_34 e = .missing ↔ gap check_73eaa93fea6d_34 e :=
  gap_iff check_73eaa93fea6d_34 e
example : tests check_73eaa93fea6d_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市普惠金融服务乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c5498129f55e1
原文节选
第六条（节选）　市、县（区）人民政府及有关部门应当加强普惠金融服务乡村振兴的宣传教育，
加强工作
-/
def check_3fefb085defd_6 : Rule := ⟨"市、县（区）人民政府及有关部门", .strengthen, "普惠金融服务乡村振兴的宣传教育"⟩
theorem rule_3fefb085defd_6 (e : Evidence) :
    review check_3fefb085defd_6 e = .missing ↔ gap check_3fefb085defd_6 e :=
  gap_iff check_3fefb085defd_6 e
example : tests check_3fefb085defd_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第七条（节选）　市、县（区）人民政府应当加强法治乡村建设经费保障，
加强工作
-/
def check_a625f311ba97_7 : Rule := ⟨"市、县（区）人民政府", .strengthen, "法治乡村建设经费保障"⟩
theorem rule_a625f311ba97_7 (e : Evidence) :
    review check_a625f311ba97_7 e = .missing ↔ gap check_a625f311ba97_7 e :=
  gap_iff check_a625f311ba97_7 e
example : tests check_a625f311ba97_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第三十九条（节选）　市、县（区）人民政府应当加强对涉农行政规范性文件的合法性审查，
加强工作
-/
def check_a625f311ba97_39 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对涉农行政规范性文件的合法性审查"⟩
theorem rule_a625f311ba97_39 (e : Evidence) :
    review check_a625f311ba97_39 e = .missing ↔ gap check_a625f311ba97_39 e :=
  gap_iff check_a625f311ba97_39 e
example : tests check_a625f311ba97_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第四十一条（节选）　市、县（区）人民政府有关部门应当加强对乡镇基层行政执法人员的业务指导和培训。
加强工作
-/
def check_a625f311ba97_41 : Rule := ⟨"市、县（区）人民政府有关部门", .strengthen, "对乡镇基层行政执法人员的业务指导和培训"⟩
theorem rule_a625f311ba97_41 (e : Evidence) :
    review check_a625f311ba97_41 e = .missing ↔ gap check_a625f311ba97_41 e :=
  gap_iff check_a625f311ba97_41 e
example : tests check_a625f311ba97_41 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第四十三条（节选）　市、县（区）人民政府应当加强涉农行政复议案件的审理工作，
加强工作
-/
def check_a625f311ba97_43 : Rule := ⟨"市、县（区）人民政府", .strengthen, "涉农行政复议案件的审理工作"⟩
theorem rule_a625f311ba97_43 (e : Evidence) :
    review check_a625f311ba97_43 e = .missing ↔ gap check_a625f311ba97_43 e :=
  gap_iff check_a625f311ba97_43 e
example : tests check_a625f311ba97_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3583bcd63329
原文节选
第四条（节选）　市、县（区）人民政府应当加强对海绵城市建设管理工作的领导，
加强工作
-/
def check_8e079a8d6a6a_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对海绵城市建设管理工作的领导"⟩
theorem rule_8e079a8d6a6a_4 (e : Evidence) :
    review check_8e079a8d6a6a_4 e = .missing ↔ gap check_8e079a8d6a6a_4 e :=
  gap_iff check_8e079a8d6a6a_4 e
example : tests check_8e079a8d6a6a_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文节选
第五条（节选）　市、县（区）人民政府应当加强对物业管理活动的组织领导，
加强工作
-/
def check_690be2bd64f6_5 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对物业管理活动的组织领导"⟩
theorem rule_690be2bd64f6_5 (e : Evidence) :
    review check_690be2bd64f6_5 e = .missing ↔ gap check_690be2bd64f6_5 e :=
  gap_iff check_690be2bd64f6_5 e
example : tests check_690be2bd64f6_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市电力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019513209e361e31
原文节选
第十八条（节选）　供电企业应当加强配电网建设，
加强工作
-/
def check_a47a0798b4f2_18 : Rule := ⟨"供电企业", .strengthen, "配电网建设"⟩
theorem rule_a47a0798b4f2_18 (e : Evidence) :
    review check_a47a0798b4f2_18 e = .missing ↔ gap check_a47a0798b4f2_18 e :=
  gap_iff check_a47a0798b4f2_18 e
example : tests check_a47a0798b4f2_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9
原文节选
第六条（节选）　市、县（区）人民政府及其有关部门应当加强电梯安全宣传教育，
加强工作
-/
def check_43edd8188fe4_6 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "电梯安全宣传教育"⟩
theorem rule_43edd8188fe4_6 (e : Evidence) :
    review check_43edd8188fe4_6 e = .missing ↔ gap check_43edd8188fe4_6 e :=
  gap_iff check_43edd8188fe4_6 e
example : tests check_43edd8188fe4_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第十二条（节选）　市、县（区）人民政府应当组织红色文化物质资源普查，
组织活动
-/
def check_8f262eb76525_12 : Rule := ⟨"市、县（区）人民政府", .organize, "红色文化物质资源普查"⟩
theorem rule_8f262eb76525_12 (e : Evidence) :
    review check_8f262eb76525_12 e = .missing ↔ gap check_8f262eb76525_12 e :=
  gap_iff check_8f262eb76525_12 e
example : tests check_8f262eb76525_12 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第三十六条（节选）　市、县（区）有关部门、单位应当加强沂蒙精神的宣传工作，
加强工作
-/
def check_8f262eb76525_36 : Rule := ⟨"市、县（区）有关部门、单位", .strengthen, "沂蒙精神的宣传工作"⟩
theorem rule_8f262eb76525_36 (e : Evidence) :
    review check_8f262eb76525_36 e = .missing ↔ gap check_8f262eb76525_36 e :=
  gap_iff check_8f262eb76525_36 e
example : tests check_8f262eb76525_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第四十一条（节选）　市、县（区）有关部门、单位应当组织开展多种形式的双拥共建活动，
组织开展活动
-/
def check_8f262eb76525_41 : Rule := ⟨"市、县（区）有关部门、单位", .organizeConduct, "多种形式的双拥共建活动"⟩
theorem rule_8f262eb76525_41 (e : Evidence) :
    review check_8f262eb76525_41 e = .missing ↔ gap check_8f262eb76525_41 e :=
  gap_iff check_8f262eb76525_41 e
example : tests check_8f262eb76525_41 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第四十七条（节选）　市、县（区）有关部门、单位应当加强对青少年的沂蒙精神宣传教育，
加强工作
-/
def check_8f262eb76525_47 : Rule := ⟨"市、县（区）有关部门、单位", .strengthen, "对青少年的沂蒙精神宣传教育"⟩
theorem rule_8f262eb76525_47 (e : Evidence) :
    review check_8f262eb76525_47 e = .missing ↔ gap check_8f262eb76525_47 e :=
  gap_iff check_8f262eb76525_47 e
example : tests check_8f262eb76525_47 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241f332f6a93
原文节选
第二十五条（节选）　市、县（区）人民政府应当组织生态环境、水行政、综合行政执法等部门和水库（河流）管理机构以及供水单位，
组织活动
-/
def check_24b216551924_25 : Rule := ⟨"市、县（区）人民政府", .organize, "生态环境、水行政、综合行政执法等部门和水库（河流）管理机构以及供水单位"⟩
theorem rule_24b216551924_25 (e : Evidence) :
    review check_24b216551924_25 e = .missing ↔ gap check_24b216551924_25 e :=
  gap_iff check_24b216551924_25 e
example : tests check_24b216551924_25 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
