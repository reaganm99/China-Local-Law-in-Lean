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

/- 《梧州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01665371ea1903f9
原文
第十九条　停车场经营者应当遵守下列规定：
（一）在停车场入口的显著位置设置停车场标志牌及公示牌，公示牌应当标明停车场名称、停车位数量、监督投诉电话、营业执照、收费方式、收费标准等内容；
（二）停车场设施整洁完好，通风、照明、排水防涝、消防等设施运行正常，交通标志标线准确清晰；
（三）工作人员佩戴明显标志，负责车辆进出登记，指挥车辆有序停放；
（四）遵守公共停车位先到达先使用的规则；
（五）公共停车场应当提供二十四小时停车服务；
（六）定期清点场内车辆，发现长期停放或者可疑的车辆，及时向公安机关报告；
（七）收费应当出具合法票据；
（八）配备监控设施，做好停车场的防火、防盗等安全防范工作；
（九）法律、法规的其他规定。
分项义务 · 「停车场经营者应当遵守下列规定：」
-/
def check_7425016024ba_19 := review .obligation 9
theorem rule_7425016024ba_19 (xs : List Item) :
    check_7425016024ba_19 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_7425016024ba_19 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_7425016024ba_19 (List.replicate 9 .yes) = .clear := by decide
example : check_7425016024ba_19 (List.replicate 9 .unknown) = .pending := by decide
example : check_7425016024ba_19 (List.replicate 8 .no) = .wrongCount := by decide

/- 《梧州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01665371ea1903f9
原文
第二十一条　机动车驾驶人应当遵守下列规定：
（一）遵守停车场的管理制度，服从工作人员的指挥，有序停放车辆；
（二）在划定的车位内按照标示停放车辆，不得在消防通道、人行通道、停车场出入口停放车辆；
（三）在收费停车场停放车辆的，按照规定支付停车费；
（四）正确使用停车场设施；
（五）法律、法规的其他规定。
分项义务 · 「机动车驾驶人应当遵守下列规定：」
-/
def check_7425016024ba_21 := review .obligation 5
theorem rule_7425016024ba_21 (xs : List Item) :
    check_7425016024ba_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7425016024ba_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7425016024ba_21 (List.replicate 5 .yes) = .clear := by decide
example : check_7425016024ba_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_7425016024ba_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《梧州市六堡茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017dfb105db0051f
原文
第二条　本市行政区域内六堡茶文化的保护、传承、发展和利用，适用本条例。
本条例所称六堡茶文化，是指梧州市各族人民长期从事六堡茶生产经营活动形成的，具有独特地理人文特性和历史、科学、艺术价值的各类物质文化和非物质文化。
地域和事项 · 「本市行政区域内六堡茶文化的保护、传承、发展和利用，适用本条例。」
-/
def domain_679791455ea8_2 : Domain := ⟨"广西壮族自治区", "梧州市", "六堡茶文化的保护、传承、发展和利用", false⟩
def check_679791455ea8_2 := route domain_679791455ea8_2
theorem rule_679791455ea8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_679791455ea8_2 p c fact other = .included ↔ territory domain_679791455ea8_2 p c ∧
    fact domain_679791455ea8_2.subject = .yes ∧ (domain_679791455ea8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_679791455ea8_2 p c fact other
example : check_679791455ea8_2 "广西壮族自治区" "梧州市" (fun _ => .yes) .no = .included := by decide
example : check_679791455ea8_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_679791455ea8_2 "广西壮族自治区" "梧州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《梧州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710
原文
第二十四条　携犬出户应当遵守下列规定：
（一）重点管理区内，应当为犬只佩戴犬只标识牌；
（二）重点管理区内，由完全民事行为能力人使用长度不超过1.5米的犬绳（链）牵引犬只；
（三）注意避让行人，防止犬只攻击行为；
（四）携犬乘坐出租汽车的，应当征得驾驶人同意，并为犬只佩戴嘴套或者将犬只装入犬笼（袋）；
（五）携犬进入电梯间、楼梯等狭窄空间或者人员密集场所的，应当收紧犬绳（链）并为犬只佩戴嘴套，或者将犬只装入犬笼（袋）；
（六）及时清除犬只排泄物。
一般管理区内饲养的危险犬只，不得进入重点管理区。确因病需要到重点管理区诊疗的，养犬人应当为犬只佩戴嘴套并束犬绳（链）或者装入犬笼（袋）。
分项义务 · 「携犬出户应当遵守下列规定：」
-/
def check_de6a1a24cc7b_24 := review .obligation 6
theorem rule_de6a1a24cc7b_24 (xs : List Item) :
    check_de6a1a24cc7b_24 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_de6a1a24cc7b_24 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_de6a1a24cc7b_24 (List.replicate 6 .yes) = .clear := by decide
example : check_de6a1a24cc7b_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_de6a1a24cc7b_24 (List.replicate 5 .no) = .wrongCount := by decide

/- 《梧州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710
原文
第二十八条　从事犬只养殖、交易等生产经营活动的，应当遵守下列规定：
（一）经营场所应当符合法律、法规规定的动物防疫条件，经营者应当做好免疫、消毒等动物疫病预防工作，采取措施保持场所环境卫生；
（二）对养殖的犬只按照规定定期免疫接种狂犬病疫苗；
（三）犬只交易应当向购买者提供动物检疫证明；
（四）不得干扰他人正常生活，犬只吠叫时应当即时有效制止。
重点管理区内，禁止从事犬只经营性养殖活动。
分项义务 · 「从事犬只养殖、交易等生产经营活动的，应当遵守下列规定：」
-/
def check_de6a1a24cc7b_28 := review .obligation 4
theorem rule_de6a1a24cc7b_28 (xs : List Item) :
    check_de6a1a24cc7b_28 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_de6a1a24cc7b_28 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_de6a1a24cc7b_28 (List.replicate 4 .yes) = .clear := by decide
example : check_de6a1a24cc7b_28 (List.replicate 4 .unknown) = .pending := by decide
example : check_de6a1a24cc7b_28 (List.replicate 3 .no) = .wrongCount := by decide

/- 《梧州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca485c740ee3
原文
第二条　本市行政区域内城市建成区、县（市）人民政府所在地镇建成区农贸市场的规划建设、经营管理、执法监督，适用本条例。
地域和事项 · 「本市行政区域内城市建成区、县（市）人民政府所在地镇建成区农贸市场的规划建设、经营管理、执法监督，适用本条例。」
-/
def domain_9ea75464c5aa_2 : Domain := ⟨"广西壮族自治区", "梧州市", "城市建成区、县（市）人民政府所在地镇建成区农贸市场的规划建设、经营管理、执法监督", false⟩
def check_9ea75464c5aa_2 := route domain_9ea75464c5aa_2
theorem rule_9ea75464c5aa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9ea75464c5aa_2 p c fact other = .included ↔ territory domain_9ea75464c5aa_2 p c ∧
    fact domain_9ea75464c5aa_2.subject = .yes ∧ (domain_9ea75464c5aa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9ea75464c5aa_2 p c fact other
example : check_9ea75464c5aa_2 "广西壮族自治区" "梧州市" (fun _ => .yes) .no = .included := by decide
example : check_9ea75464c5aa_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9ea75464c5aa_2 "广西壮族自治区" "梧州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《梧州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca485c740ee3
原文
第十七条　开办农贸市场，应当具备下列条件：
（一）符合农贸市场专项规划；
（二）有符合农贸市场建设标准的场所、设施；
（三）有从事市场经营管理的机构或者人员；
（四）法律、法规规定的其他条件。
农贸市场开办者应当在取得营业执照后开展经营管理活动。
分项义务 · 「开办农贸市场，应当具备下列条件：」
-/
def check_9ea75464c5aa_17 := review .obligation 4
theorem rule_9ea75464c5aa_17 (xs : List Item) :
    check_9ea75464c5aa_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_9ea75464c5aa_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_9ea75464c5aa_17 (List.replicate 4 .yes) = .clear := by decide
example : check_9ea75464c5aa_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_9ea75464c5aa_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《梧州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca485c740ee3
原文
第二十一条　场内经营者应当遵守下列规定：
（一）依法办理营业执照、许可证件等相关证照，并在其经营场所的显著位置展示；
（二）不得销售法律法规禁止交易的野生动物及其制品；
（三）遵守合同约定和农贸市场管理制度，按照要求在指定的地点或者区域从事经营活动；
（四）诚信经营、明码标价，使用检验合格的计量器具，不得强买强卖，不得哄抬价格或者串通操纵价格；
（五）从事熟食行业应当配置相应的设施，达到防尘、防蝇、防鼠、防虫效果；
（六）消费者要求提供购货凭证的，应当予以提供；
（七）遵守市场环境卫生管理规定，服从农贸市场开办者管理，不超摊（店）范围经营，及时清理经营所产生的垃圾、杂物、积水，保持市场内通道畅通、摊（店）清洁卫生、物品摆放整齐；
（八）法律、法规的其他规定。
分项义务 · 「场内经营者应当遵守下列规定：」
-/
def check_9ea75464c5aa_21 := review .obligation 8
theorem rule_9ea75464c5aa_21 (xs : List Item) :
    check_9ea75464c5aa_21 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_9ea75464c5aa_21 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_9ea75464c5aa_21 (List.replicate 8 .yes) = .clear := by decide
example : check_9ea75464c5aa_21 (List.replicate 8 .unknown) = .pending := by decide
example : check_9ea75464c5aa_21 (List.replicate 7 .no) = .wrongCount := by decide

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文
第二条　本条例适用于本市行政区域内城市建成区、县（市）人民政府所在地镇建成区以及市、县（市）人民政府划定并公布的其他实行城市化管理区域的市容和环境卫生管理活动。
地域和事项 · 「本条例适用于本市行政区域内城市建成区、县（市）人民政府所在地镇建成区以及市、县（市）人民政府划定并公布的其他实行城市化管理区域的市容和环境卫生管理活动。」
-/
def domain_51a243f639ad_2 : Domain := ⟨"广西壮族自治区", "梧州市", "城市建成区、县（市）人民政府所在地镇建成区以及市、县（市）人民政府划定并公布的其他实行城市化管理区域的市容和环境卫生管理活动", false⟩
def check_51a243f639ad_2 := route domain_51a243f639ad_2
theorem rule_51a243f639ad_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_51a243f639ad_2 p c fact other = .included ↔ territory domain_51a243f639ad_2 p c ∧
    fact domain_51a243f639ad_2.subject = .yes ∧ (domain_51a243f639ad_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_51a243f639ad_2 p c fact other
example : check_51a243f639ad_2 "广西壮族自治区" "梧州市" (fun _ => .yes) .no = .included := by decide
example : check_51a243f639ad_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_51a243f639ad_2 "广西壮族自治区" "梧州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文
第十三条　市容和环境卫生责任人应当履行下列义务：
（一）保持责任区内市容和环境卫生整洁；
（二）按照规定设置市容和环境卫生设施，并保持其整洁、完好；
（三）法律法规、规章规定的其他市容和环境卫生义务。
分项义务 · 「市容和环境卫生责任人应当履行下列义务：」
-/
def check_51a243f639ad_13 := review .obligation 3
theorem rule_51a243f639ad_13 (xs : List Item) :
    check_51a243f639ad_13 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_51a243f639ad_13 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_51a243f639ad_13 (List.replicate 3 .yes) = .clear := by decide
example : check_51a243f639ad_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_51a243f639ad_13 (List.replicate 2 .no) = .wrongCount := by decide

/- 《梧州市宝石加工环境污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe47a2d95f5c
原文
第二条　本条例适用于本市行政区域内宝石加工活动的环境污染防治工作。
本条例所称宝石加工，是指天然珠宝玉石、人工珠宝玉石等加工生产活动，包括选石、开料、打磨、雕刻、冲胚、打孔、抛光、镶嵌等。
地域和事项 · 「本条例适用于本市行政区域内宝石加工活动的环境污染防治工作。」
-/
def domain_eced47e0f1b6_2 : Domain := ⟨"广西壮族自治区", "梧州市", "宝石加工活动的环境污染防治工作", false⟩
def check_eced47e0f1b6_2 := route domain_eced47e0f1b6_2
theorem rule_eced47e0f1b6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eced47e0f1b6_2 p c fact other = .included ↔ territory domain_eced47e0f1b6_2 p c ∧
    fact domain_eced47e0f1b6_2.subject = .yes ∧ (domain_eced47e0f1b6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_eced47e0f1b6_2 p c fact other
example : check_eced47e0f1b6_2 "广西壮族自治区" "梧州市" (fun _ => .yes) .no = .included := by decide
example : check_eced47e0f1b6_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eced47e0f1b6_2 "广西壮族自治区" "梧州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《梧州市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a878ee0d6e
原文
第二条　本市行政区域内文明城市建设推进工作，适用本规定。
本规定所称文明城市建设推进工作，是指相关责任主体依据职责，按照全国文明城市建设标准和要求开展的城市建设及其相关管理活动。
地域和事项 · 「本市行政区域内文明城市建设推进工作，适用本规定。」
-/
def domain_1e87e22ea954_2 : Domain := ⟨"广西壮族自治区", "梧州市", "文明城市建设推进工作", false⟩
def check_1e87e22ea954_2 := route domain_1e87e22ea954_2
theorem rule_1e87e22ea954_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1e87e22ea954_2 p c fact other = .included ↔ territory domain_1e87e22ea954_2 p c ∧
    fact domain_1e87e22ea954_2.subject = .yes ∧ (domain_1e87e22ea954_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1e87e22ea954_2 p c fact other
example : check_1e87e22ea954_2 "广西壮族自治区" "梧州市" (fun _ => .yes) .no = .included := by decide
example : check_1e87e22ea954_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1e87e22ea954_2 "广西壮族自治区" "梧州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《梧州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e
原文
第二条　本条例适用于本市行政区域内文化旅游发展的规划、促进、保障、服务以及监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内文化旅游发展的规划、促进、保障、服务以及监督管理等活动。」
-/
def domain_45404e6a94eb_2 : Domain := ⟨"广西壮族自治区", "梧州市", "文化旅游发展的规划、促进、保障、服务以及监督管理等活动", false⟩
def check_45404e6a94eb_2 := route domain_45404e6a94eb_2
theorem rule_45404e6a94eb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_45404e6a94eb_2 p c fact other = .included ↔ territory domain_45404e6a94eb_2 p c ∧
    fact domain_45404e6a94eb_2.subject = .yes ∧ (domain_45404e6a94eb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_45404e6a94eb_2 p c fact other
example : check_45404e6a94eb_2 "广西壮族自治区" "梧州市" (fun _ => .yes) .no = .included := by decide
example : check_45404e6a94eb_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_45404e6a94eb_2 "广西壮族自治区" "梧州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《梧州市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6df2fd24d18
原文
第二条　本市行政区域内烟花爆竹燃放及相关监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内烟花爆竹燃放及相关监督管理活动，适用本条例。」
-/
def domain_01eec95bb12e_2 : Domain := ⟨"广西壮族自治区", "梧州市", "烟花爆竹燃放及相关监督管理活动", false⟩
def check_01eec95bb12e_2 := route domain_01eec95bb12e_2
theorem rule_01eec95bb12e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_01eec95bb12e_2 p c fact other = .included ↔ territory domain_01eec95bb12e_2 p c ∧
    fact domain_01eec95bb12e_2.subject = .yes ∧ (domain_01eec95bb12e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_01eec95bb12e_2 p c fact other
example : check_01eec95bb12e_2 "广西壮族自治区" "梧州市" (fun _ => .yes) .no = .included := by decide
example : check_01eec95bb12e_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_01eec95bb12e_2 "广西壮族自治区" "梧州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《梧州市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5cd4a06b4147
原文
第六条　设置电动车停放充电场所应当符合下列要求：
（一）电动车停放充电场所应当按照公共建筑、商业街区、住宅小区或者公共区域电动车停放容量设计，合理配备充电需求数量的充电设施；
（二）电动车停放充电场所应当与其他建筑、疏散通道、安全出口保持有效的安全距离，不得占用防火间距、消防车通道，按消防技术标准配备消防设施、器材；确需毗邻其他建筑、疏散通道、安全出口或者设置在建筑内的，应当符合相关消防安全要求；
（三）电动车停放充电场所应当采取防雷、防水、防风、排水等措施；
（四）室内设置的电动车停放充电场所应当采用防火隔墙等措施与其他部分完全分隔；
（五）电动车充电设备线路应当设置专用充电配电箱，充电装置应当具备定时充电、自动断电、过载保护、短路保护和漏电保护等功能；
（六）国家、自治区其他有关要求。
分项义务 · 「设置电动车停放充电场所应当符合下列要求：」
-/
def check_7bceff74030e_6 := review .obligation 6
theorem rule_7bceff74030e_6 (xs : List Item) :
    check_7bceff74030e_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_7bceff74030e_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_7bceff74030e_6 (List.replicate 6 .yes) = .clear := by decide
example : check_7bceff74030e_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_7bceff74030e_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《梧州市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5cd4a06b4147
原文
第十一条　互联网租赁电动车企业应当履行下列职责：
（一）制定电动车消防安全管理规章制度，明确消防安全责任人、管理人；
（二）规范电动车停放充电场所设置和管理，配备专门管理人员；
（三）落实电动车维修、保养、停放、充电等消防安全管理要求，组织开展消防安全宣传教育；
（四）法律、法规规定的其他消防安全责任。
分项义务 · 「互联网租赁电动车企业应当履行下列职责：」
-/
def check_7bceff74030e_11 := review .obligation 4
theorem rule_7bceff74030e_11 (xs : List Item) :
    check_7bceff74030e_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7bceff74030e_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7bceff74030e_11 (List.replicate 4 .yes) = .clear := by decide
example : check_7bceff74030e_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_7bceff74030e_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《梧州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949a0c61574d5
原文
第十四条　保护责任人应当履行下列责任：
（一）开展日常巡查、保养、维护；
（二）采取防火、防盗、防损坏等安全措施；
（三）发现重大险情或者隐患，立即向所在地乡镇人民政府、街道办事处、村（居）民委员会报告并采取相应抢救保护措施；
（四）配合有关部门开展检查、维修、宣传；
（五）法律、法规规定的其他责任。
分项义务 · 「保护责任人应当履行下列责任：」
-/
def check_63389f3fca5b_14 := review .obligation 5
theorem rule_63389f3fca5b_14 (xs : List Item) :
    check_63389f3fca5b_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_63389f3fca5b_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_63389f3fca5b_14 (List.replicate 5 .yes) = .clear := by decide
example : check_63389f3fca5b_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_63389f3fca5b_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《梧州市藤县狮舞传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198caee829e547b
原文
第二条　本市行政区域内藤县狮舞传承发展活动，适用本条例。
地域和事项 · 「本市行政区域内藤县狮舞传承发展活动，适用本条例。」
-/
def domain_e83b47643908_2 : Domain := ⟨"广西壮族自治区", "梧州市", "藤县狮舞传承发展活动", false⟩
def check_e83b47643908_2 := route domain_e83b47643908_2
theorem rule_e83b47643908_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e83b47643908_2 p c fact other = .included ↔ territory domain_e83b47643908_2 p c ∧
    fact domain_e83b47643908_2.subject = .yes ∧ (domain_e83b47643908_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e83b47643908_2 p c fact other
example : check_e83b47643908_2 "广西壮族自治区" "梧州市" (fun _ => .yes) .no = .included := by decide
example : check_e83b47643908_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e83b47643908_2 "广西壮族自治区" "梧州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《梧州市藤县狮舞传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198caee829e547b
原文
第六条　梧州市人民政府文化、体育、旅游主管部门负责藤县狮舞传承发展工作的协调、指导。
藤县人民政府文化、体育、旅游主管部门负责藤县狮舞传承发展工作，履行下列职责：
（一）组织开展藤县狮舞资源调查；
（二）组织编制藤县狮舞传承发展规划，报藤县人民政府批准后公布实施；
（三）组织申报、建设藤县狮舞文化生态保护区；
（四）组织建设藤县狮舞数据库和信息共享平台；
（五）采用文字、图片、录音、录像、数字化多媒体等多种形式，开展藤县狮舞档案资料、口述历史、特有实物以及相关技艺的认定、记录、建档和保护。
梧州市、藤县人民政府发展改革、教育、民族、公安、民政、财政、人力资源社会保障、自然资源、住房城乡建设、市场监督管理以及地方志、广播电视、新闻出版、网信、档案等部门和单位应当按照各自职责，做好藤县狮舞传承发展工作。
分项义务 · 「藤县人民政府文化、体育、旅游主管部门负责藤县狮舞传承发展工作，履行下列职责：」
-/
def check_e83b47643908_6 := review .obligation 5
theorem rule_e83b47643908_6 (xs : List Item) :
    check_e83b47643908_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e83b47643908_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e83b47643908_6 (List.replicate 5 .yes) = .clear := by decide
example : check_e83b47643908_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_e83b47643908_6 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement
