import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第四十一条（节选）　市人民代表大会和市人民代表大会常务委员会制定的地方性法规，有以下情况之一的，由市人民代表大会常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用地方性法规依据的。
择一事由和适用性核对
-/
def check_96651660d287_41 : Rule :=
  ⟨"市人民代表大会和市人民代表大会常务委员会制定的地方性法规，有以下情况之一的，由市人民代表大会常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用地方性法规依据的", []⟩
theorem rule_96651660d287_41 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_96651660d287_41 s xs = hit check_96651660d287_41.mode ↔
      s = .yes ∧ xs.length = count check_96651660d287_41 ∧ witness check_96651660d287_41.mode ∈ xs :=
  hit_iff check_96651660d287_41 s xs
example : tests check_96651660d287_41 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《大同市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768e7c24b31daf
原文节选
第九条（节选）　公民应当维护公共环境，遵守下列规定：（一）不随地丢弃垃圾；（二）携犬出户及时清理犬便；（三）维护公共场所整洁，不违反规定涂写、刻划、张贴、喷涂；（四）爱护公共场所花草树木，不采摘花果、攀折树木、损坏绿地；（五）保持公厕卫生，文明如厕；（六）法律法规的其他有关规定。
逐项履行和适用性核对
-/
def check_bfb042dda410_9 : Rule :=
  ⟨"公民应当维护公共环境，遵守下列规定：", .joint, "不随地丢弃垃圾", "携犬出户及时清理犬便", ["维护公共场所整洁，不违反规定涂写、刻划、张贴、喷涂",
   "爱护公共场所花草树木，不采摘花果、攀折树木、损坏绿地",
   "保持公厕卫生，文明如厕",
   "法律法规的其他有关规定"]⟩
theorem rule_bfb042dda410_9 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_bfb042dda410_9 s xs = hit check_bfb042dda410_9.mode ↔
      s = .yes ∧ xs.length = count check_bfb042dda410_9 ∧ witness check_bfb042dda410_9.mode ∈ xs :=
  hit_iff check_bfb042dda410_9 s xs
example : tests check_bfb042dda410_9 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《大同市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768e7c24b31daf
原文节选
第十条（节选）　公民应当维护交通秩序，遵守下列规定：（一）驾驶机动车礼让通过斑马线的行人，不违反规定变道、穿插、超车、使用灯光和鸣笛；（二）驾驶非机动车按照交通信号指示通行，不违反规定进入机动车道、人行道行驶；（三）行走时按照交通信号指示通行，不违反规定横穿道路、翻越交通护栏；（四）驾驶和乘坐机动车时，不向车外抛撒物品；（五）按照规定停放共享车辆，不妨碍他人通行；（六）法律法规的其他有关规定。
逐项履行和适用性核对
-/
def check_bfb042dda410_10 : Rule :=
  ⟨"公民应当维护交通秩序，遵守下列规定：", .joint, "驾驶机动车礼让通过斑马线的行人，不违反规定变道、穿插、超车、使用灯光和鸣笛", "驾驶非机动车按照交通信号指示通行，不违反规定进入机动车道、人行道行驶", ["行走时按照交通信号指示通行，不违反规定横穿道路、翻越交通护栏",
   "驾驶和乘坐机动车时，不向车外抛撒物品",
   "按照规定停放共享车辆，不妨碍他人通行",
   "法律法规的其他有关规定"]⟩
theorem rule_bfb042dda410_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_bfb042dda410_10 s xs = hit check_bfb042dda410_10.mode ↔
      s = .yes ∧ xs.length = count check_bfb042dda410_10 ∧ witness check_bfb042dda410_10.mode ∈ xs :=
  hit_iff check_bfb042dda410_10 s xs
example : tests check_bfb042dda410_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《大同市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768e7c24b31daf
原文节选
第十一条（节选）　公民应当维护社区秩序，遵守下列规定：（一）不在楼道等公共空间内堆放杂物；（二）不违反规定饲养家禽、家畜和宠物；（三）不从建筑物、构筑物内向外抛撒物品；（四）不违反规定搭建建筑物或者构筑物；（五）不违反规定进行房屋装饰装修；（六）法律法规的其他有关规定。
逐项履行和适用性核对
-/
def check_bfb042dda410_11 : Rule :=
  ⟨"公民应当维护社区秩序，遵守下列规定：", .joint, "不在楼道等公共空间内堆放杂物", "不违反规定饲养家禽、家畜和宠物", ["不从建筑物、构筑物内向外抛撒物品",
   "不违反规定搭建建筑物或者构筑物",
   "不违反规定进行房屋装饰装修",
   "法律法规的其他有关规定"]⟩
theorem rule_bfb042dda410_11 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_bfb042dda410_11 s xs = hit check_bfb042dda410_11.mode ↔
      s = .yes ∧ xs.length = count check_bfb042dda410_11 ∧ witness check_bfb042dda410_11.mode ∈ xs :=
  hit_iff check_bfb042dda410_11 s xs
example : tests check_bfb042dda410_11 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第十四条（节选）　旅游者在旅游活动中享有下列权利：（一）自主选择旅游经营者、旅游产品和服务，拒绝旅游经营者的强制或者变相强制销售和服务；（二）要求旅游经营者全面、真实提供旅游产品和服务的内容、规格、费用和其他有关情况；（三）依照合同约定获得质价相符的服务；（四）人身、财产安全遇有危险时或者合法权益受到侵害时，有权请求救助和保护或者依法获得赔偿；（五）人格尊严、民族风俗习惯和宗教信仰受到尊重；（六）对旅游经营者及其从业人员的违法经营行为进行投诉举报；（七）法律、法规规定和旅游合同约定的其他权利。
逐项权利行使核对
-/
def check_6749ea80942f_14 : Rule :=
  ⟨"旅游者在旅游活动中享有下列权利：", .right, "自主选择旅游经营者、旅游产品和服务，拒绝旅游经营者的强制或者变相强制销售和服务", "要求旅游经营者全面、真实提供旅游产品和服务的内容、规格、费用和其他有关情况", ["依照合同约定获得质价相符的服务",
   "人身、财产安全遇有危险时或者合法权益受到侵害时，有权请求救助和保护或者依法获得赔偿",
   "人格尊严、民族风俗习惯和宗教信仰受到尊重",
   "对旅游经营者及其从业人员的违法经营行为进行投诉举报",
   "法律、法规规定和旅游合同约定的其他权利"]⟩
theorem rule_6749ea80942f_14 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_6749ea80942f_14 s xs = hit check_6749ea80942f_14.mode ↔
      s = .yes ∧ xs.length = count check_6749ea80942f_14 ∧ witness check_6749ea80942f_14.mode ∈ xs :=
  hit_iff check_6749ea80942f_14 s xs
example : tests check_6749ea80942f_14 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

/- 《大同市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744dadbff10c2d
原文节选
第十六条（节选）　从事机动车排气污染维修治理业务的单位，应当具有交通运输部门认定的一类、二类汽车维修企业资质，并遵守下列规定：（一）配备机动车排气污染维修治理技术人员和排气污染治理的测试设备；（二）测试设备应当符合规定的标准，并经过法定计量检定机构周期检定合格；（三）按照机动车排气污染防治的要求和有关技术规范进行维修；（四）建立完整的维修档案，对机动车号牌、维修项目及维修情况进行详细记录；（五）实行维修服务承诺和竣工出厂质量保证期制度；（六）法律、法规规定的其他事项。
逐项履行和适用性核对
-/
def check_cdff58aa8f4d_16 : Rule :=
  ⟨"从事机动车排气污染维修治理业务的单位，应当具有交通运输部门认定的一类、二类汽车维修企业资质，并遵守下列规定：", .joint, "配备机动车排气污染维修治理技术人员和排气污染治理的测试设备", "测试设备应当符合规定的标准，并经过法定计量检定机构周期检定合格", ["按照机动车排气污染防治的要求和有关技术规范进行维修",
   "建立完整的维修档案，对机动车号牌、维修项目及维修情况进行详细记录",
   "实行维修服务承诺和竣工出厂质量保证期制度",
   "法律、法规规定的其他事项"]⟩
theorem rule_cdff58aa8f4d_16 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_cdff58aa8f4d_16 s xs = hit check_cdff58aa8f4d_16.mode ↔
      s = .yes ∧ xs.length = count check_cdff58aa8f4d_16 ∧ witness check_cdff58aa8f4d_16.mode ∈ xs :=
  hit_iff check_cdff58aa8f4d_16 s xs
example : tests check_cdff58aa8f4d_16 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
