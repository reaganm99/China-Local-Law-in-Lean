import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第十五条（节选）　收费单位应当及时向社会公示收费项目、收费依据、收费标准、监督途径等内容。
及时办理
-/
def check_cc0a9c3d7703_15 : Rule := ⟨.time, "收费单位", "及时", "向社会公示收费项目、收费依据、收费标准、监督途径等内容"⟩
theorem rule_cc0a9c3d7703_15 (e : Evidence) :
    review check_cc0a9c3d7703_15 e = .complete ↔ fulfilled check_cc0a9c3d7703_15 e :=
  complete_iff check_cc0a9c3d7703_15 e
example : tests check_cc0a9c3d7703_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第三十五条（节选）　市、县（市）人民政府价格主管部门应当每年进行成本监审，
逐年办理
-/
def check_9320edbd03ef_35 : Rule := ⟨.period, "市、县（市）人民政府价格主管部门", "每年", "进行成本监审"⟩
theorem rule_9320edbd03ef_35 (e : Evidence) :
    review check_9320edbd03ef_35 e = .complete ↔ fulfilled check_9320edbd03ef_35 e :=
  complete_iff check_9320edbd03ef_35 e
example : tests check_9320edbd03ef_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第四十九条（节选）　住宅热用户室内供热设施发生故障，对公共安全和他人利益造成严重影响时，维护管理责任方应当立即采取相关措施；
立即办理
-/
def check_9320edbd03ef_49 : Rule := ⟨.time, "住宅热用户室内供热设施发生故障，对公共安全和他人利益造成严重影响时，维护管理责任方", "立即", "采取相关措施"⟩
theorem rule_9320edbd03ef_49 (e : Evidence) :
    review check_9320edbd03ef_49 e = .complete ↔ fulfilled check_9320edbd03ef_49 e :=
  complete_iff check_9320edbd03ef_49 e
example : tests check_9320edbd03ef_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第九条（节选）　市、县（市、区）体育主管部门应当会同自然资源和规划等部门组织编制公共体育设施专项规划，
会同办理
-/
def check_538ab0144956_9 : Rule := ⟨.joint, "市、县（市、区）体育主管部门", "会同自然资源和规划等部门", "组织编制公共体育设施专项规划"⟩
theorem rule_538ab0144956_9 (e : Evidence) :
    review check_538ab0144956_9 e = .complete ↔ fulfilled check_538ab0144956_9 e :=
  complete_iff check_538ab0144956_9 e
example : tests check_538ab0144956_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第十七条（节选）　市、县（市、区）教育主管部门应当会同体育、公安、卫生健康等有关部门建立学校体育设施开放工作机制，
会同办理
-/
def check_538ab0144956_17 : Rule := ⟨.joint, "市、县（市、区）教育主管部门", "会同体育、公安、卫生健康等有关部门", "建立学校体育设施开放工作机制"⟩
theorem rule_538ab0144956_17 (e : Evidence) :
    review check_538ab0144956_17 e = .complete ↔ fulfilled check_538ab0144956_17 e :=
  complete_iff check_538ab0144956_17 e
example : tests check_538ab0144956_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第十九条（节选）　市、县（市、区）人民政府应当定期举办具有地方特色的全民运动会。
周期办理
-/
def check_538ab0144956_19 : Rule := ⟨.period, "市、县（市、区）人民政府", "定期", "举办具有地方特色的全民运动会"⟩
theorem rule_538ab0144956_19 (e : Evidence) :
    review check_538ab0144956_19 e = .complete ↔ fulfilled check_538ab0144956_19 e :=
  complete_iff check_538ab0144956_19 e
example : tests check_538ab0144956_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
原文节选
第十八条（节选）　公园的主要出入口、主要园路、建筑物、构筑物、停车场出入口以及公共厕所等场所应当按照国家规定的标准设置无障碍设施。
依指定依据办理
-/
def check_89b2e074d9b3_18 : Rule := ⟨.basis, "公园的主要出入口、主要园路、建筑物、构筑物、停车场出入口以及公共厕所等场所", "按照国家规定的标准", "设置无障碍设施"⟩
theorem rule_89b2e074d9b3_18 (e : Evidence) :
    review check_89b2e074d9b3_18 e = .complete ↔ fulfilled check_89b2e074d9b3_18 e :=
  complete_iff check_89b2e074d9b3_18 e
example : tests check_89b2e074d9b3_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
原文节选
第二十三条（节选）　对违反法律法规、违背公序良俗或者可能造成严重不良社会影响的行为，应当及时劝阻、制止或者向有关部门报告。
及时办理
-/
def check_89b2e074d9b3_23 : Rule := ⟨.time, "对违反法律法规、违背公序良俗或者可能造成严重不良社会影响的行为，", "及时", "劝阻、制止或者向有关部门报告"⟩
theorem rule_89b2e074d9b3_23 (e : Evidence) :
    review check_89b2e074d9b3_23 e = .complete ↔ fulfilled check_89b2e074d9b3_23 e :=
  complete_iff check_89b2e074d9b3_23 e
example : tests check_89b2e074d9b3_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
原文节选
第三十三条（节选）　实行门票收费的公园应当按照有关规定实行优惠，
依指定依据办理
-/
def check_89b2e074d9b3_33 : Rule := ⟨.basis, "实行门票收费的公园", "按照有关规定", "实行优惠"⟩
theorem rule_89b2e074d9b3_33 (e : Evidence) :
    review check_89b2e074d9b3_33 e = .complete ↔ fulfilled check_89b2e074d9b3_33 e :=
  complete_iff check_89b2e074d9b3_33 e
example : tests check_89b2e074d9b3_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文节选
第三十二条（节选）　犬只伤害他人的，养犬人应当立即将被伤害人送往医疗机构诊治并先行垫付医疗费用。
立即办理
-/
def check_f99258281e6d_32 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将被伤害人送往医疗机构诊治并先行垫付医疗费用"⟩
theorem rule_f99258281e6d_32 (e : Evidence) :
    review check_f99258281e6d_32 e = .complete ↔ fulfilled check_f99258281e6d_32 e :=
  complete_iff check_f99258281e6d_32 e
example : tests check_f99258281e6d_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文节选
第三十四条（节选）　养犬人应当按照国家规定对死亡犬只进行无害化处理，
依指定依据办理
-/
def check_f99258281e6d_34 : Rule := ⟨.basis, "养犬人", "按照国家规定", "对死亡犬只进行无害化处理"⟩
theorem rule_f99258281e6d_34 (e : Evidence) :
    review check_f99258281e6d_34 e = .complete ↔ fulfilled check_f99258281e6d_34 e :=
  complete_iff check_f99258281e6d_34 e
example : tests check_f99258281e6d_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781e9abac0f29
原文节选
第十七条（节选）　市再生资源回收管理部门应当根据有关规定制定并公布低附加值再生资源目录。
依指定依据办理
-/
def check_ec3a1caf3f7f_17 : Rule := ⟨.basis, "市再生资源回收管理部门", "根据有关规定", "制定并公布低附加值再生资源目录"⟩
theorem rule_ec3a1caf3f7f_17 (e : Evidence) :
    review check_ec3a1caf3f7f_17 e = .complete ↔ fulfilled check_ec3a1caf3f7f_17 e :=
  complete_iff check_ec3a1caf3f7f_17 e
example : tests check_ec3a1caf3f7f_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第六十条（节选）　已经出台的地方性法规，所依据的上位法已经修改或者废止、所规范的事项发生重大变化的，应当及时予以修改或者废止。
及时办理
-/
def check_9c707c404940_60 : Rule := ⟨.time, "已经出台的地方性法规，所依据的上位法已经修改或者废止、所规范的事项发生重大变化的，", "及时", "予以修改或者废止"⟩
theorem rule_9c707c404940_60 (e : Evidence) :
    review check_9c707c404940_60 e = .complete ↔ fulfilled check_9c707c404940_60 e :=
  complete_iff check_9c707c404940_60 e
example : tests check_9c707c404940_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第五十七条（节选）　城乡规划主管部门或者其他有关部门对举报或者控告，应当及时受理并组织核查、处理，
及时办理
-/
def check_c9f8eb2faa87_57 : Rule := ⟨.time, "城乡规划主管部门或者其他有关部门对举报或者控告，", "及时", "受理并组织核查、处理"⟩
theorem rule_c9f8eb2faa87_57 (e : Evidence) :
    review check_c9f8eb2faa87_57 e = .complete ↔ fulfilled check_c9f8eb2faa87_57 e :=
  complete_iff check_c9f8eb2faa87_57 e
example : tests check_c9f8eb2faa87_57 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第六十四条（节选）　市、县（市）、区城乡规划执法部门作出限期拆除违法建设的决定后，建设单位和个人在规定期限内拒不拆除的，城乡规划执法部门应当及时报告本级人民政府，
及时办理
-/
def check_c9f8eb2faa87_64 : Rule := ⟨.time, "市、县（市）、区城乡规划执法部门作出限期拆除违法建设的决定后，建设单位和个人在规定期限内拒不拆除的，城乡规划执法部门", "及时", "报告本级人民政府"⟩
theorem rule_c9f8eb2faa87_64 (e : Evidence) :
    review check_c9f8eb2faa87_64 e = .complete ↔ fulfilled check_c9f8eb2faa87_64 e :=
  complete_iff check_c9f8eb2faa87_64 e
example : tests check_c9f8eb2faa87_64 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第二十二条（节选）　城市供水设施发生故障或者管道爆裂，供水单位应当立即组织抢修，
立即办理
-/
def check_6b8c23510926_22 : Rule := ⟨.time, "城市供水设施发生故障或者管道爆裂，供水单位", "立即", "组织抢修"⟩
theorem rule_6b8c23510926_22 (e : Evidence) :
    review check_6b8c23510926_22 e = .complete ↔ fulfilled check_6b8c23510926_22 e :=
  complete_iff check_6b8c23510926_22 e
example : tests check_6b8c23510926_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第十条（节选）　市、县（市）城市更新部门或者工作机构应当会同住房和城乡建设、自然资源和规划等有关部门开展城市体检评估工作，
会同办理
-/
def check_f15c3b689913_10 : Rule := ⟨.joint, "市、县（市）城市更新部门或者工作机构", "会同住房和城乡建设、自然资源和规划等有关部门", "开展城市体检评估工作"⟩
theorem rule_f15c3b689913_10 (e : Evidence) :
    review check_f15c3b689913_10 e = .complete ↔ fulfilled check_f15c3b689913_10 e :=
  complete_iff check_f15c3b689913_10 e
example : tests check_f15c3b689913_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第十四条（节选）　企业事业单位和其他生产经营者向大气排放污染物的，应当按照国家和省、市有关规定设置并规范使用有明显标志的大气污染物排放口、永久性监测点位和采样监测平台，
依指定依据办理
-/
def check_685506ab50f3_14 : Rule := ⟨.basis, "企业事业单位和其他生产经营者向大气排放污染物的，", "按照国家和省、市有关规定", "设置并规范使用有明显标志的大气污染物排放口、永久性监测点位和采样监测平台"⟩
theorem rule_685506ab50f3_14 (e : Evidence) :
    review check_685506ab50f3_14 e = .complete ↔ fulfilled check_685506ab50f3_14 e :=
  complete_iff check_685506ab50f3_14 e
example : tests check_685506ab50f3_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第二十条（节选）　市、县级人民政府环境保护主管部门，负责对辖区内排污单位进行现场检查，被检查单位应当如实反映情况，
如实提供
-/
def check_685506ab50f3_20 : Rule := ⟨.truthful, "市、县级人民政府环境保护主管部门，负责对辖区内排污单位进行现场检查，被检查单位", "如实", "反映情况"⟩
theorem rule_685506ab50f3_20 (e : Evidence) :
    review check_685506ab50f3_20 e = .complete ↔ fulfilled check_685506ab50f3_20 e :=
  complete_iff check_685506ab50f3_20 e
example : tests check_685506ab50f3_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第三十二条（节选）　在用机动车应当按照有关规定定期进行机动车污染物排放检验，
依指定依据办理
-/
def check_685506ab50f3_32 : Rule := ⟨.basis, "在用机动车", "按照有关规定", "定期进行机动车污染物排放检验"⟩
theorem rule_685506ab50f3_32 (e : Evidence) :
    review check_685506ab50f3_32 e = .complete ↔ fulfilled check_685506ab50f3_32 e :=
  complete_iff check_685506ab50f3_32 e
example : tests check_685506ab50f3_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第四十六条（节选）　现有大气重污染工业项目，应当按照国家和省有关规定进行升级改造，
依指定依据办理
-/
def check_685506ab50f3_46 : Rule := ⟨.basis, "现有大气重污染工业项目，", "按照国家和省有关规定", "进行升级改造"⟩
theorem rule_685506ab50f3_46 (e : Evidence) :
    review check_685506ab50f3_46 e = .complete ↔ fulfilled check_685506ab50f3_46 e :=
  complete_iff check_685506ab50f3_46 e
example : tests check_685506ab50f3_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第六十条（节选）　环境保护主管部门应当会同气象等有关部门建立重污染天气预警和会商机制，
会同办理
-/
def check_685506ab50f3_60 : Rule := ⟨.joint, "环境保护主管部门", "会同气象等有关部门", "建立重污染天气预警和会商机制"⟩
theorem rule_685506ab50f3_60 (e : Evidence) :
    review check_685506ab50f3_60 e = .complete ↔ fulfilled check_685506ab50f3_60 e :=
  complete_iff check_685506ab50f3_60 e
example : tests check_685506ab50f3_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560
原文节选
第十七条（节选）　企业、事业单位、社会组织发生停工、怠工事件，工会应当及时掌握情况，
及时办理
-/
def check_43637c5b48e4_17 : Rule := ⟨.time, "企业、事业单位、社会组织发生停工、怠工事件，工会", "及时", "掌握情况"⟩
theorem rule_43637c5b48e4_17 (e : Evidence) :
    review check_43637c5b48e4_17 e = .complete ↔ fulfilled check_43637c5b48e4_17 e :=
  complete_iff check_43637c5b48e4_17 e
example : tests check_43637c5b48e4_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市岗南黄壁庄水库饮用水水源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d799320c24
原文节选
第八条（节选）　县级以上人民政府对水源污染防治工作中做出突出贡献的个人和单位，应当按照国家和省有关规定给予表彰和奖励。
依指定依据办理
-/
def check_4af2a121340d_8 : Rule := ⟨.basis, "县级以上人民政府对水源污染防治工作中做出突出贡献的个人和单位，", "按照国家和省有关规定", "给予表彰和奖励"⟩
theorem rule_4af2a121340d_8 (e : Evidence) :
    review check_4af2a121340d_8 e = .complete ↔ fulfilled check_4af2a121340d_8 e :=
  complete_iff check_4af2a121340d_8 e
example : tests check_4af2a121340d_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第四十九条（节选）　向境外提供个人数据或者国家规定的重要数据，应当按照国家有关规定实行数据出境安全评估。
依指定依据办理
-/
def check_fc1a52ed38b8_49 : Rule := ⟨.basis, "向境外提供个人数据或者国家规定的重要数据，", "按照国家有关规定", "实行数据出境安全评估"⟩
theorem rule_fc1a52ed38b8_49 (e : Evidence) :
    review check_fc1a52ed38b8_49 e = .complete ↔ fulfilled check_fc1a52ed38b8_49 e :=
  complete_iff check_fc1a52ed38b8_49 e
example : tests check_fc1a52ed38b8_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文节选
第八条（节选）　负有保护管理古城职责的部门，接到举报后，应当及时依法查处。
及时办理
-/
def check_705e708effef_8 : Rule := ⟨.time, "负有保护管理古城职责的部门，接到举报后，", "及时", "依法查处"⟩
theorem rule_705e708effef_8 (e : Evidence) :
    review check_705e708effef_8 e = .complete ↔ fulfilled check_705e708effef_8 e :=
  complete_iff check_705e708effef_8 e
example : tests check_705e708effef_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第十一条（节选）　市、县级水行政主管部门应当按照河道管理权限组织编制河道防洪、河道采砂与整治、水域岸线保护利用等河道专业规划，
依指定依据办理
-/
def check_9f9076951686_11 : Rule := ⟨.basis, "市、县级水行政主管部门", "按照河道管理权限", "组织编制河道防洪、河道采砂与整治、水域岸线保护利用等河道专业规划"⟩
theorem rule_9f9076951686_11 (e : Evidence) :
    review check_9f9076951686_11 e = .complete ↔ fulfilled check_9f9076951686_11 e :=
  complete_iff check_9f9076951686_11 e
example : tests check_9f9076951686_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第十五条（节选）　市、县级有关行政主管部门应当定期监测本行政区域内河道淤积情况，
周期办理
-/
def check_9f9076951686_15 : Rule := ⟨.period, "市、县级有关行政主管部门", "定期", "监测本行政区域内河道淤积情况"⟩
theorem rule_9f9076951686_15 (e : Evidence) :
    review check_9f9076951686_15 e = .complete ↔ fulfilled check_9f9076951686_15 e :=
  complete_iff check_9f9076951686_15 e
example : tests check_9f9076951686_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第十九条（节选）　市、县级人民政府及其有关部门应当及时清理河道垃圾、打捞水面漂浮物，
及时办理
-/
def check_9f9076951686_19 : Rule := ⟨.time, "市、县级人民政府及其有关部门", "及时", "清理河道垃圾、打捞水面漂浮物"⟩
theorem rule_9f9076951686_19 (e : Evidence) :
    review check_9f9076951686_19 e = .complete ↔ fulfilled check_9f9076951686_19 e :=
  complete_iff check_9f9076951686_19 e
example : tests check_9f9076951686_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第三十五条（节选）　市、县级水行政主管部门应当会同公安、自然资源和规划、交通运输等有关部门建立河道采砂跨区域联合执法机制，
会同办理
-/
def check_9f9076951686_35 : Rule := ⟨.joint, "市、县级水行政主管部门", "会同公安、自然资源和规划、交通运输等有关部门", "建立河道采砂跨区域联合执法机制"⟩
theorem rule_9f9076951686_35 (e : Evidence) :
    review check_9f9076951686_35 e = .complete ↔ fulfilled check_9f9076951686_35 e :=
  complete_iff check_9f9076951686_35 e
example : tests check_9f9076951686_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第七条（节选）　严格落实河长制，各级河长应当按照有关规定履行滹沱河保护和治理相关职责。
依指定依据办理
-/
def check_63307f983d56_7 : Rule := ⟨.basis, "严格落实河长制，各级河长", "按照有关规定", "履行滹沱河保护和治理相关职责"⟩
theorem rule_63307f983d56_7 (e : Evidence) :
    review check_63307f983d56_7 e = .complete ↔ fulfilled check_63307f983d56_7 e :=
  complete_iff check_63307f983d56_7 e
example : tests check_63307f983d56_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第三十六条（节选）　活动结束后，活动组织者应当及时清理场地，
及时办理
-/
def check_63307f983d56_36 : Rule := ⟨.time, "活动结束后，活动组织者", "及时", "清理场地"⟩
theorem rule_63307f983d56_36 (e : Evidence) :
    review check_63307f983d56_36 e = .complete ↔ fulfilled check_63307f983d56_36 e :=
  complete_iff check_63307f983d56_36 e
example : tests check_63307f983d56_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第二十一条（节选）　轨道交通建设需要移植树木或者占用绿地的，轨道交通经营单位应当按照相关规定办理报批手续，
依指定依据办理
-/
def check_a4c2352d23d0_21 : Rule := ⟨.basis, "轨道交通建设需要移植树木或者占用绿地的，轨道交通经营单位", "按照相关规定", "办理报批手续"⟩
theorem rule_a4c2352d23d0_21 (e : Evidence) :
    review check_a4c2352d23d0_21 e = .complete ↔ fulfilled check_a4c2352d23d0_21 e :=
  complete_iff check_a4c2352d23d0_21 e
example : tests check_a4c2352d23d0_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
