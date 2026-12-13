import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《贵阳市人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288abb2f4173
原文节选
第六条（节选）　备案的重大事项，经过常务委员会主任会议决定，可以列入常务委员会会议议程进行审议。
可选行为及其限定核对
-/
def check_632d27a5ca05_6 : Rule :=
  ⟨"备案的重大事项，经过常务委员会主任会议决定，", .option, none, "列入", "常务委员会会议议程进行审议"⟩
theorem rule_632d27a5ca05_6 (e : Evidence) :
    review check_632d27a5ca05_6 e = .fulfilled ∨ review check_632d27a5ca05_6 e = .exercised ∨
      review check_632d27a5ca05_6 e = .prohibited ↔ occurred check_632d27a5ca05_6 e :=
  event_iff check_632d27a5ca05_6 e
example : tests check_632d27a5ca05_6 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《贵阳市人民防空工程建设管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d0f4d77970
原文节选
第二十八条（节选）　使用人防工程的单位和个人应当严格执行维护管理制度和使用安全规定，
正向行为及其限定核对
-/
def check_c198bf5948d9_28 : Rule :=
  ⟨"使用人防工程的单位和个人", .duty, (some "严格"), "执行", "维护管理制度和使用安全规定"⟩
theorem rule_c198bf5948d9_28 (e : Evidence) :
    review check_c198bf5948d9_28 e = .fulfilled ∨ review check_c198bf5948d9_28 e = .exercised ∨
      review check_c198bf5948d9_28 e = .prohibited ↔ occurred check_c198bf5948d9_28 e :=
  event_iff check_c198bf5948d9_28 e
example : tests check_c198bf5948d9_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《贵阳市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190805f008965ef
原文节选
第二十五条（节选）　农村村民利用依法取得的宅基地建设住宅及其附属设施，可以依法申请不动产登记。
可选行为及其限定核对
-/
def check_bb6772669a0f_25 : Rule :=
  ⟨"农村村民利用依法取得的宅基地建设住宅及其附属设施，", .option, (some "依法"), "申请", "不动产登记"⟩
theorem rule_bb6772669a0f_25 (e : Evidence) :
    review check_bb6772669a0f_25 e = .fulfilled ∨ review check_bb6772669a0f_25 e = .exercised ∨
      review check_bb6772669a0f_25 e = .prohibited ↔ occurred check_bb6772669a0f_25 e :=
  event_iff check_bb6772669a0f_25 e
example : tests check_bb6772669a0f_25 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《贵阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06560c71f0f0d
原文节选
第十三条（节选）　农业农村部门应当给予技术指导。
正向行为及其限定核对
-/
def check_5d5472d2cef0_13 : Rule :=
  ⟨"农业农村部门", .duty, none, "给予", "技术指导"⟩
theorem rule_5d5472d2cef0_13 (e : Evidence) :
    review check_5d5472d2cef0_13 e = .fulfilled ∨ review check_5d5472d2cef0_13 e = .exercised ∨
      review check_5d5472d2cef0_13 e = .prohibited ↔ occurred check_5d5472d2cef0_13 e :=
  event_iff check_5d5472d2cef0_13 e
example : tests check_5d5472d2cef0_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵阳市地下空间开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee6c98f937d4
原文节选
第四条（节选）　地下空间开发利用应当贯彻新发展理念，
正向行为及其限定核对
-/
def check_6af9e89ced0c_4 : Rule :=
  ⟨"地下空间开发利用", .duty, none, "贯彻", "新发展理念"⟩
theorem rule_6af9e89ced0c_4 (e : Evidence) :
    review check_6af9e89ced0c_4 e = .fulfilled ∨ review check_6af9e89ced0c_4 e = .exercised ∨
      review check_6af9e89ced0c_4 e = .prohibited ↔ occurred check_6af9e89ced0c_4 e :=
  event_iff check_6af9e89ced0c_4 e
example : tests check_6af9e89ced0c_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第四十三条（节选）　法规草案与本市其他地方性法规相关规定不一致的，提案人应当予以说明并且提出处理意见，
正向行为及其限定核对
-/
def check_01f462d4213f_43 : Rule :=
  ⟨"法规草案与本市其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并且提出处理意见"⟩
theorem rule_01f462d4213f_43 (e : Evidence) :
    review check_01f462d4213f_43 e = .fulfilled ∨ review check_01f462d4213f_43 e = .exercised ∨
      review check_01f462d4213f_43 e = .prohibited ↔ occurred check_01f462d4213f_43 e :=
  event_iff check_01f462d4213f_43 e
example : tests check_01f462d4213f_43 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵阳市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0655d0d150ef2
原文节选
第八条（节选）　城市新建、改建项目的供水、供气、供热、供电、通信、有线电视等管线，应当采用埋地敷设的方式。
正向行为及其限定核对
-/
def check_6b2af3438952_8 : Rule :=
  ⟨"城市新建、改建项目的供水、供气、供热、供电、通信、有线电视等管线，", .duty, none, "采用", "埋地敷设的方式"⟩
theorem rule_6b2af3438952_8 (e : Evidence) :
    review check_6b2af3438952_8 e = .fulfilled ∨ review check_6b2af3438952_8 e = .exercised ∨
      review check_6b2af3438952_8 e = .prohibited ↔ occurred check_6b2af3438952_8 e :=
  event_iff check_6b2af3438952_8 e
example : tests check_6b2af3438952_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵阳市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0655d0d150ef2
原文节选
第十七条（节选）　运输生活垃圾、粉煤、煤灰、矿渣、砂石、散装水泥和易产生外泄、扬尘等散装物料的车辆，应当采用密闭、加盖等措施。
正向行为及其限定核对
-/
def check_6b2af3438952_17 : Rule :=
  ⟨"运输生活垃圾、粉煤、煤灰、矿渣、砂石、散装水泥和易产生外泄、扬尘等散装物料的车辆，", .duty, none, "采用", "密闭、加盖等措施"⟩
theorem rule_6b2af3438952_17 (e : Evidence) :
    review check_6b2af3438952_17 e = .fulfilled ∨ review check_6b2af3438952_17 e = .exercised ∨
      review check_6b2af3438952_17 e = .prohibited ↔ occurred check_6b2af3438952_17 e :=
  event_iff check_6b2af3438952_17 e
example : tests check_6b2af3438952_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文节选
第五条（节选）　养犬人应当具备完全民事行为能力，
正向行为及其限定核对
-/
def check_36189ff49cb2_5 : Rule :=
  ⟨"养犬人", .duty, none, "具备", "完全民事行为能力"⟩
theorem rule_36189ff49cb2_5 (e : Evidence) :
    review check_36189ff49cb2_5 e = .fulfilled ∨ review check_36189ff49cb2_5 e = .exercised ∨
      review check_36189ff49cb2_5 e = .prohibited ↔ occurred check_36189ff49cb2_5 e :=
  event_iff check_36189ff49cb2_5 e
example : tests check_36189ff49cb2_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第二十五条（节选）　从事城市生活垃圾经营性收集、运输服务的企业，应当依法取得城市生活垃圾经营性收集、运输服务许可。
正向行为及其限定核对
-/
def check_2e9920133357_25 : Rule :=
  ⟨"从事城市生活垃圾经营性收集、运输服务的企业，", .duty, (some "依法"), "取得", "城市生活垃圾经营性收集、运输服务许可"⟩
theorem rule_2e9920133357_25 (e : Evidence) :
    review check_2e9920133357_25 e = .fulfilled ∨ review check_2e9920133357_25 e = .exercised ∨
      review check_2e9920133357_25 e = .prohibited ↔ occurred check_2e9920133357_25 e :=
  event_iff check_2e9920133357_25 e
example : tests check_2e9920133357_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第三十条（节选）　从事城市生活垃圾经营性处理服务的企业，应当依法取得城市生活垃圾经营性处理服务许可。
正向行为及其限定核对
-/
def check_2e9920133357_30 : Rule :=
  ⟨"从事城市生活垃圾经营性处理服务的企业，", .duty, (some "依法"), "取得", "城市生活垃圾经营性处理服务许可"⟩
theorem rule_2e9920133357_30 (e : Evidence) :
    review check_2e9920133357_30 e = .fulfilled ∨ review check_2e9920133357_30 e = .exercised ∨
      review check_2e9920133357_30 e = .prohibited ↔ occurred check_2e9920133357_30 e :=
  event_iff check_2e9920133357_30 e
example : tests check_2e9920133357_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《贵阳市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615
原文节选
第三十一条（节选）　禁止排放黑烟等明显可见污染物的机动车上路行驶，
禁止行为与对象同案核对
-/
def check_660c78b131a2_31 : Rule :=
  ⟨"", .ban, none, "排放", "黑烟等明显可见污染物的机动车上路行驶"⟩
theorem rule_660c78b131a2_31 (e : Evidence) :
    review check_660c78b131a2_31 e = .fulfilled ∨ review check_660c78b131a2_31 e = .exercised ∨
      review check_660c78b131a2_31 e = .prohibited ↔ occurred check_660c78b131a2_31 e :=
  event_iff check_660c78b131a2_31 e
example : tests check_660c78b131a2_31 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《贵阳市志愿服务保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf2835796cbe
原文节选
第五条（节选）　共产主义青年团应当做好青年志愿服务工作，
正向行为及其限定核对
-/
def check_ef55b5288561_5 : Rule :=
  ⟨"共产主义青年团", .duty, none, "做好", "青年志愿服务工作"⟩
theorem rule_ef55b5288561_5 (e : Evidence) :
    review check_ef55b5288561_5 e = .fulfilled ∨ review check_ef55b5288561_5 e = .exercised ∨
      review check_ef55b5288561_5 e = .prohibited ↔ occurred check_ef55b5288561_5 e :=
  event_iff check_ef55b5288561_5 e
example : tests check_ef55b5288561_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵阳市捐献遗体和角膜办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d130b27642
原文节选
第十三条（节选）　市红十字会应当组织有关单位建造捐献者纪念林或者纪念性标志,为经济困难的捐献人家庭实施人道关怀和救助，
正向行为及其限定核对
-/
def check_9ac3a00d9317_13 : Rule :=
  ⟨"市红十字会", .duty, none, "组织", "有关单位建造捐献者纪念林或者纪念性标志,为经济困难的捐献人家庭实施人道关怀和救助"⟩
theorem rule_9ac3a00d9317_13 (e : Evidence) :
    review check_9ac3a00d9317_13 e = .fulfilled ∨ review check_9ac3a00d9317_13 e = .exercised ∨
      review check_9ac3a00d9317_13 e = .prohibited ↔ occurred check_9ac3a00d9317_13 e :=
  event_iff check_9ac3a00d9317_13 e
example : tests check_9ac3a00d9317_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵阳市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978238d1410406
原文节选
第四条（节选）　文明城市建设推进工作应当符合省会城市的发展战略定位，
正向行为及其限定核对
-/
def check_25bb6aea62f4_4 : Rule :=
  ⟨"文明城市建设推进工作", .duty, none, "符合", "省会城市的发展战略定位"⟩
theorem rule_25bb6aea62f4_4 (e : Evidence) :
    review check_25bb6aea62f4_4 e = .fulfilled ∨ review check_25bb6aea62f4_4 e = .exercised ∨
      review check_25bb6aea62f4_4 e = .prohibited ↔ occurred check_25bb6aea62f4_4 e :=
  event_iff check_25bb6aea62f4_4 e
example : tests check_25bb6aea62f4_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d35b3a716f
原文节选
第三十三条（节选）　既有民用建筑节能改造，应当委托具有相应资质的设计单位或者其他能源服务单位制定节能改造方案，
正向行为及其限定核对
-/
def check_83ead596ad44_33 : Rule :=
  ⟨"既有民用建筑节能改造，", .duty, none, "委托", "具有相应资质的设计单位或者其他能源服务单位制定节能改造方案"⟩
theorem rule_83ead596ad44_33 (e : Evidence) :
    review check_83ead596ad44_33 e = .fulfilled ∨ review check_83ead596ad44_33 e = .exercised ∨
      review check_83ead596ad44_33 e = .prohibited ↔ occurred check_83ead596ad44_33 e :=
  event_iff check_83ead596ad44_33 e
example : tests check_83ead596ad44_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d35b3a716f
原文节选
第三十七条（节选）　城市公用设施和建筑物景观照明应当采用节能环保产品。
正向行为及其限定核对
-/
def check_83ead596ad44_37 : Rule :=
  ⟨"城市公用设施和建筑物景观照明", .duty, none, "采用", "节能环保产品"⟩
theorem rule_83ead596ad44_37 (e : Evidence) :
    review check_83ead596ad44_37 e = .fulfilled ∨ review check_83ead596ad44_37 e = .exercised ∨
      review check_83ead596ad44_37 e = .prohibited ↔ occurred check_83ead596ad44_37 e :=
  event_iff check_83ead596ad44_37 e
example : tests check_83ead596ad44_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵阳市物业管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128892bcc4020
原文节选
第四条（节选）　新建物业，应当实行物业管理。
正向行为及其限定核对
-/
def check_749d199b07f2_4 : Rule :=
  ⟨"新建物业，", .duty, none, "实行", "物业管理"⟩
theorem rule_749d199b07f2_4 (e : Evidence) :
    review check_749d199b07f2_4 e = .fulfilled ∨ review check_749d199b07f2_4 e = .exercised ∨
      review check_749d199b07f2_4 e = .prohibited ↔ occurred check_749d199b07f2_4 e :=
  event_iff check_749d199b07f2_4 e
example : tests check_749d199b07f2_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵阳市物业管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128892bcc4020
原文节选
第九条（节选）　业主可以委托代理人参加业主大会会议，
可选行为及其限定核对
-/
def check_749d199b07f2_9 : Rule :=
  ⟨"业主", .option, none, "委托", "代理人参加业主大会会议"⟩
theorem rule_749d199b07f2_9 (e : Evidence) :
    review check_749d199b07f2_9 e = .fulfilled ∨ review check_749d199b07f2_9 e = .exercised ∨
      review check_749d199b07f2_9 e = .prohibited ↔ occurred check_749d199b07f2_9 e :=
  event_iff check_749d199b07f2_9 e
example : tests check_749d199b07f2_9 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《贵阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2f8c17163
原文节选
第十六条（节选）　图书馆、文化馆、科技馆、博物馆、青少年活动中心等科普场馆应当利用各自优势开展科普宣传活动。
正向行为及其限定核对
-/
def check_c61c8de13d92_16 : Rule :=
  ⟨"图书馆、文化馆、科技馆、博物馆、青少年活动中心等科普场馆", .duty, none, "利用", "各自优势开展科普宣传活动"⟩
theorem rule_c61c8de13d92_16 (e : Evidence) :
    review check_c61c8de13d92_16 e = .fulfilled ∨ review check_c61c8de13d92_16 e = .exercised ∨
      review check_c61c8de13d92_16 e = .prohibited ↔ occurred check_c61c8de13d92_16 e :=
  event_iff check_c61c8de13d92_16 e
example : tests check_c61c8de13d92_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第四十八条（节选）　拒不服从街道办事处指挥调度、统筹协调或者拒不履职的有关职能部门、派出（驻）机构，街道办事处应当报告县级人民政府，
正向行为及其限定核对
-/
def check_84d00649208b_48 : Rule :=
  ⟨"拒不服从街道办事处指挥调度、统筹协调或者拒不履职的有关职能部门、派出（驻）机构，街道办事处", .duty, none, "报告", "县级人民政府"⟩
theorem rule_84d00649208b_48 (e : Evidence) :
    review check_84d00649208b_48 e = .fulfilled ∨ review check_84d00649208b_48 e = .exercised ∨
      review check_84d00649208b_48 e = .prohibited ↔ occurred check_84d00649208b_48 e :=
  event_iff check_84d00649208b_48 e
example : tests check_84d00649208b_48 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵阳市非公有制经济组织工会规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d4af8f719a
原文节选
第十条（节选）　非公有制经济组织工会应当建立经费审查委员会或者设立经费审查委员，
正向行为及其限定核对
-/
def check_ff41234132fb_10 : Rule :=
  ⟨"非公有制经济组织工会", .duty, none, "建立", "经费审查委员会或者设立经费审查委员"⟩
theorem rule_ff41234132fb_10 (e : Evidence) :
    review check_ff41234132fb_10 e = .fulfilled ∨ review check_ff41234132fb_10 e = .exercised ∨
      review check_ff41234132fb_10 e = .prohibited ↔ occurred check_ff41234132fb_10 e :=
  event_iff check_ff41234132fb_10 e
example : tests check_ff41234132fb_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵阳市非公有制经济组织工会规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d4af8f719a
原文节选
第十二条（节选）　工会应当支持非公有制经济组织依法行使经营管理权，
正向行为及其限定核对
-/
def check_ff41234132fb_12 : Rule :=
  ⟨"工会", .duty, none, "支持", "非公有制经济组织依法行使经营管理权"⟩
theorem rule_ff41234132fb_12 (e : Evidence) :
    review check_ff41234132fb_12 e = .fulfilled ∨ review check_ff41234132fb_12 e = .exercised ∨
      review check_ff41234132fb_12 e = .prohibited ↔ occurred check_ff41234132fb_12 e :=
  event_iff check_ff41234132fb_12 e
example : tests check_ff41234132fb_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
