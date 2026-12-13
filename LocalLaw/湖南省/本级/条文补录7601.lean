import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《湖南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4bfed8a17f1
原文节选
第二十二条（节选）　人力资源服务机构接受用人单位委托提供人力资源外包服务，不得非法改变用人单位与劳动者的劳动关系，
禁止行为明示修饰语核对
-/
def check_06004adb6b71_22 : Rule :=
  ⟨"人力资源服务机构接受用人单位委托提供人力资源外包服务，", .ban, (some "非法"), "改变", "用人单位与劳动者的劳动关系"⟩
theorem rule_06004adb6b71_22 (e : Evidence) :
    review check_06004adb6b71_22 e = .fulfilled ∨ review check_06004adb6b71_22 e = .exercised ∨
      review check_06004adb6b71_22 e = .prohibited ↔ occurred check_06004adb6b71_22 e :=
  event_iff check_06004adb6b71_22 e
example : tests check_06004adb6b71_22 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《湖南省促进学生心理健康条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301976232010f0610
原文节选
第十三条（节选）　学校家庭教育指导委员会、家长学校和家长委员会应当积极开展心理健康主题讲座和实践活动，
正向行为及其限定核对
-/
def check_f33475c3527e_13 : Rule :=
  ⟨"学校家庭教育指导委员会、家长学校和家长委员会", .duty, (some "积极"), "开展", "心理健康主题讲座和实践活动"⟩
theorem rule_f33475c3527e_13 (e : Evidence) :
    review check_f33475c3527e_13 e = .fulfilled ∨ review check_f33475c3527e_13 e = .exercised ∨
      review check_f33475c3527e_13 e = .prohibited ↔ occurred check_f33475c3527e_13 e :=
  event_iff check_f33475c3527e_13 e
example : tests check_f33475c3527e_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《湖南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f26411343ad9
原文节选
第八条（节选）　国家实行生产许可证管理的农业机械产品，生产企业必须取得生产许可证后方可生产；
正向行为及其限定核对
-/
def check_45a90e957fdf_8 : Rule :=
  ⟨"国家实行生产许可证管理的农业机械产品，生产企业", .duty, none, "取得", "生产许可证后方可生产"⟩
theorem rule_45a90e957fdf_8 (e : Evidence) :
    review check_45a90e957fdf_8 e = .fulfilled ∨ review check_45a90e957fdf_8 e = .exercised ∨
      review check_45a90e957fdf_8 e = .prohibited ↔ occurred check_45a90e957fdf_8 e :=
  event_iff check_45a90e957fdf_8 e
example : tests check_45a90e957fdf_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省南岳衡山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05c04d1172318
原文节选
第十八条（节选）　南岳衡山风景名胜区门票收入应当纳入预算管理，
正向行为及其限定核对
-/
def check_2190882a59d1_18 : Rule :=
  ⟨"南岳衡山风景名胜区门票收入", .duty, none, "纳入", "预算管理"⟩
theorem rule_2190882a59d1_18 (e : Evidence) :
    review check_2190882a59d1_18 e = .fulfilled ∨ review check_2190882a59d1_18 e = .exercised ∨
      review check_2190882a59d1_18 e = .prohibited ↔ occurred check_2190882a59d1_18 e :=
  event_iff check_2190882a59d1_18 e
example : tests check_2190882a59d1_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b46bc4fb52459
原文节选
第五条（节选）　人大街道工委的工作经费应当纳入县级财政预算。
正向行为及其限定核对
-/
def check_40e638a27259_5 : Rule :=
  ⟨"人大街道工委的工作经费", .duty, none, "纳入", "县级财政预算"⟩
theorem rule_40e638a27259_5 (e : Evidence) :
    review check_40e638a27259_5 e = .fulfilled ∨ review check_40e638a27259_5 e = .exercised ∨
      review check_40e638a27259_5 e = .prohibited ↔ occurred check_40e638a27259_5 e :=
  event_iff check_40e638a27259_5 e
example : tests check_40e638a27259_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b46bc4fb52459
原文节选
第九条（节选）　人大街道工委可以推动建立街道居民议事等工作机制，
可选行为及其限定核对
-/
def check_40e638a27259_9 : Rule :=
  ⟨"人大街道工委", .option, none, "推动", "建立街道居民议事等工作机制"⟩
theorem rule_40e638a27259_9 (e : Evidence) :
    review check_40e638a27259_9 e = .fulfilled ∨ review check_40e638a27259_9 e = .exercised ∨
      review check_40e638a27259_9 e = .prohibited ↔ occurred check_40e638a27259_9 e :=
  event_iff check_40e638a27259_9 e
example : tests check_40e638a27259_9 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《湖南省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bef426d67c3
原文节选
第五条（节选）　改装机动车应当符合国家规定，
正向行为及其限定核对
-/
def check_6363cb16537e_5 : Rule :=
  ⟨"改装机动车", .duty, none, "符合", "国家规定"⟩
theorem rule_6363cb16537e_5 (e : Evidence) :
    review check_6363cb16537e_5 e = .fulfilled ∨ review check_6363cb16537e_5 e = .exercised ∨
      review check_6363cb16537e_5 e = .prohibited ↔ occurred check_6363cb16537e_5 e :=
  event_iff check_6363cb16537e_5 e
example : tests check_6363cb16537e_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省土地开发整理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769363e08a234f
原文节选
第十四条（节选）　实施土地开发整理项目应当实行公告、工程招标投标、项目法人、工程监理等管理制度和合同管理方式。
正向行为及其限定核对
-/
def check_1cfac0445d67_14 : Rule :=
  ⟨"实施土地开发整理项目", .duty, none, "实行", "公告、工程招标投标、项目法人、工程监理等管理制度和合同管理方式"⟩
theorem rule_1cfac0445d67_14 (e : Evidence) :
    review check_1cfac0445d67_14 e = .fulfilled ∨ review check_1cfac0445d67_14 e = .exercised ∨
      review check_1cfac0445d67_14 e = .prohibited ↔ occurred check_1cfac0445d67_14 e :=
  event_iff check_1cfac0445d67_14 e
example : tests check_1cfac0445d67_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省土地开发整理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769363e08a234f
原文节选
第二十六条（节选）　确定土地开发整理项目的测量、设计、施工、监理的投资额应当符合相关行业标准和定额。
正向行为及其限定核对
-/
def check_1cfac0445d67_26 : Rule :=
  ⟨"确定土地开发整理项目的测量、设计、施工、监理的投资额", .duty, none, "符合", "相关行业标准和定额"⟩
theorem rule_1cfac0445d67_26 (e : Evidence) :
    review check_1cfac0445d67_26 e = .fulfilled ∨ review check_1cfac0445d67_26 e = .exercised ∨
      review check_1cfac0445d67_26 e = .prohibited ↔ occurred check_1cfac0445d67_26 e :=
  event_iff check_1cfac0445d67_26 e
example : tests check_1cfac0445d67_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第十一条（节选）　设区的市、自治州、县（市、区）人民政府及其有关部门应当进行城市文明教育，
正向行为及其限定核对
-/
def check_c80f74b9c063_11 : Rule :=
  ⟨"设区的市、自治州、县（市、区）人民政府及其有关部门", .duty, none, "进行", "城市文明教育"⟩
theorem rule_c80f74b9c063_11 (e : Evidence) :
    review check_c80f74b9c063_11 e = .fulfilled ∨ review check_c80f74b9c063_11 e = .exercised ∨
      review check_c80f74b9c063_11 e = .prohibited ↔ occurred check_c80f74b9c063_11 e :=
  event_iff check_c80f74b9c063_11 e
example : tests check_c80f74b9c063_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第十七条（节选）　建设施工场地应当严格遵守相关作业规定，
正向行为及其限定核对
-/
def check_c80f74b9c063_17 : Rule :=
  ⟨"建设施工场地", .duty, (some "严格"), "遵守", "相关作业规定"⟩
theorem rule_c80f74b9c063_17 (e : Evidence) :
    review check_c80f74b9c063_17 e = .fulfilled ∨ review check_c80f74b9c063_17 e = .exercised ∨
      review check_c80f74b9c063_17 e = .prohibited ↔ occurred check_c80f74b9c063_17 e :=
  event_iff check_c80f74b9c063_17 e
example : tests check_c80f74b9c063_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第三十三条（节选）　餐饮经营单位和机关、企业事业单位的食堂（餐厅）应当安装油烟净化装置，
正向行为及其限定核对
-/
def check_c80f74b9c063_33 : Rule :=
  ⟨"餐饮经营单位和机关、企业事业单位的食堂（餐厅）", .duty, none, "安装", "油烟净化装置"⟩
theorem rule_c80f74b9c063_33 (e : Evidence) :
    review check_c80f74b9c063_33 e = .fulfilled ∨ review check_c80f74b9c063_33 e = .exercised ∨
      review check_c80f74b9c063_33 e = .prohibited ↔ occurred check_c80f74b9c063_33 e :=
  event_iff check_c80f74b9c063_33 e
example : tests check_c80f74b9c063_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第三十四条（节选）　设区的市、县（市、区）人民政府应当采取措施对城市露天烧烤、焚烧秸秆落叶、焚烧沥青橡胶塑料垃圾以及其他产生烟尘和恶臭污染的行为进行监督管理。
正向行为及其限定核对
-/
def check_c80f74b9c063_34 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", .duty, none, "采取措施", "对城市露天烧烤、焚烧秸秆落叶、焚烧沥青橡胶塑料垃圾以及其他产生烟尘和恶臭污染的行为进行监督管理"⟩
theorem rule_c80f74b9c063_34 (e : Evidence) :
    review check_c80f74b9c063_34 e = .fulfilled ∨ review check_c80f74b9c063_34 e = .exercised ∨
      review check_c80f74b9c063_34 e = .prohibited ↔ occurred check_c80f74b9c063_34 e :=
  event_iff check_c80f74b9c063_34 e
example : tests check_c80f74b9c063_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第三十六条（节选）　设区的市、县（市、区）人民政府应当采取措施对城市静态交通秩序和公共停车设施运行进行监督管理。
正向行为及其限定核对
-/
def check_c80f74b9c063_36 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", .duty, none, "采取措施", "对城市静态交通秩序和公共停车设施运行进行监督管理"⟩
theorem rule_c80f74b9c063_36 (e : Evidence) :
    review check_c80f74b9c063_36 e = .fulfilled ∨ review check_c80f74b9c063_36 e = .exercised ∨
      review check_c80f74b9c063_36 e = .prohibited ↔ occurred check_c80f74b9c063_36 e :=
  event_iff check_c80f74b9c063_36 e
example : tests check_c80f74b9c063_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第四十七条（节选）　当事人在法定期限内不申请行政复议或者行政诉讼，又拒不停止建设或者自行拆除的，在报经当地人民政府批准后可以依法采取强制拆除措施。
可选行为及其限定核对
-/
def check_c80f74b9c063_47 : Rule :=
  ⟨"当事人在法定期限内不申请行政复议或者行政诉讼，又拒不停止建设或者自行拆除的，在报经当地人民政府批准后", .option, (some "依法"), "采取", "强制拆除措施"⟩
theorem rule_c80f74b9c063_47 (e : Evidence) :
    review check_c80f74b9c063_47 e = .fulfilled ∨ review check_c80f74b9c063_47 e = .exercised ∨
      review check_c80f74b9c063_47 e = .prohibited ↔ occurred check_c80f74b9c063_47 e :=
  event_iff check_c80f74b9c063_47 e
example : tests check_c80f74b9c063_47 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第三十六条（节选）　移民资金存储期间的孳息，纳入移民资金管理，不得挪作他用。
禁止行为与对象同案核对
-/
def check_154248f7cd84_36 : Rule :=
  ⟨"移民资金存储期间的孳息，纳入移民资金管理，", .ban, none, "挪作", "他用"⟩
theorem rule_154248f7cd84_36 (e : Evidence) :
    review check_154248f7cd84_36 e = .fulfilled ∨ review check_154248f7cd84_36 e = .exercised ∨
      review check_154248f7cd84_36 e = .prohibited ↔ occurred check_154248f7cd84_36 e :=
  event_iff check_154248f7cd84_36 e
example : tests check_154248f7cd84_36 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第三条（节选）　宗教工作应当贯彻中国共产党的宗教工作方针政策，
正向行为及其限定核对
-/
def check_39a4b2aab65b_3 : Rule :=
  ⟨"宗教工作", .duty, none, "贯彻", "中国共产党的宗教工作方针政策"⟩
theorem rule_39a4b2aab65b_3 (e : Evidence) :
    review check_39a4b2aab65b_3 e = .fulfilled ∨ review check_39a4b2aab65b_3 e = .exercised ∨
      review check_39a4b2aab65b_3 e = .prohibited ↔ occurred check_39a4b2aab65b_3 e :=
  event_iff check_39a4b2aab65b_3 e
example : tests check_39a4b2aab65b_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第十七条（节选）　宗教活动场所建筑物、构筑物的建设及其外部宗教标识物的设置，应当符合本宗教文化传统，
正向行为及其限定核对
-/
def check_39a4b2aab65b_17 : Rule :=
  ⟨"宗教活动场所建筑物、构筑物的建设及其外部宗教标识物的设置，", .duty, none, "符合", "本宗教文化传统"⟩
theorem rule_39a4b2aab65b_17 (e : Evidence) :
    review check_39a4b2aab65b_17 e = .fulfilled ∨ review check_39a4b2aab65b_17 e = .exercised ∨
      review check_39a4b2aab65b_17 e = .prohibited ↔ occurred check_39a4b2aab65b_17 e :=
  event_iff check_39a4b2aab65b_17 e
example : tests check_39a4b2aab65b_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第四十二条（节选）　禁止利用宗教活动场所进行商业运作并获取经济收益。
禁止行为与对象同案核对
-/
def check_39a4b2aab65b_42 : Rule :=
  ⟨"", .ban, none, "利用", "宗教活动场所进行商业运作并获取经济收益"⟩
theorem rule_39a4b2aab65b_42 (e : Evidence) :
    review check_39a4b2aab65b_42 e = .fulfilled ∨ review check_39a4b2aab65b_42 e = .exercised ∨
      review check_39a4b2aab65b_42 e = .prohibited ↔ occurred check_39a4b2aab65b_42 e :=
  event_iff check_39a4b2aab65b_42 e
example : tests check_39a4b2aab65b_42 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《湖南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6ab24f95e57
原文节选
第二条（节选）　义务教育是国家必须予以保障的公益性事业。
正向行为及其限定核对
-/
def check_86fa7b368847_2 : Rule :=
  ⟨"义务教育是国家", .duty, none, "予以", "保障的公益性事业"⟩
theorem rule_86fa7b368847_2 (e : Evidence) :
    review check_86fa7b368847_2 e = .fulfilled ∨ review check_86fa7b368847_2 e = .exercised ∨
      review check_86fa7b368847_2 e = .prohibited ↔ occurred check_86fa7b368847_2 e :=
  event_iff check_86fa7b368847_2 e
example : tests check_86fa7b368847_2 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19ff0513ec8
原文节选
第二十五条（节选）　还贷性收费公路的收费应当使用省人民政府财政部门印（监）制的收费票据；
正向行为及其限定核对
-/
def check_34628f8b2e6d_25 : Rule :=
  ⟨"还贷性收费公路的收费", .duty, none, "使用", "省人民政府财政部门印（监）制的收费票据"⟩
theorem rule_34628f8b2e6d_25 (e : Evidence) :
    review check_34628f8b2e6d_25 e = .fulfilled ∨ review check_34628f8b2e6d_25 e = .exercised ∨
      review check_34628f8b2e6d_25 e = .prohibited ↔ occurred check_34628f8b2e6d_25 e :=
  event_iff check_34628f8b2e6d_25 e
example : tests check_34628f8b2e6d_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2f7ea78012e
原文节选
第二十条（节选）　农业技术推广机构的基本建设项目应当列入各级人民政府的基本建设计划。
正向行为及其限定核对
-/
def check_0850954ee4bd_20 : Rule :=
  ⟨"农业技术推广机构的基本建设项目", .duty, none, "列入", "各级人民政府的基本建设计划"⟩
theorem rule_0850954ee4bd_20 (e : Evidence) :
    review check_0850954ee4bd_20 e = .fulfilled ∨ review check_0850954ee4bd_20 e = .exercised ∨
      review check_0850954ee4bd_20 e = .prohibited ↔ occurred check_0850954ee4bd_20 e :=
  event_iff check_0850954ee4bd_20 e
example : tests check_0850954ee4bd_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189069e0b574545
原文节选
第四条（节选）　任何单位和个人不得侵犯农民专业合作社及其成员的合法财产，
禁止行为与对象同案核对
-/
def check_f303f6afd141_4 : Rule :=
  ⟨"任何单位和个人", .ban, none, "侵犯", "农民专业合作社及其成员的合法财产"⟩
theorem rule_f303f6afd141_4 (e : Evidence) :
    review check_f303f6afd141_4 e = .fulfilled ∨ review check_f303f6afd141_4 e = .exercised ∨
      review check_f303f6afd141_4 e = .prohibited ↔ occurred check_f303f6afd141_4 e :=
  event_iff check_f303f6afd141_4 e
example : tests check_f303f6afd141_4 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《湖南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176936c33702390
原文节选
第八条（节选）　台湾同胞可以依法采取兴办企业、合作勘探开发自然资源、开展补偿贸易或者加工装配、取得土地使用权开发经营和法律法规允许的其他形式投资。
可选行为及其限定核对
-/
def check_48b801e6f720_8 : Rule :=
  ⟨"台湾同胞", .option, (some "依法"), "采取", "兴办企业、合作勘探开发自然资源、开展补偿贸易或者加工装配、取得土地使用权开发经营和法律法规允许的其他形式投资"⟩
theorem rule_48b801e6f720_8 (e : Evidence) :
    review check_48b801e6f720_8 e = .fulfilled ∨ review check_48b801e6f720_8 e = .exercised ∨
      review check_48b801e6f720_8 e = .prohibited ↔ occurred check_48b801e6f720_8 e :=
  event_iff check_48b801e6f720_8 e
example : tests check_48b801e6f720_8 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《湖南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bfd06de2265
原文节选
第十三条（节选）　山河湖泊名称、行政区划名称、居民地名称和路名、街名、桥名、公共交通站牌、企事业单位名称、建筑物名称以及名胜古迹、旅游景区（点）、教育基地、车站、机场、码头等公共场所的各类设施用字，应当使用规范汉字。
正向行为及其限定核对
-/
def check_113011d98c25_13 : Rule :=
  ⟨"山河湖泊名称、行政区划名称、居民地名称和路名、街名、桥名、公共交通站牌、企事业单位名称、建筑物名称以及名胜古迹、旅游景区（点）、教育基地、车站、机场、码头等公共场所的各类设施用字，", .duty, none, "使用", "规范汉字"⟩
theorem rule_113011d98c25_13 (e : Evidence) :
    review check_113011d98c25_13 e = .fulfilled ∨ review check_113011d98c25_13 e = .exercised ∨
      review check_113011d98c25_13 e = .prohibited ↔ occurred check_113011d98c25_13 e :=
  event_iff check_113011d98c25_13 e
example : tests check_113011d98c25_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bfd06de2265
原文节选
第十九条（节选）　新录（聘）用本办法第十八条第（一）项至第（四）项规定的人员时，应当进行普通话水平测试，
正向行为及其限定核对
-/
def check_113011d98c25_19 : Rule :=
  ⟨"新录（聘）用本办法第十八条第（一）项至第（四）项规定的人员时，", .duty, none, "进行", "普通话水平测试"⟩
theorem rule_113011d98c25_19 (e : Evidence) :
    review check_113011d98c25_19 e = .fulfilled ∨ review check_113011d98c25_19 e = .exercised ∨
      review check_113011d98c25_19 e = .prohibited ↔ occurred check_113011d98c25_19 e :=
  event_iff check_113011d98c25_19 e
example : tests check_113011d98c25_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第三十二条（节选）　征收国土空间规划确定的城市建设用地范围内的农村住宅，应当尊重被征地农民意愿，
正向行为及其限定核对
-/
def check_291b9d3cfd4d_32 : Rule :=
  ⟨"征收国土空间规划确定的城市建设用地范围内的农村住宅，", .duty, none, "尊重", "被征地农民意愿"⟩
theorem rule_291b9d3cfd4d_32 (e : Evidence) :
    review check_291b9d3cfd4d_32 e = .fulfilled ∨ review check_291b9d3cfd4d_32 e = .exercised ∨
      review check_291b9d3cfd4d_32 e = .prohibited ↔ occurred check_291b9d3cfd4d_32 e :=
  event_iff check_291b9d3cfd4d_32 e
example : tests check_291b9d3cfd4d_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第三条（节选）　镇区规划和集镇规划应当达到控制性详细规划的深度。
正向行为及其限定核对
-/
def check_b1c5fb2e22f5_3 : Rule :=
  ⟨"镇区规划和集镇规划", .duty, none, "达到", "控制性详细规划的深度"⟩
theorem rule_b1c5fb2e22f5_3 (e : Evidence) :
    review check_b1c5fb2e22f5_3 e = .fulfilled ∨ review check_b1c5fb2e22f5_3 e = .exercised ∨
      review check_b1c5fb2e22f5_3 e = .prohibited ↔ occurred check_b1c5fb2e22f5_3 e :=
  event_iff check_b1c5fb2e22f5_3 e
example : tests check_b1c5fb2e22f5_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第二十八条（节选）　在城市、县城、镇区、集镇的规划建设用地范围内集体土地上，进行乡镇企业、乡村公共设施和公益事业建设以及农村村民住宅建设的，应当符合城市规划、县城规划、镇区规划、集镇规划，
正向行为及其限定核对
-/
def check_b1c5fb2e22f5_28 : Rule :=
  ⟨"在城市、县城、镇区、集镇的规划建设用地范围内集体土地上，进行乡镇企业、乡村公共设施和公益事业建设以及农村村民住宅建设的，", .duty, none, "符合", "城市规划、县城规划、镇区规划、集镇规划"⟩
theorem rule_b1c5fb2e22f5_28 (e : Evidence) :
    review check_b1c5fb2e22f5_28 e = .fulfilled ∨ review check_b1c5fb2e22f5_28 e = .exercised ∨
      review check_b1c5fb2e22f5_28 e = .prohibited ↔ occurred check_b1c5fb2e22f5_28 e :=
  event_iff check_b1c5fb2e22f5_28 e
example : tests check_b1c5fb2e22f5_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第三十九条（节选）　房屋权属证书记载的用途应当符合建设工程规划许可证或者乡村建设规划许可证载明的使用性质。
正向行为及其限定核对
-/
def check_b1c5fb2e22f5_39 : Rule :=
  ⟨"房屋权属证书记载的用途", .duty, none, "符合", "建设工程规划许可证或者乡村建设规划许可证载明的使用性质"⟩
theorem rule_b1c5fb2e22f5_39 (e : Evidence) :
    review check_b1c5fb2e22f5_39 e = .fulfilled ∨ review check_b1c5fb2e22f5_39 e = .exercised ∨
      review check_b1c5fb2e22f5_39 e = .prohibited ↔ occurred check_b1c5fb2e22f5_39 e :=
  event_iff check_b1c5fb2e22f5_39 e
example : tests check_b1c5fb2e22f5_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2dcf21e0082
原文节选
第十二条（节选）　拒不纠正、处理的，工会可以提请当地人民政府依法作出处理，
可选行为及其限定核对
-/
def check_5b42be4ab311_12 : Rule :=
  ⟨"拒不纠正、处理的，工会", .option, none, "提请", "当地人民政府依法作出处理"⟩
theorem rule_5b42be4ab311_12 (e : Evidence) :
    review check_5b42be4ab311_12 e = .fulfilled ∨ review check_5b42be4ab311_12 e = .exercised ∨
      review check_5b42be4ab311_12 e = .prohibited ↔ occurred check_5b42be4ab311_12 e :=
  event_iff check_5b42be4ab311_12 e
example : tests check_5b42be4ab311_12 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《湖南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2dcf21e0082
原文节选
第十三条（节选）　集体合同签订前应当提交职工代表大会或者全体职工讨论通过。
正向行为及其限定核对
-/
def check_5b42be4ab311_13 : Rule :=
  ⟨"集体合同签订前", .duty, none, "提交", "职工代表大会或者全体职工讨论通过"⟩
theorem rule_5b42be4ab311_13 (e : Evidence) :
    review check_5b42be4ab311_13 e = .fulfilled ∨ review check_5b42be4ab311_13 e = .exercised ∨
      review check_5b42be4ab311_13 e = .prohibited ↔ occurred check_5b42be4ab311_13 e :=
  event_iff check_5b42be4ab311_13 e
example : tests check_5b42be4ab311_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2dcf21e0082
原文节选
第十六条（节选）　工会及其女职工委员会应当维护女职工的特殊权益，
正向行为及其限定核对
-/
def check_5b42be4ab311_16 : Rule :=
  ⟨"工会及其女职工委员会", .duty, none, "维护", "女职工的特殊权益"⟩
theorem rule_5b42be4ab311_16 (e : Evidence) :
    review check_5b42be4ab311_16 e = .fulfilled ∨ review check_5b42be4ab311_16 e = .exercised ∨
      review check_5b42be4ab311_16 e = .prohibited ↔ occurred check_5b42be4ab311_16 e :=
  event_iff check_5b42be4ab311_16 e
example : tests check_5b42be4ab311_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2dcf21e0082
原文节选
第二十八条（节选）　基层工会的经费和财产，不得作为其所在单位的经费和财产予以冻结、查封、扣押或者作其他处理。
禁止行为与对象同案核对
-/
def check_5b42be4ab311_28 : Rule :=
  ⟨"基层工会的经费和财产，", .ban, none, "作为", "其所在单位的经费和财产予以冻结、查封、扣押或者作其他处理"⟩
theorem rule_5b42be4ab311_28 (e : Evidence) :
    review check_5b42be4ab311_28 e = .fulfilled ∨ review check_5b42be4ab311_28 e = .exercised ∨
      review check_5b42be4ab311_28 e = .prohibited ↔ occurred check_5b42be4ab311_28 e :=
  event_iff check_5b42be4ab311_28 e
example : tests check_5b42be4ab311_28 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《湖南省实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900b2f6192165d
原文节选
第九条（节选）　学校、幼儿园应当保障未成年人的饮食安全，
正向行为及其限定核对
-/
def check_b35fcc6b4aaa_9 : Rule :=
  ⟨"学校、幼儿园", .duty, none, "保障", "未成年人的饮食安全"⟩
theorem rule_b35fcc6b4aaa_9 (e : Evidence) :
    review check_b35fcc6b4aaa_9 e = .fulfilled ∨ review check_b35fcc6b4aaa_9 e = .exercised ∨
      review check_b35fcc6b4aaa_9 e = .prohibited ↔ occurred check_b35fcc6b4aaa_9 e :=
  event_iff check_b35fcc6b4aaa_9 e
example : tests check_b35fcc6b4aaa_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第六条（节选）　残疾人家庭中的其他成员应当承担扶助残疾人的义务。
正向行为及其限定核对
-/
def check_8ff6bb81b949_6 : Rule :=
  ⟨"残疾人家庭中的其他成员", .duty, none, "承担", "扶助残疾人的义务"⟩
theorem rule_8ff6bb81b949_6 (e : Evidence) :
    review check_8ff6bb81b949_6 e = .fulfilled ∨ review check_8ff6bb81b949_6 e = .exercised ∨
      review check_8ff6bb81b949_6 e = .prohibited ↔ occurred check_8ff6bb81b949_6 e :=
  event_iff check_8ff6bb81b949_6 e
example : tests check_8ff6bb81b949_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bf7f78a6816
原文节选
第九条（节选）　上级人民政府应当帮助民族自治地方发展林业，
正向行为及其限定核对
-/
def check_643b93908dd5_9 : Rule :=
  ⟨"上级人民政府", .duty, none, "帮助", "民族自治地方发展林业"⟩
theorem rule_643b93908dd5_9 (e : Evidence) :
    review check_643b93908dd5_9 e = .fulfilled ∨ review check_643b93908dd5_9 e = .exercised ∨
      review check_643b93908dd5_9 e = .prohibited ↔ occurred check_643b93908dd5_9 e :=
  event_iff check_643b93908dd5_9 e
example : tests check_643b93908dd5_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bf7f78a6816
原文节选
第二十二条（节选）　上级人民政府应当帮助民族自治地方引进国外贷款和无偿援助，
正向行为及其限定核对
-/
def check_643b93908dd5_22 : Rule :=
  ⟨"上级人民政府", .duty, none, "帮助", "民族自治地方引进国外贷款和无偿援助"⟩
theorem rule_643b93908dd5_22 (e : Evidence) :
    review check_643b93908dd5_22 e = .fulfilled ∨ review check_643b93908dd5_22 e = .exercised ∨
      review check_643b93908dd5_22 e = .prohibited ↔ occurred check_643b93908dd5_22 e :=
  event_iff check_643b93908dd5_22 e
example : tests check_643b93908dd5_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b778b4d147f43
原文节选
第十一条（节选）　气象主管机构及其所属气象台站，应当使用经审查合格的气象专用技术装备，
正向行为及其限定核对
-/
def check_33a8cb61dc35_11 : Rule :=
  ⟨"气象主管机构及其所属气象台站，", .duty, none, "使用", "经审查合格的气象专用技术装备"⟩
theorem rule_33a8cb61dc35_11 (e : Evidence) :
    review check_33a8cb61dc35_11 e = .fulfilled ∨ review check_33a8cb61dc35_11 e = .exercised ∨
      review check_33a8cb61dc35_11 e = .prohibited ↔ occurred check_33a8cb61dc35_11 e :=
  event_iff check_33a8cb61dc35_11 e
example : tests check_33a8cb61dc35_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b778b4d147f43
原文节选
第二十五条（节选）　对城市规划、国家和省重点建设工程、大面积农业结构调整和重大区域性经济开发以及大型太阳能、风能、云水等气候资源开发利用等项目，必须进行气候可行性论证。
正向行为及其限定核对
-/
def check_33a8cb61dc35_25 : Rule :=
  ⟨"对城市规划、国家和省重点建设工程、大面积农业结构调整和重大区域性经济开发以及大型太阳能、风能、云水等气候资源开发利用等项目，", .duty, none, "进行", "气候可行性论证"⟩
theorem rule_33a8cb61dc35_25 (e : Evidence) :
    review check_33a8cb61dc35_25 e = .fulfilled ∨ review check_33a8cb61dc35_25 e = .exercised ∨
      review check_33a8cb61dc35_25 e = .prohibited ↔ occurred check_33a8cb61dc35_25 e :=
  event_iff check_33a8cb61dc35_25 e
example : tests check_33a8cb61dc35_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018906a2f75b4585
原文节选
第五条（节选）　区域规划应当服从流域规划，
正向行为及其限定核对
-/
def check_85db4955626b_5 : Rule :=
  ⟨"区域规划", .duty, none, "服从", "流域规划"⟩
theorem rule_85db4955626b_5 (e : Evidence) :
    review check_85db4955626b_5 e = .fulfilled ∨ review check_85db4955626b_5 e = .exercised ∨
      review check_85db4955626b_5 e = .prohibited ↔ occurred check_85db4955626b_5 e :=
  event_iff check_85db4955626b_5 e
example : tests check_85db4955626b_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省实施《中华人民共和国清洁生产促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1a842ea3f28
原文节选
第二十一条（节选）　餐饮、娱乐、洗浴、宾馆、商场、展馆等应当采用环保、节能、节水、节材的设计、技术和设备，
正向行为及其限定核对
-/
def check_60933b87521f_21 : Rule :=
  ⟨"餐饮、娱乐、洗浴、宾馆、商场、展馆等", .duty, none, "采用", "环保、节能、节水、节材的设计、技术和设备"⟩
theorem rule_60933b87521f_21 (e : Evidence) :
    review check_60933b87521f_21 e = .fulfilled ∨ review check_60933b87521f_21 e = .exercised ∨
      review check_60933b87521f_21 e = .prohibited ↔ occurred check_60933b87521f_21 e :=
  event_iff check_60933b87521f_21 e
example : tests check_60933b87521f_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省实施《中华人民共和国港口法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f264125d3ae4
原文节选
第十五条（节选）　港口设施建设工程必须具备国务院交通行政主管部门规定的施工条件，
正向行为及其限定核对
-/
def check_45418695b22d_15 : Rule :=
  ⟨"港口设施建设工程", .duty, none, "具备", "国务院交通行政主管部门规定的施工条件"⟩
theorem rule_45418695b22d_15 (e : Evidence) :
    review check_45418695b22d_15 e = .fulfilled ∨ review check_45418695b22d_15 e = .exercised ∨
      review check_45418695b22d_15 e = .prohibited ↔ occurred check_45418695b22d_15 e :=
  event_iff check_45418695b22d_15 e
example : tests check_45418695b22d_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省实施《中华人民共和国港口法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f264125d3ae4
原文节选
第十七条（节选）　港口设施建设工程竣工后应当进行试运行。
正向行为及其限定核对
-/
def check_45418695b22d_17 : Rule :=
  ⟨"港口设施建设工程竣工后", .duty, none, "进行", "试运行"⟩
theorem rule_45418695b22d_17 (e : Evidence) :
    review check_45418695b22d_17 e = .fulfilled ∨ review check_45418695b22d_17 e = .exercised ∨
      review check_45418695b22d_17 e = .prohibited ↔ occurred check_45418695b22d_17 e :=
  event_iff check_45418695b22d_17 e
example : tests check_45418695b22d_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938f6b721774
原文节选
第三十四条（节选）　有关单位和个人应当服从人民政府的指挥和安排，
正向行为及其限定核对
-/
def check_29affa43c86a_34 : Rule :=
  ⟨"有关单位和个人", .duty, none, "服从", "人民政府的指挥和安排"⟩
theorem rule_29affa43c86a_34 (e : Evidence) :
    review check_29affa43c86a_34 e = .fulfilled ∨ review check_29affa43c86a_34 e = .exercised ∨
      review check_29affa43c86a_34 e = .prohibited ↔ occurred check_29affa43c86a_34 e :=
  event_iff check_29affa43c86a_34 e
example : tests check_29affa43c86a_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc866017bc02d337d0484
原文节选
第二十条（节选）　在汛期，有防洪任务的水工程的经营管理机构必须服从防汛指挥机构的防汛调度和监督管理。
正向行为及其限定核对
-/
def check_ec2268f15ef2_20 : Rule :=
  ⟨"在汛期，有防洪任务的水工程的经营管理机构", .duty, none, "服从", "防汛指挥机构的防汛调度和监督管理"⟩
theorem rule_ec2268f15ef2_20 (e : Evidence) :
    review check_ec2268f15ef2_20 e = .fulfilled ∨ review check_ec2268f15ef2_20 e = .exercised ∨
      review check_ec2268f15ef2_20 e = .prohibited ↔ occurred check_ec2268f15ef2_20 e :=
  event_iff check_ec2268f15ef2_20 e
example : tests check_ec2268f15ef2_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287958d936a2
原文节选
第十七条（节选）　从事地震安全性评价工作的单位，应当具备国家规定的资质条件。
正向行为及其限定核对
-/
def check_119536dbe657_17 : Rule :=
  ⟨"从事地震安全性评价工作的单位，", .duty, none, "具备", "国家规定的资质条件"⟩
theorem rule_119536dbe657_17 (e : Evidence) :
    review check_119536dbe657_17 e = .fulfilled ∨ review check_119536dbe657_17 e = .exercised ∨
      review check_119536dbe657_17 e = .prohibited ↔ occurred check_119536dbe657_17 e :=
  event_iff check_119536dbe657_17 e
example : tests check_119536dbe657_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287958d936a2
原文节选
第二十二条（节选）　地震灾区的一切单位和个人，必须服从当地人民政府抗震救灾指挥机构的统一指挥和调度，
正向行为及其限定核对
-/
def check_119536dbe657_22 : Rule :=
  ⟨"地震灾区的一切单位和个人，", .duty, none, "服从", "当地人民政府抗震救灾指挥机构的统一指挥和调度"⟩
theorem rule_119536dbe657_22 (e : Evidence) :
    review check_119536dbe657_22 e = .fulfilled ∨ review check_119536dbe657_22 e = .exercised ∨
      review check_119536dbe657_22 e = .prohibited ↔ occurred check_119536dbe657_22 e :=
  event_iff check_119536dbe657_22 e
example : tests check_119536dbe657_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc301f412003e
原文节选
第四条（节选）　教育行政部门、学校应当全面贯彻国家的教育方针，
正向行为及其限定核对
-/
def check_edab4d55ca21_4 : Rule :=
  ⟨"教育行政部门、学校", .duty, (some "全面"), "贯彻", "国家的教育方针"⟩
theorem rule_edab4d55ca21_4 (e : Evidence) :
    review check_edab4d55ca21_4 e = .fulfilled ∨ review check_edab4d55ca21_4 e = .exercised ∨
      review check_edab4d55ca21_4 e = .prohibited ↔ occurred check_edab4d55ca21_4 e :=
  event_iff check_edab4d55ca21_4 e
example : tests check_edab4d55ca21_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《湖南省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc301f412003e
原文节选
第九条（节选）　机关、企业事业单位、城市居民委员会、农村村民委员会，应当支持本单位职工或者辖区内居民做好家庭教育工作。
正向行为及其限定核对
-/
def check_edab4d55ca21_9 : Rule :=
  ⟨"机关、企业事业单位、城市居民委员会、农村村民委员会，", .duty, none, "支持", "本单位职工或者辖区内居民做好家庭教育工作"⟩
theorem rule_edab4d55ca21_9 (e : Evidence) :
    review check_edab4d55ca21_9 e = .fulfilled ∨ review check_edab4d55ca21_9 e = .exercised ∨
      review check_edab4d55ca21_9 e = .prohibited ↔ occurred check_edab4d55ca21_9 e :=
  event_iff check_edab4d55ca21_9 e
example : tests check_edab4d55ca21_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67a7e1d43ce
原文节选
第二十一条（节选）　高等学校的举办者应当保证办学经费的来源，
正向行为及其限定核对
-/
def check_d743c0f69e36_21 : Rule :=
  ⟨"高等学校的举办者", .duty, none, "保证", "办学经费的来源"⟩
theorem rule_d743c0f69e36_21 (e : Evidence) :
    review check_d743c0f69e36_21 e = .fulfilled ∨ review check_d743c0f69e36_21 e = .exercised ∨
      review check_d743c0f69e36_21 e = .prohibited ↔ occurred check_d743c0f69e36_21 e :=
  event_iff check_d743c0f69e36_21 e
example : tests check_d743c0f69e36_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省小型农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288167403aa3
原文节选
第十五条（节选）　县级人民政府水行政主管部门和乡镇水利管理机构应当加强对小型农田水利工程建设的指导和监督，
正向行为及其限定核对
-/
def check_1dfa1eef3b32_15 : Rule :=
  ⟨"县级人民政府水行政主管部门和乡镇水利管理机构", .duty, none, "加强", "对小型农田水利工程建设的指导和监督"⟩
theorem rule_1dfa1eef3b32_15 (e : Evidence) :
    review check_1dfa1eef3b32_15 e = .fulfilled ∨ review check_1dfa1eef3b32_15 e = .exercised ∨
      review check_1dfa1eef3b32_15 e = .prohibited ↔ occurred check_1dfa1eef3b32_15 e :=
  event_iff check_1dfa1eef3b32_15 e
example : tests check_1dfa1eef3b32_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bfaba8e59fb
原文节选
第二十六条（节选）　各级人民政府应当尊重散居少数民族的丧葬习俗，
正向行为及其限定核对
-/
def check_1f3a8252a692_26 : Rule :=
  ⟨"各级人民政府", .duty, none, "尊重", "散居少数民族的丧葬习俗"⟩
theorem rule_1f3a8252a692_26 (e : Evidence) :
    review check_1f3a8252a692_26 e = .fulfilled ∨ review check_1f3a8252a692_26 e = .exercised ∨
      review check_1f3a8252a692_26 e = .prohibited ↔ occurred check_1f3a8252a692_26 e :=
  event_iff check_1f3a8252a692_26 e
example : tests check_1f3a8252a692_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcafead855f2c
原文节选
第五条（节选）　从事测绘活动，应当使用国家规定的测绘基准和测绘系统，
正向行为及其限定核对
-/
def check_9f50402cc913_5 : Rule :=
  ⟨"从事测绘活动，", .duty, none, "使用", "国家规定的测绘基准和测绘系统"⟩
theorem rule_9f50402cc913_5 (e : Evidence) :
    review check_9f50402cc913_5 e = .fulfilled ∨ review check_9f50402cc913_5 e = .exercised ∨
      review check_9f50402cc913_5 e = .prohibited ↔ occurred check_9f50402cc913_5 e :=
  event_iff check_9f50402cc913_5 e
example : tests check_9f50402cc913_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcafead855f2c
原文节选
第二十七条（节选）　互联网地图服务提供者应当使用经依法审核批准的地图，
正向行为及其限定核对
-/
def check_9f50402cc913_27 : Rule :=
  ⟨"互联网地图服务提供者", .duty, none, "使用", "经依法审核批准的地图"⟩
theorem rule_9f50402cc913_27 (e : Evidence) :
    review check_9f50402cc913_27 e = .fulfilled ∨ review check_9f50402cc913_27 e = .exercised ∨
      review check_9f50402cc913_27 e = .prohibited ↔ occurred check_9f50402cc913_27 e :=
  event_iff check_9f50402cc913_27 e
example : tests check_9f50402cc913_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第二十条（节选）　经营者使用的计量、计费的器具、设备，应当符合国家规定并经法定检验、检测机构检定、检验合格。
正向行为及其限定核对
-/
def check_9719d3949c56_20 : Rule :=
  ⟨"经营者使用的计量、计费的器具、设备，", .duty, none, "符合", "国家规定并经法定检验、检测机构检定、检验合格"⟩
theorem rule_9719d3949c56_20 (e : Evidence) :
    review check_9719d3949c56_20 e = .fulfilled ∨ review check_9719d3949c56_20 e = .exercised ∨
      review check_9719d3949c56_20 e = .prohibited ↔ occurred check_9719d3949c56_20 e :=
  event_iff check_9719d3949c56_20 e
example : tests check_9719d3949c56_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第四十五条（节选）　演出业经营者应当保证演出的演员、节目、时间、场地等与预告或者广告宣传一致，
正向行为及其限定核对
-/
def check_9719d3949c56_45 : Rule :=
  ⟨"演出业经营者", .duty, none, "保证", "演出的演员、节目、时间、场地等与预告或者广告宣传一致"⟩
theorem rule_9719d3949c56_45 (e : Evidence) :
    review check_9719d3949c56_45 e = .fulfilled ∨ review check_9719d3949c56_45 e = .exercised ∨
      review check_9719d3949c56_45 e = .prohibited ↔ occurred check_9719d3949c56_45 e :=
  event_iff check_9719d3949c56_45 e
example : tests check_9719d3949c56_45 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省涉案物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc9ff5f15
原文节选
第七条（节选）　从事涉案物价格鉴证的人员应当具备国家规定的相应的专业技术任职条件。
正向行为及其限定核对
-/
def check_1e5077812212_7 : Rule :=
  ⟨"从事涉案物价格鉴证的人员", .duty, none, "具备", "国家规定的相应的专业技术任职条件"⟩
theorem rule_1e5077812212_7 (e : Evidence) :
    review check_1e5077812212_7 e = .fulfilled ∨ review check_1e5077812212_7 e = .exercised ∨
      review check_1e5077812212_7 e = .prohibited ↔ occurred check_1e5077812212_7 e :=
  event_iff check_1e5077812212_7 e
example : tests check_1e5077812212_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第二十条（节选）　业主委员会委员不得委托他人出席业主委员会会议。
禁止行为与对象同案核对
-/
def check_f6cb45b649f8_20 : Rule :=
  ⟨"业主委员会委员", .ban, none, "委托", "他人出席业主委员会会议"⟩
theorem rule_f6cb45b649f8_20 (e : Evidence) :
    review check_f6cb45b649f8_20 e = .fulfilled ∨ review check_f6cb45b649f8_20 e = .exercised ∨
      review check_f6cb45b649f8_20 e = .prohibited ↔ occurred check_f6cb45b649f8_20 e :=
  event_iff check_f6cb45b649f8_20 e
example : tests check_f6cb45b649f8_20 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文节选
第二十六条（节选）　电力企业应当保障电能质量符合国家标准，
正向行为及其限定核对
-/
def check_bde946273f03_26 : Rule :=
  ⟨"电力企业", .duty, none, "保障", "电能质量符合国家标准"⟩
theorem rule_bde946273f03_26 (e : Evidence) :
    review check_bde946273f03_26 e = .fulfilled ∨ review check_bde946273f03_26 e = .exercised ∨
      review check_bde946273f03_26 e = .prohibited ↔ occurred check_bde946273f03_26 e :=
  event_iff check_bde946273f03_26 e
example : tests check_bde946273f03_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文节选
第四十二条（节选）　电力行政主管部门可以委托符合法定条件的、具有管理公共事务职能的事业组织，
可选行为及其限定核对
-/
def check_bde946273f03_42 : Rule :=
  ⟨"电力行政主管部门", .option, none, "委托", "符合法定条件的、具有管理公共事务职能的事业组织"⟩
theorem rule_bde946273f03_42 (e : Evidence) :
    review check_bde946273f03_42 e = .fulfilled ∨ review check_bde946273f03_42 e = .exercised ∨
      review check_bde946273f03_42 e = .prohibited ↔ occurred check_bde946273f03_42 e :=
  event_iff check_bde946273f03_42 e
example : tests check_bde946273f03_42 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《湖南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd248eb052e3
原文节选
第二十二条（节选）　矛盾纠纷预防化解责任主体应当加强内部监督，
正向行为及其限定核对
-/
def check_5972eb4140d5_22 : Rule :=
  ⟨"矛盾纠纷预防化解责任主体", .duty, none, "加强", "内部监督"⟩
theorem rule_5972eb4140d5_22 (e : Evidence) :
    review check_5972eb4140d5_22 e = .fulfilled ∨ review check_5972eb4140d5_22 e = .exercised ∨
      review check_5972eb4140d5_22 e = .prohibited ↔ occurred check_5972eb4140d5_22 e :=
  event_iff check_5972eb4140d5_22 e
example : tests check_5972eb4140d5_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文节选
第三十四条（节选）　勘查、开采矿产资源必须保护环境和土地，
正向行为及其限定核对
-/
def check_f909db27834b_34 : Rule :=
  ⟨"勘查、开采矿产资源", .duty, none, "保护", "环境和土地"⟩
theorem rule_f909db27834b_34 (e : Evidence) :
    review check_f909db27834b_34 e = .fulfilled ∨ review check_f909db27834b_34 e = .exercised ∨
      review check_f909db27834b_34 e = .prohibited ↔ occurred check_f909db27834b_34 e :=
  event_iff check_f909db27834b_34 e
example : tests check_f909db27834b_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181f6c410895ca3
原文节选
第十二条（节选）　财政资助的社会科学研究项目承担者,应当结合研究成果开展社会科学普及活动。
正向行为及其限定核对
-/
def check_2944a0f4e6bb_12 : Rule :=
  ⟨"财政资助的社会科学研究项目承担者,", .duty, none, "结合", "研究成果开展社会科学普及活动"⟩
theorem rule_2944a0f4e6bb_12 (e : Evidence) :
    review check_2944a0f4e6bb_12 e = .fulfilled ∨ review check_2944a0f4e6bb_12 e = .exercised ∨
      review check_2944a0f4e6bb_12 e = .prohibited ↔ occurred check_2944a0f4e6bb_12 e :=
  event_iff check_2944a0f4e6bb_12 e
example : tests check_2944a0f4e6bb_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d619e5ea7
原文节选
第二十三条（节选）　耕地开垦单位或者个人，应当利用剥离的耕作层土壤改良新开垦耕地的质量。
正向行为及其限定核对
-/
def check_76716ab7445e_23 : Rule :=
  ⟨"耕地开垦单位或者个人，", .duty, none, "利用", "剥离的耕作层土壤改良新开垦耕地的质量"⟩
theorem rule_76716ab7445e_23 (e : Evidence) :
    review check_76716ab7445e_23 e = .fulfilled ∨ review check_76716ab7445e_23 e = .exercised ∨
      review check_76716ab7445e_23 e = .prohibited ↔ occurred check_76716ab7445e_23 e :=
  event_iff check_76716ab7445e_23 e
example : tests check_76716ab7445e_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c2f71e606f
原文节选
第十四条（节选）　自治州、设区的市人民政府或者省有关行政主管部门申请设立行政事业性收费项目、核定收费标准，应当严格履行申报程序，
正向行为及其限定核对
-/
def check_0e36a742b807_14 : Rule :=
  ⟨"自治州、设区的市人民政府或者省有关行政主管部门申请设立行政事业性收费项目、核定收费标准，", .duty, (some "严格"), "履行", "申报程序"⟩
theorem rule_0e36a742b807_14 (e : Evidence) :
    review check_0e36a742b807_14 e = .fulfilled ∨ review check_0e36a742b807_14 e = .exercised ∨
      review check_0e36a742b807_14 e = .prohibited ↔ occurred check_0e36a742b807_14 e :=
  event_iff check_0e36a742b807_14 e
example : tests check_0e36a742b807_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《湖南省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe3e58f5e61
原文节选
第十三条（节选）　财政监督可以采取日常监督、专项检查等方式。
可选行为及其限定核对
-/
def check_08176057a61a_13 : Rule :=
  ⟨"财政监督", .option, none, "采取", "日常监督、专项检查等方式"⟩
theorem rule_08176057a61a_13 (e : Evidence) :
    review check_08176057a61a_13 e = .fulfilled ∨ review check_08176057a61a_13 e = .exercised ∨
      review check_08176057a61a_13 e = .prohibited ↔ occurred check_08176057a61a_13 e :=
  event_iff check_08176057a61a_13 e
example : tests check_08176057a61a_13 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文节选
第四十条（节选）　通信业务经营者应当加强通信设施的维护和管理，
正向行为及其限定核对
-/
def check_7fc5fe70fe96_40 : Rule :=
  ⟨"通信业务经营者", .duty, none, "加强", "通信设施的维护和管理"⟩
theorem rule_7fc5fe70fe96_40 (e : Evidence) :
    review check_7fc5fe70fe96_40 e = .fulfilled ∨ review check_7fc5fe70fe96_40 e = .exercised ∨
      review check_7fc5fe70fe96_40 e = .prohibited ↔ occurred check_7fc5fe70fe96_40 e :=
  event_iff check_7fc5fe70fe96_40 e
example : tests check_7fc5fe70fe96_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第四十五条（节选）　信封、明信片、信报箱、邮件包装箱的生产，应当符合国家标准或者行业标准，
正向行为及其限定核对
-/
def check_02f218506635_45 : Rule :=
  ⟨"信封、明信片、信报箱、邮件包装箱的生产，", .duty, none, "符合", "国家标准或者行业标准"⟩
theorem rule_02f218506635_45 (e : Evidence) :
    review check_02f218506635_45 e = .fulfilled ∨ review check_02f218506635_45 e = .exercised ∨
      review check_02f218506635_45 e = .prohibited ↔ occurred check_02f218506635_45 e :=
  event_iff check_02f218506635_45 e
example : tests check_02f218506635_45 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05c1033336969
原文节选
第九条（节选）　住房城乡建设部门或者城市管理部门应当加强铁路沿线房屋建筑和市政基础设施工程、城市道路与铁路交汇工程建设的管理，
正向行为及其限定核对
-/
def check_ae299a7a036a_9 : Rule :=
  ⟨"住房城乡建设部门或者城市管理部门", .duty, none, "加强", "铁路沿线房屋建筑和市政基础设施工程、城市道路与铁路交汇工程建设的管理"⟩
theorem rule_ae299a7a036a_9 (e : Evidence) :
    review check_ae299a7a036a_9 e = .fulfilled ∨ review check_ae299a7a036a_9 e = .exercised ∨
      review check_ae299a7a036a_9 e = .prohibited ↔ occurred check_ae299a7a036a_9 e :=
  event_iff check_ae299a7a036a_9 e
example : tests check_ae299a7a036a_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖南省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84ec580e309c
原文节选
第十四条（节选）　气象主管机构进行资质认定、设计审核和竣工验收等行政许可事项，不得收取任何费用。
禁止行为与对象同案核对
-/
def check_b42ffe59787e_14 : Rule :=
  ⟨"气象主管机构进行资质认定、设计审核和竣工验收等行政许可事项，", .ban, none, "收取", "任何费用"⟩
theorem rule_b42ffe59787e_14 (e : Evidence) :
    review check_b42ffe59787e_14 e = .fulfilled ∨ review check_b42ffe59787e_14 e = .exercised ∨
      review check_b42ffe59787e_14 e = .prohibited ↔ occurred check_b42ffe59787e_14 e :=
  event_iff check_b42ffe59787e_14 e
example : tests check_b42ffe59787e_14 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
