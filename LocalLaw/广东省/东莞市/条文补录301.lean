import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《东莞市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d626d3c031e1e
原文
第二条　本条例适用于本市行政区域内优化营商环境的相关工作。
地域和事项 · 「本条例适用于本市行政区域内优化营商环境的相关工作。」
-/
def domain_1b25e04c884f_2 : Domain := ⟨"广东省", "东莞市", "优化营商环境的相关工作", false⟩
def check_1b25e04c884f_2 := route domain_1b25e04c884f_2
theorem rule_1b25e04c884f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1b25e04c884f_2 p c fact other = .included ↔ territory domain_1b25e04c884f_2 p c ∧
    fact domain_1b25e04c884f_2.subject = .yes ∧ (domain_1b25e04c884f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1b25e04c884f_2 p c fact other
example : check_1b25e04c884f_2 "广东省" "东莞市" (fun _ => .yes) .no = .included := by decide
example : check_1b25e04c884f_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1b25e04c884f_2 "广东省" "东莞市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《东莞市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3
原文
第二条　本条例适用于本市行政区域内的城中村改造及其监督管理活动。
本条例所称城中村，是指位于城镇开发边界范围内实行村民自治和农村集体所有制的建成区域，以及集体土地虽然已转为国有或者已完成撤村改制，但原农村集体经济组织或者其继受单位及原村民保留使用的低效建设用地范围内的建成区域。
本条例所称城中村改造，是指对本市辖区内的城中村及其周边低效、零散的连片区域，通过拆除新建、整治提升和拆整结合等多种方式进行综合改造开发的行为。
城中村改造的具体范围由市人民政府根据国民经济和社会发展规划、国土空间规划划定并向社会公布。
地域和事项 · 「本条例适用于本市行政区域内的城中村改造及其监督管理活动。」
-/
def domain_6f9e7ad19338_2 : Domain := ⟨"广东省", "东莞市", "的城中村改造及其监督管理活动", false⟩
def check_6f9e7ad19338_2 := route domain_6f9e7ad19338_2
theorem rule_6f9e7ad19338_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6f9e7ad19338_2 p c fact other = .included ↔ territory domain_6f9e7ad19338_2 p c ∧
    fact domain_6f9e7ad19338_2.subject = .yes ∧ (domain_6f9e7ad19338_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6f9e7ad19338_2 p c fact other
example : check_6f9e7ad19338_2 "广东省" "东莞市" (fun _ => .yes) .no = .included := by decide
example : check_6f9e7ad19338_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6f9e7ad19338_2 "广东省" "东莞市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《东莞市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ed17ef46fb4
原文
第二条　本市行政区域内的城市管理综合执法活动，适用本条例。
地域和事项 · 「本市行政区域内的城市管理综合执法活动，适用本条例。」
-/
def domain_ddb2befdfc25_2 : Domain := ⟨"广东省", "东莞市", "的城市管理综合执法活动", false⟩
def check_ddb2befdfc25_2 := route domain_ddb2befdfc25_2
theorem rule_ddb2befdfc25_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ddb2befdfc25_2 p c fact other = .included ↔ territory domain_ddb2befdfc25_2 p c ∧
    fact domain_ddb2befdfc25_2.subject = .yes ∧ (domain_ddb2befdfc25_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ddb2befdfc25_2 p c fact other
example : check_ddb2befdfc25_2 "广东省" "东莞市" (fun _ => .yes) .no = .included := by decide
example : check_ddb2befdfc25_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ddb2befdfc25_2 "广东省" "东莞市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文
第二条　本条例适用于本市行政区域内的市容和环境卫生管理及其相关活动。
地域和事项 · 「本条例适用于本市行政区域内的市容和环境卫生管理及其相关活动。」
-/
def domain_fa0e74f8f417_2 : Domain := ⟨"广东省", "东莞市", "的市容和环境卫生管理及其相关活动", false⟩
def check_fa0e74f8f417_2 := route domain_fa0e74f8f417_2
theorem rule_fa0e74f8f417_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fa0e74f8f417_2 p c fact other = .included ↔ territory domain_fa0e74f8f417_2 p c ∧
    fact domain_fa0e74f8f417_2.subject = .yes ∧ (domain_fa0e74f8f417_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fa0e74f8f417_2 p c fact other
example : check_fa0e74f8f417_2 "广东省" "东莞市" (fun _ => .yes) .no = .included := by decide
example : check_fa0e74f8f417_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fa0e74f8f417_2 "广东省" "东莞市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文
第二十八条　各类市场、商业广场、展览展销场所的责任人应当遵守下列规定：
（一）建立本场所环境卫生管理制度；
（二）根据经营面积合理核定保洁人员数量，并配备环境卫生监督员；
（三）建立巡查管理制度，督促入场经营者做好经营场所及周围的卫生保洁工作。
分项义务 · 「各类市场、商业广场、展览展销场所的责任人应当遵守下列规定：」
-/
def check_fa0e74f8f417_28 := review .obligation 3
theorem rule_fa0e74f8f417_28 (xs : List Item) :
    check_fa0e74f8f417_28 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_fa0e74f8f417_28 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_fa0e74f8f417_28 (List.replicate 3 .yes) = .clear := by decide
example : check_fa0e74f8f417_28 (List.replicate 3 .unknown) = .pending := by decide
example : check_fa0e74f8f417_28 (List.replicate 2 .no) = .wrongCount := by decide

/- 《东莞市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106b4b0d36ef
原文
第二条　本条例适用于本市行政区域内建筑垃圾的产生、收集、贮存、运输、利用、处置及相关监督管理等活动。
本条例所称的建筑垃圾，是指建设单位、施工单位新建、改建、扩建和拆除各类建筑物、构筑物、管网等，以及居民装饰装修房屋过程中产生的弃土、弃料和其他固体废物，包括工程渣土、工程泥浆、工程垃圾、拆除垃圾和装修垃圾。
地域和事项 · 「本条例适用于本市行政区域内建筑垃圾的产生、收集、贮存、运输、利用、处置及相关监督管理等活动。」
-/
def domain_cc5fd54fd3b5_2 : Domain := ⟨"广东省", "东莞市", "建筑垃圾的产生、收集、贮存、运输、利用、处置及相关监督管理等活动", false⟩
def check_cc5fd54fd3b5_2 := route domain_cc5fd54fd3b5_2
theorem rule_cc5fd54fd3b5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cc5fd54fd3b5_2 p c fact other = .included ↔ territory domain_cc5fd54fd3b5_2 p c ∧
    fact domain_cc5fd54fd3b5_2.subject = .yes ∧ (domain_cc5fd54fd3b5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cc5fd54fd3b5_2 p c fact other
example : check_cc5fd54fd3b5_2 "广东省" "东莞市" (fun _ => .yes) .no = .included := by decide
example : check_cc5fd54fd3b5_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cc5fd54fd3b5_2 "广东省" "东莞市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《东莞市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106b4b0d36ef
原文
第十三条　装修垃圾产生单位和个人在装饰装修房屋过程中，应当履行下列义务：
（一）装饰装修前将时间、地点、规模等信息告知装修垃圾管理责任人，并按照要求做好登记；
（二）不得将装修垃圾混入生活垃圾暂存、清运；
（三）将装修垃圾中的有害垃圾投放至有害垃圾收集容器；
（四）将装修垃圾定点投放至装修垃圾投放点、移动式收集箱，或者直接交由经依法核准的建筑垃圾运输单位清运；
（五）支付装修垃圾的清运、消纳等费用。
分项义务 · 「装修垃圾产生单位和个人在装饰装修房屋过程中，应当履行下列义务：」
-/
def check_cc5fd54fd3b5_13 := review .obligation 5
theorem rule_cc5fd54fd3b5_13 (xs : List Item) :
    check_cc5fd54fd3b5_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_cc5fd54fd3b5_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_cc5fd54fd3b5_13 (List.replicate 5 .yes) = .clear := by decide
example : check_cc5fd54fd3b5_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_cc5fd54fd3b5_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《东莞市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106b4b0d36ef
原文
第十五条　装修垃圾管理责任人应当履行下列义务：
（一）在市城市管理综合执法部门、镇人民政府（街道办事处）统筹指导下，合理设置装修垃圾投放点或者移动式收集箱，装修垃圾投放点或者移动式收集箱可以和生活垃圾收集点统筹设置；相关设置应当符合生态环境、交通安全、土地管理、市容环境卫生管理、物业管理等规定，不得影响周边建筑物、构筑物安全和居民正常生活；确因客观条件限制无法设置的，应当告知所在地镇人民政府（街道办事处）处理；
（二）公开装修垃圾投放时间、工作联系电话以及监督投诉渠道等信息；
（三）告知和督促装修垃圾产生单位和个人按照规定投放或者直接交由经依法核准的建筑垃圾运输单位清运；对不当投放、清运行为，应当及时采取合理措施制止，并向市城市管理综合执法部门报告、协助处理；
（四）及时联系经依法核准的建筑垃圾运输单位，清运投放点或者移动式收集箱内的装修垃圾。
分项义务 · 「装修垃圾管理责任人应当履行下列义务：」
-/
def check_cc5fd54fd3b5_15 := review .obligation 4
theorem rule_cc5fd54fd3b5_15 (xs : List Item) :
    check_cc5fd54fd3b5_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_cc5fd54fd3b5_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_cc5fd54fd3b5_15 (List.replicate 4 .yes) = .clear := by decide
example : check_cc5fd54fd3b5_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_cc5fd54fd3b5_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《东莞市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106b4b0d36ef
原文
第十七条　运输建筑垃圾应当遵守下列规定：
（一）使用符合技术规范的车辆运输建筑垃圾，运输车辆配备行驶记录仪、卫星定位等电子装置，并保持正常使用；
（二）保持运输车辆整洁，采取密闭或者其他有效措施防止遗撒建筑垃圾，不得沿途泄漏、倾倒、抛撒；
（三）按照建筑垃圾分类标准实行分类运输；
（四）将建筑垃圾运输至合法的消纳场、综合利用场所；
（五）法律、法规的其他有关规定。
任何单位和个人不得擅自从事建筑垃圾运输经营活动。
分项义务 · 「运输建筑垃圾应当遵守下列规定：」
-/
def check_cc5fd54fd3b5_17 := review .obligation 5
theorem rule_cc5fd54fd3b5_17 (xs : List Item) :
    check_cc5fd54fd3b5_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_cc5fd54fd3b5_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_cc5fd54fd3b5_17 (List.replicate 5 .yes) = .clear := by decide
example : check_cc5fd54fd3b5_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_cc5fd54fd3b5_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《东莞市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106b4b0d36ef
原文
第二十三条　建筑垃圾消纳场、综合利用场所等运营单位应当遵守下列规定：
（一）制定建筑垃圾处置制度，安排人员进行现场管理，建立规范完整的生产台账；
（二）按照有关技术规范，分类处置建筑垃圾，设置硬质密闭围挡，配备相关设施清洁运输车辆，硬化进出路口和场内道路，采用清洗除尘装置和覆盖措施；
（三）出入口安装监控车辆出场冲洗效果及车辆号牌的视频设备，并接入本市建筑垃圾信息管理平台；
（四）无正当理由不得拒绝处置建筑垃圾；
（五）不得超过设计容量继续处置建筑垃圾；
（六）法律、法规的其他有关规定。
前款所称的生产台账应当包括建筑垃圾来源、数量、类型、日处置量、产品和弃料流向等信息。
分项义务 · 「建筑垃圾消纳场、综合利用场所等运营单位应当遵守下列规定：」
-/
def check_cc5fd54fd3b5_23 := review .obligation 6
theorem rule_cc5fd54fd3b5_23 (xs : List Item) :
    check_cc5fd54fd3b5_23 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_cc5fd54fd3b5_23 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_cc5fd54fd3b5_23 (List.replicate 6 .yes) = .clear := by decide
example : check_cc5fd54fd3b5_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_cc5fd54fd3b5_23 (List.replicate 5 .no) = .wrongCount := by decide

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文
第二条　本条例适用于本市行政区域内户外广告设施和招牌的设置及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内户外广告设施和招牌的设置及其监督管理活动。」
-/
def domain_4e484efeb2e1_2 : Domain := ⟨"广东省", "东莞市", "户外广告设施和招牌的设置及其监督管理活动", false⟩
def check_4e484efeb2e1_2 := route domain_4e484efeb2e1_2
theorem rule_4e484efeb2e1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4e484efeb2e1_2 p c fact other = .included ↔ territory domain_4e484efeb2e1_2 p c ∧
    fact domain_4e484efeb2e1_2.subject = .yes ∧ (domain_4e484efeb2e1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4e484efeb2e1_2 p c fact other
example : check_4e484efeb2e1_2 "广东省" "东莞市" (fun _ => .yes) .no = .included := by decide
example : check_4e484efeb2e1_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4e484efeb2e1_2 "广东省" "东莞市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文
第八条　有下列情形之一的，不得设置户外广告设施：
（一）在国家机关、学校、医院、文物保护单位、名胜风景区的建筑控制地带、地质灾害危险区的；
（二）利用或遮挡指路牌、交通信号灯、交通标志、交通安全设施、交通技术监控设备的；
（三）利用行道树，或者占用机动车道、人行道路面的；
（四）利用立交、高架桥梁，危房或者可能危及建筑物安全的；
（五）利用建筑施工工地围墙（挡）设置商业广告的，但属于展示业主单位、施工单位名称、字号、标志、工程信息的除外；
（六）利用沿街建筑立面悬挂布幔的；
（七）在建筑物屋顶（楼顶）新设户外广告设施的；
（八）在公路建筑控制区内新设地面广告标牌设施的；
（九）影响市政公共设施、交通安全设施、交通标志、消防安全设施、无障碍设施使用，或者妨碍消防车通行、逃生、灭火救援的；
（十）妨碍生产或者人民生活，损害城市容貌或者建筑物形象的；
（十一）违反法律、法规及本市户外广告规划规定的其他情形。
列举情形之一 · 「有下列情形之一的，不得设置户外广告设施：」
-/
def check_4e484efeb2e1_8 := review .alternative 11
theorem rule_4e484efeb2e1_8 (xs : List Item) :
    check_4e484efeb2e1_8 xs = .matched ↔ xs.length = 11 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 11 xs
example : check_4e484efeb2e1_8 (.yes :: List.replicate 10 .unknown) = .matched := by decide
example : check_4e484efeb2e1_8 (List.replicate 11 .no) = .clear := by decide
example : check_4e484efeb2e1_8 (List.replicate 11 .unknown) = .pending := by decide
example : check_4e484efeb2e1_8 (List.replicate 10 .yes) = .wrongCount := by decide

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文
第十八条　以LED大型电子显示屏等光电形式设置户外广告设施的，应当遵守下列规定：
（一）按照户外广告设施和招牌设置技术规范设置电子显示屏的亮度、画面的移动和走字速度；
（二）开启时间限制在每日上午八时至晚间十时三十分。
分项义务 · 「以LED大型电子显示屏等光电形式设置户外广告设施的，应当遵守下列规定：」
-/
def check_4e484efeb2e1_18 := review .obligation 2
theorem rule_4e484efeb2e1_18 (xs : List Item) :
    check_4e484efeb2e1_18 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_4e484efeb2e1_18 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_4e484efeb2e1_18 (List.replicate 2 .yes) = .clear := by decide
example : check_4e484efeb2e1_18 (List.replicate 2 .unknown) = .pending := by decide
example : check_4e484efeb2e1_18 (List.replicate 1 .no) = .wrongCount := by decide

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文
第二十五条　设置招牌的，应当遵守下列规定：
（一）机关、团体、院校、事业单位和其他组织的招牌内容限于经批准或者核准的名称、标识或者规范化简称，企业、个体工商户的招牌内容限于市场监督管理部门核准或备案的名称、字号、规范化简称；经营范围、含有推介产品或者经营服务的信息不得作为招牌内容；
（二）设置地点限于本单位办公地或者经营地，一店一招、一单位一牌，可以在一层门檐以上、二层窗檐以下设置，但有多个出入口的大型商场、单位、居住小区可以在不同出入口处设置招牌；位于道路转弯处、两侧均开设门面且属于同一经营者的，可以在转角处或者两侧门面分别设置招牌；
（三）多个单位共用一个场所或者一个建筑物内有多个单位的，应当由该场所或者建筑物的所有人或者管理人整体规划设计和制作组合式招牌；同一建筑物相邻招牌的高度、形式、造型、规格、色彩等应当和谐统一；
（四）不得在建筑物屋顶（楼顶）新设招牌；
（五）不得妨碍交通、消防安全，不得影响建筑物日照、采光、通风以及结构安全；
（六）招牌结构荷载、防风、抗震、防腐、电气安全等应当符合户外广告设施和招牌设置技术规范。
分项义务 · 「设置招牌的，应当遵守下列规定：」
-/
def check_4e484efeb2e1_25 := review .obligation 6
theorem rule_4e484efeb2e1_25 (xs : List Item) :
    check_4e484efeb2e1_25 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_4e484efeb2e1_25 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_4e484efeb2e1_25 (List.replicate 6 .yes) = .clear := by decide
example : check_4e484efeb2e1_25 (List.replicate 6 .unknown) = .pending := by decide
example : check_4e484efeb2e1_25 (List.replicate 5 .no) = .wrongCount := by decide

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文
第四十六条　有下列情形之一的，城市管理综合执法部门可以依法采取扣押施工工具、查封户外广告设施或者招牌等措施：
（一）违反本条例第十三条、第二十二条第一款、第二十三条第一款规定，未经同意擅自设置户外广告设施或者宣传品的；
（二）违反本条例第十七条第四款，第二十二条第二、三款，第二十三条第二款，第二十八条第一款，第三十条规定，未及时拆除户外广告设施、招牌或者宣传品的；
（三）违反本条例第二十九条第一款、第三十一条规定，设置人未按照要求进行施工或者安全检测的。
查封期间，可以以公益广告覆盖查封对象，存在安全隐患的除外。
城市管理综合执法部门采取查封、扣押措施后，应当及时查清事实，依法作出处理决定。对不符合城市容貌标准的户外广告设施和招牌，由城市管理综合执法部门会同自然资源部门责令设置人限期改造或者拆除；逾期未改造或者未拆除的，经市人民政府批准，由城市管理综合执法部门组织强制拆除。
列举情形之一 · 「有下列情形之一的，城市管理综合执法部门可以依法采取扣押施工工具、查封户外广告设施或者招牌等措施：」
-/
def check_4e484efeb2e1_46 := review .alternative 3
theorem rule_4e484efeb2e1_46 (xs : List Item) :
    check_4e484efeb2e1_46 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_4e484efeb2e1_46 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_4e484efeb2e1_46 (List.replicate 3 .no) = .clear := by decide
example : check_4e484efeb2e1_46 (List.replicate 3 .unknown) = .pending := by decide
example : check_4e484efeb2e1_46 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《东莞市挥发性有机物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd83562c86968
原文
第二条　本条例适用于本市行政区域内挥发性有机物污染防治及其监督管理活动。
本条例所称挥发性有机物，是指工业生产、有机化学品储运装卸、洗染、机动车维修、餐饮、建筑施工、农药使用等生产经营和服务活动中排放的、参与大气光化学反应的有机化合物，以及根据有关规定的方法测定或者认定的有机化合物。
地域和事项 · 「本条例适用于本市行政区域内挥发性有机物污染防治及其监督管理活动。」
-/
def domain_f323c20a92b8_2 : Domain := ⟨"广东省", "东莞市", "挥发性有机物污染防治及其监督管理活动", false⟩
def check_f323c20a92b8_2 := route domain_f323c20a92b8_2
theorem rule_f323c20a92b8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f323c20a92b8_2 p c fact other = .included ↔ territory domain_f323c20a92b8_2 p c ∧
    fact domain_f323c20a92b8_2.subject = .yes ∧ (domain_f323c20a92b8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f323c20a92b8_2 p c fact other
example : check_f323c20a92b8_2 "广东省" "东莞市" (fun _ => .yes) .no = .included := by decide
example : check_f323c20a92b8_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f323c20a92b8_2 "广东省" "东莞市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作及其相关活动。
本条例所称文明行为，是指遵守宪法和法律法规，符合社会主义道德要求，体现社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作及其相关活动。」
-/
def domain_c6ed0a405891_2 : Domain := ⟨"广东省", "东莞市", "的文明行为促进工作及其相关活动", false⟩
def check_c6ed0a405891_2 := route domain_c6ed0a405891_2
theorem rule_c6ed0a405891_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c6ed0a405891_2 p c fact other = .included ↔ territory domain_c6ed0a405891_2 p c ∧
    fact domain_c6ed0a405891_2.subject = .yes ∧ (domain_c6ed0a405891_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c6ed0a405891_2 p c fact other
example : check_c6ed0a405891_2 "广东省" "东莞市" (fun _ => .yes) .no = .included := by decide
example : check_c6ed0a405891_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c6ed0a405891_2 "广东省" "东莞市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《东莞市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eaf1da5f38eb
原文
第二条　本条例适用于本市行政区域内的水土保持活动。
地域和事项 · 「本条例适用于本市行政区域内的水土保持活动。」
-/
def domain_de37a1221e66_2 : Domain := ⟨"广东省", "东莞市", "的水土保持活动", false⟩
def check_de37a1221e66_2 := route domain_de37a1221e66_2
theorem rule_de37a1221e66_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_de37a1221e66_2 p c fact other = .included ↔ territory domain_de37a1221e66_2 p c ∧
    fact domain_de37a1221e66_2.subject = .yes ∧ (domain_de37a1221e66_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_de37a1221e66_2 p c fact other
example : check_de37a1221e66_2 "广东省" "东莞市" (fun _ => .yes) .no = .included := by decide
example : check_de37a1221e66_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_de37a1221e66_2 "广东省" "东莞市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文
第五条　市住房城乡建设部门负责物业管理活动的监督管理工作，具体履行下列职责：
（一）指导、监督镇人民政府（街道办事处）做好物业管理相关工作并督促物业服务人依法做好物业服务工作；
（二）指导市物业管理行业协会加强行业自律；
（三）制定临时管理规约、管理规约、业主大会议事规则、物业服务合同、物业承接查验协议等示范文本；
（四）会同财政部门统一归集和监督管理全市住宅专项维修资金；
（五）建立物业服务管理评价制度，将相关部门对物业服务人监督管理情况一并纳入评价范围；
（六）建立住宅小区业主委员会评价制度。
分项义务 · 「市住房城乡建设部门负责物业管理活动的监督管理工作，具体履行下列职责：」
-/
def check_0c0536d35958_5 := review .obligation 6
theorem rule_0c0536d35958_5 (xs : List Item) :
    check_0c0536d35958_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_0c0536d35958_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_0c0536d35958_5 (List.replicate 6 .yes) = .clear := by decide
example : check_0c0536d35958_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_0c0536d35958_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文
第二十四条　业主委员会是业主大会的执行机构，履行下列职责：
（一）组织召开业主大会会议，定期向业主大会报告物业管理实施情况和业主委员会履职情况；
（二）拟定物业服务人续聘、选聘、解聘方案和拟定物业服务合同草案提交业主大会决定，并根据业主大会决定，与物业服务人签订、解除物业服务合同；
（三）拟定共有部分和共有收益的使用管理方案，印章、财务管理等制度，并提交业主大会决定；
（四）监督住宅专项维修资金的使用，组织住宅专项维修资金的续筹，对未按照要求移交住宅专项维修资金的建设单位和物业服务人、拒不缴纳住宅专项维修资金的业主进行劝导和催缴；
（五）及时了解业主、物业使用人的意见和建议，监督物业服务人履行物业服务合同；
（六）制作和保管业主大会、业主委员会会议记录、会计凭证、会计帐簿、财务报表、审计报告等文件，并建立相关档案；
（七）监督管理规约的实施，对业主违反管理规约的行为予以劝阻、制止；
（八）调解因物业使用、维护和管理产生的纠纷；
（九）配合有关部门、镇人民政府（街道办事处）、村（居）民委员会做好物业管理区域内秩序维护、应急处置、社区治理、公益宣传等相关管理工作，并接受其指导和监督；
（十）法律、法规规定或者业主大会赋予的其他职责。
业主委员会日常工作经费由全体业主承担，经费的筹集、管理和使用由业主大会决定，可以从共有收益中列支。
分项义务 · 「业主委员会是业主大会的执行机构，履行下列职责：」
-/
def check_0c0536d35958_24 := review .obligation 10
theorem rule_0c0536d35958_24 (xs : List Item) :
    check_0c0536d35958_24 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_0c0536d35958_24 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_0c0536d35958_24 (List.replicate 10 .yes) = .clear := by decide
example : check_0c0536d35958_24 (List.replicate 10 .unknown) = .pending := by decide
example : check_0c0536d35958_24 (List.replicate 9 .no) = .wrongCount := by decide

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文
第三十三条　有下列情形之一的，业主委员会应当委托第三方专业机构对业主委员会工作经费、业主共有收益等进行审计：
（一）业主委员会任期届满；
（二）业主委员会主任或者负责财务管理的委员在任期内职务终止；
（三）业主大会决定或者管理规约、业主大会议事规则约定的其他情形。
业主委员会任期届满的，应当由新一届业主委员会委托审计，审计报告应当报送村（居）民委员会；新一届业主委员会尚未产生或者拒绝委托审计的，村（居）民委员会可以委托审计。审计报告指出的问题涉嫌存在违法违规行为的，村（居）民委员会应当报有关部门依法处理。
列举情形之一 · 「有下列情形之一的，业主委员会应当委托第三方专业机构对业主委员会工作经费、业主共有收益等进行审计：」
-/
def check_0c0536d35958_33 := review .alternative 3
theorem rule_0c0536d35958_33 (xs : List Item) :
    check_0c0536d35958_33 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_0c0536d35958_33 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_0c0536d35958_33 (List.replicate 3 .no) = .clear := by decide
example : check_0c0536d35958_33 (List.replicate 3 .unknown) = .pending := by decide
example : check_0c0536d35958_33 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文
第四十一条　物业服务人应当履行下列义务：
（一）按照物业服务合同的约定和物业的使用性质，妥善维修、养护、清洁、绿化和经营管理物业管理区域内的业主共有部分，维护物业管理区域内的基本秩序；
（二）建立来访管理和日常巡查制度，采取合理措施预防高空抛物、房屋外立面脱落、电梯故障、消防设施设备故障等情况发生，保护业主的人身、财产安全；
（三）对物业管理区域内违反有关公共秩序、环境卫生、消防安全、房屋安全、垃圾分类、噪声管理、排水管理、动物饲养、卫生防疫、燃气安全、用电安全、绿化管理、装饰装修、改建加建等法律法规规定的行为，及时采取合理措施制止，向有关部门报告并协助处理；
（四）按照规定公开信息，接受业主的监督，建立投诉受理制度，听取业主的意见和建议，及时作出答复；
（五）执行政府依法实施的应急处置措施和其他管理措施，积极配合政府及其有关部门、村（居）民委员会等开展应急处置、基层社会治理等工作；
（六）法律、法规规定以及物业服务合同约定的其他义务。
分项义务 · 「物业服务人应当履行下列义务：」
-/
def check_0c0536d35958_41 := review .obligation 6
theorem rule_0c0536d35958_41 (xs : List Item) :
    check_0c0536d35958_41 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_0c0536d35958_41 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_0c0536d35958_41 (List.replicate 6 .yes) = .clear := by decide
example : check_0c0536d35958_41 (List.replicate 6 .unknown) = .pending := by decide
example : check_0c0536d35958_41 (List.replicate 5 .no) = .wrongCount := by decide

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文
第四十七条　物业管理区域内禁止下列行为：
（一）损坏或者擅自变动房屋承重结构、主体结构；
（二）将没有防水要求的房间或者阳台改为卫生间、厨房，或者将卫生间改在下层住户的卧室、起居室、客厅、书房和厨房的上方；
（三）破坏或者擅自改变房屋外立面；
（四）擅自摆设摊点，无序停放车辆；
（五）在建筑物、构筑物或者树木上乱悬挂、乱张贴、乱涂写、乱刻画，在公共场地放置杂物；
（六）违法搭建建筑物、构筑物或者私挖地下空间；
（七）侵占绿地、毁坏共有部分的花草树木和绿化设施；
（八）损坏、挪用或者擅自拆除、停用消防设施、器材，埋压、圈占、遮挡消火栓或者占用防火间距，占用、堵塞、封闭公共疏散通道、消防通道；
（九）损坏或者擅自占用、改建物业共用部位；
（十）损坏或者擅自占用、移装共用设施设备；
（十一）违反规定饲养动物干扰他人正常生活；
（十二）制造超标噪音或者造成环境污染的违法行为；
（十三）在建筑物的公共门厅、疏散通道、安全出口、楼梯间以及不符合消防安全条件的室内场所停放电动自行车、电动摩托车，或者为电动自行车、电动摩托车及其电池充电；携带电动自行车、电动摩托车及其电池进入电梯轿厢；
（十四）从建筑物中抛掷物品；
（十五）法律、法规和管理规约禁止的其他行为。
物业管理区域内发生上述行为时，业主大会或者业主委员会有权依照法律、法规的规定和管理规约的约定，请求行为人停止侵害、排除妨碍、消除危险、恢复原状、赔偿损失；物业服务人应当及时予以劝阻、制止；劝阻、制止无效的，物业服务人、业主委员会应当及时报告有关部门，有关部门应当依法及时处理，相关业主和物业使用人应当积极予以配合。
分项禁止 · 「物业管理区域内禁止下列行为：」
-/
def check_0c0536d35958_47 := review .prohibition 15
theorem rule_0c0536d35958_47 (xs : List Item) :
    check_0c0536d35958_47 xs = .prohibited ↔ xs.length = 15 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 15 xs
example : check_0c0536d35958_47 (.yes :: List.replicate 14 .unknown) = .prohibited := by decide
example : check_0c0536d35958_47 (List.replicate 15 .no) = .clear := by decide
example : check_0c0536d35958_47 (List.replicate 15 .unknown) = .pending := by decide
example : check_0c0536d35958_47 (List.replicate 14 .yes) = .wrongCount := by decide

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文
第二条　本市行政区域内的生态文明建设促进与保障活动，适用本条例。
地域和事项 · 「本市行政区域内的生态文明建设促进与保障活动，适用本条例。」
-/
def domain_01c1ef5b7e52_2 : Domain := ⟨"广东省", "东莞市", "的生态文明建设促进与保障活动", false⟩
def check_01c1ef5b7e52_2 := route domain_01c1ef5b7e52_2
theorem rule_01c1ef5b7e52_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_01c1ef5b7e52_2 p c fact other = .included ↔ territory domain_01c1ef5b7e52_2 p c ∧
    fact domain_01c1ef5b7e52_2.subject = .yes ∧ (domain_01c1ef5b7e52_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_01c1ef5b7e52_2 p c fact other
example : check_01c1ef5b7e52_2 "广东省" "东莞市" (fun _ => .yes) .no = .included := by decide
example : check_01c1ef5b7e52_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_01c1ef5b7e52_2 "广东省" "东莞市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文
第二条　本条例适用于本市行政区域内电动自行车的生产、销售、登记、道路通行、停放、充电及其他相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内电动自行车的生产、销售、登记、道路通行、停放、充电及其他相关管理活动。」
-/
def domain_005da758baf8_2 : Domain := ⟨"广东省", "东莞市", "电动自行车的生产、销售、登记、道路通行、停放、充电及其他相关管理活动", false⟩
def check_005da758baf8_2 := route domain_005da758baf8_2
theorem rule_005da758baf8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_005da758baf8_2 p c fact other = .included ↔ territory domain_005da758baf8_2 p c ∧
    fact domain_005da758baf8_2.subject = .yes ∧ (domain_005da758baf8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_005da758baf8_2 p c fact other
example : check_005da758baf8_2 "广东省" "东莞市" (fun _ => .yes) .no = .included := by decide
example : check_005da758baf8_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_005da758baf8_2 "广东省" "东莞市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文
第十四条　禁止销售拼装、非法改装和加装的电动自行车。
任何单位和个人不得从事下列行为：
（一）拼装电动自行车；
（二）改装电动自行车的电动机、蓄电池等动力装置，或者更换不符合现行国家标准的电动机、蓄电池；
（三）改装电动自行车的速度装置，使最高时速超过现行国家标准；
（四）加装座位、车篷、遮阳伞、音响等影响通行安全的装置，但将后座改装为儿童安全座椅的除外；
（五）法律、法规规定的其他情形。
分项禁止 · 「任何单位和个人不得从事下列行为：」
-/
def check_005da758baf8_14 := review .prohibition 5
theorem rule_005da758baf8_14 (xs : List Item) :
    check_005da758baf8_14 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_005da758baf8_14 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_005da758baf8_14 (List.replicate 5 .no) = .clear := by decide
example : check_005da758baf8_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_005da758baf8_14 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文
第二十九条　在道路上驾驶电动自行车，驾驶人应当遵守下列规定：
（一）电动自行车制动器失效或者横过机动车道时，下车推行；
（二）在非机动车道内行驶；没有划设非机动车道的，靠车行道右侧行驶；
（三）非机动车道被占用无法正常通行时，可以在受阻路段借用相邻的机动车道靠右侧行驶，并在通过被占用路段后迅速驶回非机动车道；
（四）转弯、变更车道、靠边停车时减速慢行，转弯前，注意瞭望，伸手或打转向灯示意；转弯时让直行车辆、行人优先通行；超越前车时不得妨碍被超越车辆的正常行驶；
（五）行经人行横道遇行人正在通过时，让行人优先通行；
（六）骑行经过没有交通信号路口时，减速或者停车瞭望，确认安全后通过；
（七）行经人车流量较大路段、交叉路口、人行横道、急弯路等容易发生危险的路段时，不得超车；
（八）在夜间或者遇有雨、雾、霾、沙尘等低能见度情况下行驶时，应当开启照明灯光，减速慢行；
（九）法律、法规规定的其他情形。
分项义务 · 「在道路上驾驶电动自行车，驾驶人应当遵守下列规定：」
-/
def check_005da758baf8_29 := review .obligation 9
theorem rule_005da758baf8_29 (xs : List Item) :
    check_005da758baf8_29 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_005da758baf8_29 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_005da758baf8_29 (List.replicate 9 .yes) = .clear := by decide
example : check_005da758baf8_29 (List.replicate 9 .unknown) = .pending := by decide
example : check_005da758baf8_29 (List.replicate 8 .no) = .wrongCount := by decide

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文
第三十八条　电动自行车应当在专门的充电场所进行充电。无专门充电场所的，应当保证充电安全。
为电动自行车充电的，不得有下列行为：
（一）在楼梯间、疏散通道、安全出口、消防车通道、消防登高操作场地等公共区域充电；
（二）在共用走道的住宅内充电；
（三）在易燃易爆物品、火源、电热和燃气设施周围充电；
（四）私拉乱接充电线或者过长时间充电；
（五）使用违规改装蓄电设备或者不合格的蓄电池、充电设备充电；
（六）法律、法规规定的其他情形。
对违规充电行为，任何单位和个人有权予以劝阻，向物业服务人、村民委员会、居民委员会反映或者向消防救援机构、公安机关、市12345政府服务热线等举报。
分项禁止 · 「为电动自行车充电的，不得有下列行为：」
-/
def check_005da758baf8_38 := review .prohibition 6
theorem rule_005da758baf8_38 (xs : List Item) :
    check_005da758baf8_38 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_005da758baf8_38 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_005da758baf8_38 (List.replicate 6 .no) = .clear := by decide
example : check_005da758baf8_38 (List.replicate 6 .unknown) = .pending := by decide
example : check_005da758baf8_38 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《东莞市零散工业废水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733
原文
第二条　本条例适用于本市行政区域内零散工业废水的产生、收集、储存、转移、处理、排放等管理活动。
本条例所称的零散工业废水，是指企业事业单位和其他生产经营者在生产经营过程中产生的，日均产生量未超过三吨，不属于危险废物，且经批准或者备案的环境影响评价文件明确或者排污许可证、排污登记表登记载明需要转移处理的工业废水。
超出本条例适用范围需要转移处理的其他工业废水的产生、收集、储存、转移、处理、排放等活动，适用有关法律、法规的规定。
地域和事项 · 「本条例适用于本市行政区域内零散工业废水的产生、收集、储存、转移、处理、排放等管理活动。」
-/
def domain_5075cc15ef91_2 : Domain := ⟨"广东省", "东莞市", "零散工业废水的产生、收集、储存、转移、处理、排放等管理活动", false⟩
def check_5075cc15ef91_2 := route domain_5075cc15ef91_2
theorem rule_5075cc15ef91_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5075cc15ef91_2 p c fact other = .included ↔ territory domain_5075cc15ef91_2 p c ∧
    fact domain_5075cc15ef91_2.subject = .yes ∧ (domain_5075cc15ef91_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5075cc15ef91_2 p c fact other
example : check_5075cc15ef91_2 "广东省" "东莞市" (fun _ => .yes) .no = .included := by decide
example : check_5075cc15ef91_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5075cc15ef91_2 "广东省" "东莞市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《东莞市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930468675d0ed3
原文
第四条　市文化主管部门负责非物质文化遗产保护工作，具体履行下列职责：
（一）宣传、实施非物质文化遗产保护法律、法规和政策，督促相关单位、个人履行非物质文化遗产保护义务，提高全社会保护非物质文化遗产意识；
（二）组织制定并实施本市行政区域内非物质文化遗产保护规划；
（三）对本市行政区域内的非物质文化遗产资源状况进行调查，并建立非物质文化遗产档案和相关数据库；
（四）组织评审、推荐市级非物质文化遗产代表性项目，认定代表性传承人、保护单位、传承基地和非物质文化遗产工作站；
（五）组织开展非物质文化遗产传承、研究、传播、展示、交流活动；
（六）监督检查非物质文化遗产的保护、管理和利用情况，定期开展评估工作；
（七）其他非物质文化遗产保护的相关工作。
市发展改革、工业和信息化、教育、民族宗教、财政、农业农村、城市管理综合执法、市场监管、人力资源社会保障、自然资源、住房城乡建设、商务、版权等有关部门，按照各自职责做好非物质文化遗产保护工作。
市非物质文化遗产保护工作机构在市文化主管部门的领导下，组织实施非物质文化遗产保护工作。
分项义务 · 「市文化主管部门负责非物质文化遗产保护工作，具体履行下列职责：」
-/
def check_3dc571c50201_4 := review .obligation 7
theorem rule_3dc571c50201_4 (xs : List Item) :
    check_3dc571c50201_4 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_3dc571c50201_4 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_3dc571c50201_4 (List.replicate 7 .yes) = .clear := by decide
example : check_3dc571c50201_4 (List.replicate 7 .unknown) = .pending := by decide
example : check_3dc571c50201_4 (List.replicate 6 .no) = .wrongCount := by decide

/- 《东莞市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930468675d0ed3
原文
第十七条　市级、镇（街道）级非物质文化遗产代表性项目代表性传承人依法享有权利，并应当履行下列义务：
（一）开展传承活动，培养后继人才；
（二）妥善保存相关实物、资料；
（三）配合市文化主管部门和其他有关部门、镇人民政府（街道办事处）开展非物质文化遗产保护工作，并接受市文化主管部门的业务指导和监督检查；
（四）参与非物质文化遗产公益性展示、交流、传播等活动。
分项义务 · 「市级、镇（街道）级非物质文化遗产代表性项目代表性传承人依法享有权利，并应当履行下列义务：」
-/
def check_3dc571c50201_17 := review .obligation 4
theorem rule_3dc571c50201_17 (xs : List Item) :
    check_3dc571c50201_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_3dc571c50201_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_3dc571c50201_17 (List.replicate 4 .yes) = .clear := by decide
example : check_3dc571c50201_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_3dc571c50201_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《东莞市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930468675d0ed3
原文
第十九条　非物质文化遗产代表性项目代表性传承人具有下列情形之一的，市文化主管部门、镇人民政府（街道办事处）应当对本级代表性传承人资格予以取消，并重新认定该项目的代表性传承人：
（一）丧失中华人民共和国国籍的；
（二）采取弄虚作假等不正当手段取得资格的；
（三）无正当理由不履行义务，累计两次评估不合格的；
（四）违反法律、法规或者违背社会公德，造成重大不良社会影响的；
（五）自愿放弃或者其他应当取消代表性传承人资格的情形。
市级、镇（街道）级非物质文化遗产代表性项目代表性传承人因身体健康等原因丧失传承能力的，市文化主管部门、镇人民政府（街道办事处）可以认定其为名誉传承人，并重新认定该项目的代表性传承人。
列举情形之一 · 「非物质文化遗产代表性项目代表性传承人具有下列情形之一的，市文化主管部门、镇人民政府（街道办事处）应当对本级代表性传承人资格予以取消，并重新认定该项目的代表性传承人：」
-/
def check_3dc571c50201_19 := review .alternative 5
theorem rule_3dc571c50201_19 (xs : List Item) :
    check_3dc571c50201_19 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_3dc571c50201_19 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_3dc571c50201_19 (List.replicate 5 .no) = .clear := by decide
example : check_3dc571c50201_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_3dc571c50201_19 (List.replicate 4 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
