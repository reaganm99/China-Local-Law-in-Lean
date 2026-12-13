import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《大连太平湾合作创新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894468b6d83722
原文节选
第二十二条（节选）　市人民政府及其有关部门在安排年度新增建设用地、耕地调整、用水量等指标方面，应当保障合作创新区的发展需要。
正向行为及其限定核对
-/
def check_45c98f39f27d_22 : Rule :=
  ⟨"市人民政府及其有关部门在安排年度新增建设用地、耕地调整、用水量等指标方面，", .duty, none, "保障", "合作创新区的发展需要"⟩
theorem rule_45c98f39f27d_22 (e : Evidence) :
    review check_45c98f39f27d_22 e = .fulfilled ∨ review check_45c98f39f27d_22 e = .exercised ∨
      review check_45c98f39f27d_22 e = .prohibited ↔ occurred check_45c98f39f27d_22 e :=
  event_iff check_45c98f39f27d_22 e
example : tests check_45c98f39f27d_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大连市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8afb83951
原文节选
第六条（节选）　文物主管部门和教育、科技、新闻出版、广播电视等主管部门，应当做好不可移动文物保护的宣传教育工作。
正向行为及其限定核对
-/
def check_6d93b3acc809_6 : Rule :=
  ⟨"文物主管部门和教育、科技、新闻出版、广播电视等主管部门，", .duty, none, "做好", "不可移动文物保护的宣传教育工作"⟩
theorem rule_6d93b3acc809_6 (e : Evidence) :
    review check_6d93b3acc809_6 e = .fulfilled ∨ review check_6d93b3acc809_6 e = .exercised ∨
      review check_6d93b3acc809_6 e = .prohibited ↔ occurred check_6d93b3acc809_6 e :=
  event_iff check_6d93b3acc809_6 e
example : tests check_6d93b3acc809_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第四条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_36c6976a8d08_4 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_36c6976a8d08_4 (e : Evidence) :
    review check_36c6976a8d08_4 e = .fulfilled ∨ review check_36c6976a8d08_4 e = .exercised ∨
      review check_36c6976a8d08_4 e = .prohibited ↔ occurred check_36c6976a8d08_4 e :=
  event_iff check_36c6976a8d08_4 e
example : tests check_36c6976a8d08_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第十一条（节选）　地方性法规应当符合立法技术规范的要求，
正向行为及其限定核对
-/
def check_36c6976a8d08_11 : Rule :=
  ⟨"地方性法规", .duty, none, "符合", "立法技术规范的要求"⟩
theorem rule_36c6976a8d08_11 (e : Evidence) :
    review check_36c6976a8d08_11 e = .fulfilled ∨ review check_36c6976a8d08_11 e = .exercised ∨
      review check_36c6976a8d08_11 e = .prohibited ↔ occurred check_36c6976a8d08_11 e :=
  event_iff check_36c6976a8d08_11 e
example : tests check_36c6976a8d08_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第四十二条（节选）　地方性法规草案与本市的其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_36c6976a8d08_42 : Rule :=
  ⟨"地方性法规草案与本市的其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_36c6976a8d08_42 (e : Evidence) :
    review check_36c6976a8d08_42 e = .fulfilled ∨ review check_36c6976a8d08_42 e = .exercised ∨
      review check_36c6976a8d08_42 e = .prohibited ↔ occurred check_36c6976a8d08_42 e :=
  event_iff check_36c6976a8d08_42 e
example : tests check_36c6976a8d08_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第六十五条（节选）　预备会议、主席团会议表决可以采用无记名按表决器、举手等方式。
可选行为及其限定核对
-/
def check_212099df0f53_65 : Rule :=
  ⟨"预备会议、主席团会议表决", .option, none, "采用", "无记名按表决器、举手等方式"⟩
theorem rule_212099df0f53_65 (e : Evidence) :
    review check_212099df0f53_65 e = .fulfilled ∨ review check_212099df0f53_65 e = .exercised ∨
      review check_212099df0f53_65 e = .prohibited ↔ occurred check_212099df0f53_65 e :=
  event_iff check_212099df0f53_65 e
example : tests check_212099df0f53_65 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《大连市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2df293017b2e90988d0197
原文节选
第十四条（节选）　经营者对参加体育活动的未成年人、老年人、残疾人，应当给予指导和保护。
正向行为及其限定核对
-/
def check_94c101192deb_14 : Rule :=
  ⟨"经营者对参加体育活动的未成年人、老年人、残疾人，", .duty, none, "给予", "指导和保护"⟩
theorem rule_94c101192deb_14 (e : Evidence) :
    review check_94c101192deb_14 e = .fulfilled ∨ review check_94c101192deb_14 e = .exercised ∨
      review check_94c101192deb_14 e = .prohibited ↔ occurred check_94c101192deb_14 e :=
  event_iff check_94c101192deb_14 e
example : tests check_94c101192deb_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文节选
第三十三条（节选）　供热用热主管部门或者供热用热管理机构应当加强对供热单位经营活动的监督检查，
正向行为及其限定核对
-/
def check_374104cb7bb5_33 : Rule :=
  ⟨"供热用热主管部门或者供热用热管理机构", .duty, none, "加强", "对供热单位经营活动的监督检查"⟩
theorem rule_374104cb7bb5_33 (e : Evidence) :
    review check_374104cb7bb5_33 e = .fulfilled ∨ review check_374104cb7bb5_33 e = .exercised ∨
      review check_374104cb7bb5_33 e = .prohibited ↔ occurred check_374104cb7bb5_33 e :=
  event_iff check_374104cb7bb5_33 e
example : tests check_374104cb7bb5_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大连市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119
原文节选
第五条（节选）　市及区（市）县归国华侨联合会应当宣传贯彻法律法规和侨务政策，
正向行为及其限定核对
-/
def check_54ae7fbd9045_5 : Rule :=
  ⟨"市及区（市）县归国华侨联合会", .duty, none, "宣传", "贯彻法律法规和侨务政策"⟩
theorem rule_54ae7fbd9045_5 (e : Evidence) :
    review check_54ae7fbd9045_5 e = .fulfilled ∨ review check_54ae7fbd9045_5 e = .exercised ∨
      review check_54ae7fbd9045_5 e = .prohibited ↔ occurred check_54ae7fbd9045_5 e :=
  event_iff check_54ae7fbd9045_5 e
example : tests check_54ae7fbd9045_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第五十九条（节选）　已建设地下综合管廊区域范围内的各类管线，应当纳入地下综合管廊。
正向行为及其限定核对
-/
def check_a10de80f26eb_59 : Rule :=
  ⟨"已建设地下综合管廊区域范围内的各类管线，", .duty, none, "纳入", "地下综合管廊"⟩
theorem rule_a10de80f26eb_59 (e : Evidence) :
    review check_a10de80f26eb_59 e = .fulfilled ∨ review check_a10de80f26eb_59 e = .exercised ∨
      review check_a10de80f26eb_59 e = .prohibited ↔ occurred check_a10de80f26eb_59 e :=
  event_iff check_a10de80f26eb_59 e
example : tests check_a10de80f26eb_59 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文节选
第四十二条（节选）　城市内机动车应当保持外观整洁完好，
正向行为及其限定核对
-/
def check_9298c057eda6_42 : Rule :=
  ⟨"城市内机动车", .duty, none, "保持", "外观整洁完好"⟩
theorem rule_9298c057eda6_42 (e : Evidence) :
    review check_9298c057eda6_42 e = .fulfilled ∨ review check_9298c057eda6_42 e = .exercised ∨
      review check_9298c057eda6_42 e = .prohibited ↔ occurred check_9298c057eda6_42 e :=
  event_iff check_9298c057eda6_42 e
example : tests check_9298c057eda6_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第六条（节选）　对维护和保护城市市政设施做出显著成绩的单位和个人，应当给予表彰和奖励，
正向行为及其限定核对
-/
def check_ab2ca66d99b5_6 : Rule :=
  ⟨"对维护和保护城市市政设施做出显著成绩的单位和个人，", .duty, none, "给予", "表彰和奖励"⟩
theorem rule_ab2ca66d99b5_6 (e : Evidence) :
    review check_ab2ca66d99b5_6 e = .fulfilled ∨ review check_ab2ca66d99b5_6 e = .exercised ∨
      review check_ab2ca66d99b5_6 e = .prohibited ↔ occurred check_ab2ca66d99b5_6 e :=
  event_iff check_ab2ca66d99b5_6 e
example : tests check_ab2ca66d99b5_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第十八条（节选）　运输垃圾、粪便、渣土、砂石、泥浆及其他散体、流体物品，应当使用加装密封机械装置的车辆或者专用密封车辆，
正向行为及其限定核对
-/
def check_48e1b85af5a7_18 : Rule :=
  ⟨"运输垃圾、粪便、渣土、砂石、泥浆及其他散体、流体物品，", .duty, none, "使用", "加装密封机械装置的车辆或者专用密封车辆"⟩
theorem rule_48e1b85af5a7_18 (e : Evidence) :
    review check_48e1b85af5a7_18 e = .fulfilled ∨ review check_48e1b85af5a7_18 e = .exercised ∨
      review check_48e1b85af5a7_18 e = .prohibited ↔ occurred check_48e1b85af5a7_18 e :=
  event_iff check_48e1b85af5a7_18 e
example : tests check_48e1b85af5a7_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第三十条（节选）　从事建筑垃圾运输、中转、回填、消纳、利用等处置活动，应当符合国家规定的条件，
正向行为及其限定核对
-/
def check_48e1b85af5a7_30 : Rule :=
  ⟨"从事建筑垃圾运输、中转、回填、消纳、利用等处置活动，", .duty, none, "符合", "国家规定的条件"⟩
theorem rule_48e1b85af5a7_30 (e : Evidence) :
    review check_48e1b85af5a7_30 e = .fulfilled ∨ review check_48e1b85af5a7_30 e = .exercised ∨
      review check_48e1b85af5a7_30 e = .prohibited ↔ occurred check_48e1b85af5a7_30 e :=
  event_iff check_48e1b85af5a7_30 e
example : tests check_48e1b85af5a7_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第四十条（节选）　从事城市生活垃圾经营性清扫、收集、运输和处置服务，应当符合国家规定的条件，
正向行为及其限定核对
-/
def check_48e1b85af5a7_40 : Rule :=
  ⟨"从事城市生活垃圾经营性清扫、收集、运输和处置服务，", .duty, none, "符合", "国家规定的条件"⟩
theorem rule_48e1b85af5a7_40 (e : Evidence) :
    review check_48e1b85af5a7_40 e = .fulfilled ∨ review check_48e1b85af5a7_40 e = .exercised ∨
      review check_48e1b85af5a7_40 e = .prohibited ↔ occurred check_48e1b85af5a7_40 e :=
  event_iff check_48e1b85af5a7_40 e
example : tests check_48e1b85af5a7_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大连市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8c6cea7ecc
原文节选
第四条（节选）　城市绿化应当体现民族风格和地方特色，
正向行为及其限定核对
-/
def check_a3e1d093d421_4 : Rule :=
  ⟨"城市绿化", .duty, none, "体现", "民族风格和地方特色"⟩
theorem rule_a3e1d093d421_4 (e : Evidence) :
    review check_a3e1d093d421_4 e = .fulfilled ∨ review check_a3e1d093d421_4 e = .exercised ∨
      review check_a3e1d093d421_4 e = .prohibited ↔ occurred check_a3e1d093d421_4 e :=
  event_iff check_a3e1d093d421_4 e
example : tests check_a3e1d093d421_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文节选
第二十七条（节选）　开展建筑施工相关活动的生产经营单位，应当使用符合国家标准、行业标准的建筑材料，
正向行为及其限定核对
-/
def check_a35407d43299_27 : Rule :=
  ⟨"开展建筑施工相关活动的生产经营单位，", .duty, none, "使用", "符合国家标准、行业标准的建筑材料"⟩
theorem rule_a35407d43299_27 (e : Evidence) :
    review check_a35407d43299_27 e = .fulfilled ∨ review check_a35407d43299_27 e = .exercised ∨
      review check_a35407d43299_27 e = .prohibited ↔ occurred check_a35407d43299_27 e :=
  event_iff check_a35407d43299_27 e
example : tests check_a35407d43299_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文节选
第五十条（节选）　居民委员会、村民委员会应当协助当地人民政府及其有关部门做好安全生产宣传，
正向行为及其限定核对
-/
def check_a35407d43299_50 : Rule :=
  ⟨"居民委员会、村民委员会", .duty, none, "协助", "当地人民政府及其有关部门做好安全生产宣传"⟩
theorem rule_a35407d43299_50 (e : Evidence) :
    review check_a35407d43299_50 e = .fulfilled ∨ review check_a35407d43299_50 e = .exercised ∨
      review check_a35407d43299_50 e = .prohibited ↔ occurred check_a35407d43299_50 e :=
  event_iff check_a35407d43299_50 e
example : tests check_a35407d43299_50 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文节选
第十条（节选）　市及区（市）县人民政府或者交通主管部门对遵纪守法、表现突出的客运出租汽车经营者和驾驶员，应当给予表彰和奖励。
正向行为及其限定核对
-/
def check_968474dd1085_10 : Rule :=
  ⟨"市及区（市）县人民政府或者交通主管部门对遵纪守法、表现突出的客运出租汽车经营者和驾驶员，", .duty, none, "给予", "表彰和奖励"⟩
theorem rule_968474dd1085_10 (e : Evidence) :
    review check_968474dd1085_10 e = .fulfilled ∨ review check_968474dd1085_10 e = .exercised ∨
      review check_968474dd1085_10 e = .prohibited ↔ occurred check_968474dd1085_10 e :=
  event_iff check_968474dd1085_10 e
example : tests check_968474dd1085_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文节选
第十一条（节选）　从事客运出租汽车经营的单位和个人，应当取得市客运出租汽车管理机构核发的营运号牌和经营资格证、车辆营运证和准运标志；
正向行为及其限定核对
-/
def check_968474dd1085_11 : Rule :=
  ⟨"从事客运出租汽车经营的单位和个人，", .duty, none, "取得", "市客运出租汽车管理机构核发的营运号牌和经营资格证、车辆营运证和准运标志"⟩
theorem rule_968474dd1085_11 (e : Evidence) :
    review check_968474dd1085_11 e = .fulfilled ∨ review check_968474dd1085_11 e = .exercised ∨
      review check_968474dd1085_11 e = .prohibited ↔ occurred check_968474dd1085_11 e :=
  event_iff check_968474dd1085_11 e
example : tests check_968474dd1085_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大连市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
原文节选
第七条（节选）　全社会应当尊重志愿者及其志愿服务。
正向行为及其限定核对
-/
def check_674908747713_7 : Rule :=
  ⟨"全社会", .duty, none, "尊重", "志愿者及其志愿服务"⟩
theorem rule_674908747713_7 (e : Evidence) :
    review check_674908747713_7 e = .fulfilled ∨ review check_674908747713_7 e = .exercised ∨
      review check_674908747713_7 e = .prohibited ↔ occurred check_674908747713_7 e :=
  event_iff check_674908747713_7 e
example : tests check_674908747713_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文节选
第二十一条（节选）　运送遗体的殡仪车辆，应当符合国家规定的技术标准并喷涂专用标识，
正向行为及其限定核对
-/
def check_e2dbbb55ca39_21 : Rule :=
  ⟨"运送遗体的殡仪车辆，", .duty, none, "符合", "国家规定的技术标准并喷涂专用标识"⟩
theorem rule_e2dbbb55ca39_21 (e : Evidence) :
    review check_e2dbbb55ca39_21 e = .fulfilled ∨ review check_e2dbbb55ca39_21 e = .exercised ∨
      review check_e2dbbb55ca39_21 e = .prohibited ↔ occurred check_e2dbbb55ca39_21 e :=
  event_iff check_e2dbbb55ca39_21 e
example : tests check_e2dbbb55ca39_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大连市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
原文节选
第二十条（节选）　无法避让的，应当提高防治标准，
正向行为及其限定核对
-/
def check_fe93f5db987d_20 : Rule :=
  ⟨"无法避让的，", .duty, none, "提高", "防治标准"⟩
theorem rule_fe93f5db987d_20 (e : Evidence) :
    review check_fe93f5db987d_20 e = .fulfilled ∨ review check_fe93f5db987d_20 e = .exercised ∨
      review check_fe93f5db987d_20 e = .prohibited ↔ occurred check_fe93f5db987d_20 e :=
  event_iff check_fe93f5db987d_20 e
example : tests check_fe93f5db987d_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大连市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f09e30b24084
原文节选
第三十二条（节选）　取得取水许可证的单位和个人应当安装符合国家标准的取水计量设施，
正向行为及其限定核对
-/
def check_0e48293ea89e_32 : Rule :=
  ⟨"取得取水许可证的单位和个人", .duty, none, "安装", "符合国家标准的取水计量设施"⟩
theorem rule_0e48293ea89e_32 (e : Evidence) :
    review check_0e48293ea89e_32 e = .fulfilled ∨ review check_0e48293ea89e_32 e = .exercised ∨
      review check_0e48293ea89e_32 e = .prohibited ↔ occurred check_0e48293ea89e_32 e :=
  event_iff check_0e48293ea89e_32 e
example : tests check_0e48293ea89e_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大连市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280210c443a1
原文节选
第二十三条（节选）　法律援助人员应当依法维护受援人合法权益，
正向行为及其限定核对
-/
def check_ba7f9f4980ba_23 : Rule :=
  ⟨"法律援助人员", .duty, (some "依法"), "维护", "受援人合法权益"⟩
theorem rule_ba7f9f4980ba_23 (e : Evidence) :
    review check_ba7f9f4980ba_23 e = .fulfilled ∨ review check_ba7f9f4980ba_23 e = .exercised ∨
      review check_ba7f9f4980ba_23 e = .prohibited ↔ occurred check_ba7f9f4980ba_23 e :=
  event_iff check_ba7f9f4980ba_23 e
example : tests check_ba7f9f4980ba_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第二十三条（节选）　现场检查时，被检查者应当协助检查或者调查，
正向行为及其限定核对
-/
def check_320925f3caed_23 : Rule :=
  ⟨"现场检查时，被检查者", .duty, none, "协助", "检查或者调查"⟩
theorem rule_320925f3caed_23 (e : Evidence) :
    review check_320925f3caed_23 e = .fulfilled ∨ review check_320925f3caed_23 e = .exercised ∨
      review check_320925f3caed_23 e = .prohibited ↔ occurred check_320925f3caed_23 e :=
  event_iff check_320925f3caed_23 e
example : tests check_320925f3caed_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大连市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2eea45c67bc3
原文节选
第三十二条（节选）　乡镇人民政府、有关街道办事处应当协助市生态环境主管部门派出机构、有关区（市）县人民政府农业农村主管部门，
正向行为及其限定核对
-/
def check_2ee7efad73e6_32 : Rule :=
  ⟨"乡镇人民政府、有关街道办事处", .duty, none, "协助", "市生态环境主管部门派出机构、有关区（市）县人民政府农业农村主管部门"⟩
theorem rule_2ee7efad73e6_32 (e : Evidence) :
    review check_2ee7efad73e6_32 e = .fulfilled ∨ review check_2ee7efad73e6_32 e = .exercised ∨
      review check_2ee7efad73e6_32 e = .prohibited ↔ occurred check_2ee7efad73e6_32 e :=
  event_iff check_2ee7efad73e6_32 e
example : tests check_2ee7efad73e6_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第五十四条（节选）　司法机关应当提高司法工作的科学化、制度化和规范化水平，
正向行为及其限定核对
-/
def check_d15e3820234d_54 : Rule :=
  ⟨"司法机关", .duty, none, "提高", "司法工作的科学化、制度化和规范化水平"⟩
theorem rule_d15e3820234d_54 (e : Evidence) :
    review check_d15e3820234d_54 e = .fulfilled ∨ review check_d15e3820234d_54 e = .exercised ∨
      review check_d15e3820234d_54 e = .prohibited ↔ occurred check_d15e3820234d_54 e :=
  event_iff check_d15e3820234d_54 e
example : tests check_d15e3820234d_54 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大连市种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b22c59b551a5c
原文节选
第二十一条（节选）　生产加工、经营、使用种子的单位和个人，对低于国家规定质量标准的种子，不得作为种子经营和使用。
禁止行为与对象同案核对
-/
def check_11720c215635_21 : Rule :=
  ⟨"生产加工、经营、使用种子的单位和个人，对低于国家规定质量标准的种子，", .ban, none, "作为", "种子经营和使用"⟩
theorem rule_11720c215635_21 (e : Evidence) :
    review check_11720c215635_21 e = .fulfilled ∨ review check_11720c215635_21 e = .exercised ∨
      review check_11720c215635_21 e = .prohibited ↔ occurred check_11720c215635_21 e :=
  event_iff check_11720c215635_21 e
example : tests check_11720c215635_21 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《大连市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860dc5c1ffd
原文节选
第二十一条（节选）　风景名胜区主管部门或者管理机构应当加强环境卫生管理，
正向行为及其限定核对
-/
def check_5dda7c4c56ac_21 : Rule :=
  ⟨"风景名胜区主管部门或者管理机构", .duty, none, "加强", "环境卫生管理"⟩
theorem rule_5dda7c4c56ac_21 (e : Evidence) :
    review check_5dda7c4c56ac_21 e = .fulfilled ∨ review check_5dda7c4c56ac_21 e = .exercised ∨
      review check_5dda7c4c56ac_21 e = .prohibited ↔ occurred check_5dda7c4c56ac_21 e :=
  event_iff check_5dda7c4c56ac_21 e
example : tests check_5dda7c4c56ac_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大连高新技术产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f89f12393d
原文节选
第十条（节选）　市人民政府组织编制城市总体规划应当保障高新区发展需要，
正向行为及其限定核对
-/
def check_6a15cea3ea74_10 : Rule :=
  ⟨"市人民政府组织编制城市总体规划", .duty, none, "保障", "高新区发展需要"⟩
theorem rule_6a15cea3ea74_10 (e : Evidence) :
    review check_6a15cea3ea74_10 e = .fulfilled ∨ review check_6a15cea3ea74_10 e = .exercised ∨
      review check_6a15cea3ea74_10 e = .prohibited ↔ occurred check_6a15cea3ea74_10 e :=
  event_iff check_6a15cea3ea74_10 e
example : tests check_6a15cea3ea74_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
