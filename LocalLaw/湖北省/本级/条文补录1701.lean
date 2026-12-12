import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《湖北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816128d4630387
原文节选
第三十一条（节选）　县级以上人民政府中医药主管部门应当组织收集、整理、利用中医药经典名方、民间秘方验方、传统诊疗方法和传统制药、鉴定、炮制技术及工艺，
组织活动
-/
def check_b4d0975baf0a_31 : Rule := ⟨"县级以上人民政府中医药主管部门", .organize, "收集、整理、利用中医药经典名方、民间秘方验方、传统诊疗方法和传统制药、鉴定、炮制技术及工艺"⟩
theorem rule_b4d0975baf0a_31 (e : Evidence) :
    review check_b4d0975baf0a_31 e = .missing ↔ gap check_b4d0975baf0a_31 e :=
  gap_iff check_b4d0975baf0a_31 e
example : tests check_b4d0975baf0a_31 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《湖北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171245662d83392
原文节选
第十四条（节选）　县级以上人民政府应当加强粮食生产、收购、储备和流通能力建设，
加强工作
-/
def check_e980e999d395_14 : Rule := ⟨"县级以上人民政府", .strengthen, "粮食生产、收购、储备和流通能力建设"⟩
theorem rule_e980e999d395_14 (e : Evidence) :
    review check_e980e999d395_14 e = .missing ↔ gap check_e980e999d395_14 e :=
  gap_iff check_e980e999d395_14 e
example : tests check_e980e999d395_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cf4e96b0dd3
原文节选
第四十三条（节选）　县级以上人民政府司法行政主管部门、法律服务行业协会应当加强对法律服务人员参与公共法律服务的管理。
加强工作
-/
def check_bd33d7233293_43 : Rule := ⟨"县级以上人民政府司法行政主管部门、法律服务行业协会", .strengthen, "对法律服务人员参与公共法律服务的管理"⟩
theorem rule_bd33d7233293_43 (e : Evidence) :
    review check_bd33d7233293_43 e = .missing ↔ gap check_bd33d7233293_43 e :=
  gap_iff check_bd33d7233293_43 e
example : tests check_bd33d7233293_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a5dcb46cf05b7
原文节选
第十三条（节选）　公安机关、司法行政部门、人民法院、人民检察院应当加强家庭暴力典型案例的收集、整理和发布工作。
加强工作
-/
def check_6a402c77fa88_13 : Rule := ⟨"公安机关、司法行政部门、人民法院、人民检察院", .strengthen, "家庭暴力典型案例的收集、整理和发布工作"⟩
theorem rule_6a402c77fa88_13 (e : Evidence) :
    review check_6a402c77fa88_13 e = .missing ↔ gap check_6a402c77fa88_13 e :=
  gap_iff check_6a402c77fa88_13 e
example : tests check_6a402c77fa88_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第四十四条（节选）　县级以上人民政府生态环境主管部门应当加强对畜禽、水产养殖污染防治的监督管理；
加强工作
-/
def check_b306c911ce54_44 : Rule := ⟨"县级以上人民政府生态环境主管部门", .strengthen, "对畜禽、水产养殖污染防治的监督管理"⟩
theorem rule_b306c911ce54_44 (e : Evidence) :
    review check_b306c911ce54_44 e = .missing ↔ gap check_b306c911ce54_44 e :=
  gap_iff check_b306c911ce54_44 e
example : tests check_b306c911ce54_44 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文节选
第四十条（节选）　市场监督管理部门应当加强发布金融类广告行为的监督管理。
加强工作
-/
def check_4f44de9d7fdf_40 : Rule := ⟨"市场监督管理部门", .strengthen, "发布金融类广告行为的监督管理"⟩
theorem rule_4f44de9d7fdf_40 (e : Evidence) :
    review check_4f44de9d7fdf_40 e = .missing ↔ gap check_4f44de9d7fdf_40 e :=
  gap_iff check_4f44de9d7fdf_40 e
example : tests check_4f44de9d7fdf_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文节选
第八条（节选）　县级以上人民政府应当组织发展改革、建设、城乡规划、水行政、卫生健康、自然资源、生态环境等主管部门编制城镇供水水源开发利用规划；
组织活动
-/
def check_8d89cff50cae_8 : Rule := ⟨"县级以上人民政府", .organize, "发展改革、建设、城乡规划、水行政、卫生健康、自然资源、生态环境等主管部门编制城镇供水水源开发利用规划"⟩
theorem rule_8d89cff50cae_8 (e : Evidence) :
    review check_8d89cff50cae_8 e = .missing ↔ gap check_8d89cff50cae_8 e :=
  gap_iff check_8d89cff50cae_8 e
example : tests check_8d89cff50cae_8 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第五十九条（节选）　县级以上妇女联合会与人民法院、人民检察院、公安等部门应当加强妇女权益保障的协同联动，
加强工作
-/
def check_404c86af48be_59 : Rule := ⟨"县级以上妇女联合会与人民法院、人民检察院、公安等部门", .strengthen, "妇女权益保障的协同联动"⟩
theorem rule_404c86af48be_59 (e : Evidence) :
    review check_404c86af48be_59 e = .missing ↔ gap check_404c86af48be_59 e :=
  gap_iff check_404c86af48be_59 e
example : tests check_404c86af48be_59 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb133239e5c8f
原文节选
第八条（节选）　世界文化遗产所在地的县级以上人民政府应当加强对本行政区域内的世界文化遗产的保护，
加强工作
-/
def check_803b2cd5f430_8 : Rule := ⟨"世界文化遗产所在地的县级以上人民政府", .strengthen, "对本行政区域内的世界文化遗产的保护"⟩
theorem rule_803b2cd5f430_8 (e : Evidence) :
    review check_803b2cd5f430_8 e = .missing ↔ gap check_803b2cd5f430_8 e :=
  gap_iff check_803b2cd5f430_8 e
example : tests check_803b2cd5f430_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第二十八条（节选）　公安、教育行政部门和有关单位应当加强对接送未成年人车辆的检查监督，
加强工作
-/
def check_e363feb4d1f9_28 : Rule := ⟨"公安、教育行政部门和有关单位", .strengthen, "对接送未成年人车辆的检查监督"⟩
theorem rule_e363feb4d1f9_28 (e : Evidence) :
    review check_e363feb4d1f9_28 e = .missing ↔ gap check_e363feb4d1f9_28 e :=
  gap_iff check_e363feb4d1f9_28 e
example : tests check_e363feb4d1f9_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612070f502b9
原文节选
第三十九条（节选）　老龄工作机构应当开展老龄工作的调查研究，
开展活动
-/
def check_ae7d3f2562ee_39 : Rule := ⟨"老龄工作机构", .conduct, "老龄工作的调查研究"⟩
theorem rule_ae7d3f2562ee_39 (e : Evidence) :
    review check_ae7d3f2562ee_39 e = .missing ↔ gap check_ae7d3f2562ee_39 e :=
  gap_iff check_ae7d3f2562ee_39 e
example : tests check_ae7d3f2562ee_39 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文节选
第七条（节选）　县级以上地方总工会与同级人民法院、人民检察院应当加强工会劳动法律监督和司法监督的协作，
加强工作
-/
def check_72726385ed4a_7 : Rule := ⟨"县级以上地方总工会与同级人民法院、人民检察院", .strengthen, "工会劳动法律监督和司法监督的协作"⟩
theorem rule_72726385ed4a_7 (e : Evidence) :
    review check_72726385ed4a_7 e = .missing ↔ gap check_72726385ed4a_7 e :=
  gap_iff check_72726385ed4a_7 e
example : tests check_72726385ed4a_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5e4030c3881
原文节选
第十二条（节选）　平安建设主管机关应当加强对社会稳定风险评估工作的协调指导和监督检查。
加强工作
-/
def check_1f657c3caf6d_12 : Rule := ⟨"平安建设主管机关", .strengthen, "对社会稳定风险评估工作的协调指导和监督检查"⟩
theorem rule_1f657c3caf6d_12 (e : Evidence) :
    review check_1f657c3caf6d_12 e = .missing ↔ gap check_1f657c3caf6d_12 e :=
  gap_iff check_1f657c3caf6d_12 e
example : tests check_1f657c3caf6d_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d2dc907dca
原文节选
第十二条（节选）　开发区所在地人民政府应当加强对开发区债务的举借、使用和管理情况的监督。
加强工作
-/
def check_6bc1d3a5fdd7_12 : Rule := ⟨"开发区所在地人民政府", .strengthen, "对开发区债务的举借、使用和管理情况的监督"⟩
theorem rule_6bc1d3a5fdd7_12 (e : Evidence) :
    review check_6bc1d3a5fdd7_12 e = .missing ↔ gap check_6bc1d3a5fdd7_12 e :=
  gap_iff check_6bc1d3a5fdd7_12 e
example : tests check_6bc1d3a5fdd7_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ca66fa833557
原文节选
第五条（节选）　县级以上人民政府应当加强对数据工作的领导，
加强工作
-/
def check_20f8718c0a5b_5 : Rule := ⟨"县级以上人民政府", .strengthen, "对数据工作的领导"⟩
theorem rule_20f8718c0a5b_5 (e : Evidence) :
    review check_20f8718c0a5b_5 e = .missing ↔ gap check_20f8718c0a5b_5 e :=
  gap_iff check_20f8718c0a5b_5 e
example : tests check_20f8718c0a5b_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文节选
第四十八条（节选）　县级以上人民政府应当加强对旅游安全工作的组织领导，
加强工作
-/
def check_f1ee77ccddae_48 : Rule := ⟨"县级以上人民政府", .strengthen, "对旅游安全工作的组织领导"⟩
theorem rule_f1ee77ccddae_48 (e : Evidence) :
    review check_f1ee77ccddae_48 e = .missing ↔ gap check_f1ee77ccddae_48 e :=
  gap_iff check_f1ee77ccddae_48 e
example : tests check_f1ee77ccddae_48 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文节选
第九条（节选）　无线电领域有关行业协会应当加强行业自律和诚信建设，
加强工作
-/
def check_f4f7a9a06d81_9 : Rule := ⟨"无线电领域有关行业协会", .strengthen, "行业自律和诚信建设"⟩
theorem rule_f4f7a9a06d81_9 (e : Evidence) :
    review check_f4f7a9a06d81_9 e = .missing ↔ gap check_f4f7a9a06d81_9 e :=
  gap_iff check_f4f7a9a06d81_9 e
example : tests check_f4f7a9a06d81_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文节选
第十九条（节选）　生态环境主管部门应当加强对电磁辐射排放情况的调查、监测。
加强工作
-/
def check_f4f7a9a06d81_19 : Rule := ⟨"生态环境主管部门", .strengthen, "对电磁辐射排放情况的调查、监测"⟩
theorem rule_f4f7a9a06d81_19 (e : Evidence) :
    review check_f4f7a9a06d81_19 e = .missing ↔ gap check_f4f7a9a06d81_19 e :=
  gap_iff check_f4f7a9a06d81_19 e
example : tests check_f4f7a9a06d81_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文节选
第三十八条（节选）　机关、团体、企业事业单位和其他组织应当加强电子档案管理信息系统建设，
加强工作
-/
def check_068a878dedaa_38 : Rule := ⟨"机关、团体、企业事业单位和其他组织", .strengthen, "电子档案管理信息系统建设"⟩
theorem rule_068a878dedaa_38 (e : Evidence) :
    review check_068a878dedaa_38 e = .missing ↔ gap check_068a878dedaa_38 e :=
  gap_iff check_068a878dedaa_38 e
example : tests check_068a878dedaa_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省森林资源流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d9c7345264
原文节选
第六条（节选）　乡（镇）人民政府、村民委员会应当开展森林资源流转法制宣传教育，
开展活动
-/
def check_e2a8a2e390c8_6 : Rule := ⟨"乡（镇）人民政府、村民委员会", .conduct, "森林资源流转法制宣传教育"⟩
theorem rule_e2a8a2e390c8_6 (e : Evidence) :
    review check_e2a8a2e390c8_6 e = .missing ↔ gap check_e2a8a2e390c8_6 e :=
  gap_iff check_e2a8a2e390c8_6 e
example : tests check_e2a8a2e390c8_6 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文节选
第九条（节选）　县级以上建设、市场监督管理等主管部门应当加强对建筑节能材料生产、销售、使用等环节的监督管理。
加强工作
-/
def check_eb0208c26ead_9 : Rule := ⟨"县级以上建设、市场监督管理等主管部门", .strengthen, "对建筑节能材料生产、销售、使用等环节的监督管理"⟩
theorem rule_eb0208c26ead_9 (e : Evidence) :
    review check_eb0208c26ead_9 e = .missing ↔ gap check_eb0208c26ead_9 e :=
  gap_iff check_eb0208c26ead_9 e
example : tests check_eb0208c26ead_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省民用机场净空安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810f80a5161
原文节选
第六条（节选）　民航管理部门、民用机场管理机构和民用机场所在地的各级人民政府及其相关部门应当加强民用机场净空安全保护的宣传、教育工作，
加强工作
-/
def check_d4fdb04e05a8_6 : Rule := ⟨"民航管理部门、民用机场管理机构和民用机场所在地的各级人民政府及其相关部门", .strengthen, "民用机场净空安全保护的宣传、教育工作"⟩
theorem rule_d4fdb04e05a8_6 (e : Evidence) :
    review check_d4fdb04e05a8_6 e = .missing ↔ gap check_d4fdb04e05a8_6 e :=
  gap_iff check_d4fdb04e05a8_6 e
example : tests check_d4fdb04e05a8_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528a3aeb4f72
原文节选
第十二条（节选）　各级人民政府、有关部门和单位应当加强对机场、港口、高速公路、航道、铁路、渔场等重要场所和交通要道的大雾、霾的监测设施建设，
加强工作
-/
def check_8d472559ef07_12 : Rule := ⟨"各级人民政府、有关部门和单位", .strengthen, "对机场、港口、高速公路、航道、铁路、渔场等重要场所和交通要道的大雾、霾的监测设施建设"⟩
theorem rule_8d472559ef07_12 (e : Evidence) :
    review check_8d472559ef07_12 e = .missing ↔ gap check_8d472559ef07_12 e :=
  gap_iff check_8d472559ef07_12 e
example : tests check_8d472559ef07_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528a3aeb4f72
原文节选
第三十五条（节选）　县级以上人民政府应当加强气象灾害防御队伍建设，
加强工作
-/
def check_8d472559ef07_35 : Rule := ⟨"县级以上人民政府", .strengthen, "气象灾害防御队伍建设"⟩
theorem rule_8d472559ef07_35 (e : Evidence) :
    review check_8d472559ef07_35 e = .missing ↔ gap check_8d472559ef07_35 e :=
  gap_iff check_8d472559ef07_35 e
example : tests check_8d472559ef07_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第四十一条（节选）　各级人民政府应当加强农村生活污水处理设施建设，
加强工作
-/
def check_11584eabb1f8_41 : Rule := ⟨"各级人民政府", .strengthen, "农村生活污水处理设施建设"⟩
theorem rule_11584eabb1f8_41 (e : Evidence) :
    review check_11584eabb1f8_41 e = .missing ↔ gap check_11584eabb1f8_41 e :=
  gap_iff check_11584eabb1f8_41 e
example : tests check_11584eabb1f8_41 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第九条（节选）　省人民政府及其生态环境、水行政等主管部门应当加强汉江流域省际水环境保护的协调合作，
加强工作
-/
def check_c678db679fa1_9 : Rule := ⟨"省人民政府及其生态环境、水行政等主管部门", .strengthen, "汉江流域省际水环境保护的协调合作"⟩
theorem rule_c678db679fa1_9 (e : Evidence) :
    review check_c678db679fa1_9 e = .missing ↔ gap check_c678db679fa1_9 e :=
  gap_iff check_c678db679fa1_9 e
example : tests check_c678db679fa1_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第十一条（节选）　省人民政府应当组织发展改革、水行政、自然资源、生态环境等主管部门并会同有关流域管理机构，
组织活动
-/
def check_c678db679fa1_11 : Rule := ⟨"省人民政府", .organize, "发展改革、水行政、自然资源、生态环境等主管部门并会同有关流域管理机构"⟩
theorem rule_c678db679fa1_11 (e : Evidence) :
    review check_c678db679fa1_11 e = .missing ↔ gap check_c678db679fa1_11 e :=
  gap_iff check_c678db679fa1_11 e
example : tests check_c678db679fa1_11 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第四十八条（节选）　省人民政府及其有关部门应当加强引江济汉等补水工程运行管理和水量调度，
加强工作
-/
def check_c678db679fa1_48 : Rule := ⟨"省人民政府及其有关部门", .strengthen, "引江济汉等补水工程运行管理和水量调度"⟩
theorem rule_c678db679fa1_48 (e : Evidence) :
    review check_c678db679fa1_48 e = .missing ↔ gap check_c678db679fa1_48 e :=
  gap_iff check_c678db679fa1_48 e
example : tests check_c678db679fa1_48 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文节选
第二十八条（节选）　县级以上人民政府河道采砂、交通运输等主管部门应当加强对河道采（运）砂活动的监督管理，
加强工作
-/
def check_4eae8bf072a2_28 : Rule := ⟨"县级以上人民政府河道采砂、交通运输等主管部门", .strengthen, "对河道采（运）砂活动的监督管理"⟩
theorem rule_4eae8bf072a2_28 (e : Evidence) :
    review check_4eae8bf072a2_28 e = .missing ↔ gap check_4eae8bf072a2_28 e :=
  gap_iff check_4eae8bf072a2_28 e
example : tests check_4eae8bf072a2_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第三十九条（节选）　各级人民政府应当加强城乡社区建设，
加强工作
-/
def check_176346ce7c47_39 : Rule := ⟨"各级人民政府", .strengthen, "城乡社区建设"⟩
theorem rule_176346ce7c47_39 (e : Evidence) :
    review check_176346ce7c47_39 e = .missing ↔ gap check_176346ce7c47_39 e :=
  gap_iff check_176346ce7c47_39 e
example : tests check_176346ce7c47_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文节选
第二十七条（节选）　生态环境主管部门应当开展日常巡查和监测，
开展活动
-/
def check_a6386d3bf255_27 : Rule := ⟨"生态环境主管部门", .conduct, "日常巡查和监测"⟩
theorem rule_a6386d3bf255_27 (e : Evidence) :
    review check_a6386d3bf255_27 e = .missing ↔ gap check_a6386d3bf255_27 e :=
  gap_iff check_a6386d3bf255_27 e
example : tests check_a6386d3bf255_27 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文节选
第四十五条（节选）　县级以上人民政府市场监督管理等部门应当加强电梯安全管理信息公开，
加强工作
-/
def check_12ea15f0c5c4_45 : Rule := ⟨"县级以上人民政府市场监督管理等部门", .strengthen, "电梯安全管理信息公开"⟩
theorem rule_12ea15f0c5c4_45 (e : Evidence) :
    review check_12ea15f0c5c4_45 e = .missing ↔ gap check_12ea15f0c5c4_45 e :=
  gap_iff check_12ea15f0c5c4_45 e
example : tests check_12ea15f0c5c4_45 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第十五条（节选）　著作权、文化主管部门应当加强传统知识、民间文艺等领域知识产权保护和非物质文化遗产的挖掘保护。
加强工作
-/
def check_770b46c47394_15 : Rule := ⟨"著作权、文化主管部门", .strengthen, "传统知识、民间文艺等领域知识产权保护和非物质文化遗产的挖掘保护"⟩
theorem rule_770b46c47394_15 (e : Evidence) :
    review check_770b46c47394_15 e = .missing ↔ gap check_770b46c47394_15 e :=
  gap_iff check_770b46c47394_15 e
example : tests check_770b46c47394_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省磷石膏污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d3c3337ddd
原文节选
第九条（节选）　磷矿企业应当加强矿山开采管理，
加强工作
-/
def check_218f6b4eadcd_9 : Rule := ⟨"磷矿企业", .strengthen, "矿山开采管理"⟩
theorem rule_218f6b4eadcd_9 (e : Evidence) :
    review check_218f6b4eadcd_9 e = .missing ↔ gap check_218f6b4eadcd_9 e :=
  gap_iff check_218f6b4eadcd_9 e
example : tests check_218f6b4eadcd_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128054bdd46e9
原文节选
第十七条（节选）　新闻出版部门应当加强科普作品的出版工作，
加强工作
-/
def check_b4ddbfb06af1_17 : Rule := ⟨"新闻出版部门", .strengthen, "科普作品的出版工作"⟩
theorem rule_b4ddbfb06af1_17 (e : Evidence) :
    review check_b4ddbfb06af1_17 e = .missing ↔ gap check_b4ddbfb06af1_17 e :=
  gap_iff check_b4ddbfb06af1_17 e
example : tests check_b4ddbfb06af1_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d25b8e51cb
原文节选
第十三条（节选）　超过行业用水定额标准的单位应当实施节水改造。
实施事项
-/
def check_bc94d2a8ca32_13 : Rule := ⟨"超过行业用水定额标准的单位", .implement, "节水改造"⟩
theorem rule_bc94d2a8ca32_13 (e : Evidence) :
    review check_bc94d2a8ca32_13 e = .missing ↔ gap check_bc94d2a8ca32_13 e :=
  gap_iff check_bc94d2a8ca32_13 e
example : tests check_bc94d2a8ca32_13 =
    [.met, .missing, .missing, .missing, .met, .met, .outside, .pending] := by rfl

/- 《湖北省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c4de84cd1
原文节选
第五条（节选）　血防地区县级以上人民政府应当加强县（市）、乡（镇）、村血防网络和队伍建设，
加强工作
-/
def check_3a961b5359b9_5 : Rule := ⟨"血防地区县级以上人民政府", .strengthen, "县（市）、乡（镇）、村血防网络和队伍建设"⟩
theorem rule_3a961b5359b9_5 (e : Evidence) :
    review check_3a961b5359b9_5 e = .missing ↔ gap check_3a961b5359b9_5 e :=
  gap_iff check_3a961b5359b9_5 e
example : tests check_3a961b5359b9_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第十三条（节选）　铁路建设单位、铁路运输企业应当加强穿越铁路的配套便民设施建设，
加强工作
-/
def check_de1fa597a792_13 : Rule := ⟨"铁路建设单位、铁路运输企业", .strengthen, "穿越铁路的配套便民设施建设"⟩
theorem rule_de1fa597a792_13 (e : Evidence) :
    review check_de1fa597a792_13 e = .missing ↔ gap check_de1fa597a792_13 e :=
  gap_iff check_de1fa597a792_13 e
example : tests check_de1fa597a792_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第六条（节选）　县级以上人民政府应当加强对非物质文化遗产保护、保存工作的领导，
加强工作
-/
def check_2bdfbe7f95fd_6 : Rule := ⟨"县级以上人民政府", .strengthen, "对非物质文化遗产保护、保存工作的领导"⟩
theorem rule_2bdfbe7f95fd_6 (e : Evidence) :
    review check_2bdfbe7f95fd_6 e = .missing ↔ gap check_2bdfbe7f95fd_6 e :=
  gap_iff check_2bdfbe7f95fd_6 e
example : tests check_2bdfbe7f95fd_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第十三条（节选）　省、市（州）、县（市、区）平安建设主管机关应当加强预防未成年人犯罪工作信息化建设，
加强工作
-/
def check_cfc90dae5a2f_13 : Rule := ⟨"省、市（州）、县（市、区）平安建设主管机关", .strengthen, "预防未成年人犯罪工作信息化建设"⟩
theorem rule_cfc90dae5a2f_13 (e : Evidence) :
    review check_cfc90dae5a2f_13 e = .missing ↔ gap check_cfc90dae5a2f_13 e :=
  gap_iff check_cfc90dae5a2f_13 e
example : tests check_cfc90dae5a2f_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第六十三条（节选）　县级以上人民政府应当加强餐厨废弃物的管理，
加强工作
-/
def check_73230c315ebb_63 : Rule := ⟨"县级以上人民政府", .strengthen, "餐厨废弃物的管理"⟩
theorem rule_73230c315ebb_63 (e : Evidence) :
    review check_73230c315ebb_63 e = .missing ↔ gap check_73230c315ebb_63 e :=
  gap_iff check_73230c315ebb_63 e
example : tests check_73230c315ebb_63 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
