import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第三十九条（节选）　历史城区的建设活动应当符合保护规划的要求，并遵守下列规定：（一）不得新增工业、仓储用地；（二）不得新建架空线路；（三）不得违反规划新建、改建、扩建建筑物、构筑物；（四）建筑物、构筑物的风格、色彩与历史城区风貌相协调，传统民居、店铺修旧如旧，保持原貌；（五）广场、人行道、历史街巷的地面铺装采用体现历史城区风貌的建筑材料及形式。
逐项履行和适用性核对
-/
def check_d27836e9ba4b_39 : Rule :=
  ⟨"历史城区的建设活动应当符合保护规划的要求，并遵守下列规定：", .joint, "不得新增工业、仓储用地", "不得新建架空线路", ["不得违反规划新建、改建、扩建建筑物、构筑物",
   "建筑物、构筑物的风格、色彩与历史城区风貌相协调，传统民居、店铺修旧如旧，保持原貌",
   "广场、人行道、历史街巷的地面铺装采用体现历史城区风貌的建筑材料及形式"]⟩
theorem rule_d27836e9ba4b_39 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_d27836e9ba4b_39 s xs = hit check_d27836e9ba4b_39.mode ↔
      s = .yes ∧ xs.length = count check_d27836e9ba4b_39 ∧ witness check_d27836e9ba4b_39.mode ∈ xs :=
  hit_iff check_d27836e9ba4b_39 s xs
example : tests check_d27836e9ba4b_39 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《西安市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf3943a55
原文节选
第二十三条（节选）　发生学生伤害事故，可以通过以下方式解决：（一）当事人双方协商；（二）当事人双方自愿，可以书面申请教育行政部门调解；（三）协商、调解不成的或者达成协议后当事人反悔的，可以提起诉讼；（四）直接提起诉讼。
逐项可选行为核对
-/
def check_143a44566586_23 : Rule :=
  ⟨"发生学生伤害事故，可以通过以下方式解决：", .option, "当事人双方协商", "当事人双方自愿，可以书面申请教育行政部门调解", ["协商、调解不成的或者达成协议后当事人反悔的，可以提起诉讼",
   "直接提起诉讼"]⟩
theorem rule_143a44566586_23 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_143a44566586_23 s xs = hit check_143a44566586_23.mode ↔
      s = .yes ∧ xs.length = count check_143a44566586_23 ∧ witness check_143a44566586_23.mode ∈ xs :=
  hit_iff check_143a44566586_23 s xs
example : tests check_143a44566586_23 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《西安市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79add58a5ca3
原文节选
第十九条（节选）　体育活动消费者的合法权益受法律保护，并享有下列权利：（一）自主选择体育活动项目；（二）要求体育活动的经营者按照承诺提供服务；（三）人身、财产安全不受损害；（四）人格尊严、民族风俗习惯受到尊重；（五）法律、法规规定的其他权利。
逐项权利行使核对
-/
def check_70f79fc066e5_19 : Rule :=
  ⟨"体育活动消费者的合法权益受法律保护，并享有下列权利：", .right, "自主选择体育活动项目", "要求体育活动的经营者按照承诺提供服务", ["人身、财产安全不受损害",
   "人格尊严、民族风俗习惯受到尊重",
   "法律、法规规定的其他权利"]⟩
theorem rule_70f79fc066e5_19 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_70f79fc066e5_19 s xs = hit check_70f79fc066e5_19.mode ↔
      s = .yes ∧ xs.length = count check_70f79fc066e5_19 ∧ witness check_70f79fc066e5_19.mode ∈ xs :=
  hit_iff check_70f79fc066e5_19 s xs
example : tests check_70f79fc066e5_19 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

/- 《西安市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79add58a5ca3
原文节选
第二十条（节选）　消费者与体育活动的经营者发生纠纷，可以通过下列途径解决：（一）由当事人双方协商解决；（二）申请消费者协会调解；（三）向体育行政主管部门申诉；（四）向人民法院提起诉讼。
逐项可选行为核对
-/
def check_70f79fc066e5_20 : Rule :=
  ⟨"消费者与体育活动的经营者发生纠纷，可以通过下列途径解决：", .option, "由当事人双方协商解决", "申请消费者协会调解", ["向体育行政主管部门申诉",
   "向人民法院提起诉讼"]⟩
theorem rule_70f79fc066e5_20 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_70f79fc066e5_20 s xs = hit check_70f79fc066e5_20.mode ↔
      s = .yes ∧ xs.length = count check_70f79fc066e5_20 ∧ witness check_70f79fc066e5_20.mode ∈ xs :=
  hit_iff check_70f79fc066e5_20 s xs
example : tests check_70f79fc066e5_20 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第三十八条（节选）　用户应当爱护供水设施，及时缴纳水费，并遵守下列规定：（一）不得擅自向其他单位和个人转供水；（二）不得在与城市公共供水管道直接相连的管道上装泵抽水；（三）不得阻碍城市公共供水企业在城市公共供水管道上发展新用户。
逐项履行和适用性核对
-/
def check_ae05c865e4a8_38 : Rule :=
  ⟨"用户应当爱护供水设施，及时缴纳水费，并遵守下列规定：", .joint, "不得擅自向其他单位和个人转供水", "不得在与城市公共供水管道直接相连的管道上装泵抽水", ["不得阻碍城市公共供水企业在城市公共供水管道上发展新用户"]⟩
theorem rule_ae05c865e4a8_38 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_ae05c865e4a8_38 s xs = hit check_ae05c865e4a8_38.mode ↔
      s = .yes ∧ xs.length = count check_ae05c865e4a8_38 ∧ witness check_ae05c865e4a8_38.mode ∈ xs :=
  hit_iff check_ae05c865e4a8_38 s xs
example : tests check_ae05c865e4a8_38 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第三十二条（节选）　城市道路保洁作业，应当达到本市市容环境卫生作业质量标准，并符合下列防尘要求：（一）气温高于零摄氏度的非雨雪天气，市区主要道路适当增加洒水、喷雾次数；（二）城市主干道路、高架道路应当实行机械化吸尘式清扫，其他道路逐步推广机械化吸尘式清扫；（三）采用人工方式清扫的，应当采取有效的抑尘措施，低尘作业。
逐项履行和适用性核对
-/
def check_725e4391ea74_32 : Rule :=
  ⟨"城市道路保洁作业，应当达到本市市容环境卫生作业质量标准，并符合下列防尘要求：", .joint, "气温高于零摄氏度的非雨雪天气，市区主要道路适当增加洒水、喷雾次数", "城市主干道路、高架道路应当实行机械化吸尘式清扫，其他道路逐步推广机械化吸尘式清扫", ["采用人工方式清扫的，应当采取有效的抑尘措施，低尘作业"]⟩
theorem rule_725e4391ea74_32 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_725e4391ea74_32 s xs = hit check_725e4391ea74_32.mode ↔
      s = .yes ∧ xs.length = count check_725e4391ea74_32 ∧ witness check_725e4391ea74_32.mode ∈ xs :=
  hit_iff check_725e4391ea74_32 s xs
example : tests check_725e4391ea74_32 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第十二条（节选）　公民应当爱护公共环境卫生，自觉遵守下列规定：（一）不随地吐痰、便溺；（二）不乱扔瓜果皮、包装物、纸屑、烟头、口香糖等废弃物；（三）不乱倒垃圾、污水、粪便，不乱弃动物尸体；（四）不在露天场所和垃圾收集容器内焚烧树叶、垃圾或者其他废弃物；（五）不乱涂、乱画、乱刻；（六）不损坏公共环境卫生设施，不攀折花草树木；（七）不随意张贴（喷涂）广告、散发传单。
逐项履行和适用性核对
-/
def check_b941546247ee_12 : Rule :=
  ⟨"公民应当爱护公共环境卫生，自觉遵守下列规定：", .joint, "不随地吐痰、便溺", "不乱扔瓜果皮、包装物、纸屑、烟头、口香糖等废弃物", ["不乱倒垃圾、污水、粪便，不乱弃动物尸体",
   "不在露天场所和垃圾收集容器内焚烧树叶、垃圾或者其他废弃物",
   "不乱涂、乱画、乱刻",
   "不损坏公共环境卫生设施，不攀折花草树木",
   "不随意张贴（喷涂）广告、散发传单"]⟩
theorem rule_b941546247ee_12 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b941546247ee_12 s xs = hit check_b941546247ee_12.mode ↔
      s = .yes ∧ xs.length = count check_b941546247ee_12 ∧ witness check_b941546247ee_12.mode ∈ xs :=
  hit_iff check_b941546247ee_12 s xs
example : tests check_b941546247ee_12 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第十五条（节选）　公民应当文明旅游，自觉遵守下列规定：（一）尊重当地历史文化风貌、风俗习惯、文化传统和宗教信仰；（二）保护英雄烈士纪念设施，不从事有损纪念英雄烈士环境和氛围的活动；（三）爱护文物古迹，不在文物古迹上刻划、涂画、张贴，不攀爬、触摸文物，拍照摄像遵守规定；（四）服从景区景点管理，爱护景区景点公共设施；（五）其他旅游文明行为规范。
逐项履行和适用性核对
-/
def check_b941546247ee_15 : Rule :=
  ⟨"公民应当文明旅游，自觉遵守下列规定：", .joint, "尊重当地历史文化风貌、风俗习惯、文化传统和宗教信仰", "保护英雄烈士纪念设施，不从事有损纪念英雄烈士环境和氛围的活动", ["爱护文物古迹，不在文物古迹上刻划、涂画、张贴，不攀爬、触摸文物，拍照摄像遵守规定",
   "服从景区景点管理，爱护景区景点公共设施",
   "其他旅游文明行为规范"]⟩
theorem rule_b941546247ee_15 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b941546247ee_15 s xs = hit check_b941546247ee_15.mode ↔
      s = .yes ∧ xs.length = count check_b941546247ee_15 ∧ witness check_b941546247ee_15.mode ∈ xs :=
  hit_iff check_b941546247ee_15 s xs
example : tests check_b941546247ee_15 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第二十二条（节选）　整体迁移村庄或者在村镇集体土地上进行基础设施、公共设施、企业生产经营性设施建设的，应当在办理土地使用手续后，向区县住房建设行政主管部门申请办理施工许可证，并提供下列材料：（一）规划批准文件；（二）用地批准文件；（三）项目设计图纸等有关资料；（四）施工企业的资质证书；（五）法律法规规定需要提供的其他材料。
逐项履行和适用性核对
-/
def check_d93acc19c5bc_22 : Rule :=
  ⟨"整体迁移村庄或者在村镇集体土地上进行基础设施、公共设施、企业生产经营性设施建设的，应当在办理土地使用手续后，向区县住房建设行政主管部门申请办理施工许可证，并提供下列材料：", .joint, "规划批准文件", "用地批准文件", ["项目设计图纸等有关资料",
   "施工企业的资质证书",
   "法律法规规定需要提供的其他材料"]⟩
theorem rule_d93acc19c5bc_22 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_d93acc19c5bc_22 s xs = hit check_d93acc19c5bc_22.mode ↔
      s = .yes ∧ xs.length = count check_d93acc19c5bc_22 ∧ witness check_d93acc19c5bc_22.mode ∈ xs :=
  hit_iff check_d93acc19c5bc_22 s xs
example : tests check_d93acc19c5bc_22 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《西安市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a53ee8521e
原文节选
第八条（节选）　《价格鉴证委托书》应载明以下内容：（一）价格鉴证的理由和要求；（二）涉案物品的名称、牌号、规格、数量等；（三）涉案物品的来源、购置时间及案件当事人取得涉案物品的时间和地点等情况；（四）其他需要明确的事项。
逐项履行和适用性核对
-/
def check_c82fa09f88f7_8 : Rule :=
  ⟨"《价格鉴证委托书》应载明以下内容：", .joint, "价格鉴证的理由和要求", "涉案物品的名称、牌号、规格、数量等", ["涉案物品的来源、购置时间及案件当事人取得涉案物品的时间和地点等情况",
   "其他需要明确的事项"]⟩
theorem rule_c82fa09f88f7_8 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_c82fa09f88f7_8 s xs = hit check_c82fa09f88f7_8.mode ↔
      s = .yes ∧ xs.length = count check_c82fa09f88f7_8 ∧ witness check_c82fa09f88f7_8.mode ∈ xs :=
  hit_iff check_c82fa09f88f7_8 s xs
example : tests check_c82fa09f88f7_8 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《西安市经纪人条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7997aea755e9
原文节选
第八条（节选）　个体经纪人应具备下列条件：（一）具有完全民事行为能力；（二）有诚实可靠的信誉；（三）熟悉有关法律、法规；（四）掌握所从事经纪活动的业务知识。
逐项履行和适用性核对
-/
def check_4aaf1f404228_8 : Rule :=
  ⟨"个体经纪人应具备下列条件：", .joint, "具有完全民事行为能力", "有诚实可靠的信誉", ["熟悉有关法律、法规",
   "掌握所从事经纪活动的业务知识"]⟩
theorem rule_4aaf1f404228_8 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_4aaf1f404228_8 s xs = hit check_4aaf1f404228_8.mode ↔
      s = .yes ∧ xs.length = count check_4aaf1f404228_8 ∧ witness check_4aaf1f404228_8.mode ∈ xs :=
  hit_iff check_4aaf1f404228_8 s xs
example : tests check_4aaf1f404228_8 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《西安市经纪人条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7997aea755e9
原文节选
第十六条（节选）　经纪合同或经纪条款应载明下列事项：（一）委托人和经纪人名称、住所；（二）委托事项、期限和要求；（三）佣金数额、支付方式和时间；（四）定金、经纪活动费用的数额及支付方式和时间；（五）违约责任；（六）纠纷的解决方式；（七）双方约定的其他事项。
逐项履行和适用性核对
-/
def check_4aaf1f404228_16 : Rule :=
  ⟨"经纪合同或经纪条款应载明下列事项：", .joint, "委托人和经纪人名称、住所", "委托事项、期限和要求", ["佣金数额、支付方式和时间",
   "定金、经纪活动费用的数额及支付方式和时间",
   "违约责任",
   "纠纷的解决方式",
   "双方约定的其他事项"]⟩
theorem rule_4aaf1f404228_16 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_4aaf1f404228_16 s xs = hit check_4aaf1f404228_16.mode ↔
      s = .yes ∧ xs.length = count check_4aaf1f404228_16 ∧ witness check_4aaf1f404228_16.mode ∈ xs :=
  hit_iff check_4aaf1f404228_16 s xs
example : tests check_4aaf1f404228_16 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
