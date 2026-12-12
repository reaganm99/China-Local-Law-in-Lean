import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第二十六条（节选）　省人民政府应当组织编制教育设施专项规划；
组织活动
-/
def check_a3325c4dc336_26 : Rule := ⟨"省人民政府", .organize, "编制教育设施专项规划"⟩
theorem rule_a3325c4dc336_26 (e : Evidence) :
    review check_a3325c4dc336_26 e = .missing ↔ gap check_a3325c4dc336_26 e :=
  gap_iff check_a3325c4dc336_26 e
example : tests check_a3325c4dc336_26 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第五十四条（节选）　学校应当组织学生开展体育、文艺、科技、社会实践和社会公益活动，
组织活动
-/
def check_a3325c4dc336_54 : Rule := ⟨"学校", .organize, "学生开展体育、文艺、科技、社会实践和社会公益活动"⟩
theorem rule_a3325c4dc336_54 (e : Evidence) :
    review check_a3325c4dc336_54 e = .missing ↔ gap check_a3325c4dc336_54 e :=
  gap_iff check_a3325c4dc336_54 e
example : tests check_a3325c4dc336_54 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第五条（节选）　乌江流域县级以上人民政府应当加强对乌江流域保护工作的领导，
加强工作
-/
def check_560d0390d2af_5 : Rule := ⟨"乌江流域县级以上人民政府", .strengthen, "对乌江流域保护工作的领导"⟩
theorem rule_560d0390d2af_5 (e : Evidence) :
    review check_560d0390d2af_5 e = .missing ↔ gap check_560d0390d2af_5 e :=
  gap_iff check_560d0390d2af_5 e
example : tests check_560d0390d2af_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第三十条（节选）　乌江流域各级人民政府应当加强水利建设、生态建设、石漠化和水土流失的综合治理，
加强工作
-/
def check_560d0390d2af_30 : Rule := ⟨"乌江流域各级人民政府", .strengthen, "水利建设、生态建设、石漠化和水土流失的综合治理"⟩
theorem rule_560d0390d2af_30 (e : Evidence) :
    review check_560d0390d2af_30 e = .missing ↔ gap check_560d0390d2af_30 e :=
  gap_iff check_560d0390d2af_30 e
example : tests check_560d0390d2af_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第四十六条（节选）　各级人民政府应当加强乡镇社会管理和服务能力建设，
加强工作
-/
def check_3d4c7a530326_46 : Rule := ⟨"各级人民政府", .strengthen, "乡镇社会管理和服务能力建设"⟩
theorem rule_3d4c7a530326_46 (e : Evidence) :
    review check_3d4c7a530326_46 e = .missing ↔ gap check_3d4c7a530326_46 e :=
  gap_iff check_3d4c7a530326_46 e
example : tests check_3d4c7a530326_46 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第五十五条（节选）　县级以上人民政府应当加强乡镇（街道）卫生院和村卫生室标准化、信息化建设，
加强工作
-/
def check_3d4c7a530326_55 : Rule := ⟨"县级以上人民政府", .strengthen, "乡镇（街道）卫生院和村卫生室标准化、信息化建设"⟩
theorem rule_3d4c7a530326_55 (e : Evidence) :
    review check_3d4c7a530326_55 e = .missing ↔ gap check_3d4c7a530326_55 e :=
  gap_iff check_3d4c7a530326_55 e
example : tests check_3d4c7a530326_55 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第三十一条（节选）　监理单位应当加强施工试验检测管理，
加强工作
-/
def check_847767d81c15_31 : Rule := ⟨"监理单位", .strengthen, "施工试验检测管理"⟩
theorem rule_847767d81c15_31 (e : Evidence) :
    review check_847767d81c15_31 e = .missing ↔ gap check_847767d81c15_31 e :=
  gap_iff check_847767d81c15_31 e
example : tests check_847767d81c15_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第十四条（节选）　人民调解委员会应当加强对人民调解工作室、个人调解工作室、人民调解小组的指导、监督和管理。
加强工作
-/
def check_b073536c1d8f_14 : Rule := ⟨"人民调解委员会", .strengthen, "对人民调解工作室、个人调解工作室、人民调解小组的指导、监督和管理"⟩
theorem rule_b073536c1d8f_14 (e : Evidence) :
    review check_b073536c1d8f_14 e = .missing ↔ gap check_b073536c1d8f_14 e :=
  gap_iff check_b073536c1d8f_14 e
example : tests check_b073536c1d8f_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文节选
第六条（节选）　县级以上人民政府住房和城乡建设、文化（文物）、民族宗教、教育、人力资源和社会保障等部门应当加强传统村落保护和发展的教育培训和人才培养等工作。
加强工作
-/
def check_bc7c48a1e45f_6 : Rule := ⟨"县级以上人民政府住房和城乡建设、文化（文物）、民族宗教、教育、人力资源和社会保障等部门", .strengthen, "传统村落保护和发展的教育培训和人才培养等工作"⟩
theorem rule_bc7c48a1e45f_6 (e : Evidence) :
    review check_bc7c48a1e45f_6 e = .missing ↔ gap check_bc7c48a1e45f_6 e :=
  gap_iff check_bc7c48a1e45f_6 e
example : tests check_bc7c48a1e45f_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32183a81977
原文节选
第二十二条（节选）　市场监督管理部门应当加强对保健用品广告的监管，
加强工作
-/
def check_a61d605622df_22 : Rule := ⟨"市场监督管理部门", .strengthen, "对保健用品广告的监管"⟩
theorem rule_a61d605622df_22 (e : Evidence) :
    review check_a61d605622df_22 e = .missing ↔ gap check_a61d605622df_22 e :=
  gap_iff check_a61d605622df_22 e
example : tests check_a61d605622df_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第十七条（节选）　公安机关应当加强信息化、智能化、实名制建设，
加强工作
-/
def check_0eed7c43ff5b_17 : Rule := ⟨"公安机关", .strengthen, "信息化、智能化、实名制建设"⟩
theorem rule_0eed7c43ff5b_17 (e : Evidence) :
    review check_0eed7c43ff5b_17 e = .missing ↔ gap check_0eed7c43ff5b_17 e :=
  gap_iff check_0eed7c43ff5b_17 e
example : tests check_0eed7c43ff5b_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文节选
第八条（节选）　各级人民政府应当加强古树名木大树保护的宣传；
加强工作
-/
def check_e79eae5b1b8a_8 : Rule := ⟨"各级人民政府", .strengthen, "古树名木大树保护的宣传"⟩
theorem rule_e79eae5b1b8a_8 (e : Evidence) :
    review check_e79eae5b1b8a_8 e = .missing ↔ gap check_e79eae5b1b8a_8 e :=
  gap_iff check_e79eae5b1b8a_8 e
example : tests check_e79eae5b1b8a_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第四十七条（节选）　司法鉴定行业协会应当加强对司法鉴定人、司法鉴定机构执业活动的行业监督，
加强工作
-/
def check_7c4598d5db53_47 : Rule := ⟨"司法鉴定行业协会", .strengthen, "对司法鉴定人、司法鉴定机构执业活动的行业监督"⟩
theorem rule_7c4598d5db53_47 (e : Evidence) :
    review check_7c4598d5db53_47 e = .missing ↔ gap check_7c4598d5db53_47 e :=
  gap_iff check_7c4598d5db53_47 e
example : tests check_7c4598d5db53_47 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第十四条（节选）　各级人民政府应当加强耕地用途管制，
加强工作
-/
def check_8fb18be3bb51_14 : Rule := ⟨"各级人民政府", .strengthen, "耕地用途管制"⟩
theorem rule_8fb18be3bb51_14 (e : Evidence) :
    review check_8fb18be3bb51_14 e = .missing ↔ gap check_8fb18be3bb51_14 e :=
  gap_iff check_8fb18be3bb51_14 e
example : tests check_8fb18be3bb51_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第十三条（节选）　房地产主管部门应当加强监督检查，
加强工作
-/
def check_ccc6e08697fc_13 : Rule := ⟨"房地产主管部门", .strengthen, "监督检查"⟩
theorem rule_ccc6e08697fc_13 (e : Evidence) :
    review check_ccc6e08697fc_13 e = .missing ↔ gap check_ccc6e08697fc_13 e :=
  gap_iff check_ccc6e08697fc_13 e
example : tests check_ccc6e08697fc_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第二十八条（节选）　县级以上人民政府及其有关部门应当加强贫困地区和贫困人口的基础教育和职业教育，
加强工作
-/
def check_fbfe4831ebdb_28 : Rule := ⟨"县级以上人民政府及其有关部门", .strengthen, "贫困地区和贫困人口的基础教育和职业教育"⟩
theorem rule_fbfe4831ebdb_28 (e : Evidence) :
    review check_fbfe4831ebdb_28 e = .missing ↔ gap check_fbfe4831ebdb_28 e :=
  gap_iff check_fbfe4831ebdb_28 e
example : tests check_fbfe4831ebdb_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第二十七条（节选）　省人民政府生态环境主管部门应当加强大气环境管理信息化建设，
加强工作
-/
def check_af8aece8f9ad_27 : Rule := ⟨"省人民政府生态环境主管部门", .strengthen, "大气环境管理信息化建设"⟩
theorem rule_af8aece8f9ad_27 (e : Evidence) :
    review check_af8aece8f9ad_27 e = .missing ↔ gap check_af8aece8f9ad_27 e :=
  gap_iff check_af8aece8f9ad_27 e
example : tests check_af8aece8f9ad_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第二十七条（节选）　高速公路经营者应当加强日常养护巡查，
加强工作
-/
def check_0b7bbd2bd614_27 : Rule := ⟨"高速公路经营者", .strengthen, "日常养护巡查"⟩
theorem rule_0b7bbd2bd614_27 (e : Evidence) :
    review check_0b7bbd2bd614_27 e = .missing ↔ gap check_0b7bbd2bd614_27 e :=
  gap_iff check_0b7bbd2bd614_27 e
example : tests check_0b7bbd2bd614_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第二十二条（节选）　学校应当组织开展多种形式的法治宣传教育，
组织开展活动
-/
def check_89d8fa268aac_22 : Rule := ⟨"学校", .organizeConduct, "多种形式的法治宣传教育"⟩
theorem rule_89d8fa268aac_22 (e : Evidence) :
    review check_89d8fa268aac_22 e = .missing ↔ gap check_89d8fa268aac_22 e :=
  gap_iff check_89d8fa268aac_22 e
example : tests check_89d8fa268aac_22 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文节选
第二十二条（节选）　乡村生产生活垃圾、污水处理等清洁设备、设施和卫生公厕的产权人、管理人应当加强设备、设施的日常管理，
加强工作
-/
def check_11dd5901e280_22 : Rule := ⟨"乡村生产生活垃圾、污水处理等清洁设备、设施和卫生公厕的产权人、管理人", .strengthen, "设备、设施的日常管理"⟩
theorem rule_11dd5901e280_22 (e : Evidence) :
    review check_11dd5901e280_22 e = .missing ↔ gap check_11dd5901e280_22 e :=
  gap_iff check_11dd5901e280_22 e
example : tests check_11dd5901e280_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d103cd0571
原文节选
第五条（节选）　各级人民政府应当加强生态环境建设，
加强工作
-/
def check_b2061f3dfb25_5 : Rule := ⟨"各级人民政府", .strengthen, "生态环境建设"⟩
theorem rule_b2061f3dfb25_5 (e : Evidence) :
    review check_b2061f3dfb25_5 e = .missing ↔ gap check_b2061f3dfb25_5 e :=
  gap_iff check_b2061f3dfb25_5 e
example : tests check_b2061f3dfb25_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c349a90424
原文节选
第三条（节选）　县级以上人民政府应当加强对残疾人事业的领导，
加强工作
-/
def check_0cb752a9e8f6_3 : Rule := ⟨"县级以上人民政府", .strengthen, "对残疾人事业的领导"⟩
theorem rule_0cb752a9e8f6_3 (e : Evidence) :
    review check_0cb752a9e8f6_3 e = .missing ↔ gap check_0cb752a9e8f6_3 e :=
  gap_iff check_0cb752a9e8f6_3 e
example : tests check_0cb752a9e8f6_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第三十九条（节选）　民营经济组织应当加强对工作人员的法治教育，
加强工作
-/
def check_8717252db81a_39 : Rule := ⟨"民营经济组织", .strengthen, "对工作人员的法治教育"⟩
theorem rule_8717252db81a_39 (e : Evidence) :
    review check_8717252db81a_39 e = .missing ↔ gap check_8717252db81a_39 e :=
  gap_iff check_8717252db81a_39 e
example : tests check_8717252db81a_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第六十一条（节选）　县级以上人民政府应当加强账款支付保障工作，
加强工作
-/
def check_8717252db81a_61 : Rule := ⟨"县级以上人民政府", .strengthen, "账款支付保障工作"⟩
theorem rule_8717252db81a_61 (e : Evidence) :
    review check_8717252db81a_61 e = .missing ↔ gap check_8717252db81a_61 e :=
  gap_iff check_8717252db81a_61 e
example : tests check_8717252db81a_61 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb93818f1a4b
原文节选
第二十七条（节选）　气象部门应当加强对雷电灾害防御工作的组织管理，
加强工作
-/
def check_4b4f544c5e69_27 : Rule := ⟨"气象部门", .strengthen, "对雷电灾害防御工作的组织管理"⟩
theorem rule_4b4f544c5e69_27 (e : Evidence) :
    review check_4b4f544c5e69_27 e = .missing ↔ gap check_4b4f544c5e69_27 e :=
  gap_iff check_4b4f544c5e69_27 e
example : tests check_4b4f544c5e69_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae26c8414fb
原文节选
第三十七条（节选）　乡、镇人民政府应当加强通村公路、扶贫开发、小型水利工程等项目的水土保持监督和管理。
加强工作
-/
def check_3fbbf88a4ed3_37 : Rule := ⟨"乡、镇人民政府", .strengthen, "通村公路、扶贫开发、小型水利工程等项目的水土保持监督和管理"⟩
theorem rule_3fbbf88a4ed3_37 (e : Evidence) :
    review check_3fbbf88a4ed3_37 e = .missing ↔ gap check_3fbbf88a4ed3_37 e :=
  gap_iff check_3fbbf88a4ed3_37 e
example : tests check_3fbbf88a4ed3_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文节选
第六条（节选）　县级以上人民政府及其有关部门应当加强水路交通人才队伍建设，
加强工作
-/
def check_0b4121f8d584_6 : Rule := ⟨"县级以上人民政府及其有关部门", .strengthen, "水路交通人才队伍建设"⟩
theorem rule_0b4121f8d584_6 (e : Evidence) :
    review check_0b4121f8d584_6 e = .missing ↔ gap check_0b4121f8d584_6 e :=
  gap_iff check_0b4121f8d584_6 e
example : tests check_0b4121f8d584_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784446fe5162d9
原文节选
第十七条（节选）　国家机关、人民团体、企业事业单位及其他组织应当加强宪法宣传，
加强工作
-/
def check_5b26eb0e5cc7_17 : Rule := ⟨"国家机关、人民团体、企业事业单位及其他组织", .strengthen, "宪法宣传"⟩
theorem rule_5b26eb0e5cc7_17 (e : Evidence) :
    review check_5b26eb0e5cc7_17 e = .missing ↔ gap check_5b26eb0e5cc7_17 e :=
  gap_iff check_5b26eb0e5cc7_17 e
example : tests check_5b26eb0e5cc7_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784446fe5162d9
原文节选
第二十四条（节选）　县级以上新闻出版、广播电视、文化和旅游行政部门应当加强社会主义法治文化建设，
加强工作
-/
def check_5b26eb0e5cc7_24 : Rule := ⟨"县级以上新闻出版、广播电视、文化和旅游行政部门", .strengthen, "社会主义法治文化建设"⟩
theorem rule_5b26eb0e5cc7_24 (e : Evidence) :
    review check_5b26eb0e5cc7_24 e = .missing ↔ gap check_5b26eb0e5cc7_24 e :=
  gap_iff check_5b26eb0e5cc7_24 e
example : tests check_5b26eb0e5cc7_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第二十八条（节选）　县级以上人民政府应当加强对互联网地图服务行业的政策扶持和监督管理，
加强工作
-/
def check_67148e06e594_28 : Rule := ⟨"县级以上人民政府", .strengthen, "对互联网地图服务行业的政策扶持和监督管理"⟩
theorem rule_67148e06e594_28 (e : Evidence) :
    review check_67148e06e594_28 e = .missing ↔ gap check_67148e06e594_28 e :=
  gap_iff check_67148e06e594_28 e
example : tests check_67148e06e594_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第四十八条（节选）　商务、教育、体育、文化和旅游、卫生健康、住房城乡建设、金融管理、市场监管等部门应当加强对经营者开展预付式消费经营活动的监督管理。
加强工作
-/
def check_e89378e5bdcf_48 : Rule := ⟨"商务、教育、体育、文化和旅游、卫生健康、住房城乡建设、金融管理、市场监管等部门", .strengthen, "对经营者开展预付式消费经营活动的监督管理"⟩
theorem rule_e89378e5bdcf_48 (e : Evidence) :
    review check_e89378e5bdcf_48 e = .missing ↔ gap check_e89378e5bdcf_48 e :=
  gap_iff check_e89378e5bdcf_48 e
example : tests check_e89378e5bdcf_48 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第二十七条（节选）　县级以上人民政府及其有关部门应当加强森林资源保护，
加强工作
-/
def check_7dcdcdea39ef_27 : Rule := ⟨"县级以上人民政府及其有关部门", .strengthen, "森林资源保护"⟩
theorem rule_7dcdcdea39ef_27 (e : Evidence) :
    review check_7dcdcdea39ef_27 e = .missing ↔ gap check_7dcdcdea39ef_27 e :=
  gap_iff check_7dcdcdea39ef_27 e
example : tests check_7dcdcdea39ef_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第三十四条（节选）　各级人民政府应当加强水利建设、生态建设、石漠化的综合治理，
加强工作
-/
def check_7dcdcdea39ef_34 : Rule := ⟨"各级人民政府", .strengthen, "水利建设、生态建设、石漠化的综合治理"⟩
theorem rule_7dcdcdea39ef_34 (e : Evidence) :
    review check_7dcdcdea39ef_34 e = .missing ↔ gap check_7dcdcdea39ef_34 e :=
  gap_iff check_7dcdcdea39ef_34 e
example : tests check_7dcdcdea39ef_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第六十三条（节选）　县级以上人民政府生态文明建设机构应当加强对本行政区域生态文明建设工作的监督；
加强工作
-/
def check_7dcdcdea39ef_63 : Rule := ⟨"县级以上人民政府生态文明建设机构", .strengthen, "对本行政区域生态文明建设工作的监督"⟩
theorem rule_7dcdcdea39ef_63 (e : Evidence) :
    review check_7dcdcdea39ef_63 e = .missing ↔ gap check_7dcdcdea39ef_63 e :=
  gap_iff check_7dcdcdea39ef_63 e
example : tests check_7dcdcdea39ef_63 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文节选
第三十三条（节选）　县级以上人民政府农业农村、市场监督管理等相关部门应当加强部门联动，
加强工作
-/
def check_a05095de9da9_33 : Rule := ⟨"县级以上人民政府农业农村、市场监督管理等相关部门", .strengthen, "部门联动"⟩
theorem rule_a05095de9da9_33 (e : Evidence) :
    review check_a05095de9da9_33 e = .missing ↔ gap check_a05095de9da9_33 e :=
  gap_iff check_a05095de9da9_33 e
example : tests check_a05095de9da9_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第五十四条（节选）　县级以上人民政府发展改革部门应当加强对列入失信被执行人名单的政府机构开展专项治理，
加强工作
-/
def check_12718b360098_54 : Rule := ⟨"县级以上人民政府发展改革部门", .strengthen, "对列入失信被执行人名单的政府机构开展专项治理"⟩
theorem rule_12718b360098_54 (e : Evidence) :
    review check_12718b360098_54 e = .missing ↔ gap check_12718b360098_54 e :=
  gap_iff check_12718b360098_54 e
example : tests check_12718b360098_54 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文节选
第三条（节选）　县级以上人民政府应当加强对统计工作的领导，
加强工作
-/
def check_5cb2b48239ab_3 : Rule := ⟨"县级以上人民政府", .strengthen, "对统计工作的领导"⟩
theorem rule_5cb2b48239ab_3 (e : Evidence) :
    review check_5cb2b48239ab_3 e = .missing ↔ gap check_5cb2b48239ab_3 e :=
  gap_iff check_5cb2b48239ab_3 e
example : tests check_5cb2b48239ab_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第十三条（节选）　县级以上人民政府应急部门应当组织编制自然灾害综合防治规划；
组织活动
-/
def check_46c6e8b741f1_13 : Rule := ⟨"县级以上人民政府应急部门", .organize, "编制自然灾害综合防治规划"⟩
theorem rule_46c6e8b741f1_13 (e : Evidence) :
    review check_46c6e8b741f1_13 e = .missing ↔ gap check_46c6e8b741f1_13 e :=
  gap_iff check_46c6e8b741f1_13 e
example : tests check_46c6e8b741f1_13 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第四条（节选）　省人民政府和赤水河流域县级以上人民政府应当加强对赤水河流域保护工作的领导，
加强工作
-/
def check_346715be7abf_4 : Rule := ⟨"省人民政府和赤水河流域县级以上人民政府", .strengthen, "对赤水河流域保护工作的领导"⟩
theorem rule_346715be7abf_4 (e : Evidence) :
    review check_346715be7abf_4 e = .missing ↔ gap check_346715be7abf_4 e :=
  gap_iff check_346715be7abf_4 e
example : tests check_346715be7abf_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省赤水河流域酱香型白酒生产环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae3f52c1506
原文节选
第十五条（节选）　赤水河流域县级以上人民政府应当加强对产区建设项目的管控，
加强工作
-/
def check_8d2333d41077_15 : Rule := ⟨"赤水河流域县级以上人民政府", .strengthen, "对产区建设项目的管控"⟩
theorem rule_8d2333d41077_15 (e : Evidence) :
    review check_8d2333d41077_15 e = .missing ↔ gap check_8d2333d41077_15 e :=
  gap_iff check_8d2333d41077_15 e
example : tests check_8d2333d41077_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第五条（节选）　邮政企业应当加强服务质量管理，
加强工作
-/
def check_9f258ebe6e1e_5 : Rule := ⟨"邮政企业", .strengthen, "服务质量管理"⟩
theorem rule_9f258ebe6e1e_5 (e : Evidence) :
    review check_9f258ebe6e1e_5 e = .missing ↔ gap check_9f258ebe6e1e_5 e :=
  gap_iff check_9f258ebe6e1e_5 e
example : tests check_9f258ebe6e1e_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省长征国家文化公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017ce913fb633634
原文节选
第三十二条（节选）　县级以上人民政府长征国家文化公园主管部门应当加强长征国家文化公园的宣传，
加强工作
-/
def check_19b0f537fac5_32 : Rule := ⟨"县级以上人民政府长征国家文化公园主管部门", .strengthen, "长征国家文化公园的宣传"⟩
theorem rule_19b0f537fac5_32 (e : Evidence) :
    review check_19b0f537fac5_32 e = .missing ↔ gap check_19b0f537fac5_32 e :=
  gap_iff check_19b0f537fac5_32 e
example : tests check_19b0f537fac5_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第六十九条（节选）　旅游景区经营者应当加强对景区内食品生产经营者的日常管理，
加强工作
-/
def check_fe71c29d6ed8_69 : Rule := ⟨"旅游景区经营者", .strengthen, "对景区内食品生产经营者的日常管理"⟩
theorem rule_fe71c29d6ed8_69 (e : Evidence) :
    review check_fe71c29d6ed8_69 e = .missing ↔ gap check_fe71c29d6ed8_69 e :=
  gap_iff check_fe71c29d6ed8_69 e
example : tests check_fe71c29d6ed8_69 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
