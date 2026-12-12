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

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文
第二条　本市行政区域内的优化营商环境工作，适用本条例。
地域和事项 · 「本市行政区域内的优化营商环境工作，适用本条例。」
-/
def domain_2def7840c361_2 : Domain := ⟨"江苏省", "南通市", "的优化营商环境工作", false⟩
def check_2def7840c361_2 := route domain_2def7840c361_2
theorem rule_2def7840c361_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2def7840c361_2 p c fact other = .included ↔ territory domain_2def7840c361_2 p c ∧
    fact domain_2def7840c361_2.subject = .yes ∧ (domain_2def7840c361_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2def7840c361_2 p c fact other
example : check_2def7840c361_2 "江苏省" "南通市" (fun _ => .yes) .no = .included := by decide
example : check_2def7840c361_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2def7840c361_2 "江苏省" "南通市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文
第二条　本市行政区域内的住宅物业管理活动及其监督管理，适用本条例。
本条例所称住宅物业管理（以下简称物业管理），是指业主通过选聘物业服务企业或者自行对物业管理区域内的建筑物、构筑物及配套的设施设备和相关场地进行维修、养护和管理，维护环境卫生和相关秩序的活动。
地域和事项 · 「本市行政区域内的住宅物业管理活动及其监督管理，适用本条例。」
-/
def domain_2af68e9d832a_2 : Domain := ⟨"江苏省", "南通市", "的住宅物业管理活动及其监督管理", false⟩
def check_2af68e9d832a_2 := route domain_2af68e9d832a_2
theorem rule_2af68e9d832a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2af68e9d832a_2 p c fact other = .included ↔ territory domain_2af68e9d832a_2 p c ∧
    fact domain_2af68e9d832a_2.subject = .yes ∧ (domain_2af68e9d832a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2af68e9d832a_2 p c fact other
example : check_2af68e9d832a_2 "江苏省" "南通市" (fun _ => .yes) .no = .included := by decide
example : check_2af68e9d832a_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2af68e9d832a_2 "江苏省" "南通市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文
第十五条　业主委员会及其成员不得有下列行为：
（一）阻挠业主大会行使职权，拒绝执行业主大会决定；
（二）违反规定使用业主大会或者业主委员会印章；
（三）转移、隐匿、篡改、毁弃有关文件、资料，或者拒绝、拖延提供业主有权查询的文件、资料；
（四）未经业主大会决定，擅自与物业服务企业签订或者解除物业服务合同；
（五）挪用、侵占物业公共收益等业主共有财产；
（六）索取、收受房屋建设、物业服务、维修保养等单位或者有利害关系的业主提供的财物或者其他利益；
（七）利用职务之便为自己或者他人在物业收费、停车等方面谋取不当利益；
（八）挪用住宅专项维修资金；
（九）打击报复、诽谤、陷害有关投诉人、举报人；
（十）其他侵害业主合法权益的行为。
业主委员会成员有前款行为之一的，业主大会可以按照议事规则予以罢免，并在物业管理区域内显著位置公告。县级物业管理主管部门、街道办事处（镇人民政府）、居（村）民委员会应当给予指导和协助。
分项禁止 · 「业主委员会及其成员不得有下列行为：」
-/
def check_2af68e9d832a_15 := review .prohibition 10
theorem rule_2af68e9d832a_15 (xs : List Item) :
    check_2af68e9d832a_15 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_2af68e9d832a_15 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_2af68e9d832a_15 (List.replicate 10 .no) = .clear := by decide
example : check_2af68e9d832a_15 (List.replicate 10 .unknown) = .pending := by decide
example : check_2af68e9d832a_15 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文
第二十条　有下列情形之一的，可以成立物业管理委员会代行业主大会和业主委员会职责：
（一）不具备成立业主大会条件的；
（二）具备成立业主大会条件但未成立，经县级物业管理主管部门、街道办事处（镇人民政府）指导后仍不能成立的。
业主委员会长期不能正常开展工作，经县级物业管理主管部门、街道办事处（镇人民政府）多次指导重新选举，不能产生新的业主委员会的，可以成立物业管理委员会代行其职责。
物业管理委员会代行业主大会和业主委员会职责期间，街道办事处（镇人民政府）对能够成立业主大会的，应当指导筹备工作，成立业主大会；能够选举产生业主委员会的，应当指导产生业主委员会。
列举情形之一 · 「有下列情形之一的，可以成立物业管理委员会代行业主大会和业主委员会职责：」
-/
def check_2af68e9d832a_20 := review .alternative 2
theorem rule_2af68e9d832a_20 (xs : List Item) :
    check_2af68e9d832a_20 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_2af68e9d832a_20 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_2af68e9d832a_20 (List.replicate 2 .no) = .clear := by decide
example : check_2af68e9d832a_20 (List.replicate 2 .unknown) = .pending := by decide
example : check_2af68e9d832a_20 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文
第二条　本市行政区域内全域旅游的规划建设、产业促进、服务保障、规范管理等活动，适用本条例。
本条例所称全域旅游，是指将本市行政区域作为完整旅游目的地，以旅游业为优势产业，统一规划布局、优化公共服务、推进产业融合、加强综合管理、实施系统营销，更好满足旅游消费需求，促进经济社会协调发展的旅游发展模式。
地域和事项 · 「本市行政区域内全域旅游的规划建设、产业促进、服务保障、规范管理等活动，适用本条例。」
-/
def domain_b5ae21e98051_2 : Domain := ⟨"江苏省", "南通市", "全域旅游的规划建设、产业促进、服务保障、规范管理等活动", false⟩
def check_b5ae21e98051_2 := route domain_b5ae21e98051_2
theorem rule_b5ae21e98051_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b5ae21e98051_2 p c fact other = .included ↔ territory domain_b5ae21e98051_2 p c ∧
    fact domain_b5ae21e98051_2.subject = .yes ∧ (domain_b5ae21e98051_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b5ae21e98051_2 p c fact other
example : check_b5ae21e98051_2 "江苏省" "南通市" (fun _ => .yes) .no = .included := by decide
example : check_b5ae21e98051_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b5ae21e98051_2 "江苏省" "南通市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文
第四十六条　旅行社、旅游景区以及为旅游者提供交通、住宿、购物、餐饮、娱乐等服务的经营者，应当依法诚信经营，提高服务品质，不得有下列行为：
（一）发布虚假信息，欺骗、误导旅游者；
（二）诱骗、强迫或者变相强迫旅游者购买商品或者接受服务；
（三）在标价之外加价出售商品或者提供服务，收取未予标明的费用；
（四）以拦截车辆、纠缠、围堵、尾随等方式向旅游者推销商品或者服务；
（五）非法使用、披露旅游者个人信息；
（六）法律、法规禁止的其他行为。
未取得旅行社业务经营许可的单位和个人，不得利用行业组织、学会、车友会、俱乐部、网络社交工具等形式，以及产品销售、教育培训等活动，从事旅行社经营业务。
分项禁止 · 「旅行社、旅游景区以及为旅游者提供交通、住宿、购物、餐饮、娱乐等服务的经营者，应当依法诚信经营，提高服务品质，不得有下列行为：」
-/
def check_b5ae21e98051_46 := review .prohibition 6
theorem rule_b5ae21e98051_46 (xs : List Item) :
    check_b5ae21e98051_46 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_b5ae21e98051_46 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_b5ae21e98051_46 (List.replicate 6 .no) = .clear := by decide
example : check_b5ae21e98051_46 (List.replicate 6 .unknown) = .pending := by decide
example : check_b5ae21e98051_46 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文
第二条　本市行政区域内养老服务以及相关监督管理活动，适用本条例。
本条例所称养老服务，是指在家庭成员以及其他赡养人、扶养人承担赡养、扶养义务的基础上，由政府和社会为老年人提供的生活照料、康复护理、健康管理、精神慰藉、紧急救援、安宁疗护等服务。
地域和事项 · 「本市行政区域内养老服务以及相关监督管理活动，适用本条例。」
-/
def domain_0b0128ef2a8e_2 : Domain := ⟨"江苏省", "南通市", "养老服务以及相关监督管理活动", false⟩
def check_0b0128ef2a8e_2 := route domain_0b0128ef2a8e_2
theorem rule_0b0128ef2a8e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0b0128ef2a8e_2 p c fact other = .included ↔ territory domain_0b0128ef2a8e_2 p c ∧
    fact domain_0b0128ef2a8e_2.subject = .yes ∧ (domain_0b0128ef2a8e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0b0128ef2a8e_2 p c fact other
example : check_0b0128ef2a8e_2 "江苏省" "南通市" (fun _ => .yes) .no = .included := by decide
example : check_0b0128ef2a8e_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0b0128ef2a8e_2 "江苏省" "南通市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文
第二条　本市行政区域内建筑垃圾的产生、收集、贮存、运输、利用、处置及其监督管理等活动，适用本条例。
本条例所称建筑垃圾，是指建设单位、施工单位新建、改建、扩建和拆除各类建筑物、构筑物、管网等，以及居民装饰装修房屋过程中产生的弃土、弃料和其他固体废物。
前款规定的建筑垃圾中属于危险废物的，依照危险废物污染防治相关法律、法规的规定处理。
地域和事项 · 「本市行政区域内建筑垃圾的产生、收集、贮存、运输、利用、处置及其监督管理等活动，适用本条例。」
-/
def domain_3024b1473153_2 : Domain := ⟨"江苏省", "南通市", "建筑垃圾的产生、收集、贮存、运输、利用、处置及其监督管理等活动", false⟩
def check_3024b1473153_2 := route domain_3024b1473153_2
theorem rule_3024b1473153_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3024b1473153_2 p c fact other = .included ↔ territory domain_3024b1473153_2 p c ∧
    fact domain_3024b1473153_2.subject = .yes ∧ (domain_3024b1473153_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3024b1473153_2 p c fact other
example : check_3024b1473153_2 "江苏省" "南通市" (fun _ => .yes) .no = .included := by decide
example : check_3024b1473153_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3024b1473153_2 "江苏省" "南通市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文
第十八条　建筑垃圾运输车辆应当符合下列要求：
（一）车辆车厢尾部安装放大号牌、车身侧面喷涂企业名称等明显标志；
（二）安装使用符合技术要求的密闭运输装置、安全防护设施以及卫星定位系统、行驶记录仪、装卸记录仪等设备，并接受城市管理部门监管信息系统的监控；
（三）法律、法规规定的其他要求。
分项义务 · 「建筑垃圾运输车辆应当符合下列要求：」
-/
def check_3024b1473153_18 := review .obligation 3
theorem rule_3024b1473153_18 (xs : List Item) :
    check_3024b1473153_18 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_3024b1473153_18 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_3024b1473153_18 (List.replicate 3 .yes) = .clear := by decide
example : check_3024b1473153_18 (List.replicate 3 .unknown) = .pending := by decide
example : check_3024b1473153_18 (List.replicate 2 .no) = .wrongCount := by decide

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文
第十九条　运输建筑垃圾应当遵守下列规定：
（一）查看建筑垃圾处置核准文件；
（二）分类运输建筑垃圾；
（三）密闭运输，保持车辆（船舶）外部整洁，不得沿途泄漏；
（四）按照规定的时间、路线行驶；
（五）遵守道路交通安全法律、法规，严禁超载、超速；
（六）法律、法规规定的其他要求。
分项义务 · 「运输建筑垃圾应当遵守下列规定：」
-/
def check_3024b1473153_19 := review .obligation 6
theorem rule_3024b1473153_19 (xs : List Item) :
    check_3024b1473153_19 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_3024b1473153_19 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_3024b1473153_19 (List.replicate 6 .yes) = .clear := by decide
example : check_3024b1473153_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_3024b1473153_19 (List.replicate 5 .no) = .wrongCount := by decide

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文
第二十三条　建筑垃圾中转调配场所应当符合下列要求：
（一）与处理建筑垃圾规模相适应的分类堆放、分拣和作业场地；
（二）设置围墙、围挡、视频监控等设施，硬化出入口道路；
（三）配备作业机械和照明、降尘、排水以及车辆冲洗等设施设备；
（四）配置专人管理，设置警示标志和管理制度公示牌；
（五）法律、法规和国家、省技术标准规定的其他要求。
港口码头从事建筑垃圾中转调配业务的，应当符合前款规定。
分项义务 · 「建筑垃圾中转调配场所应当符合下列要求：」
-/
def check_3024b1473153_23 := review .obligation 5
theorem rule_3024b1473153_23 (xs : List Item) :
    check_3024b1473153_23 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3024b1473153_23 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3024b1473153_23 (List.replicate 5 .yes) = .clear := by decide
example : check_3024b1473153_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_3024b1473153_23 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文
第二十四条　建筑垃圾资源化利用场所除符合本条例第二十三条第一款第一项至第四项的规定外，应当符合下列要求：
（一）加强对相关设施、设备和场所的管理和维护，保证其正常运行和使用；
（二）生产规模和资源化产品质量符合国家规定的要求和标准；
（三）法律、法规和国家、省技术标准规定的其他要求。
分项义务 · 「建筑垃圾资源化利用场所除符合本条例第二十三条第一款第一项至第四项的规定外，应当符合下列要求：」
-/
def check_3024b1473153_24 := review .obligation 3
theorem rule_3024b1473153_24 (xs : List Item) :
    check_3024b1473153_24 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_3024b1473153_24 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_3024b1473153_24 (List.replicate 3 .yes) = .clear := by decide
example : check_3024b1473153_24 (List.replicate 3 .unknown) = .pending := by decide
example : check_3024b1473153_24 (List.replicate 2 .no) = .wrongCount := by decide

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文
第二十五条　建筑垃圾固定填埋场所应当符合下列要求：
（一）配备摊铺、碾压、防渗、消杀等设施设备；
（二）采取预处理措施，降低物料含水率，符合要求后方可填埋，保持场区排水设施完好；
（三）堆体高度、宽度、坡度、压实度等符合相关规定，确保堆体稳定；
（四）配置专人管理，设置警示标志和管理制度公示牌；
（五）有封场绿化、复垦或者平整设计方案；
（六）法律、法规和国家、省技术标准规定的其他要求。
建筑垃圾固定填埋场所不得受纳未经分类的混合垃圾和可能造成环境污染的有毒有害垃圾。
分项义务 · 「建筑垃圾固定填埋场所应当符合下列要求：」
-/
def check_3024b1473153_25 := review .obligation 6
theorem rule_3024b1473153_25 (xs : List Item) :
    check_3024b1473153_25 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_3024b1473153_25 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_3024b1473153_25 (List.replicate 6 .yes) = .clear := by decide
example : check_3024b1473153_25 (List.replicate 6 .unknown) = .pending := by decide
example : check_3024b1473153_25 (List.replicate 5 .no) = .wrongCount := by decide

/- 《南通市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858512fb281211
原文
第八条　房屋使用安全责任人应当履行下列义务：
（一）按照规划、设计的要求和依法批准的用途，合理使用房屋；
（二）按照规定进行房屋（含建筑幕墙和外墙外保温系统）安全检查、维修养护工作，及时消除房屋安全隐患；
（三）按照规定进行房屋装饰装修；
（四）按照规定对房屋进行检测、鉴定，并对危险房屋采取治理措施；
（五）法律、法规规定的其他房屋使用安全义务。
房屋共有部分的安全管理，由房屋使用安全责任人依法共同承担；委托物业服务企业的，物业服务企业应当按照约定承担房屋安全管理责任，并建立相应的管理档案。
分项义务 · 「房屋使用安全责任人应当履行下列义务：」
-/
def check_e2a012d66b7d_8 := review .obligation 5
theorem rule_e2a012d66b7d_8 (xs : List Item) :
    check_e2a012d66b7d_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e2a012d66b7d_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e2a012d66b7d_8 (List.replicate 5 .yes) = .clear := by decide
example : check_e2a012d66b7d_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_e2a012d66b7d_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南通市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858512fb281211
原文
第九条　房屋装饰装修禁止实施下列危害房屋安全的行为：
（一）擅自变动房屋建筑主体和承重结构；
（二）擅自超过设计标准增加房屋使用荷载；
（三）法律、法规规定的其他危害房屋安全的行为。
分项禁止 · 「房屋装饰装修禁止实施下列危害房屋安全的行为：」
-/
def check_e2a012d66b7d_9 := review .prohibition 3
theorem rule_e2a012d66b7d_9 (xs : List Item) :
    check_e2a012d66b7d_9 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_e2a012d66b7d_9 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_e2a012d66b7d_9 (List.replicate 3 .no) = .clear := by decide
example : check_e2a012d66b7d_9 (List.replicate 3 .unknown) = .pending := by decide
example : check_e2a012d66b7d_9 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《南通市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858512fb281211
原文
第十一条　可以不申请办理施工许可证的住宅装饰装修，涉及在楼面结构层开凿、扩大洞口的，房屋使用安全责任人应当在开工前向房屋所在地县级住房和城乡建设部门申请办理房屋楼面结构变动许可。
申请房屋楼面结构变动许可应当提交下列材料：
（一）行政许可申请书；
（二）申请人身份证明；
（三）不动产权属证书或者其他确认权利的有效证明；
（四）房屋原设计单位或者具有相应资质等级的设计单位出具的房屋结构变动设计方案。
可以不申请办理施工许可证的非住宅装饰装修活动，依照有关法律、法规和规章的规定执行。
分项义务 · 「申请房屋楼面结构变动许可应当提交下列材料：」
-/
def check_e2a012d66b7d_11 := review .obligation 4
theorem rule_e2a012d66b7d_11 (xs : List Item) :
    check_e2a012d66b7d_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e2a012d66b7d_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e2a012d66b7d_11 (List.replicate 4 .yes) = .clear := by decide
example : check_e2a012d66b7d_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_e2a012d66b7d_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《南通市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858512fb281211
原文
第十六条　有下列情形之一的，房屋使用安全责任人应当委托鉴定单位进行房屋安全鉴定：
（一）房屋主体和承重结构出现明显异常情况的；
（二）建筑幕墙或者外墙外保温系统的面板、连接构件或者局部墙面等出现异常变形、脱落、爆裂现象的；
（三）房屋遭受台风、洪涝、地震等重大自然灾害损坏，需要继续使用的；
（四）房屋达到设计使用年限，需要继续使用的；
（五）农村宅基地自建房屋用于经营性活动或者其他涉及公共安全的；
（六）改变原规划、设计的要求或者依法批准的用途，改造为人员密集场所的；
（七）法律、法规规定的其他应当进行鉴定的情形。
房屋所在地镇人民政府（街道办事处）发现房屋存在应当委托鉴定情形的，应当及时通知房屋使用安全责任人委托鉴定。紧急情况下，镇人民政府（街道办事处）可以组织房屋安全鉴定，鉴定费用由房屋使用安全责任人承担。
有第一款第三项情形危及公共安全的，由市、县级人民政府组织鉴定。
列举情形之一 · 「有下列情形之一的，房屋使用安全责任人应当委托鉴定单位进行房屋安全鉴定：」
-/
def check_e2a012d66b7d_16 := review .alternative 7
theorem rule_e2a012d66b7d_16 (xs : List Item) :
    check_e2a012d66b7d_16 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_e2a012d66b7d_16 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_e2a012d66b7d_16 (List.replicate 7 .no) = .clear := by decide
example : check_e2a012d66b7d_16 (List.replicate 7 .unknown) = .pending := by decide
example : check_e2a012d66b7d_16 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规规定，体现社会主义核心价值观，符合社会主义道德和公序良俗的要求，推动社会文明进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_1aff33edb91e_2 : Domain := ⟨"江苏省", "南通市", "的文明行为促进工作", false⟩
def check_1aff33edb91e_2 := route domain_1aff33edb91e_2
theorem rule_1aff33edb91e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1aff33edb91e_2 p c fact other = .included ↔ territory domain_1aff33edb91e_2 p c ∧
    fact domain_1aff33edb91e_2.subject = .yes ∧ (domain_1aff33edb91e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1aff33edb91e_2 p c fact other
example : check_1aff33edb91e_2 "江苏省" "南通市" (fun _ => .yes) .no = .included := by decide
example : check_1aff33edb91e_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1aff33edb91e_2 "江苏省" "南通市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文
第二十二条　公民应当文明养犬，禁止下列行为：
（一）携犬出户不系犬绳；
（二）携犬出户不即时清除犬只粪便；
（三）犬吠干扰他人正常生活；
（四）携犬进入学校、医院、文化艺术场馆、体育场馆、商场、饭店、农贸市场等人员密集场所或者乘坐公共汽车等公共交通工具（工作状态的导盲犬、军警犬除外）；
（五）携犬乘坐电梯不采取怀抱犬只、为犬戴嘴套或者将犬装入犬笼、犬袋等措施避让他人；
（六）在禁养区内饲养烈性犬、大型犬；
（七）其他不文明养犬行为。
前款第六项规定的本市市区、县（市）的禁养区范围分别由市、县级人民政府确定，并向社会公布。烈性犬、大型犬的品种、体型认定标准由市公安机关会同市农业农村部门确定并向社会公布。
分项禁止 · 「公民应当文明养犬，禁止下列行为：」
-/
def check_1aff33edb91e_22 := review .prohibition 7
theorem rule_1aff33edb91e_22 (xs : List Item) :
    check_1aff33edb91e_22 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_1aff33edb91e_22 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_1aff33edb91e_22 (List.replicate 7 .no) = .clear := by decide
example : check_1aff33edb91e_22 (List.replicate 7 .unknown) = .pending := by decide
example : check_1aff33edb91e_22 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文
第二十五条　设置道路临时停车泊位应当符合下列要求：
（一）不影响道路交通安全畅通；
（二）严格控制数量；
（三）与区域停车场供求状况、通行条件和道路承载能力相适应；
（四）区分不同时段、不同用途的停车需求；
（五）符合泊位设置规范；
（六）遵守法律、法规的其他规定。
分项义务 · 「设置道路临时停车泊位应当符合下列要求：」
-/
def check_ce0b4a0c23b1_25 := review .obligation 6
theorem rule_ce0b4a0c23b1_25 (xs : List Item) :
    check_ce0b4a0c23b1_25 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ce0b4a0c23b1_25 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ce0b4a0c23b1_25 (List.replicate 6 .yes) = .clear := by decide
example : check_ce0b4a0c23b1_25 (List.replicate 6 .unknown) = .pending := by decide
example : check_ce0b4a0c23b1_25 (List.replicate 5 .no) = .wrongCount := by decide

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文
第二十九条　道路临时停车泊位有下列情形之一的，应当及时调整或者撤除：
（一）道路交通状况发生变化，停车泊位影响行人、车辆正常通行；
（二）周边停车场投入使用并且可以满足停车需要；
（三）停车泊位使用率过低；
（四）因城市基础设施或者其他公共设施建设需要；
（五）其他需要调整或者撤除的情形。
调整或者撤除道路临时停车泊位的，公安机关交通管理部门应当在七日前向社会公告，因交通管制以及其他紧急情况依法需要即时调整或者撤除的除外。
道路临时停车泊位撤除后，原施划主体应当及时恢复道路原状。
列举情形之一 · 「道路临时停车泊位有下列情形之一的，应当及时调整或者撤除：」
-/
def check_ce0b4a0c23b1_29 := review .alternative 5
theorem rule_ce0b4a0c23b1_29 (xs : List Item) :
    check_ce0b4a0c23b1_29 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_ce0b4a0c23b1_29 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_ce0b4a0c23b1_29 (List.replicate 5 .no) = .clear := by decide
example : check_ce0b4a0c23b1_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_ce0b4a0c23b1_29 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文
第四十八条　停车人在停车场停车应当遵守下列规定：
（一）服从引导，有序停车入位；
（二）按照规定交纳停车费；
（三）爱护停车设施设备；
（四）不得违规占用无障碍停车泊位、新能源汽车充电泊位；
（五）不得在发动机运转的状态下长时间停车；
（六）不得装载易燃、易爆、有毒、有害等危险物品进入停车场；
（七）法律、法规的其他规定。
分项义务 · 「停车人在停车场停车应当遵守下列规定：」
-/
def check_ce0b4a0c23b1_48 := review .obligation 7
theorem rule_ce0b4a0c23b1_48 (xs : List Item) :
    check_ce0b4a0c23b1_48 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_ce0b4a0c23b1_48 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_ce0b4a0c23b1_48 (List.replicate 7 .yes) = .clear := by decide
example : check_ce0b4a0c23b1_48 (List.replicate 7 .unknown) = .pending := by decide
example : check_ce0b4a0c23b1_48 (List.replicate 6 .no) = .wrongCount := by decide

/- 《南通市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926
原文
第二条　本市行政区域内水利工程的管理、保护和利用，适用本条例。
本条例所称水利工程，是指承担防洪、除涝、蓄水、引水、提水、灌排、节水等功能的各类工程及其附属配套设施，包括河道、涵闸、抽水站、堤防、灌区、湖泊、水库等。
地域和事项 · 「本市行政区域内水利工程的管理、保护和利用，适用本条例。」
-/
def domain_39f3af7ad3ce_2 : Domain := ⟨"江苏省", "南通市", "水利工程的管理、保护和利用", false⟩
def check_39f3af7ad3ce_2 := route domain_39f3af7ad3ce_2
theorem rule_39f3af7ad3ce_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_39f3af7ad3ce_2 p c fact other = .included ↔ territory domain_39f3af7ad3ce_2 p c ∧
    fact domain_39f3af7ad3ce_2.subject = .yes ∧ (domain_39f3af7ad3ce_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_39f3af7ad3ce_2 p c fact other
example : check_39f3af7ad3ce_2 "江苏省" "南通市" (fun _ => .yes) .no = .included := by decide
example : check_39f3af7ad3ce_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_39f3af7ad3ce_2 "江苏省" "南通市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文
第四条　消防救援部门应当依法履行下列工作职责：
（一）负责本行政区域内的消防安全监督管理，统筹协调、组织指导有关部门履行消防安全职责，推动落实消防安全责任制；
（二）组织开展城乡综合性消防救援，按照规定参与森林、内河火灾扑救和抢险救援、特种灾害事故救援；
（三）组织开展火灾预防、消防监督执法、消防宣传教育以及火灾事故调查处理相关工作；
（四）按照规定负责政府专职消防救援队伍人员管理、力量调度、现场指挥和执勤训练；
（五）对单位专职消防队、志愿消防队等进行业务指导和培训；
（六）法律、法规、规章规定的其他消防工作职责。
分项义务 · 「消防救援部门应当依法履行下列工作职责：」
-/
def check_499aab650e6e_4 := review .obligation 6
theorem rule_499aab650e6e_4 (xs : List Item) :
    check_499aab650e6e_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_499aab650e6e_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_499aab650e6e_4 (List.replicate 6 .yes) = .clear := by decide
example : check_499aab650e6e_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_499aab650e6e_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文
第二十八条　风景区内禁止下列行为：
（一）炸鱼、毒鱼、电鱼，设网以及使用抛钩等危险方式捕鱼，擅自在濠河水体养殖、投放外来物种或者其他不符合生态环境保护要求的物种；
（二）擅自航行、停泊、水上作业或者进行水上滑板等活动；
（三）在禁止区域或者时段游泳、垂钓；
（四）损坏树木花草，破坏绿化设施，擅自占用绿地、广场、步道、水域；
（五）在景物、建（构）筑物和设施上涂写、刻画，攀爬、刻划树木，擅自张贴、悬挂、晾晒物品，踩踏观赏草坪等禁止进入的绿地；
（六）乱扔垃圾，焚烧落叶等物质，随地便溺；
（七）违规停放车辆；
（八）未经批准饲养家禽、家畜；
（九）携犬不束牵引绳，不清理宠物粪便，携犬进入禁止区域；
（十）娱乐健身等活动违反有关法律、法规规定，制造噪声干扰他人正常生活；
（十一）其他影响和破坏风景区资源、环境和设施的行为。
前款第三项、第五项、第九项规定的禁止区域、时段、禁止进入的绿地由风景区管理机构划定，向社会公布。
分项禁止 · 「风景区内禁止下列行为：」
-/
def check_a3db6795d574_28 := review .prohibition 11
theorem rule_a3db6795d574_28 (xs : List Item) :
    check_a3db6795d574_28 xs = .prohibited ↔ xs.length = 11 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 11 xs
example : check_a3db6795d574_28 (.yes :: List.replicate 10 .unknown) = .prohibited := by decide
example : check_a3db6795d574_28 (List.replicate 11 .no) = .clear := by decide
example : check_a3db6795d574_28 (List.replicate 11 .unknown) = .pending := by decide
example : check_a3db6795d574_28 (List.replicate 10 .yes) = .wrongCount := by decide

/- 《南通市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08410f08905bc
原文
第二条　本市行政区域内烟花爆竹的燃放及有关监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内烟花爆竹的燃放及有关监督管理活动，适用本条例。」
-/
def domain_c4bf616964bd_2 : Domain := ⟨"江苏省", "南通市", "烟花爆竹的燃放及有关监督管理活动", false⟩
def check_c4bf616964bd_2 := route domain_c4bf616964bd_2
theorem rule_c4bf616964bd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c4bf616964bd_2 p c fact other = .included ↔ territory domain_c4bf616964bd_2 p c ∧
    fact domain_c4bf616964bd_2.subject = .yes ∧ (domain_c4bf616964bd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c4bf616964bd_2 p c fact other
example : check_c4bf616964bd_2 "江苏省" "南通市" (fun _ => .yes) .no = .included := by decide
example : check_c4bf616964bd_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c4bf616964bd_2 "江苏省" "南通市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南通市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08410f08905bc
原文
第七条　本市市区城市建成区内除本条例第四条、第五条第一款规定的区域和地点外的其他区域为限制燃放烟花爆竹区域，具体范围由市人民政府向社会公布。
在限制燃放烟花爆竹区域应当遵守下列规定：
（一）每日二十一时至次日八时禁止燃放烟花爆竹（农历除夕至正月初五除外）；
（二）禁止燃放礼花类、升空类、组合烟花类烟花爆竹。
市人民政府可以根据实际情况，对本市市区限制燃放烟花爆竹的区域、时间和种类进行调整，并向社会公布。
分项义务 · 「在限制燃放烟花爆竹区域应当遵守下列规定：」
-/
def check_c4bf616964bd_7 := review .obligation 2
theorem rule_c4bf616964bd_7 (xs : List Item) :
    check_c4bf616964bd_7 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_c4bf616964bd_7 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_c4bf616964bd_7 (List.replicate 2 .yes) = .clear := by decide
example : check_c4bf616964bd_7 (List.replicate 2 .unknown) = .pending := by decide
example : check_c4bf616964bd_7 (List.replicate 1 .no) = .wrongCount := by decide

/- 《南通市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08410f08905bc
原文
第九条　燃放烟花爆竹应当遵守下列要求：
（一）不得向烟花爆竹零售点、行人、车辆、建筑物、构筑物、建筑工地、树木、河道、公共绿地、窨井等投掷烟花爆竹；
（二）不得在建筑物、构筑物内燃放或者从建筑物、构筑物向外抛掷烟花爆竹；
（三）不得在车辆、船舶等交通工具上燃放烟花爆竹；
（四）不得妨碍行人、车辆安全通行；
（五）不得采用其他危害公共安全和人身、财产安全的方式燃放烟花爆竹。
无民事行为能力人或者限制民事行为能力人燃放烟花爆竹的，应当由监护人或者其他完全民事行为能力人陪同。
分项义务 · 「燃放烟花爆竹应当遵守下列要求：」
-/
def check_c4bf616964bd_9 := review .obligation 5
theorem rule_c4bf616964bd_9 (xs : List Item) :
    check_c4bf616964bd_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c4bf616964bd_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c4bf616964bd_9 (List.replicate 5 .yes) = .clear := by decide
example : check_c4bf616964bd_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_c4bf616964bd_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南通市生态环境损害赔偿程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084109b2e20d4
原文
第五条　生态环境损害调查应当包括下列内容：
（一）生态环境损害事件行为人的基本信息；
（二）生态环境损害事件发生的时间、地点、经过、原因等基本情况；
（三）生态环境损害事件影响范围和损害程度；
（四）生态环境损害现状和处置的基本情况；
（五）与生态环境损害事项有关的其他内容。
调查结束后应当形成调查结论。
分项义务 · 「生态环境损害调查应当包括下列内容：」
-/
def check_7e454b7ad512_5 := review .obligation 5
theorem rule_7e454b7ad512_5 (xs : List Item) :
    check_7e454b7ad512_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7e454b7ad512_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7e454b7ad512_5 (List.replicate 5 .yes) = .clear := by decide
example : check_7e454b7ad512_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_7e454b7ad512_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南通市生态环境损害赔偿程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084109b2e20d4
原文
第九条　有下列情形之一的，经赔偿权利人指定的部门或者机构负责人批准，可以中止生态环境损害调查：
（一）无法确定赔偿义务人或者赔偿义务人下落不明；
（二）因相关刑事案件办理致使调查暂时无法进行；
（三）因不可抗力致使调查暂时无法进行；
（四）其他可以中止调查的情形。
中止调查的原因消除后，应当立即恢复调查。
列举情形之一 · 「有下列情形之一的，经赔偿权利人指定的部门或者机构负责人批准，可以中止生态环境损害调查：」
-/
def check_7e454b7ad512_9 := review .alternative 4
theorem rule_7e454b7ad512_9 (xs : List Item) :
    check_7e454b7ad512_9 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_7e454b7ad512_9 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_7e454b7ad512_9 (List.replicate 4 .no) = .clear := by decide
example : check_7e454b7ad512_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_7e454b7ad512_9 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《南通市生态环境损害赔偿程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084109b2e20d4
原文
第十一条　经损害调查需要索赔磋商的，赔偿权利人指定的部门或者机构应当向赔偿义务人制发生态环境损害赔偿磋商告知书。生态环境损害赔偿磋商告知书应当包括下列内容：
（一）赔偿义务人的基本信息；
（二）生态环境损害事实和赔偿依据；
（三）履行赔偿义务的方式和期限；
（四）赔偿义务人回复的方式和期限；
（五）制发告知书的部门或者机构名称、日期。
分项义务 · 「生态环境损害赔偿磋商告知书应当包括下列内容：」
-/
def check_7e454b7ad512_11 := review .obligation 5
theorem rule_7e454b7ad512_11 (xs : List Item) :
    check_7e454b7ad512_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7e454b7ad512_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7e454b7ad512_11 (List.replicate 5 .yes) = .clear := by decide
example : check_7e454b7ad512_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_7e454b7ad512_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南通市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0841013fa05ac
原文
第八条　畜禽养殖专业户从事养殖活动，应当遵守下列规定：
（一）符合畜牧业发展规划、畜禽养殖污染防治规划；
（二）满足动物防疫条件要求；
（三）符合生态环境保护管理要求；
（四）符合土地管理规定；
（五）法律、法规规定的其他要求。
分项义务 · 「畜禽养殖专业户从事养殖活动，应当遵守下列规定：」
-/
def check_e4888f7058ec_8 := review .obligation 5
theorem rule_e4888f7058ec_8 (xs : List Item) :
    check_e4888f7058ec_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e4888f7058ec_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e4888f7058ec_8 (List.replicate 5 .yes) = .clear := by decide
example : check_e4888f7058ec_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_e4888f7058ec_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文
第二条　本市行政区域内的科技创新促进活动，适用本条例。
地域和事项 · 「本市行政区域内的科技创新促进活动，适用本条例。」
-/
def domain_84f95c50e780_2 : Domain := ⟨"江苏省", "南通市", "的科技创新促进活动", false⟩
def check_84f95c50e780_2 := route domain_84f95c50e780_2
theorem rule_84f95c50e780_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_84f95c50e780_2 p c fact other = .included ↔ territory domain_84f95c50e780_2 p c ∧
    fact domain_84f95c50e780_2.subject = .yes ∧ (domain_84f95c50e780_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_84f95c50e780_2 p c fact other
example : check_84f95c50e780_2 "江苏省" "南通市" (fun _ => .yes) .no = .included := by decide
example : check_84f95c50e780_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_84f95c50e780_2 "江苏省" "南通市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南通市网络餐饮服务食品安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ac6588463f8
原文
第二条　本市行政区域内网络餐饮服务食品安全及其监督管理，适用本条例。
地域和事项 · 「本市行政区域内网络餐饮服务食品安全及其监督管理，适用本条例。」
-/
def domain_c4a38278fade_2 : Domain := ⟨"江苏省", "南通市", "网络餐饮服务食品安全及其监督管理", false⟩
def check_c4a38278fade_2 := route domain_c4a38278fade_2
theorem rule_c4a38278fade_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c4a38278fade_2 p c fact other = .included ↔ territory domain_c4a38278fade_2 p c ∧
    fact domain_c4a38278fade_2.subject = .yes ∧ (domain_c4a38278fade_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c4a38278fade_2 p c fact other
example : check_c4a38278fade_2 "江苏省" "南通市" (fun _ => .yes) .no = .included := by decide
example : check_c4a38278fade_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c4a38278fade_2 "江苏省" "南通市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文
第三十条　轨道交通经营单位应当执行轨道交通运营服务规范，健全运营管理制度，为乘客提供安全、可靠、便捷的服务，按照有关规定或者标准依法履行下列职责：
（一）每年一月三十一日前向社会公布运营服务质量承诺事项，并在运营服务中全面履行承诺；
（二）对轨道交通运营设施设备进行定期检查、检测评估，及时养护维修和更新改造；
（三）对从业人员进行安全教育、培训和考核；
（四）设置乘车、通行、安全、消防、疏散等引导标识和消防、防汛、防爆、监控、报警、救援等器材、设备，保持出入口、通道畅通；
（五）向乘客提供运营服务和安全应急等信息，及时告知安全运输注意事项；
（六）落实公共卫生管理措施，保持车站、车厢等公共场所整洁卫生；
（七）维护车站和列车内秩序，对违法、违规行为及时采取合理措施制止，向有关主管部门报告并协助处理；
（八）使用安全监控设备，应当保护乘客隐私；
（九）做好失物招领服务，公示相关信息；
（十）法律、法规规定的其他职责。
轨道交通经营单位应当推进手机应用软件、互联网等信息化、数字化、智能化方式的运用，为乘客提供信息查询、移动支付、网络充值、投诉举报等便捷服务。
分项义务 · 「轨道交通经营单位应当执行轨道交通运营服务规范，健全运营管理制度，为乘客提供安全、可靠、便捷的服务，按照有关规定或者标准依法履行下列职责：」
-/
def check_512384e65fdf_30 := review .obligation 10
theorem rule_512384e65fdf_30 (xs : List Item) :
    check_512384e65fdf_30 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_512384e65fdf_30 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_512384e65fdf_30 (List.replicate 10 .yes) = .clear := by decide
example : check_512384e65fdf_30 (List.replicate 10 .unknown) = .pending := by decide
example : check_512384e65fdf_30 (List.replicate 9 .no) = .wrongCount := by decide

/- 《江苏南通狼山国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401819398fbe90cf8
原文
第十一条　森林公园内禁止下列行为：
（一）毁林开垦、采石、采砂、取土等；
（二）擅自采折、采挖花草、竹笋、药材等植物；
（三）非法猎捕、杀害野生动物或者妨碍野生动物生息繁衍；
（四）刻划或者涂污树木、岩石、文物古迹、建（构）筑物、公共设施；
（五）燃放烟花爆竹、孔明灯，森林防火期内擅自在防火区野外用火，在非指定区域露天烧烤食品、焚烧香蜡纸烛，在非指定的吸烟区吸烟；
（六）违规排放废气、废水、生活污水，乱倒垃圾、废渣、废物以及其他污染物；
（七）在禁止水域游泳、垂钓、捕鱼；
（八）擅自围、填、堵、截自然水系；
（九）擅自栽植、放生外来物种和其他不符合生态环境保护要求的物种；
（十）擅自摆摊设点、兜售物品；
（十一）携犬不束牵引绳、不清理宠物粪便，携犬进入封闭区域；
（十二）擅自在未开放区域开展野外探险、攀岩等危险活动；
（十三）违规停放车辆；
（十四）法律、法规禁止的其他行为。
森林公园内禁止游泳、垂钓、捕鱼的水域，由森林公园管理机构划定并公示。
分项禁止 · 「森林公园内禁止下列行为：」
-/
def check_8ff9306daebf_11 := review .prohibition 14
theorem rule_8ff9306daebf_11 (xs : List Item) :
    check_8ff9306daebf_11 xs = .prohibited ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 14 xs
example : check_8ff9306daebf_11 (.yes :: List.replicate 13 .unknown) = .prohibited := by decide
example : check_8ff9306daebf_11 (List.replicate 14 .no) = .clear := by decide
example : check_8ff9306daebf_11 (List.replicate 14 .unknown) = .pending := by decide
example : check_8ff9306daebf_11 (List.replicate 13 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
