import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第十五条（节选）　对依法进行的产品质量监督检查，生产者、销售者应当如实提供产品货源、存放地点及其他情况和资料，不得弄虚作假，逃避或者拒绝、阻碍检查。
义务和禁令分句分别核对
-/
def check_1b117e7da3da_15 : Rule :=
  ⟨⟨"对依法进行的产品质量监督检查，生产者、销售者", .duty, "如实提供产品货源、存放地点及其他情况和资料"⟩, ⟨"", .ban, "弄虚作假，逃避或者拒绝、阻碍检查"⟩⟩
theorem rule_1b117e7da3da_15 (a b : Evidence) :
    verified check_1b117e7da3da_15.first a (review check_1b117e7da3da_15 a b).1 ∧
    verified check_1b117e7da3da_15.second b (review check_1b117e7da3da_15 a b).2 :=
  verified_pair check_1b117e7da3da_15 a b
example : tests check_1b117e7da3da_15 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c53d4c3c7834
原文节选
第十三条（节选）　听证机构应当在报名参加听证会的有关公民、法人和其他组织的代表中确定陈述人；听证机构根据需要也可以直接邀请法规草案起草单位等机关、组织的代表，以及有关专家学者作为陈述人参加立法听证会。
义务和选项分句分别核对
-/
def check_56df9d197ce4_13 : Rule :=
  ⟨⟨"听证机构", .duty, "在报名参加听证会的有关公民、法人和其他组织的代表中确定陈述人"⟩, ⟨"听证机构根据需要也", .option, "直接邀请法规草案起草单位等机关、组织的代表，以及有关专家学者作为陈述人参加立法听证会"⟩⟩
theorem rule_56df9d197ce4_13 (a b : Evidence) :
    verified check_56df9d197ce4_13.first a (review check_56df9d197ce4_13 a b).1 ∧
    verified check_56df9d197ce4_13.second b (review check_56df9d197ce4_13 a b).2 :=
  verified_pair check_56df9d197ce4_13 a b
example : tests check_56df9d197ce4_13 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第二十五条（节选）　消费者组织不得从事商品经营和营利性服务，不得以营利为目的向社会推荐商品和服务。
禁令和禁令分句分别核对
-/
def check_3bcca7453f14_25 : Rule :=
  ⟨⟨"消费者组织", .ban, "从事商品经营和营利性服务"⟩, ⟨"", .ban, "以营利为目的向社会推荐商品和服务"⟩⟩
theorem rule_3bcca7453f14_25 (a b : Evidence) :
    verified check_3bcca7453f14_25.first a (review check_3bcca7453f14_25 a b).1 ∧
    verified check_3bcca7453f14_25.second b (review check_3bcca7453f14_25 a b).2 :=
  verified_pair check_3bcca7453f14_25 a b
example : tests check_3bcca7453f14_25 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第三十八条（节选）　因产品质量、作业质量、维修质量发生纠纷的，当事人可以通过协商或者调解解决；也可以向农业机械行政主管部门、市场监督管理部门投诉，或者向人民法院提起诉讼。
选项和选项分句分别核对
-/
def check_7e82613b92be_38 : Rule :=
  ⟨⟨"因产品质量、作业质量、维修质量发生纠纷的，当事人", .option, "通过协商或者调解解决"⟩, ⟨"也", .option, "向农业机械行政主管部门、市场监督管理部门投诉，或者向人民法院提起诉讼"⟩⟩
theorem rule_7e82613b92be_38 (a b : Evidence) :
    verified check_7e82613b92be_38.first a (review check_7e82613b92be_38 a b).1 ∧
    verified check_7e82613b92be_38.second b (review check_7e82613b92be_38 a b).2 :=
  verified_pair check_7e82613b92be_38 a b
example : tests check_7e82613b92be_38 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
原文节选
第十四条（节选）　农业科研单位和有关学校可以到农村开展农业技术有偿服务，进行技术转让或技术承包，可以建立科研、教学、生产联合体，依据有关规定和程序，推广农业科研成果。
选项和选项分句分别核对
-/
def check_70da0b228b39_14 : Rule :=
  ⟨⟨"农业科研单位和有关学校", .option, "到农村开展农业技术有偿服务，进行技术转让或技术承包"⟩, ⟨"", .option, "建立科研、教学、生产联合体，依据有关规定和程序，推广农业科研成果"⟩⟩
theorem rule_70da0b228b39_14 (a b : Evidence) :
    verified check_70da0b228b39_14.first a (review check_70da0b228b39_14 a b).1 ∧
    verified check_70da0b228b39_14.second b (review check_70da0b228b39_14 a b).2 :=
  verified_pair check_70da0b228b39_14 a b
example : tests check_70da0b228b39_14 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01639107a31c5364
原文节选
第十四条（节选）　任何组织和个人应当维护民族团结，尊重少数民族归侨、侨眷的生活习俗，不得歧视少数民族归侨、侨眷。
义务和禁令分句分别核对
-/
def check_a65552261a7d_14 : Rule :=
  ⟨⟨"任何组织和个人", .duty, "维护民族团结，尊重少数民族归侨、侨眷的生活习俗"⟩, ⟨"", .ban, "歧视少数民族归侨、侨眷"⟩⟩
theorem rule_a65552261a7d_14 (a b : Evidence) :
    verified check_a65552261a7d_14.first a (review check_a65552261a7d_14 a b).1 ∧
    verified check_a65552261a7d_14.second b (review check_a65552261a7d_14 a b).2 :=
  verified_pair check_a65552261a7d_14 a b
example : tests check_a65552261a7d_14 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第二十一条（节选）　城市中的照明、供电、给排水、供气、供热、道路路面、路牙、通讯、园林绿化、环境卫生、城市雕塑、防洪、防震等市政公用设施应当与周围环境相协调，其管理者应当加强维护和管理，保持设施的整洁、完好。
义务和义务分句分别核对
-/
def check_788d88d6087e_21 : Rule :=
  ⟨⟨"城市中的照明、供电、给排水、供气、供热、道路路面、路牙、通讯、园林绿化、环境卫生、城市雕塑、防洪、防震等市政公用设施", .duty, "与周围环境相协调"⟩, ⟨"其管理者", .duty, "加强维护和管理，保持设施的整洁、完好"⟩⟩
theorem rule_788d88d6087e_21 (a b : Evidence) :
    verified check_788d88d6087e_21.first a (review check_788d88d6087e_21 a b).1 ∧
    verified check_788d88d6087e_21.second b (review check_788d88d6087e_21 a b).2 :=
  verified_pair check_788d88d6087e_21 a b
example : tests check_788d88d6087e_21 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第二十七条（节选）　收费公路经营管理者对依法应当交纳而拒交、逃交、少交车辆通行费的车辆，有权拒绝其通行，并要求其补交应交纳的车辆通行费。
义务和权利分句分别核对
-/
def check_7c328f5835db_27 : Rule :=
  ⟨⟨"收费公路经营管理者对依法", .duty, "交纳而拒交、逃交、少交车辆通行费的车辆"⟩, ⟨"", .right, "拒绝其通行，并要求其补交应交纳的车辆通行费"⟩⟩
theorem rule_7c328f5835db_27 (a b : Evidence) :
    verified check_7c328f5835db_27.first a (review check_7c328f5835db_27 a b).1 ∧
    verified check_7c328f5835db_27.second b (review check_7c328f5835db_27 a b).2 :=
  verified_pair check_7c328f5835db_27 a b
example : tests check_7c328f5835db_27 =
    [.fulfilled, .exercised, .fulfilled, .unexercised, .missing, .exercised, .missing, .unexercised, .outside, .exercised,
     .missing, .outside, .pending, .exercised, .missing, .pending] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第二十二条（节选）　汛期内行洪沟道禁止通行，任何单位和个人不得因生产、集市贸易或者其他活动使行洪沟道成为通行道。
禁令和禁令分句分别核对
-/
def check_1c7120a31bcb_22 : Rule :=
  ⟨⟨"汛期内行洪沟道", .ban, "通行"⟩, ⟨"任何单位和个人", .ban, "因生产、集市贸易或者其他活动使行洪沟道成为通行道"⟩⟩
theorem rule_1c7120a31bcb_22 (a b : Evidence) :
    verified check_1c7120a31bcb_22.first a (review check_1c7120a31bcb_22 a b).1 ∧
    verified check_1c7120a31bcb_22.second b (review check_1c7120a31bcb_22 a b).2 :=
  verified_pair check_1c7120a31bcb_22 a b
example : tests check_1c7120a31bcb_22 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《宁夏回族自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e779444cc
原文节选
第十条（节选）　自治区、设区的市统计部门应当设置统计检查机构，县（市、区）统计部门应当配备专职统计检查员，负责本行政区域的统计监督、检查工作。
义务和义务分句分别核对
-/
def check_08ed4e88bc27_10 : Rule :=
  ⟨⟨"自治区、设区的市统计部门", .duty, "设置统计检查机构"⟩, ⟨"县（市、区）统计部门", .duty, "配备专职统计检查员，负责本行政区域的统计监督、检查工作"⟩⟩
theorem rule_08ed4e88bc27_10 (a b : Evidence) :
    verified check_08ed4e88bc27_10.first a (review check_08ed4e88bc27_10 a b).1 ∧
    verified check_08ed4e88bc27_10.second b (review check_08ed4e88bc27_10 a b).2 :=
  verified_pair check_08ed4e88bc27_10 a b
example : tests check_08ed4e88bc27_10 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第二十三条（节选）　见义勇为致残的人员不能适应原工作的，所在单位应当适当调整其工作岗位，非因法定事由、未经法定程序，不得辞退或者解除劳动关系。
义务和禁令分句分别核对
-/
def check_d13b2347e786_23 : Rule :=
  ⟨⟨"见义勇为致残的人员不能适应原工作的，所在单位", .duty, "适当调整其工作岗位，非因法定事由、未经法定程序"⟩, ⟨"", .ban, "辞退或者解除劳动关系"⟩⟩
theorem rule_d13b2347e786_23 (a b : Evidence) :
    verified check_d13b2347e786_23.first a (review check_d13b2347e786_23 a b).1 ∧
    verified check_d13b2347e786_23.second b (review check_d13b2347e786_23 a b).2 :=
  verified_pair check_d13b2347e786_23 a b
example : tests check_d13b2347e786_23 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第六条（节选）　父母或者其他监护人外出务工，或者未成年人离开父母、其他监护人到异地上学、生活、工作的，父母或者其他监护人应当对未成年人的教育、生活做出妥善安排，不得放任不管，放弃监护职责。
义务和禁令分句分别核对
-/
def check_73080d1649fa_6 : Rule :=
  ⟨⟨"父母或者其他监护人外出务工，或者未成年人离开父母、其他监护人到异地上学、生活、工作的，父母或者其他监护人", .duty, "对未成年人的教育、生活做出妥善安排"⟩, ⟨"", .ban, "放任不管，放弃监护职责"⟩⟩
theorem rule_73080d1649fa_6 (a b : Evidence) :
    verified check_73080d1649fa_6.first a (review check_73080d1649fa_6 a b).1 ∧
    verified check_73080d1649fa_6.second b (review check_73080d1649fa_6 a b).2 :=
  verified_pair check_73080d1649fa_6 a b
example : tests check_73080d1649fa_6 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
