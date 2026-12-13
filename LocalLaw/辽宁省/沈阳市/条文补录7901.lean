import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文节选
第二十四条（节选）　职工符合下列情形之一的，可以提取职工住房公积金账户内的存储余额：（一）购买、建造、翻建、大修自住住房的；（二）离休、退休的；（三）完全丧失劳动能力，并与单位终止劳动关系的；（四）出境定居的；（五）偿还所购自住住房贷款本息的；（六）户口迁出本市，并与单位终止劳动关系的；（七）非本市常住户口或本市农业户口的职工，与单位终止劳动关系的；（八）与单位终止劳动关系，住房公积金转入管理中心指定的账户集中封存满2年仍未重新就业的。
择一事由和适用性核对
-/
def check_6ea5e7686920_24 : Rule :=
  ⟨"职工符合下列情形之一的，可以提取职工住房公积金账户内的存储余额：", .trigger, "购买、建造、翻建、大修自住住房的", "离休、退休的", ["完全丧失劳动能力，并与单位终止劳动关系的",
   "出境定居的",
   "偿还所购自住住房贷款本息的",
   "户口迁出本市，并与单位终止劳动关系的",
   "非本市常住户口或本市农业户口的职工，与单位终止劳动关系的",
   "与单位终止劳动关系，住房公积金转入管理中心指定的账户集中封存满2年仍未重新就业的"]⟩
theorem rule_6ea5e7686920_24 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_6ea5e7686920_24 s xs = hit check_6ea5e7686920_24.mode ↔
      s = .yes ∧ xs.length = count check_6ea5e7686920_24 ∧ witness check_6ea5e7686920_24.mode ∈ xs :=
  hit_iff check_6ea5e7686920_24 s xs
example : tests check_6ea5e7686920_24 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第五十八条（节选）　地方性法规有以下情况之一的，由常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用地方性法规依据的。
择一事由和适用性核对
-/
def check_cbc36c1f145c_58 : Rule :=
  ⟨"地方性法规有以下情况之一的，由常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用地方性法规依据的", []⟩
theorem rule_cbc36c1f145c_58 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_cbc36c1f145c_58 s xs = hit check_cbc36c1f145c_58.mode ↔
      s = .yes ∧ xs.length = count check_cbc36c1f145c_58 ∧ witness check_cbc36c1f145c_58.mode ∈ xs :=
  hit_iff check_cbc36c1f145c_58 s xs
example : tests check_cbc36c1f145c_58 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第十九条（节选）　禁止下列损害公共汽车客运设施或者影响其正常运行的行为:（一）损坏公共汽车客运设施；（二）擅自关闭、拆除公共汽车客运设施或者改变公共汽车客运设施用途；（三）在公共汽车客运车站前后三十米路段内停放非公共交通车辆、设置摊点、堆放物品等；（四）遮盖、涂改、污损、毁坏或者擅自迁移、拆除公共汽车客运站牌；（五）其他影响公共汽车客运设施正常、安全使用的行为。
逐项禁止与行为发生核对
-/
def check_d2495461dbe2_19 : Rule :=
  ⟨"禁止下列损害公共汽车客运设施或者影响其正常运行的行为:", .ban, "损坏公共汽车客运设施", "擅自关闭、拆除公共汽车客运设施或者改变公共汽车客运设施用途", ["在公共汽车客运车站前后三十米路段内停放非公共交通车辆、设置摊点、堆放物品等",
   "遮盖、涂改、污损、毁坏或者擅自迁移、拆除公共汽车客运站牌",
   "其他影响公共汽车客运设施正常、安全使用的行为"]⟩
theorem rule_d2495461dbe2_19 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_d2495461dbe2_19 s xs = hit check_d2495461dbe2_19.mode ↔
      s = .yes ∧ xs.length = count check_d2495461dbe2_19 ∧ witness check_d2495461dbe2_19.mode ∈ xs :=
  hit_iff check_d2495461dbe2_19 s xs
example : tests check_d2495461dbe2_19 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第三十一条（节选）　经批准临时占用城市道路的，须遵守下列规定：（一）不得擅自改动、损坏道路设施；（二）不得擅自转让、转借、出租占用面积；（三）不得擅自移动或者扩大占用范围；（四）占用期满，须对所占道路进行清理，经验收合格后，办理终止占道手续；（五）需要改变占用位置、面积或者延长时间的，应当提前办理变更审批手续。
逐项履行和适用性核对
-/
def check_986a460e49dd_31 : Rule :=
  ⟨"经批准临时占用城市道路的，须遵守下列规定：", .joint, "不得擅自改动、损坏道路设施", "不得擅自转让、转借、出租占用面积", ["不得擅自移动或者扩大占用范围",
   "占用期满，须对所占道路进行清理，经验收合格后，办理终止占道手续",
   "需要改变占用位置、面积或者延长时间的，应当提前办理变更审批手续"]⟩
theorem rule_986a460e49dd_31 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_986a460e49dd_31 s xs = hit check_986a460e49dd_31.mode ↔
      s = .yes ∧ xs.length = count check_986a460e49dd_31 ∧ witness check_986a460e49dd_31.mode ∈ xs :=
  hit_iff check_986a460e49dd_31 s xs
example : tests check_986a460e49dd_31 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第三十三条（节选）　经批准临时挖掘城市道路的，须遵守下列规定：（一）按审批范围、期限施工，并及时进行工程验交；（二）施工现场必须设置明显警示标志和安全围挡；（三）地下顶进、掏洞作业不得超挖土方；（四）不得损坏其它道路设施；（五）横断挖掘和路口挖掘，必须遵守夜间施工、分段施工、连续施工的规则；（六）施工中必须保护好依附于城市道路的各种管线、杆线，不得擅自移动；（七）及时清运残土、杂物；（八）工程需要延期或者超挖面积的，应当提前办理有关审批手续。
逐项履行和适用性核对
-/
def check_986a460e49dd_33 : Rule :=
  ⟨"经批准临时挖掘城市道路的，须遵守下列规定：", .joint, "按审批范围、期限施工，并及时进行工程验交", "施工现场必须设置明显警示标志和安全围挡", ["地下顶进、掏洞作业不得超挖土方",
   "不得损坏其它道路设施",
   "横断挖掘和路口挖掘，必须遵守夜间施工、分段施工、连续施工的规则",
   "施工中必须保护好依附于城市道路的各种管线、杆线，不得擅自移动",
   "及时清运残土、杂物",
   "工程需要延期或者超挖面积的，应当提前办理有关审批手续"]⟩
theorem rule_986a460e49dd_33 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_986a460e49dd_33 s xs = hit check_986a460e49dd_33.mode ↔
      s = .yes ∧ xs.length = count check_986a460e49dd_33 ∧ witness check_986a460e49dd_33.mode ∈ xs :=
  hit_iff check_986a460e49dd_33 s xs
example : tests check_986a460e49dd_33 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文节选
第九条（节选）　公民应当维护公共环境卫生，遵守下列规定：（一）养成健康生活习惯，不在禁止吸烟的场所吸烟；（二）爱护公共环境，不随地吐痰、便溺，不违反规定丢弃果皮、纸屑、烟头、口香糖等垃圾；（三）携犬出户采取必要的卫生措施，及时清理犬便；（四）维护公共场所和公共设施整洁，不违反规定涂写、刻划、张贴；（五）移风易俗，文明祭祀，不焚烧冥纸、冥钞和在出殡途中抛撒纸钱、纸花；（六）其他维护公共环境卫生的规定。
逐项履行和适用性核对
-/
def check_4d4d502c67ce_9 : Rule :=
  ⟨"公民应当维护公共环境卫生，遵守下列规定：", .joint, "养成健康生活习惯，不在禁止吸烟的场所吸烟", "爱护公共环境，不随地吐痰、便溺，不违反规定丢弃果皮、纸屑、烟头、口香糖等垃圾", ["携犬出户采取必要的卫生措施，及时清理犬便",
   "维护公共场所和公共设施整洁，不违反规定涂写、刻划、张贴",
   "移风易俗，文明祭祀，不焚烧冥纸、冥钞和在出殡途中抛撒纸钱、纸花",
   "其他维护公共环境卫生的规定"]⟩
theorem rule_4d4d502c67ce_9 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_4d4d502c67ce_9 s xs = hit check_4d4d502c67ce_9.mode ↔
      s = .yes ∧ xs.length = count check_4d4d502c67ce_9 ∧ witness check_4d4d502c67ce_9.mode ∈ xs :=
  hit_iff check_4d4d502c67ce_9 s xs
example : tests check_4d4d502c67ce_9 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文节选
第十一条（节选）　公民应当维护道路交通秩序，遵守下列规定：（一）驾驶机动车礼让通过斑马线的行人，不违反规定变道、穿插、超车、使用灯光和鸣笛；（二）驾驶非机动车按照交通信号指示通行，不违反规定进入机动车道、人行道行驶；（三）行走时按照交通信号指示通行，不违反规定横穿道路、翻越交通护栏；（四）驾驶和乘坐机动车时，不向车外抛撒物品；（五）按照规定地点停放互联网租赁自行车，不妨碍、影响其他车辆和行人通行；（六）其他维护道路交通秩序的规定。
逐项履行和适用性核对
-/
def check_4d4d502c67ce_11 : Rule :=
  ⟨"公民应当维护道路交通秩序，遵守下列规定：", .joint, "驾驶机动车礼让通过斑马线的行人，不违反规定变道、穿插、超车、使用灯光和鸣笛", "驾驶非机动车按照交通信号指示通行，不违反规定进入机动车道、人行道行驶", ["行走时按照交通信号指示通行，不违反规定横穿道路、翻越交通护栏",
   "驾驶和乘坐机动车时，不向车外抛撒物品",
   "按照规定地点停放互联网租赁自行车，不妨碍、影响其他车辆和行人通行",
   "其他维护道路交通秩序的规定"]⟩
theorem rule_4d4d502c67ce_11 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_4d4d502c67ce_11 s xs = hit check_4d4d502c67ce_11.mode ↔
      s = .yes ∧ xs.length = count check_4d4d502c67ce_11 ∧ witness check_4d4d502c67ce_11.mode ∈ xs :=
  hit_iff check_4d4d502c67ce_11 s xs
example : tests check_4d4d502c67ce_11 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文节选
第十二条（节选）　公民应当维护社区管理秩序，遵守下列规定：（一）不违反规定在楼道等公共空间内堆放杂物；（二）不违反规定饲养家禽、家畜和宠物；（三）不从建筑物、构筑物内向外抛撒物品；（四）不违反规定搭建建筑物或者构筑物；（五）不违反规定进行房屋装饰装修，妨碍、影响他人正常生活、学习和工作；（六）其他维护社区管理秩序的规定。
逐项履行和适用性核对
-/
def check_4d4d502c67ce_12 : Rule :=
  ⟨"公民应当维护社区管理秩序，遵守下列规定：", .joint, "不违反规定在楼道等公共空间内堆放杂物", "不违反规定饲养家禽、家畜和宠物", ["不从建筑物、构筑物内向外抛撒物品",
   "不违反规定搭建建筑物或者构筑物",
   "不违反规定进行房屋装饰装修，妨碍、影响他人正常生活、学习和工作",
   "其他维护社区管理秩序的规定"]⟩
theorem rule_4d4d502c67ce_12 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_4d4d502c67ce_12 s xs = hit check_4d4d502c67ce_12.mode ↔
      s = .yes ∧ xs.length = count check_4d4d502c67ce_12 ∧ witness check_4d4d502c67ce_12.mode ∈ xs :=
  hit_iff check_4d4d502c67ce_12 s xs
example : tests check_4d4d502c67ce_12 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《沈阳市林地建设保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0ad08e0b61c6b
原文节选
第二十一条（节选）　林地的所有者和使用者应当保护和合理利用林地，不得有下列改变林地用途的行为：（一）未从事林业生产经营活动，造成林地荒芜、闲置；（二）违反规定在林地内从事挖塘、盖大棚、养殖等非林生产经营活动；（三）违反规定在林地内建设建筑物；（四）违反规定在林地内种植农作物；（五）其他非法改变林地用途的行为。
逐项禁止与行为发生核对
-/
def check_ea5a2d1917e1_21 : Rule :=
  ⟨"林地的所有者和使用者应当保护和合理利用林地，不得有下列改变林地用途的行为：", .ban, "未从事林业生产经营活动，造成林地荒芜、闲置", "违反规定在林地内从事挖塘、盖大棚、养殖等非林生产经营活动", ["违反规定在林地内建设建筑物",
   "违反规定在林地内种植农作物",
   "其他非法改变林地用途的行为"]⟩
theorem rule_ea5a2d1917e1_21 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_ea5a2d1917e1_21 s xs = hit check_ea5a2d1917e1_21.mode ↔
      s = .yes ∧ xs.length = count check_ea5a2d1917e1_21 ∧ witness check_ea5a2d1917e1_21.mode ∈ xs :=
  hit_iff check_ea5a2d1917e1_21 s xs
example : tests check_ea5a2d1917e1_21 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文节选
第十九条（节选）　符合下列条件之一的，街道办事处、乡镇人民政府应当会同区、县（市）房产主管部门组织成立首次业主大会会议筹备组、召开首次业主大会会议：（一）交付的专有部分面积超过建筑物总面积百分之五十的；（二）交付的房屋户数达到总户数百分之五十的；（三）自交付首位业主之日起满二年且已交付户数比例达到百分之三十的。
择一事由和适用性核对
-/
def check_81d0ef21968e_19 : Rule :=
  ⟨"符合下列条件之一的，街道办事处、乡镇人民政府应当会同区、县（市）房产主管部门组织成立首次业主大会会议筹备组、召开首次业主大会会议：", .trigger, "交付的专有部分面积超过建筑物总面积百分之五十的", "交付的房屋户数达到总户数百分之五十的", ["自交付首位业主之日起满二年且已交付户数比例达到百分之三十的"]⟩
theorem rule_81d0ef21968e_19 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_81d0ef21968e_19 s xs = hit check_81d0ef21968e_19.mode ↔
      s = .yes ∧ xs.length = count check_81d0ef21968e_19 ∧ witness check_81d0ef21968e_19.mode ∈ xs :=
  hit_iff check_81d0ef21968e_19 s xs
example : tests check_81d0ef21968e_19 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
