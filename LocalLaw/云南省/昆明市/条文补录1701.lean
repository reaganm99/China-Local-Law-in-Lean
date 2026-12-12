import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对公共汽车客运工作的领导，
加强工作
-/
def check_d63762267307_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对公共汽车客运工作的领导"⟩
theorem rule_d63762267307_5 (e : Evidence) :
    review check_d63762267307_5 e = .missing ↔ gap check_d63762267307_5 e :=
  gap_iff check_d63762267307_5 e
example : tests check_d63762267307_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文节选
第十条（节选）　市、县（市、区）人民政府应当加强公共汽车客运服务设施建设，
加强工作
-/
def check_d63762267307_10 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "公共汽车客运服务设施建设"⟩
theorem rule_d63762267307_10 (e : Evidence) :
    review check_d63762267307_10 e = .missing ↔ gap check_d63762267307_10 e :=
  gap_iff check_d63762267307_10 e
example : tests check_d63762267307_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文节选
第三十六条（节选）　交通运输、教育、公安等有关部门以及公共汽车客运经营者应当加强安全乘车和应急知识的宣传、教育和普及工作。
加强工作
-/
def check_d63762267307_36 : Rule := ⟨"交通运输、教育、公安等有关部门以及公共汽车客运经营者", .strengthen, "安全乘车和应急知识的宣传、教育和普及工作"⟩
theorem rule_d63762267307_36 (e : Evidence) :
    review check_d63762267307_36 e = .missing ↔ gap check_d63762267307_36 e :=
  gap_iff check_d63762267307_36 e
example : tests check_d63762267307_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1e75fd29e0
原文节选
第七条（节选）　市、县（市、区）、乡（镇）人民政府及有关单位应当加强再生资源回收利用的宣传工作，
加强工作
-/
def check_95439ec4bd5f_7 : Rule := ⟨"市、县（市、区）、乡（镇）人民政府及有关单位", .strengthen, "再生资源回收利用的宣传工作"⟩
theorem rule_95439ec4bd5f_7 (e : Evidence) :
    review check_95439ec4bd5f_7 e = .missing ↔ gap check_95439ec4bd5f_7 e :=
  gap_iff check_95439ec4bd5f_7 e
example : tests check_95439ec4bd5f_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7dc3d16d3
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对发展规划编制、实施工作的组织领导。
加强工作
-/
def check_849a9b82c6da_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对发展规划编制、实施工作的组织领导"⟩
theorem rule_849a9b82c6da_4 (e : Evidence) :
    review check_849a9b82c6da_4 e = .missing ↔ gap check_849a9b82c6da_4 e :=
  gap_iff check_849a9b82c6da_4 e
example : tests check_849a9b82c6da_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当加强地下水水源补给保护，
加强工作
-/
def check_f8648c4fb3c6_23 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "地下水水源补给保护"⟩
theorem rule_f8648c4fb3c6_23 (e : Evidence) :
    review check_f8648c4fb3c6_23 e = .missing ↔ gap check_f8648c4fb3c6_23 e :=
  gap_iff check_f8648c4fb3c6_23 e
example : tests check_f8648c4fb3c6_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文节选
第三十一条（节选）　市、县（市、区）人民政府及其农业农村、林业草原等有关部门应当加强农药、肥料等农业投入品使用指导和技术服务。
加强工作
-/
def check_f8648c4fb3c6_31 : Rule := ⟨"市、县（市、区）人民政府及其农业农村、林业草原等有关部门", .strengthen, "农药、肥料等农业投入品使用指导和技术服务"⟩
theorem rule_f8648c4fb3c6_31 (e : Evidence) :
    review check_f8648c4fb3c6_31 e = .missing ↔ gap check_f8648c4fb3c6_31 e :=
  gap_iff check_f8648c4fb3c6_31 e
example : tests check_f8648c4fb3c6_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文节选
第三十六条（节选）　市、县（市、区）人民政府水行政主管部门应当开展取用水领域信用评价结果应用。
开展活动
-/
def check_f8648c4fb3c6_36 : Rule := ⟨"市、县（市、区）人民政府水行政主管部门", .conduct, "取用水领域信用评价结果应用"⟩
theorem rule_f8648c4fb3c6_36 (e : Evidence) :
    review check_f8648c4fb3c6_36 e = .missing ↔ gap check_f8648c4fb3c6_36 e :=
  gap_iff check_f8648c4fb3c6_36 e
example : tests check_f8648c4fb3c6_36 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第四十六条（节选）　市、县（市）、东川区人民政府及其城乡规划主管部门应当加强对城乡规划编制、审批、实施、修改的监督检查。
加强工作
-/
def check_56aa018d56cd_46 : Rule := ⟨"市、县（市）、东川区人民政府及其城乡规划主管部门", .strengthen, "对城乡规划编制、审批、实施、修改的监督检查"⟩
theorem rule_56aa018d56cd_46 (e : Evidence) :
    review check_56aa018d56cd_46 e = .missing ↔ gap check_56aa018d56cd_46 e :=
  gap_iff check_56aa018d56cd_46 e
example : tests check_56aa018d56cd_46 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第二十一条（节选）　绿化行政管理部门应当加强对绿化工程施工事中事后的监管。
加强工作
-/
def check_9068056a7dfd_21 : Rule := ⟨"绿化行政管理部门", .strengthen, "对绿化工程施工事中事后的监管"⟩
theorem rule_9068056a7dfd_21 (e : Evidence) :
    review check_9068056a7dfd_21 e = .missing ↔ gap check_9068056a7dfd_21 e :=
  gap_iff check_9068056a7dfd_21 e
example : tests check_9068056a7dfd_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市建设区域性国际中心城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643acc928276ec
原文节选
第二十条（节选）　市、县（市、区）人民政府应当加强生态绿地建设，
加强工作
-/
def check_fde551179e24_20 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "生态绿地建设"⟩
theorem rule_fde551179e24_20 (e : Evidence) :
    review check_fde551179e24_20 e = .missing ↔ gap check_fde551179e24_20 e :=
  gap_iff check_fde551179e24_20 e
example : tests check_fde551179e24_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文节选
第二十五条（节选）　市、县（市、区）人民政府及有关部门应当加强政务诚信建设，
加强工作
-/
def check_7299504fe63b_25 : Rule := ⟨"市、县（市、区）人民政府及有关部门", .strengthen, "政务诚信建设"⟩
theorem rule_7299504fe63b_25 (e : Evidence) :
    review check_7299504fe63b_25 e = .missing ↔ gap check_7299504fe63b_25 e :=
  gap_iff check_7299504fe63b_25 e
example : tests check_7299504fe63b_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文节选
第三十二条（节选）　市文物、工商行政主管部门应当加强对文物经营活动的监督管理。
加强工作
-/
def check_1205c19a06f3_32 : Rule := ⟨"市文物、工商行政主管部门", .strengthen, "对文物经营活动的监督管理"⟩
theorem rule_1205c19a06f3_32 (e : Evidence) :
    review check_1205c19a06f3_32 e = .missing ↔ gap check_1205c19a06f3_32 e :=
  gap_iff check_1205c19a06f3_32 e
example : tests check_1205c19a06f3_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对燃气工作的领导，
加强工作
-/
def check_e1db376a4822_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对燃气工作的领导"⟩
theorem rule_e1db376a4822_3 (e : Evidence) :
    review check_e1db376a4822_3 e = .missing ↔ gap check_e1db376a4822_3 e :=
  gap_iff check_e1db376a4822_3 e
example : tests check_e1db376a4822_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当加强生活饮用水源和卫生设施建设和管理，
加强工作
-/
def check_52a38d29d67c_29 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "生活饮用水源和卫生设施建设和管理"⟩
theorem rule_52a38d29d67c_29 (e : Evidence) :
    review check_52a38d29d67c_29 e = .missing ↔ gap check_52a38d29d67c_29 e :=
  gap_iff check_52a38d29d67c_29 e
example : tests check_52a38d29d67c_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文节选
第三十一条（节选）　乡（镇）人民政府、街道办事处、村（居）民委员会应当组织开展创建国家卫生乡镇（街道）、省卫生乡镇（村）和健康村镇建设活动。
组织开展活动
-/
def check_52a38d29d67c_31 : Rule := ⟨"乡（镇）人民政府、街道办事处、村（居）民委员会", .organizeConduct, "创建国家卫生乡镇（街道）、省卫生乡镇（村）和健康村镇建设活动"⟩
theorem rule_52a38d29d67c_31 (e : Evidence) :
    review check_52a38d29d67c_31 e = .missing ↔ gap check_52a38d29d67c_31 e :=
  gap_iff check_52a38d29d67c_31 e
example : tests check_52a38d29d67c_31 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《昆明市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ad764fc6047
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对献血工作的领导，
加强工作
-/
def check_3ec540925055_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对献血工作的领导"⟩
theorem rule_3ec540925055_3 (e : Evidence) :
    review check_3ec540925055_3 e = .missing ↔ gap check_3ec540925055_3 e :=
  gap_iff check_3ec540925055_3 e
example : tests check_3ec540925055_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
原文节选
第七条（节选）　市、县（市、区）人民政府应当加强知识产权法律、法规宣传，
加强工作
-/
def check_6932ab7639aa_7 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "知识产权法律、法规宣传"⟩
theorem rule_6932ab7639aa_7 (e : Evidence) :
    review check_6932ab7639aa_7 e = .missing ↔ gap check_6932ab7639aa_7 e :=
  gap_iff check_6932ab7639aa_7 e
example : tests check_6932ab7639aa_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
原文节选
第十九条（节选）　知识产权行政管理部门应当加强知识产权信息公共服务平台建设，
加强工作
-/
def check_6932ab7639aa_19 : Rule := ⟨"知识产权行政管理部门", .strengthen, "知识产权信息公共服务平台建设"⟩
theorem rule_6932ab7639aa_19 (e : Evidence) :
    review check_6932ab7639aa_19 e = .missing ↔ gap check_6932ab7639aa_19 e :=
  gap_iff check_6932ab7639aa_19 e
example : tests check_6932ab7639aa_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对社会医疗保险工作的组织领导，
加强工作
-/
def check_b32455d340b4_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对社会医疗保险工作的组织领导"⟩
theorem rule_b32455d340b4_5 (e : Evidence) :
    review check_b32455d340b4_5 e = .missing ↔ gap check_b32455d340b4_5 e :=
  gap_iff check_b32455d340b4_5 e
example : tests check_b32455d340b4_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文节选
第二十五条（节选）　财政部门、医疗保障行政部门应当加强社会医疗保险基金管理，
加强工作
-/
def check_b32455d340b4_25 : Rule := ⟨"财政部门、医疗保障行政部门", .strengthen, "社会医疗保险基金管理"⟩
theorem rule_b32455d340b4_25 (e : Evidence) :
    review check_b32455d340b4_25 e = .missing ↔ gap check_b32455d340b4_25 e :=
  gap_iff check_b32455d340b4_25 e
example : tests check_b32455d340b4_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当加强对社会医疗保险基金使用监督管理工作的领导，
加强工作
-/
def check_b32455d340b4_35 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对社会医疗保险基金使用监督管理工作的领导"⟩
theorem rule_b32455d340b4_35 (e : Evidence) :
    review check_b32455d340b4_35 e = .missing ↔ gap check_b32455d340b4_35 e :=
  gap_iff check_b32455d340b4_35 e
example : tests check_b32455d340b4_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第四十四条（节选）　市、县（市、区）人民政府应当加强对老年教育的组织领导与统筹规划，
加强工作
-/
def check_5e3c948f57b0_44 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对老年教育的组织领导与统筹规划"⟩
theorem rule_5e3c948f57b0_44 (e : Evidence) :
    review check_5e3c948f57b0_44 e = .missing ↔ gap check_5e3c948f57b0_44 e :=
  gap_iff check_5e3c948f57b0_44 e
example : tests check_5e3c948f57b0_44 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第六条（节选）　市、县（市、区）人民政府及其有关部门应当开展多种形式的节能宣传和教育工作，
开展活动
-/
def check_961704906fb9_6 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .conduct, "多种形式的节能宣传和教育工作"⟩
theorem rule_961704906fb9_6 (e : Evidence) :
    review check_961704906fb9_6 e = .missing ↔ gap check_961704906fb9_6 e :=
  gap_iff check_961704906fb9_6 e
example : tests check_961704906fb9_6 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第十五条（节选）　市、县（市、区）人民政府应当加强对重点用能单位节能工作的监督和管理，
加强工作
-/
def check_961704906fb9_15 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对重点用能单位节能工作的监督和管理"⟩
theorem rule_961704906fb9_15 (e : Evidence) :
    review check_961704906fb9_15 e = .missing ↔ gap check_961704906fb9_15 e :=
  gap_iff check_961704906fb9_15 e
example : tests check_961704906fb9_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01634e3ad533439a
原文节选
第二十七条（节选）　市、县（市、区）文化行政主管部门应当组织实施非物质文化遗产代表性项目和代表性传承人的数字化保护，
组织实施事项
-/
def check_7574ffbe1e09_27 : Rule := ⟨"市、县（市、区）文化行政主管部门", .organizeImplement, "非物质文化遗产代表性项目和代表性传承人的数字化保护"⟩
theorem rule_7574ffbe1e09_27 (e : Evidence) :
    review check_7574ffbe1e09_27 e = .missing ↔ gap check_7574ffbe1e09_27 e :=
  gap_iff check_7574ffbe1e09_27 e
example : tests check_7574ffbe1e09_27 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
