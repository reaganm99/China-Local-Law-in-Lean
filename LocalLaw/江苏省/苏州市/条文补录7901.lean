import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第五十六条（节选）　地方性法规有以下情况之一的，由常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规施行后出现新的情况，需要明确适用地方性法规依据的。
择一事由和适用性核对
-/
def check_7b2fa61a8f39_56 : Rule :=
  ⟨"地方性法规有以下情况之一的，由常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规施行后出现新的情况，需要明确适用地方性法规依据的", []⟩
theorem rule_7b2fa61a8f39_56 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_7b2fa61a8f39_56 s xs = hit check_7b2fa61a8f39_56.mode ↔
      s = .yes ∧ xs.length = count check_7b2fa61a8f39_56 ∧ witness check_7b2fa61a8f39_56.mode ∈ xs :=
  hit_iff check_7b2fa61a8f39_56 s xs
example : tests check_7b2fa61a8f39_56 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文节选
第三十一条（节选）　任何单位和个人不得有下列损坏城市绿化及其附属设施的行为：（一）以采花摘果、攀折树枝、刻划、钉钉、缠绕、硬化树穴树池等方式损坏植物；（二）践踏城市绿地、偷取草花盆花；（三）在城市绿地内开垦种植蔬菜、乱倒乱扔垃圾、排放污水污物、焚烧物品、饲养动物、晾晒衣物；（四）擅自在城市绿地内停放车辆、取土堆土、堆物堆料；（五）擅自在城市绿地内露营、烧烤、设摊搭棚；（六）损毁树木支架、栏杆、标识标牌、城市绿地内的座椅、垃圾箱、照明设施等绿化设施和公共设施；（七）其他损坏城市绿化及其附属设施的行为。
逐项禁止与行为发生核对
-/
def check_9df9532956e3_31 : Rule :=
  ⟨"任何单位和个人不得有下列损坏城市绿化及其附属设施的行为：", .ban, "以采花摘果、攀折树枝、刻划、钉钉、缠绕、硬化树穴树池等方式损坏植物", "践踏城市绿地、偷取草花盆花", ["在城市绿地内开垦种植蔬菜、乱倒乱扔垃圾、排放污水污物、焚烧物品、饲养动物、晾晒衣物",
   "擅自在城市绿地内停放车辆、取土堆土、堆物堆料",
   "擅自在城市绿地内露营、烧烤、设摊搭棚",
   "损毁树木支架、栏杆、标识标牌、城市绿地内的座椅、垃圾箱、照明设施等绿化设施和公共设施",
   "其他损坏城市绿化及其附属设施的行为"]⟩
theorem rule_9df9532956e3_31 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_9df9532956e3_31 s xs = hit check_9df9532956e3_31.mode ↔
      s = .yes ∧ xs.length = count check_9df9532956e3_31 ∧ witness check_9df9532956e3_31.mode ∈ xs :=
  hit_iff check_9df9532956e3_31 s xs
example : tests check_9df9532956e3_31 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文节选
第二十条（节选）　客运出租汽车经营者应当承担承运人义务，履行管理责任，保障乘客合法权益，并遵守下列规定：（一）提供服务的运营车辆符合相关要求、条件，并按照规定对车辆进行维护、年度审验，保证车况良好；（二）依法与驾驶员签订劳动合同或者经营合同，明确双方权利义务，开展有关法律、法规、职业道德、服务规范、安全生产等方面的培训；（三）执行规定的计价规则和收费标准，提供符合规定的发票；（四）依法保护乘客和驾驶员个人信息；（五）建立健全安全生产管理、投诉处理等制度；（六）依法办理营运车辆相关保险；（七）法律、法规规定的其他要求。
逐项履行和适用性核对
-/
def check_b777bb285ffe_20 : Rule :=
  ⟨"客运出租汽车经营者应当承担承运人义务，履行管理责任，保障乘客合法权益，并遵守下列规定：", .joint, "提供服务的运营车辆符合相关要求、条件，并按照规定对车辆进行维护、年度审验，保证车况良好", "依法与驾驶员签订劳动合同或者经营合同，明确双方权利义务，开展有关法律、法规、职业道德、服务规范、安全生产等方面的培训", ["执行规定的计价规则和收费标准，提供符合规定的发票",
   "依法保护乘客和驾驶员个人信息",
   "建立健全安全生产管理、投诉处理等制度",
   "依法办理营运车辆相关保险",
   "法律、法规规定的其他要求"]⟩
theorem rule_b777bb285ffe_20 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b777bb285ffe_20 s xs = hit check_b777bb285ffe_20.mode ↔
      s = .yes ∧ xs.length = count check_b777bb285ffe_20 ∧ witness check_b777bb285ffe_20.mode ∈ xs :=
  hit_iff check_b777bb285ffe_20 s xs
example : tests check_b777bb285ffe_20 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文节选
第二十一条（节选）　网约车聚合平台提供的服务应当符合保障人身、财产安全的要求，维护公平竞争市场秩序，并遵守下列规定：（一）核验、登记申请进入的网约车经营者的身份、地址、联系方式、行政许可等真实信息，不得为未取得许可的网约车经营者提供网约车聚合服务；（二）督促平台内网约车经营者确保接入的车辆、驾驶员取得相应的许可；（三）发现平台内网约车经营者接入未取得许可的车辆、驾驶员从事网约车运营服务的，应当采取要求网约车经营者停止相应服务、断开链接等必要的处置措施，并向交通运输部门报告；（四）建立健全咨询服务和投诉先行处理制度，积极协助乘客维护合法权益；（五）不得干预网约车经营者价格行为，不得直接参与车辆调度、驾驶员管理；（六）按照国家和省有关规定传输网约车运营相关信息数据；（七）法律、法规规定的其他要求。
逐项履行和适用性核对
-/
def check_b777bb285ffe_21 : Rule :=
  ⟨"网约车聚合平台提供的服务应当符合保障人身、财产安全的要求，维护公平竞争市场秩序，并遵守下列规定：", .joint, "核验、登记申请进入的网约车经营者的身份、地址、联系方式、行政许可等真实信息，不得为未取得许可的网约车经营者提供网约车聚合服务", "督促平台内网约车经营者确保接入的车辆、驾驶员取得相应的许可", ["发现平台内网约车经营者接入未取得许可的车辆、驾驶员从事网约车运营服务的，应当采取要求网约车经营者停止相应服务、断开链接等必要的处置措施，并向交通运输部门报告",
   "建立健全咨询服务和投诉先行处理制度，积极协助乘客维护合法权益",
   "不得干预网约车经营者价格行为，不得直接参与车辆调度、驾驶员管理",
   "按照国家和省有关规定传输网约车运营相关信息数据",
   "法律、法规规定的其他要求"]⟩
theorem rule_b777bb285ffe_21 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b777bb285ffe_21 s xs = hit check_b777bb285ffe_21.mode ↔
      s = .yes ∧ xs.length = count check_b777bb285ffe_21 ∧ witness check_b777bb285ffe_21.mode ∈ xs :=
  hit_iff check_b777bb285ffe_21 s xs
example : tests check_b777bb285ffe_21 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
