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

/- 《崇左市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0821184e2ab4
原文
第二条　本条例适用于本市行政区域内农村留守儿童的关爱保护活动。
地域和事项 · 「本条例适用于本市行政区域内农村留守儿童的关爱保护活动。」
-/
def domain_7e40c4a6a930_2 : Domain := ⟨"广西壮族自治区", "崇左市", "农村留守儿童的关爱保护活动", false⟩
def check_7e40c4a6a930_2 := route domain_7e40c4a6a930_2
theorem rule_7e40c4a6a930_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7e40c4a6a930_2 p c fact other = .included ↔ territory domain_7e40c4a6a930_2 p c ∧
    fact domain_7e40c4a6a930_2.subject = .yes ∧ (domain_7e40c4a6a930_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7e40c4a6a930_2 p c fact other
example : check_7e40c4a6a930_2 "广西壮族自治区" "崇左市" (fun _ => .yes) .no = .included := by decide
example : check_7e40c4a6a930_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7e40c4a6a930_2 "广西壮族自治区" "崇左市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《崇左市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b6843bd4b2a73
原文
第二条　本市行政区域内农贸市场的规划建设、规范经营和监督管理等活动，适用本条例。
本条例所称农贸市场，是指依法设立，有市场名称、固定场所和相应设施，供经营者进场经营，由开办者实施经营服务管理，以食用农产品现货零售交易为主的集中、公开交易服务场所。
本条例所称农贸市场开办者，是指依法为场内经营者提供场地、设施和服务，从事农贸市场经营和管理活动的自然人、法人或者非法人组织。
本条例所称场内经营者，是指在农贸市场内从事经营活动的自然人、法人或者非法人组织。
本条例所称自产食用农产品销售者，是指在农贸市场临时销售自产食用农产品的自然人。
地域和事项 · 「本市行政区域内农贸市场的规划建设、规范经营和监督管理等活动，适用本条例。」
-/
def domain_c26643a69b90_2 : Domain := ⟨"广西壮族自治区", "崇左市", "农贸市场的规划建设、规范经营和监督管理等活动", false⟩
def check_c26643a69b90_2 := route domain_c26643a69b90_2
theorem rule_c26643a69b90_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c26643a69b90_2 p c fact other = .included ↔ territory domain_c26643a69b90_2 p c ∧
    fact domain_c26643a69b90_2.subject = .yes ∧ (domain_c26643a69b90_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c26643a69b90_2 p c fact other
example : check_c26643a69b90_2 "广西壮族自治区" "崇左市" (fun _ => .yes) .no = .included := by decide
example : check_c26643a69b90_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c26643a69b90_2 "广西壮族自治区" "崇左市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《崇左市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f37eb8e00c0
原文
第十九条　建筑垃圾消纳场应当遵守下列规定：
（一）不得消纳建筑垃圾以外的其他垃圾；
（二）设置符合相关标准的围挡，配备清洁运输车辆的相关设备设施，防止消纳过程中产生的污染；
（三）制定现场运行管理制度，建立完整的原始记录台帐，如实填报建筑垃圾处置相关报表；
（四）法律、法规、规章的其他规定。
分项义务 · 「建筑垃圾消纳场应当遵守下列规定：」
-/
def check_7f7b2673f39b_19 := review .obligation 4
theorem rule_7f7b2673f39b_19 (xs : List Item) :
    check_7f7b2673f39b_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7f7b2673f39b_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7f7b2673f39b_19 (List.replicate 4 .yes) = .clear := by decide
example : check_7f7b2673f39b_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_7f7b2673f39b_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《崇左市壮族天琴艺术传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a4fb31d3bb6
原文
第二条　本市行政区域内的壮族天琴艺术传承发展等活动，适用本条例。
地域和事项 · 「本市行政区域内的壮族天琴艺术传承发展等活动，适用本条例。」
-/
def domain_5f4d92354701_2 : Domain := ⟨"广西壮族自治区", "崇左市", "的壮族天琴艺术传承发展等活动", false⟩
def check_5f4d92354701_2 := route domain_5f4d92354701_2
theorem rule_5f4d92354701_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5f4d92354701_2 p c fact other = .included ↔ territory domain_5f4d92354701_2 p c ∧
    fact domain_5f4d92354701_2.subject = .yes ∧ (domain_5f4d92354701_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5f4d92354701_2 p c fact other
example : check_5f4d92354701_2 "广西壮族自治区" "崇左市" (fun _ => .yes) .no = .included := by decide
example : check_5f4d92354701_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5f4d92354701_2 "广西壮族自治区" "崇左市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《崇左市旅游民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2c1db852209
原文
第二条　本条例适用于本市行政区域内旅游民宿促进发展、经营规范、监督管理等活动。
本条例所称旅游民宿，是指利用本地民居等相关资源，为消费者体验当地自然景观、特色文化、生产生活方式等提供经营性服务的小型旅游住宿场所。旅游民宿规模界定标准，执行国家和自治区有关规定。
地域和事项 · 「本条例适用于本市行政区域内旅游民宿促进发展、经营规范、监督管理等活动。」
-/
def domain_9d97705d184e_2 : Domain := ⟨"广西壮族自治区", "崇左市", "旅游民宿促进发展、经营规范、监督管理等活动", false⟩
def check_9d97705d184e_2 := route domain_9d97705d184e_2
theorem rule_9d97705d184e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9d97705d184e_2 p c fact other = .included ↔ territory domain_9d97705d184e_2 p c ∧
    fact domain_9d97705d184e_2.subject = .yes ∧ (domain_9d97705d184e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9d97705d184e_2 p c fact other
example : check_9d97705d184e_2 "广西壮族自治区" "崇左市" (fun _ => .yes) .no = .included := by decide
example : check_9d97705d184e_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9d97705d184e_2 "广西壮族自治区" "崇左市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《崇左市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca27af710e6f
原文
第二条　本市行政区域内烟花爆竹燃放及相关监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内烟花爆竹燃放及相关监督管理活动，适用本条例。」
-/
def domain_44f6fcfbfc76_2 : Domain := ⟨"广西壮族自治区", "崇左市", "烟花爆竹燃放及相关监督管理活动", false⟩
def check_44f6fcfbfc76_2 := route domain_44f6fcfbfc76_2
theorem rule_44f6fcfbfc76_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_44f6fcfbfc76_2 p c fact other = .included ↔ territory domain_44f6fcfbfc76_2 p c ∧
    fact domain_44f6fcfbfc76_2.subject = .yes ∧ (domain_44f6fcfbfc76_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_44f6fcfbfc76_2 p c fact other
example : check_44f6fcfbfc76_2 "广西壮族自治区" "崇左市" (fun _ => .yes) .no = .included := by decide
example : check_44f6fcfbfc76_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_44f6fcfbfc76_2 "广西壮族自治区" "崇左市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《崇左市白头叶猴栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08ed90221d46
原文
第二条　本条例适用于本市行政区域内开展白头叶猴栖息地的规划、建设、保护、管理等相关活动。法律、法规另有规定的，从其规定。
地域及另有规定 · 「本条例适用于本市行政区域内开展白头叶猴栖息地的规划、建设、保护、管理等相关活动。法律、法规另有规定的，从其规定。」
-/
def domain_719c4c6a3d9c_2 : Domain := ⟨"广西壮族自治区", "崇左市", "开展白头叶猴栖息地的规划、建设、保护、管理等相关活动", true⟩
def check_719c4c6a3d9c_2 := route domain_719c4c6a3d9c_2
theorem rule_719c4c6a3d9c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_719c4c6a3d9c_2 p c fact other = .included ↔ territory domain_719c4c6a3d9c_2 p c ∧
    fact domain_719c4c6a3d9c_2.subject = .yes ∧ (domain_719c4c6a3d9c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_719c4c6a3d9c_2 p c fact other
example : check_719c4c6a3d9c_2 "广西壮族自治区" "崇左市" (fun _ => .yes) .no = .included := by decide
example : check_719c4c6a3d9c_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_719c4c6a3d9c_2 "广西壮族自治区" "崇左市" (fun _ => .unknown) .no = .unconfirmed := by decide
example : check_719c4c6a3d9c_2 "广西壮族自治区" "崇左市" (fun _ => .yes) .yes = .refer := by decide
example : check_719c4c6a3d9c_2 "广西壮族自治区" "崇左市" (fun _ => .yes) .unknown = .unconfirmed := by decide

/- 《崇左市经营性露天烧烤管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec018210797e991cf3
原文
第二条　本规定适用于本市行政区域内城市建成区、县级人民政府所在地镇建成区以及开发区等实行城市化管理区域的露天烧烤经营活动及相关监督管理。
地域和事项 · 「本规定适用于本市行政区域内城市建成区、县级人民政府所在地镇建成区以及开发区等实行城市化管理区域的露天烧烤经营活动及相关监督管理。」
-/
def domain_f55dc3b3a093_2 : Domain := ⟨"广西壮族自治区", "崇左市", "城市建成区、县级人民政府所在地镇建成区以及开发区等实行城市化管理区域的露天烧烤经营活动及相关监督管理", false⟩
def check_f55dc3b3a093_2 := route domain_f55dc3b3a093_2
theorem rule_f55dc3b3a093_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f55dc3b3a093_2 p c fact other = .included ↔ territory domain_f55dc3b3a093_2 p c ∧
    fact domain_f55dc3b3a093_2.subject = .yes ∧ (domain_f55dc3b3a093_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f55dc3b3a093_2 p c fact other
example : check_f55dc3b3a093_2 "广西壮族自治区" "崇左市" (fun _ => .yes) .no = .included := by decide
example : check_f55dc3b3a093_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f55dc3b3a093_2 "广西壮族自治区" "崇左市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《崇左市经营性露天烧烤管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec018210797e991cf3
原文
第六条　在县级人民政府划定的露天烧烤经营区域内，从事露天烧烤经营活动的经营者，应当遵守下列规定：
（一）安装合格的油烟排放净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放；
（二）配备废油、潲水等收集容器，不得将废油、潲水等倒入下水道；
（三）铺设防油污渗漏地垫；
（四）定期清洗维护油烟净化设施，并如实做好清洗和维护台账记录；
（五）在醒目位置摆放或者悬挂食品摊贩备案卡和有效健康证明；
（六）食品的加工、制作、储存、销售应当符合食品卫生安全相关规定；
（七）不得随意倾倒、堆放生活垃圾；
（八）提示提醒顾客文明用餐，不酗酒滋事，不大声喧哗，不随地吐痰、便溺、乱扔垃圾；
（九）法律、法规的其他规定。
分项义务 · 「在县级人民政府划定的露天烧烤经营区域内，从事露天烧烤经营活动的经营者，应当遵守下列规定：」
-/
def check_f55dc3b3a093_6 := review .obligation 9
theorem rule_f55dc3b3a093_6 (xs : List Item) :
    check_f55dc3b3a093_6 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_f55dc3b3a093_6 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_f55dc3b3a093_6 (List.replicate 9 .yes) = .clear := by decide
example : check_f55dc3b3a093_6 (List.replicate 9 .unknown) = .pending := by decide
example : check_f55dc3b3a093_6 (List.replicate 8 .no) = .wrongCount := by decide

end LocalLaw.Supplement
