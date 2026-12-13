import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《西宁市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4a9789ec754e
原文节选
第十五条（节选）　绿化委员会可以依法接受专项用于义务植树的社会捐赠资金和物资，
可选行为及其限定核对
-/
def check_57a001b8b52d_15 : Rule :=
  ⟨"绿化委员会", .option, (some "依法"), "接受", "专项用于义务植树的社会捐赠资金和物资"⟩
theorem rule_57a001b8b52d_15 (e : Evidence) :
    review check_57a001b8b52d_15 e = .fulfilled ∨ review check_57a001b8b52d_15 e = .exercised ∨
      review check_57a001b8b52d_15 e = .prohibited ↔ occurred check_57a001b8b52d_15 e :=
  event_iff check_57a001b8b52d_15 e
example : tests check_57a001b8b52d_15 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《西宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3197ec77157f
原文节选
第九条（节选）　市、县（区）人民政府、园区管委会及相关主管部门应当提高养犬管理信息化水平，
正向行为及其限定核对
-/
def check_b4919a16664c_9 : Rule :=
  ⟨"市、县（区）人民政府、园区管委会及相关主管部门", .duty, none, "提高", "养犬管理信息化水平"⟩
theorem rule_b4919a16664c_9 (e : Evidence) :
    review check_b4919a16664c_9 e = .fulfilled ∨ review check_b4919a16664c_9 e = .exercised ∨
      review check_b4919a16664c_9 e = .prohibited ↔ occurred check_b4919a16664c_9 e :=
  event_iff check_b4919a16664c_9 e
example : tests check_b4919a16664c_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efc43a625b2c
原文节选
第八条（节选）　出租汽车驾驶员应当具有合法有效的驾驶证和从业资格证。
正向行为及其限定核对
-/
def check_8dfa612722eb_8 : Rule :=
  ⟨"出租汽车驾驶员", .duty, none, "具有", "合法有效的驾驶证和从业资格证"⟩
theorem rule_8dfa612722eb_8 (e : Evidence) :
    review check_8dfa612722eb_8 e = .fulfilled ∨ review check_8dfa612722eb_8 e = .exercised ∨
      review check_8dfa612722eb_8 e = .prohibited ↔ occurred check_8dfa612722eb_8 e :=
  event_iff check_8dfa612722eb_8 e
example : tests check_8dfa612722eb_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第三十三条（节选）　城市规划中确定应当建设地下综合管廊的道路应建设综合管廊，
正向行为及其限定核对
-/
def check_162beafa22b5_33 : Rule :=
  ⟨"城市规划中确定", .duty, none, "建设", "地下综合管廊的道路应建设综合管廊"⟩
theorem rule_162beafa22b5_33 (e : Evidence) :
    review check_162beafa22b5_33 e = .fulfilled ∨ review check_162beafa22b5_33 e = .exercised ∨
      review check_162beafa22b5_33 e = .prohibited ↔ occurred check_162beafa22b5_33 e :=
  event_iff check_162beafa22b5_33 e
example : tests check_162beafa22b5_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文节选
第二十八条（节选）　城市用水实行分类计量，同一用户不同性质的用水应当分别安装注册水表计量，
正向行为及其限定核对
-/
def check_a9b90ffd6e59_28 : Rule :=
  ⟨"城市用水实行分类计量，同一用户不同性质的用水", .duty, (some "分别"), "安装", "注册水表计量"⟩
theorem rule_a9b90ffd6e59_28 (e : Evidence) :
    review check_a9b90ffd6e59_28 e = .fulfilled ∨ review check_a9b90ffd6e59_28 e = .exercised ∨
      review check_a9b90ffd6e59_28 e = .prohibited ↔ occurred check_a9b90ffd6e59_28 e :=
  event_iff check_a9b90ffd6e59_28 e
example : tests check_a9b90ffd6e59_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文节选
第二十一条（节选）　城市苗圃、草圃、花圃等生产绿地的建设，应当适应城市园林绿化建设的需要，
正向行为及其限定核对
-/
def check_1afd785b7837_21 : Rule :=
  ⟨"城市苗圃、草圃、花圃等生产绿地的建设，", .duty, none, "适应", "城市园林绿化建设的需要"⟩
theorem rule_1afd785b7837_21 (e : Evidence) :
    review check_1afd785b7837_21 e = .fulfilled ∨ review check_1afd785b7837_21 e = .exercised ∨
      review check_1afd785b7837_21 e = .prohibited ↔ occurred check_1afd785b7837_21 e :=
  event_iff check_1afd785b7837_21 e
example : tests check_1afd785b7837_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文节选
第二十五条（节选）　对适宜绿化的闲置土地和储备土地等，土地使用权人或者建设单位、土地储备机构应当进行简易绿化。
正向行为及其限定核对
-/
def check_1afd785b7837_25 : Rule :=
  ⟨"对适宜绿化的闲置土地和储备土地等，土地使用权人或者建设单位、土地储备机构", .duty, none, "进行", "简易绿化"⟩
theorem rule_1afd785b7837_25 (e : Evidence) :
    review check_1afd785b7837_25 e = .fulfilled ∨ review check_1afd785b7837_25 e = .exercised ∨
      review check_1afd785b7837_25 e = .prohibited ↔ occurred check_1afd785b7837_25 e :=
  event_iff check_1afd785b7837_25 e
example : tests check_1afd785b7837_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西宁市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443a064176cde
原文节选
第十条（节选）　管廊工程设计、建设应当符合有关标准和规范的要求，
正向行为及其限定核对
-/
def check_fc1a75d9e9cf_10 : Rule :=
  ⟨"管廊工程设计、建设", .duty, none, "符合", "有关标准和规范的要求"⟩
theorem rule_fc1a75d9e9cf_10 (e : Evidence) :
    review check_fc1a75d9e9cf_10 e = .fulfilled ∨ review check_fc1a75d9e9cf_10 e = .exercised ∨
      review check_fc1a75d9e9cf_10 e = .prohibited ↔ occurred check_fc1a75d9e9cf_10 e :=
  event_iff check_fc1a75d9e9cf_10 e
example : tests check_fc1a75d9e9cf_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第四十二条（节选）　装卸、运输易产生扬尘污染的物料的车辆，应当采用密闭化措施。
正向行为及其限定核对
-/
def check_28e72d5853b2_42 : Rule :=
  ⟨"装卸、运输易产生扬尘污染的物料的车辆，", .duty, none, "采用", "密闭化措施"⟩
theorem rule_28e72d5853b2_42 (e : Evidence) :
    review check_28e72d5853b2_42 e = .fulfilled ∨ review check_28e72d5853b2_42 e = .exercised ∨
      review check_28e72d5853b2_42 e = .prohibited ↔ occurred check_28e72d5853b2_42 e :=
  event_iff check_28e72d5853b2_42 e
example : tests check_28e72d5853b2_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第八条（节选）　单位和个人都应当尊重市容环境卫生工作人员及其劳动，
正向行为及其限定核对
-/
def check_c1b654bc03ab_8 : Rule :=
  ⟨"单位和个人都", .duty, none, "尊重", "市容环境卫生工作人员及其劳动"⟩
theorem rule_c1b654bc03ab_8 (e : Evidence) :
    review check_c1b654bc03ab_8 e = .fulfilled ∨ review check_c1b654bc03ab_8 e = .exercised ∨
      review check_c1b654bc03ab_8 e = .prohibited ↔ occurred check_c1b654bc03ab_8 e :=
  event_iff check_c1b654bc03ab_8 e
example : tests check_c1b654bc03ab_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第二十四条（节选）　各类废旧物资回收站点的选址应当符合市容环境卫生管理要求，
正向行为及其限定核对
-/
def check_c1b654bc03ab_24 : Rule :=
  ⟨"各类废旧物资回收站点的选址", .duty, none, "符合", "市容环境卫生管理要求"⟩
theorem rule_c1b654bc03ab_24 (e : Evidence) :
    review check_c1b654bc03ab_24 e = .fulfilled ∨ review check_c1b654bc03ab_24 e = .exercised ∨
      review check_c1b654bc03ab_24 e = .prohibited ↔ occurred check_c1b654bc03ab_24 e :=
  event_iff check_c1b654bc03ab_24 e
example : tests check_c1b654bc03ab_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西宁市建设工程抗震设防要求和地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d0c13ec81e49
原文节选
第十条（节选）　重大建设工程，可能发生严重次生灾害的建设工程以及国家和本省规定的其他建设工程，必须进行地震安全性评价。
正向行为及其限定核对
-/
def check_1d9a8cfb5862_10 : Rule :=
  ⟨"重大建设工程，可能发生严重次生灾害的建设工程以及国家和本省规定的其他建设工程，", .duty, none, "进行", "地震安全性评价"⟩
theorem rule_1d9a8cfb5862_10 (e : Evidence) :
    review check_1d9a8cfb5862_10 e = .fulfilled ∨ review check_1d9a8cfb5862_10 e = .exercised ∨
      review check_1d9a8cfb5862_10 e = .prohibited ↔ occurred check_1d9a8cfb5862_10 e :=
  event_iff check_1d9a8cfb5862_10 e
example : tests check_1d9a8cfb5862_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第三十四条（节选）　市、县（区）人民政府、园区管委会应当建设城乡生活垃圾分类投放、分类收集、分类运输、分类利用、分类处置的资源化利用设施，
正向行为及其限定核对
-/
def check_1445905ad4fa_34 : Rule :=
  ⟨"市、县（区）人民政府、园区管委会", .duty, none, "建设", "城乡生活垃圾分类投放、分类收集、分类运输、分类利用、分类处置的资源化利用设施"⟩
theorem rule_1445905ad4fa_34 (e : Evidence) :
    review check_1445905ad4fa_34 e = .fulfilled ∨ review check_1445905ad4fa_34 e = .exercised ∨
      review check_1445905ad4fa_34 e = .prohibited ↔ occurred check_1445905ad4fa_34 e :=
  event_iff check_1445905ad4fa_34 e
example : tests check_1445905ad4fa_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第七条（节选）　机关、团体、企业事业单位、基层群众性自治组织、其他组织和个人，应当结合自身实际积极参与文明行为促进工作。
正向行为及其限定核对
-/
def check_c36ce0762149_7 : Rule :=
  ⟨"机关、团体、企业事业单位、基层群众性自治组织、其他组织和个人，", .duty, none, "结合", "自身实际积极参与文明行为促进工作"⟩
theorem rule_c36ce0762149_7 (e : Evidence) :
    review check_c36ce0762149_7 e = .fulfilled ∨ review check_c36ce0762149_7 e = .exercised ∨
      review check_c36ce0762149_7 e = .prohibited ↔ occurred check_c36ce0762149_7 e :=
  event_iff check_c36ce0762149_7 e
example : tests check_c36ce0762149_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西宁市服务行业环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d0a92aa720c4
原文节选
第十六条（节选）　市区内服务项目应当使用天燃气、液化气、电等清洁能源。
正向行为及其限定核对
-/
def check_61f8618d7f65_16 : Rule :=
  ⟨"市区内服务项目", .duty, none, "使用", "天燃气、液化气、电等清洁能源"⟩
theorem rule_61f8618d7f65_16 (e : Evidence) :
    review check_61f8618d7f65_16 e = .fulfilled ∨ review check_61f8618d7f65_16 e = .exercised ∨
      review check_61f8618d7f65_16 e = .prohibited ↔ occurred check_61f8618d7f65_16 e :=
  event_iff check_61f8618d7f65_16 e
example : tests check_61f8618d7f65_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第十七条（节选）　生活垃圾收集、转运、处理、回收利用设施建设用地未经法定程序，不得改变用地性质和用途。
禁止行为与对象同案核对
-/
def check_31c67b253720_17 : Rule :=
  ⟨"生活垃圾收集、转运、处理、回收利用设施建设用地未经法定程序，", .ban, none, "改变", "用地性质和用途"⟩
theorem rule_31c67b253720_17 (e : Evidence) :
    review check_31c67b253720_17 e = .fulfilled ∨ review check_31c67b253720_17 e = .exercised ∨
      review check_31c67b253720_17 e = .prohibited ↔ occurred check_31c67b253720_17 e :=
  event_iff check_31c67b253720_17 e
example : tests check_31c67b253720_17 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文节选
第十三条（节选）　从事电梯制造、安装、改造、修理的单位应当依法取得相应许可。
正向行为及其限定核对
-/
def check_fa6a11f072a8_13 : Rule :=
  ⟨"从事电梯制造、安装、改造、修理的单位", .duty, (some "依法"), "取得", "相应许可"⟩
theorem rule_fa6a11f072a8_13 (e : Evidence) :
    review check_fa6a11f072a8_13 e = .fulfilled ∨ review check_fa6a11f072a8_13 e = .exercised ∨
      review check_fa6a11f072a8_13 e = .prohibited ↔ occurred check_fa6a11f072a8_13 e :=
  event_iff check_fa6a11f072a8_13 e
example : tests check_fa6a11f072a8_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《西宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501895334a8ee126c
原文节选
第十九条（节选）　洗车、洗浴、游泳、水上娱乐等高耗水服务业应当采用国家规定的低耗水、循环用水等节水技术、设备或者设施。
正向行为及其限定核对
-/
def check_10aa276102e6_19 : Rule :=
  ⟨"洗车、洗浴、游泳、水上娱乐等高耗水服务业", .duty, none, "采用", "国家规定的低耗水、循环用水等节水技术、设备或者设施"⟩
theorem rule_10aa276102e6_19 (e : Evidence) :
    review check_10aa276102e6_19 e = .fulfilled ∨ review check_10aa276102e6_19 e = .exercised ∨
      review check_10aa276102e6_19 e = .prohibited ↔ occurred check_10aa276102e6_19 e :=
  event_iff check_10aa276102e6_19 e
example : tests check_10aa276102e6_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西宁市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cfc4c1951fb7
原文节选
第三条（节选）　防雷减灾必须纳入安全监督的工作范围，
正向行为及其限定核对
-/
def check_c9ecac3a64b9_3 : Rule :=
  ⟨"防雷减灾", .duty, none, "纳入", "安全监督的工作范围"⟩
theorem rule_c9ecac3a64b9_3 (e : Evidence) :
    review check_c9ecac3a64b9_3 e = .fulfilled ∨ review check_c9ecac3a64b9_3 e = .exercised ∨
      review check_c9ecac3a64b9_3 e = .prohibited ↔ occurred check_c9ecac3a64b9_3 e :=
  event_iff check_c9ecac3a64b9_3 e
example : tests check_c9ecac3a64b9_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
原文节选
第十条（节选）　餐厨垃圾处置设施用地应当纳入城市黄线保护范围，
正向行为及其限定核对
-/
def check_d4c7f8dc6bba_10 : Rule :=
  ⟨"餐厨垃圾处置设施用地", .duty, none, "纳入", "城市黄线保护范围"⟩
theorem rule_d4c7f8dc6bba_10 (e : Evidence) :
    review check_d4c7f8dc6bba_10 e = .fulfilled ∨ review check_d4c7f8dc6bba_10 e = .exercised ∨
      review check_d4c7f8dc6bba_10 e = .prohibited ↔ occurred check_d4c7f8dc6bba_10 e :=
  event_iff check_d4c7f8dc6bba_10 e
example : tests check_d4c7f8dc6bba_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
原文节选
第十五条（节选）　从事餐厨垃圾收集、运输服务企业，应当取得餐厨垃圾收集、运输服务许可证。
正向行为及其限定核对
-/
def check_d4c7f8dc6bba_15 : Rule :=
  ⟨"从事餐厨垃圾收集、运输服务企业，", .duty, none, "取得", "餐厨垃圾收集、运输服务许可证"⟩
theorem rule_d4c7f8dc6bba_15 (e : Evidence) :
    review check_d4c7f8dc6bba_15 e = .fulfilled ∨ review check_d4c7f8dc6bba_15 e = .exercised ∨
      review check_d4c7f8dc6bba_15 e = .prohibited ↔ occurred check_d4c7f8dc6bba_15 e :=
  event_iff check_d4c7f8dc6bba_15 e
example : tests check_d4c7f8dc6bba_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
