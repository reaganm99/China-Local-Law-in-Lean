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

/- 《南宁市中小学校幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc1827de82eab
原文
第二条　本市行政区域内中小学校、幼儿园用地的规划、建设和管理，适用本条例。
本条例所称中小学校，包括小学、初级中学、普通高级中学、中等职业学校和特殊教育学校。
地域和事项 · 「本市行政区域内中小学校、幼儿园用地的规划、建设和管理，适用本条例。」
-/
def domain_b0480dd66ff8_2 : Domain := ⟨"广西壮族自治区", "南宁市", "中小学校、幼儿园用地的规划、建设和管理", false⟩
def check_b0480dd66ff8_2 := route domain_b0480dd66ff8_2
theorem rule_b0480dd66ff8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b0480dd66ff8_2 p c fact other = .included ↔ territory domain_b0480dd66ff8_2 p c ∧
    fact domain_b0480dd66ff8_2.subject = .yes ∧ (domain_b0480dd66ff8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b0480dd66ff8_2 p c fact other
example : check_b0480dd66ff8_2 "广西壮族自治区" "南宁市" (fun _ => .yes) .no = .included := by decide
example : check_b0480dd66ff8_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b0480dd66ff8_2 "广西壮族自治区" "南宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南宁市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e0900ffa4710e
原文
第二条　本市行政区域内会展业的促进、发展、服务、规范等活动，适用本条例。
地域和事项 · 「本市行政区域内会展业的促进、发展、服务、规范等活动，适用本条例。」
-/
def domain_b283db976a91_2 : Domain := ⟨"广西壮族自治区", "南宁市", "会展业的促进、发展、服务、规范等活动", false⟩
def check_b283db976a91_2 := route domain_b283db976a91_2
theorem rule_b283db976a91_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b283db976a91_2 p c fact other = .included ↔ territory domain_b283db976a91_2 p c ∧
    fact domain_b283db976a91_2.subject = .yes ∧ (domain_b283db976a91_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b283db976a91_2 p c fact other
example : check_b283db976a91_2 "广西壮族自治区" "南宁市" (fun _ => .yes) .no = .included := by decide
example : check_b283db976a91_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b283db976a91_2 "广西壮族自治区" "南宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南宁市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e0900ffa4710e
原文
第二十四条　会展活动期间，参展单位不得有下列行为：
（一）从事与会展活动名称、主题、范围不相符的活动；
（二）展销假冒伪劣商品、未依法取得强制性产品认证证书的产品；
（三）侵犯知识产权；
（四）进行虚假宣传；
（五）法律、法规禁止的其他行为。
在会展活动举办期间，举办单位应当对参展单位的参展活动进行检查，发现参展单位有违法行为的，应当及时向有关部门报告。
分项禁止 · 「会展活动期间，参展单位不得有下列行为：」
-/
def check_b283db976a91_24 := review .prohibition 5
theorem rule_b283db976a91_24 (xs : List Item) :
    check_b283db976a91_24 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_b283db976a91_24 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_b283db976a91_24 (List.replicate 5 .no) = .clear := by decide
example : check_b283db976a91_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_b283db976a91_24 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文
第十四条　公共停车场、专用停车场的建设应当遵守下列规定：
（一）按照规范设置停车场标志牌、出入口标志、行驶导向标志、弯道安全照视镜、坡（通）道防滑线、停车位标线等交通安全管理设施，对停车位实施编号管理；
（二）停车场入口直接与市政道路连接的，道闸与道路红线的距离应当符合有关规定；
（三）配置必要的通风、照明、排水、通信、消防、防尘降噪等设施；
（四）设置视频监控、出入口控制、车辆识别等安全技术防范系统，并保障其正常运行；
（五）进行地面硬化处理并保持坚实、平整，或者按照有关要求建设生态停车场；
（六）按照有关规定和技术规范配置电动汽车和电动自行车充电设施或者预留安装条件；
（七）按照有关规定设置并标明残疾人专用的无障碍停车位；
（八）法律、法规的其他规定。
建设临时公共停车场应当遵守前款第一项、第二项、第四项、第五项的规定，并配置必要的防尘降噪设施。
分项义务 · 「公共停车场、专用停车场的建设应当遵守下列规定：」
-/
def check_22daafd5699d_14 := review .obligation 8
theorem rule_22daafd5699d_14 (xs : List Item) :
    check_22daafd5699d_14 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_22daafd5699d_14 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_22daafd5699d_14 (List.replicate 8 .yes) = .clear := by decide
example : check_22daafd5699d_14 (List.replicate 8 .unknown) = .pending := by decide
example : check_22daafd5699d_14 (List.replicate 7 .no) = .wrongCount := by decide

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文
第二十条　居住小区停车场或者停车位不能满足业主停车需求的，经业主依法共同决定，可以统筹利用业主共有场地设置、扩建停车场或者施划停车位，但应当遵守下列规定：
（一）不得违法占用绿化用地；
（二）不得占用消防通道；
（三）不得占用按照规划配建的专用设施用地；
（四）不得妨碍交通和居民正常生活；
（五）法律、法规的其他规定。
分项义务 · 「居住小区停车场或者停车位不能满足业主停车需求的，经业主依法共同决定，可以统筹利用业主共有场地设置、扩建停车场或者施划停车位，但应当遵守下列规定：」
-/
def check_22daafd5699d_20 := review .obligation 5
theorem rule_22daafd5699d_20 (xs : List Item) :
    check_22daafd5699d_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_22daafd5699d_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_22daafd5699d_20 (List.replicate 5 .yes) = .clear := by decide
example : check_22daafd5699d_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_22daafd5699d_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文
第二十五条　公共停车场、经营性的专用停车场经营者应当遵守下列规定：
（一）在出入口的显著位置设置信息公示牌，公示停车场名称、营业执照、收费依据、收费项目和标准、计费方式、空位信息以及监督投诉电话等内容；
（二）维护和管理停车场设施、设备，出现损坏的，应当及时修复，保持正常运行；
（三）记录车辆出入信息，并妥善保管车辆出入、视频监控等记录；
（四）维护停车场内车辆停放秩序和行驶秩序；
（五）建立健全安全管理制度，采取停车场防盗、防灾等安全防范措施，配备管理人员；
（六）保持停车场环境卫生整洁、防止扬尘污染；
（七）保持消防通道畅通，保证消防设施的正常使用；
（八）停车收费的，按照规定开具税务部门统一监制的发票；
（九）向停车信息管理系统上传停车位实时变化等相关信息；
（十）法律、法规、规章的其他规定。
临时公共停车场的经营者应当遵守前款第三项之外的其他规定。
分项义务 · 「公共停车场、经营性的专用停车场经营者应当遵守下列规定：」
-/
def check_22daafd5699d_25 := review .obligation 10
theorem rule_22daafd5699d_25 (xs : List Item) :
    check_22daafd5699d_25 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_22daafd5699d_25 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_22daafd5699d_25 (List.replicate 10 .yes) = .clear := by decide
example : check_22daafd5699d_25 (List.replicate 10 .unknown) = .pending := by decide
example : check_22daafd5699d_25 (List.replicate 9 .no) = .wrongCount := by decide

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文
第二十七条　在公共停车场、经营性的专用停车场停放车辆应当遵守下列规定：
（一）遵守停车场管理制度，服从管理人员的引导，按照场内交通标志、标线有序行驶和停放车辆，不得逆向行驶或者压线、跨线停车；
（二）正确使用场内设施、设备；
（三）按照规定支付停车费用；
（四）车内不得装载易燃、易爆、有毒、有害等危险物品或者其他违禁物品；
（五）非残疾人驾驶或者乘坐的车辆不得占用无障碍停车位；
（六）不得招揽乘客进行非法营运；
（七）法律、法规、规章的其他规定。
分项义务 · 「在公共停车场、经营性的专用停车场停放车辆应当遵守下列规定：」
-/
def check_22daafd5699d_27 := review .obligation 7
theorem rule_22daafd5699d_27 (xs : List Item) :
    check_22daafd5699d_27 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_22daafd5699d_27 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_22daafd5699d_27 (List.replicate 7 .yes) = .clear := by decide
example : check_22daafd5699d_27 (List.replicate 7 .unknown) = .pending := by decide
example : check_22daafd5699d_27 (List.replicate 6 .no) = .wrongCount := by decide

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文
第三十四条　已设置的道路停车位有下列情形之一的，设置部门应当及时调整或者撤除：
（一）道路停车位不符合设置技术规范和标准的；
（二）道路交通状况发生变化，道路停车位妨碍车辆、行人通行的；
（三）道路需要改建、扩建或者维修、养护的；
（四）应当调整或者撤除的其他情形。
单位和个人认为已设置的道路停车位应当调整或者撤除的，可以向设置道路停车位的部门提出意见，相关部门收到意见后应当予以核实并依职责处理。
道路停车位确需调整或者撤除的，除占道抢修、发生突发性公共事件等情形需要临时调整或者撤除外，设置部门应当于调整或者撤除停车位五日前向社会公告。
列举情形之一 · 「已设置的道路停车位有下列情形之一的，设置部门应当及时调整或者撤除：」
-/
def check_22daafd5699d_34 := review .alternative 4
theorem rule_22daafd5699d_34 (xs : List Item) :
    check_22daafd5699d_34 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_22daafd5699d_34 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_22daafd5699d_34 (List.replicate 4 .no) = .clear := by decide
example : check_22daafd5699d_34 (List.replicate 4 .unknown) = .pending := by decide
example : check_22daafd5699d_34 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文
第三十八条　道路停车位经营者应当履行下列职责：
（一）建立健全安全管理制度，对车辆停放秩序和安全进行管理；发生火灾、破坏、偷盗等情况，及时采取相应处置措施并向相关部门报告；
（二）负责道路停车位使用费交费系统的建设和维护；
（三）对道路停车位实行智能化管理；
（四）向停车信息管理系统实时上传停车位信息；
（五）确保停车设施、设备的正常运行；
（六）工作人员佩戴统一标识和工作牌证；
（七）按照核定的计费时段、计费方式和收费标准进行收费，并开具税务部门统一监制的发票；
（八）法律、法规、规章的其他规定。
分项义务 · 「道路停车位经营者应当履行下列职责：」
-/
def check_22daafd5699d_38 := review .obligation 8
theorem rule_22daafd5699d_38 (xs : List Item) :
    check_22daafd5699d_38 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_22daafd5699d_38 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_22daafd5699d_38 (List.replicate 8 .yes) = .clear := by decide
example : check_22daafd5699d_38 (List.replicate 8 .unknown) = .pending := by decide
example : check_22daafd5699d_38 (List.replicate 7 .no) = .wrongCount := by decide

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文
第三十九条　使用道路停车位应当遵守下列规定：
（一）按照规定使用停车位设施；
（二）机动车按照停车位指示标志并依车辆通行方向停放，非机动车按照指定方向停放；
（三）按照允许停放的时段停放车辆；
（四）按照规定交纳道路停车位使用费；
（五）因交通管制、突发事件处置、应急抢险等需要车辆立即驶离的，服从处置要求；
（六）法律、法规、规章的其他规定。
分项义务 · 「使用道路停车位应当遵守下列规定：」
-/
def check_22daafd5699d_39 := review .obligation 6
theorem rule_22daafd5699d_39 (xs : List Item) :
    check_22daafd5699d_39 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_22daafd5699d_39 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_22daafd5699d_39 (List.replicate 6 .yes) = .clear := by decide
example : check_22daafd5699d_39 (List.replicate 6 .unknown) = .pending := by decide
example : check_22daafd5699d_39 (List.replicate 5 .no) = .wrongCount := by decide

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
原文
第二条　本市行政区域内全域旅游的规划、产业支持、服务保障、监督管理等活动，适用本条例。
本条例所称全域旅游，是指将本市行政区域作为完整旅游目的地，充分利用区域内自然生态、人文景观等旅游资源，统一规划布局，优化公共服务，综合统筹管理，整体营销推广，推进融合发展，实现现代化、集约化、特色化、品质化、国际化的旅游发展模式。
地域和事项 · 「本市行政区域内全域旅游的规划、产业支持、服务保障、监督管理等活动，适用本条例。」
-/
def domain_3a54d505a63c_2 : Domain := ⟨"广西壮族自治区", "南宁市", "全域旅游的规划、产业支持、服务保障、监督管理等活动", false⟩
def check_3a54d505a63c_2 := route domain_3a54d505a63c_2
theorem rule_3a54d505a63c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3a54d505a63c_2 p c fact other = .included ↔ territory domain_3a54d505a63c_2 p c ∧
    fact domain_3a54d505a63c_2.subject = .yes ∧ (domain_3a54d505a63c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3a54d505a63c_2 p c fact other
example : check_3a54d505a63c_2 "广西壮族自治区" "南宁市" (fun _ => .yes) .no = .included := by decide
example : check_3a54d505a63c_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3a54d505a63c_2 "广西壮族自治区" "南宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南宁市公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6
原文
第三条　本市行政区域内公益林的规划、区划界定、建设、保护和管理，适用本条例。
地域和事项 · 「本市行政区域内公益林的规划、区划界定、建设、保护和管理，适用本条例。」
-/
def domain_849f0217b32c_3 : Domain := ⟨"广西壮族自治区", "南宁市", "公益林的规划、区划界定、建设、保护和管理", false⟩
def check_849f0217b32c_3 := route domain_849f0217b32c_3
theorem rule_849f0217b32c_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_849f0217b32c_3 p c fact other = .included ↔ territory domain_849f0217b32c_3 p c ∧
    fact domain_849f0217b32c_3.subject = .yes ∧ (domain_849f0217b32c_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_849f0217b32c_3 p c fact other
example : check_849f0217b32c_3 "广西壮族自治区" "南宁市" (fun _ => .yes) .no = .included := by decide
example : check_849f0217b32c_3 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_849f0217b32c_3 "广西壮族自治区" "南宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文
第二十三条　从事犬只养殖、交易等生产经营活动的，应当遵守下列规定：
（一）犬只交易场所符合国家规定的防疫条件，并做好免疫、消毒等防疫工作；
（二）对养殖的犬只接种狂犬病疫苗；
（三）进行犬只交易时，向购买者提供合法有效的动物检疫合格证明。
重点管理区内禁止从事犬只经营性养殖活动。
分项义务 · 「从事犬只养殖、交易等生产经营活动的，应当遵守下列规定：」
-/
def check_858182c09009_23 := review .obligation 3
theorem rule_858182c09009_23 (xs : List Item) :
    check_858182c09009_23 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_858182c09009_23 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_858182c09009_23 (List.replicate 3 .yes) = .clear := by decide
example : check_858182c09009_23 (List.replicate 3 .unknown) = .pending := by decide
example : check_858182c09009_23 (List.replicate 2 .no) = .wrongCount := by decide

/- 《南宁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1b8cba57f6
原文
第二条　本市行政区域内农贸市场的规划、建设、经营和监督管理等活动，适用本条例。
本条例所称农贸市场，是指有名称、固定场所和相应设施，供经营者进场经营，由开办者实施经营服务管理，以食用农产品现货零售交易为主，实行集中、公开交易的市场。
地域和事项 · 「本市行政区域内农贸市场的规划、建设、经营和监督管理等活动，适用本条例。」
-/
def domain_2a2244430007_2 : Domain := ⟨"广西壮族自治区", "南宁市", "农贸市场的规划、建设、经营和监督管理等活动", false⟩
def check_2a2244430007_2 := route domain_2a2244430007_2
theorem rule_2a2244430007_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2a2244430007_2 p c fact other = .included ↔ territory domain_2a2244430007_2 p c ∧
    fact domain_2a2244430007_2.subject = .yes ∧ (domain_2a2244430007_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2a2244430007_2 p c fact other
example : check_2a2244430007_2 "广西壮族自治区" "南宁市" (fun _ => .yes) .no = .included := by decide
example : check_2a2244430007_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2a2244430007_2 "广西壮族自治区" "南宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南宁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1b8cba57f6
原文
第十三条　开办农贸市场，应当具备下列条件：
（一）有符合农贸市场建设规范的场所、设施；
（二）有从事市场经营服务管理的机构或者人员；
（三）法律、法规规定的其他条件。
市场开办者应当依法申请市场主体登记，取得营业执照后方可开展经营活动。
分项义务 · 「开办农贸市场，应当具备下列条件：」
-/
def check_2a2244430007_13 := review .obligation 3
theorem rule_2a2244430007_13 (xs : List Item) :
    check_2a2244430007_13 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_2a2244430007_13 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_2a2244430007_13 (List.replicate 3 .yes) = .clear := by decide
example : check_2a2244430007_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_2a2244430007_13 (List.replicate 2 .no) = .wrongCount := by decide

/- 《南宁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1b8cba57f6
原文
第二十一条　场内经营者应当遵守下列规定：
（一）诚信经营，按照有关规定明码标价，遵守市场管理制度，使用经检定合格的计量器具，消费者要求提供购物凭证的，应当予以提供；
（二）遵守食品安全相关法律、法规的规定，不得销售不符合食品安全标准的食用农产品；
（三）销售生鲜食用农产品的，不得使用对食用农产品的真实色泽等感官性状造成明显改变的照明等设施误导消费者对商品的感官认知；
（四）履行食用农产品进货查验记录义务，索取并留存食用农产品进货凭证，并核对供货者等有关信息，采购按照规定应当检疫、检验的肉类索取并留存动物检疫合格证明、肉品品质检验合格证等证明文件，采购进口食用农产品索取并留存海关部门出具的入境货物检验检疫证明等证明文件；
（五）按照指定的地点或者区域经营，不跨门槛、超摊位、占用公共通道或者区域经营，及时清理经营所产生的垃圾、杂物、积水等，保持摊位和经营场所的整洁；
（六）不得销售、使用禁止或者限制名录内的不可降解塑料袋等一次性塑料制品；
（七）不得销售法律、法规禁止交易的野生动植物及其制品；
（八）法律、法规的其他规定。
分项义务 · 「场内经营者应当遵守下列规定：」
-/
def check_2a2244430007_21 := review .obligation 8
theorem rule_2a2244430007_21 (xs : List Item) :
    check_2a2244430007_21 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_2a2244430007_21 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_2a2244430007_21 (List.replicate 8 .yes) = .clear := by decide
example : check_2a2244430007_21 (List.replicate 8 .unknown) = .pending := by decide
example : check_2a2244430007_21 (List.replicate 7 .no) = .wrongCount := by decide

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文
第二条　本市行政区域内出租汽车的客运经营和管理活动，适用本条例。
地域和事项 · 「本市行政区域内出租汽车的客运经营和管理活动，适用本条例。」
-/
def domain_402b60b11e76_2 : Domain := ⟨"广西壮族自治区", "南宁市", "出租汽车的客运经营和管理活动", false⟩
def check_402b60b11e76_2 := route domain_402b60b11e76_2
theorem rule_402b60b11e76_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_402b60b11e76_2 p c fact other = .included ↔ territory domain_402b60b11e76_2 p c ∧
    fact domain_402b60b11e76_2.subject = .yes ∧ (domain_402b60b11e76_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_402b60b11e76_2 p c fact other
example : check_402b60b11e76_2 "广西壮族自治区" "南宁市" (fun _ => .yes) .no = .included := by decide
example : check_402b60b11e76_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_402b60b11e76_2 "广西壮族自治区" "南宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文
第二十一条　出租汽车企业应当遵守下列规定：
（一）建立健全车辆和驾驶员档案，并按照交通运输主管部门要求报送涉及安全和行业稳定的资料和信息，配合公安等部门调取查阅相关数据信息；
（二）所聘请或者注册的驾驶员应当取得从业资格证，不得将车辆交给无从业资格证的人员营运；
（三）与驾驶员签订劳动、经营合同（协议）；
（四）建立健全教育培训制度，定期对管理人员和驾驶员进行法制、安全、业务等方面的教育培训；
（五）按照规定投保承运人责任险、乘客险、第三者责任险和国家规定的其他强制性保险；
（六）承担安全生产主体责任，落实安全生产管理经费，完善安全目标管理考核、安全检查、事故应急处理等安全防范措施；
（七）法律、法规、规章的有关规定。
分项义务 · 「出租汽车企业应当遵守下列规定：」
-/
def check_402b60b11e76_21 := review .obligation 7
theorem rule_402b60b11e76_21 (xs : List Item) :
    check_402b60b11e76_21 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_402b60b11e76_21 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_402b60b11e76_21 (List.replicate 7 .yes) = .clear := by decide
example : check_402b60b11e76_21 (List.replicate 7 .unknown) = .pending := by decide
example : check_402b60b11e76_21 (List.replicate 6 .no) = .wrongCount := by decide

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文
第二十四条　乘客有下列情形之一的，出租汽车驾驶员有权拒载、中断营运或者送交有关部门处理：
（一）携带易燃、易爆、有毒等危险品，或者违禁品、污染物品、动物（导盲犬除外）乘车的；
（二）无人陪护的精神病人、醉酒者要求乘车的；
（三）要求在禁行路段行驶或者在禁停路段停车的；
（四）要求超载的；
（五）拒绝按照运价支付运费的；
（六）提出违反道路交通安全管理、治安管理规定的要求或者其他违法要求的。
列举情形之一 · 「乘客有下列情形之一的，出租汽车驾驶员有权拒载、中断营运或者送交有关部门处理：」
-/
def check_402b60b11e76_24 := review .alternative 6
theorem rule_402b60b11e76_24 (xs : List Item) :
    check_402b60b11e76_24 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_402b60b11e76_24 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_402b60b11e76_24 (List.replicate 6 .no) = .clear := by decide
example : check_402b60b11e76_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_402b60b11e76_24 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文
第二条　本条例适用于本市行政区域内历史文化街区和历史建筑的保护及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内历史文化街区和历史建筑的保护及其监督管理活动。」
-/
def domain_341b2698eb44_2 : Domain := ⟨"广西壮族自治区", "南宁市", "历史文化街区和历史建筑的保护及其监督管理活动", false⟩
def check_341b2698eb44_2 := route domain_341b2698eb44_2
theorem rule_341b2698eb44_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_341b2698eb44_2 p c fact other = .included ↔ territory domain_341b2698eb44_2 p c ∧
    fact domain_341b2698eb44_2.subject = .yes ∧ (domain_341b2698eb44_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_341b2698eb44_2 p c fact other
example : check_341b2698eb44_2 "广西壮族自治区" "南宁市" (fun _ => .yes) .no = .included := by decide
example : check_341b2698eb44_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_341b2698eb44_2 "广西壮族自治区" "南宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文
第十八条　历史文化街区的保护责任人为所在地的县（市、区）人民政府。历史文化街区跨县（市、区）行政区域的，由市人民政府指定保护责任人。
历史文化街区的保护责任人应当履行下列责任：
（一）组织落实保护规划的要求；
（二）组织开展日常巡查，依法处置危害历史文化街区的行为；
（三）改善基础设施、公共服务设施、安全设施等，优化人居环境；
（四）做好消防安全、防洪排涝、防腐防虫等工作；
（五）法律、法规规定和市人民政府确定的其他保护责任。
分项义务 · 「历史文化街区的保护责任人应当履行下列责任：」
-/
def check_341b2698eb44_18 := review .obligation 5
theorem rule_341b2698eb44_18 (xs : List Item) :
    check_341b2698eb44_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_341b2698eb44_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_341b2698eb44_18 (List.replicate 5 .yes) = .clear := by decide
example : check_341b2698eb44_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_341b2698eb44_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文
第十九条　在历史文化街区保护范围内进行建设活动，应当符合历史文化街区保护规划，在布局、体量、高度、立面、材料、色彩、肌理以及建筑风格等方面与历史文化街区风貌相协调。
在历史文化街区核心保护范围内，除建设必要的基础设施和公共服务设施外，不得进行新建、扩建活动；设置标志牌、户外广告、招牌、空调室外机等外部设施或者进行装饰的，应当与历史风貌相协调。
经依法批准在历史文化街区核心保护范围内建设基础设施和公共服务设施的，应当遵守下列规定：
（一）建设道路、供水、排水、消防、供电、通讯以及其他基础设施和公共服务设施，应当保持或者延续传统格局和空间环境；
（二）新建或者改造城市管线应当入地埋设，因条件限制无法入地埋设或者需要沿墙敷设的，应当按照保护要求进行隐蔽或者其他技术处理。
分项义务 · 「经依法批准在历史文化街区核心保护范围内建设基础设施和公共服务设施的，应当遵守下列规定：」
-/
def check_341b2698eb44_19 := review .obligation 2
theorem rule_341b2698eb44_19 (xs : List Item) :
    check_341b2698eb44_19 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_341b2698eb44_19 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_341b2698eb44_19 (List.replicate 2 .yes) = .clear := by decide
example : check_341b2698eb44_19 (List.replicate 2 .unknown) = .pending := by decide
example : check_341b2698eb44_19 (List.replicate 1 .no) = .wrongCount := by decide

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文
第二十六条　历史建筑保护方案（图则）应当包括下列内容：
（一）基本信息，包括名称、位置、建成时间、建筑类型、历史价值等；
（二）建筑测绘图、附有明确地理坐标以及相应界址的保护范围图及其保护控制要求；
（三）维护、修缮和使用要求；
（四）消防安全要求；
（五）其他保护措施。
分项义务 · 「历史建筑保护方案（图则）应当包括下列内容：」
-/
def check_341b2698eb44_26 := review .obligation 5
theorem rule_341b2698eb44_26 (xs : List Item) :
    check_341b2698eb44_26 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_341b2698eb44_26 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_341b2698eb44_26 (List.replicate 5 .yes) = .clear := by decide
example : check_341b2698eb44_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_341b2698eb44_26 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文
第二条　本条例适用于本市行政区域内城市和镇地下综合管廊的规划、建设、运营和维护等活动。
地域和事项 · 「本条例适用于本市行政区域内城市和镇地下综合管廊的规划、建设、运营和维护等活动。」
-/
def domain_a61a62e2ed06_2 : Domain := ⟨"广西壮族自治区", "南宁市", "城市和镇地下综合管廊的规划、建设、运营和维护等活动", false⟩
def check_a61a62e2ed06_2 := route domain_a61a62e2ed06_2
theorem rule_a61a62e2ed06_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a61a62e2ed06_2 p c fact other = .included ↔ territory domain_a61a62e2ed06_2 p c ∧
    fact domain_a61a62e2ed06_2.subject = .yes ∧ (domain_a61a62e2ed06_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a61a62e2ed06_2 p c fact other
example : check_a61a62e2ed06_2 "广西壮族自治区" "南宁市" (fun _ => .yes) .no = .included := by decide
example : check_a61a62e2ed06_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a61a62e2ed06_2 "广西壮族自治区" "南宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文
第十八条　管廊运营单位应当履行下列义务：
（一）实行管廊安全管理责任制，配备专业技术人员和专职安全管理人员，接受有关部门的监督检查；
（二）对管廊进行日常维护和管理，建立养护和维修档案；
（三）保持管廊整洁和通风良好；
（四）在管廊的人员出入口、通风口、吊装口外部设立安全警示标识；
（五）对管廊运行情况进行实时监控、定期巡检、检测评定和安全评估；
（六）与入廊管线单位共享安全监控管理数据；
（七）组织制定管廊管理应急预案；
（八）对管廊内的施工作业进行安全监督，制止影响管廊安全的施工行为，并及时报告管廊主管部门；
（九）及时处置管廊内发生的险情；涉及管线的，及时通知管线单位处置；
（十）保障管廊安全运行应当履行的其他义务。
分项义务 · 「管廊运营单位应当履行下列义务：」
-/
def check_a61a62e2ed06_18 := review .obligation 10
theorem rule_a61a62e2ed06_18 (xs : List Item) :
    check_a61a62e2ed06_18 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_a61a62e2ed06_18 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_a61a62e2ed06_18 (List.replicate 10 .yes) = .clear := by decide
example : check_a61a62e2ed06_18 (List.replicate 10 .unknown) = .pending := by decide
example : check_a61a62e2ed06_18 (List.replicate 9 .no) = .wrongCount := by decide

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文
第十九条　入廊管线单位应当履行下列义务：
（一）实行管线安全管理责任制，配备专业技术人员和专职安全管理人员，接受有关部门和管廊运营单位的监督检查；
（二）按照国家有关标准敷设管线，对管线进行日常巡检、维护和管理并做好记录，确保管线安全使用，记录副本送交管廊运营单位备查；
（三）在管廊内实施明火作业等危险作业的，应当制定作业方案，并征得管廊运营单位同意；
（四）及时清理废弃管线及管线作业产生的垃圾；
（五）制定管线管理应急预案，并报管廊运营单位备案；
（六）及时处置管线安全隐患或者险情；
（七）保障入廊管线安全使用应当履行的其他义务。
分项义务 · 「入廊管线单位应当履行下列义务：」
-/
def check_a61a62e2ed06_19 := review .obligation 7
theorem rule_a61a62e2ed06_19 (xs : List Item) :
    check_a61a62e2ed06_19 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_a61a62e2ed06_19 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_a61a62e2ed06_19 (List.replicate 7 .yes) = .clear := by decide
example : check_a61a62e2ed06_19 (List.replicate 7 .unknown) = .pending := by decide
example : check_a61a62e2ed06_19 (List.replicate 6 .no) = .wrongCount := by decide

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文
第二条　本条例适用于本市行政区域内城乡容貌和环境卫 生管理活动。
地域和事项 · 「本条例适用于本市行政区域内城乡容貌和环境卫生管理活动。」
-/
def domain_51533e75f860_2 : Domain := ⟨"广西壮族自治区", "南宁市", "城乡容貌和环境卫生管理活动", false⟩
def check_51533e75f860_2 := route domain_51533e75f860_2
theorem rule_51533e75f860_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_51533e75f860_2 p c fact other = .included ↔ territory domain_51533e75f860_2 p c ∧
    fact domain_51533e75f860_2.subject = .yes ∧ (domain_51533e75f860_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_51533e75f860_2 p c fact other
example : check_51533e75f860_2 "广西壮族自治区" "南宁市" (fun _ => .yes) .no = .included := by decide
example : check_51533e75f860_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_51533e75f860_2 "广西壮族自治区" "南宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南宁市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b
原文
第十二条　城市供水企业应当遵守下列规定：
（一）保持不间断供水，不得擅自停止供水；
（二）管网供水水压符合国家相关标准；
（三）安装的用水计量器具符合国家计量标准，并定期检定、维修和更换；
（四）按照城市供水服务标准设置经营服务网点，并向社会公示收费、维修标准等事项；
（五）编制本企业供水应急预案，并报供水节水行政主管部门备案。
分项义务 · 「城市供水企业应当遵守下列规定：」
-/
def check_517714ca337b_12 := review .obligation 5
theorem rule_517714ca337b_12 (xs : List Item) :
    check_517714ca337b_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_517714ca337b_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_517714ca337b_12 (List.replicate 5 .yes) = .clear := by decide
example : check_517714ca337b_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_517714ca337b_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南宁市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b
原文
第二十条　任何单位和个人不得有下列行为：
（一）盗用或者擅自转供城市公共供水；
（二）在城市公共供水管道及其附属设施安全保护范围内挖掘、钻探、打桩或者顶进作业、倾倒废渣废液或者堆放物料、修建建（构）筑物；
（三）擅自启闭、迁移、更改、转接、拆除城市公共供水设施；
（四）擅自拆改用水计量器具；
（五）擅自将自建设施供水管网系统与城市公共供水管网系统连接；
（六）其他损害城市公共供水设施或者危害城市公共供水安全的行为。
禁止产生或者使用有毒有害物质的单位将其生产用水管网系统与城市公共供水管网系统直接连接。
分项禁止 · 「任何单位和个人不得有下列行为：」
-/
def check_517714ca337b_20 := review .prohibition 6
theorem rule_517714ca337b_20 (xs : List Item) :
    check_517714ca337b_20 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_517714ca337b_20 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_517714ca337b_20 (List.replicate 6 .no) = .clear := by decide
example : check_517714ca337b_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_517714ca337b_20 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《南宁市城市内河湖泊保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912ae03f537d1d
原文
第十二条　在城市内河湖泊开展建设及其他活动应当遵守下列规定：
（一）满足沿河沿湖驳岸退距要求；
（二）不擅自填堵、覆盖、缩窄、硬化城市内河湖泊；
（三）保持城市内河湖泊原有地形地貌，保留自然弯曲的河湖岸线、深潭、浅滩、泛洪漫滩、天然的砂石、水草、江心洲（岛），不任意截弯取直，不擅自改变河湖岸线；
（四）保持水体流动，不破坏城市内河湖泊自净能力和生态系统；
（五）不减少城市内河湖泊水域面积；
（六）保护沿河沿湖历史文化遗存；
（七）法律、法规的其他规定。
建设工程施工应当避免或者减少对城市内河湖泊沿岸植被的破坏，保持沿岸自然生态系统的原真性和完整性。施工完成后应当及时清除施工便道、围堰等设施和建筑垃圾，因施工造成生态环境破坏的，应当及时恢复或者修复。
分项义务 · 「在城市内河湖泊开展建设及其他活动应当遵守下列规定：」
-/
def check_fc0bdabb3c50_12 := review .obligation 7
theorem rule_fc0bdabb3c50_12 (xs : List Item) :
    check_fc0bdabb3c50_12 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_fc0bdabb3c50_12 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_fc0bdabb3c50_12 (List.replicate 7 .yes) = .clear := by decide
example : check_fc0bdabb3c50_12 (List.replicate 7 .unknown) = .pending := by decide
example : check_fc0bdabb3c50_12 (List.replicate 6 .no) = .wrongCount := by decide

/- 《南宁市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189a98fc5ff4050
原文
第十条　在城市桥梁安全保护区范围内禁止下列行为：
（一）擅自占用桥面和桥下的陆域、水域、空间；
（二）泊船；
（三）种植、养殖、捕捞作业；
（四）采砂、取土、明火作业；
（五）堆放、储存腐蚀性物品、易燃易爆物品或者其他危险物品；
（六）法律、法规、规章禁止的其他行为。
在不影响桥梁安全、道路畅通的情况下，经市政设施行政主管部门同意，桥下可以停放车辆、设置城市桥梁管理用房或者绿化。
分项禁止 · 「在城市桥梁安全保护区范围内禁止下列行为：」
-/
def check_3146eda80855_10 := review .prohibition 6
theorem rule_3146eda80855_10 (xs : List Item) :
    check_3146eda80855_10 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_3146eda80855_10 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_3146eda80855_10 (List.replicate 6 .no) = .clear := by decide
example : check_3146eda80855_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_3146eda80855_10 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文
第二条　本条例适用于本市行政区域内城市轨道交通的规划、建设、运营、安全及其他相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内城市轨道交通的规划、建设、运营、安全及其他相关管理活动。」
-/
def domain_809b243de5be_2 : Domain := ⟨"广西壮族自治区", "南宁市", "城市轨道交通的规划、建设、运营、安全及其他相关管理活动", false⟩
def check_809b243de5be_2 := route domain_809b243de5be_2
theorem rule_809b243de5be_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_809b243de5be_2 p c fact other = .included ↔ territory domain_809b243de5be_2 p c ∧
    fact domain_809b243de5be_2.subject = .yes ∧ (domain_809b243de5be_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_809b243de5be_2 p c fact other
example : check_809b243de5be_2 "广西壮族自治区" "南宁市" (fun _ => .yes) .no = .included := by decide
example : check_809b243de5be_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_809b243de5be_2 "广西壮族自治区" "南宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文
第二十九条　城市轨道交通运营单位应当履行下列义务：
（一）建立健全组织机构和规章制度，配备具备相应岗位资格能力的生产、技术、管理等人员，并定期对其进行安全教育和岗位培训；
（二）保持车站和车厢整洁、卫生；
（三）定期检查、维护、更新设施设备，保证其处于良好的运行状态；
（四）提供便捷的售票、检票、充值、退票、补票等票务服务；
（五）提供安全、准点的运营服务并及时通报运营服务变化情况，不得擅自停运；
（六）在车站和车厢内设置运营线路图，提供首末班列车行车时刻、列车运行方向、站点和换乘信息；
（七）在车站内设置乘车、疏散、安全、消防、禁入等各类导向标识，在车站出入口五百米范围内的公交车站和主要路段等设置清晰醒目的城市轨道交通车站导向标识，保持导向标识的正确、清晰、完整；
（八）规范设置车站（含出入口、通道）、车厢广告，不得遮挡标志标识或者影响车站行车和客运组织；
（九）加强巡查和管理，维护车站和列车内秩序，及时劝阻和制止违法、违规行为；
（十）法律、法规规定的其他义务。
分项义务 · 「城市轨道交通运营单位应当履行下列义务：」
-/
def check_809b243de5be_29 := review .obligation 10
theorem rule_809b243de5be_29 (xs : List Item) :
    check_809b243de5be_29 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_809b243de5be_29 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_809b243de5be_29 (List.replicate 10 .yes) = .clear := by decide
example : check_809b243de5be_29 (List.replicate 10 .unknown) = .pending := by decide
example : check_809b243de5be_29 (List.replicate 9 .no) = .wrongCount := by decide

/- 《南宁市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5324aa3e135e
原文
第二条　本市行政区域内城镇排水与污水处理的规划，城镇排水与污水处理设施的建设、运营、维护和保护，向城镇排水设施排水与污水处理，以及城镇内涝防治，适用本条例。
地域和事项 · 「本市行政区域内城镇排水与污水处理的规划，城镇排水与污水处理设施的建设、运营、维护和保护，向城镇排水设施排水与污水处理，以及城镇内涝防治，适用本条例。」
-/
def domain_67da9d6cf326_2 : Domain := ⟨"广西壮族自治区", "南宁市", "城镇排水与污水处理的规划，城镇排水与污水处理设施的建设、运营、维护和保护，向城镇排水设施排水与污水处理，以及城镇内涝防治", false⟩
def check_67da9d6cf326_2 := route domain_67da9d6cf326_2
theorem rule_67da9d6cf326_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_67da9d6cf326_2 p c fact other = .included ↔ territory domain_67da9d6cf326_2 p c ∧
    fact domain_67da9d6cf326_2.subject = .yes ∧ (domain_67da9d6cf326_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_67da9d6cf326_2 p c fact other
example : check_67da9d6cf326_2 "广西壮族自治区" "南宁市" (fun _ => .yes) .no = .included := by decide
example : check_67da9d6cf326_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_67da9d6cf326_2 "广西壮族自治区" "南宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南宁市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5324aa3e135e
原文
第二十条　城镇排水与污水处理设施维护运营单位应当履行下列义务：
（一）建立健全各项管理制度、操作规程；
（二）建立巡查养护队伍，制定年度养护计划，并按照计划和有关技术标准、规范对设施进行巡查、养护、维护；
（三）开展排水管网普查，每五年至少进行一次排水管道结构性状况评估；
（四）完好保存设施建设资料和巡查、养护、维护记录等档案，并实行档案的信息化管理；
（五）对运行操作人员进行专业技能和安全生产教育培训；
（六）建立排涝抢险专业队伍，制定防内涝应急预案，出现内涝积水时，及时组织排水管道疏通清障；
（七）制定公共排水与污水处理应急预案，并报城镇排水主管部门备案；
（八）法律、法规规定的其他义务。
分项义务 · 「城镇排水与污水处理设施维护运营单位应当履行下列义务：」
-/
def check_67da9d6cf326_20 := review .obligation 8
theorem rule_67da9d6cf326_20 (xs : List Item) :
    check_67da9d6cf326_20 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_67da9d6cf326_20 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_67da9d6cf326_20 (List.replicate 8 .yes) = .clear := by decide
example : check_67da9d6cf326_20 (List.replicate 8 .unknown) = .pending := by decide
example : check_67da9d6cf326_20 (List.replicate 7 .no) = .wrongCount := by decide

/- 《南宁市宾阳炮龙文化保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a25582c8674d0
原文
第二条　本规定适用于本市行政区域内宾阳炮龙文化的保护工作。
地域和事项 · 「本规定适用于本市行政区域内宾阳炮龙文化的保护工作。」
-/
def domain_b451cc6968c0_2 : Domain := ⟨"广西壮族自治区", "南宁市", "宾阳炮龙文化的保护工作", false⟩
def check_b451cc6968c0_2 := route domain_b451cc6968c0_2
theorem rule_b451cc6968c0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b451cc6968c0_2 p c fact other = .included ↔ territory domain_b451cc6968c0_2 p c ∧
    fact domain_b451cc6968c0_2.subject = .yes ∧ (domain_b451cc6968c0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b451cc6968c0_2 p c fact other
example : check_b451cc6968c0_2 "广西壮族自治区" "南宁市" (fun _ => .yes) .no = .included := by decide
example : check_b451cc6968c0_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b451cc6968c0_2 "广西壮族自治区" "南宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南宁市居家社区养老服务规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2849f351e27
原文
第二条　本规定适用于本市行政区域内居家社区养老服务及其扶持保障、监督管理等活动。
地域和事项 · 「本规定适用于本市行政区域内居家社区养老服务及其扶持保障、监督管理等活动。」
-/
def domain_ee41caa27c41_2 : Domain := ⟨"广西壮族自治区", "南宁市", "居家社区养老服务及其扶持保障、监督管理等活动", false⟩
def check_ee41caa27c41_2 := route domain_ee41caa27c41_2
theorem rule_ee41caa27c41_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ee41caa27c41_2 p c fact other = .included ↔ territory domain_ee41caa27c41_2 p c ∧
    fact domain_ee41caa27c41_2.subject = .yes ∧ (domain_ee41caa27c41_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ee41caa27c41_2 p c fact other
example : check_ee41caa27c41_2 "广西壮族自治区" "南宁市" (fun _ => .yes) .no = .included := by decide
example : check_ee41caa27c41_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ee41caa27c41_2 "广西壮族自治区" "南宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf
原文
第七条　在城市道路管理范围内不得有下列行为：
（一）擅自挖掘道路；
（二）擅自堆放物料，施工作业；
（三）擅自占用道路摆设摊点，开办市场、停车场；
（四）擅自行驶履带车、铁轮车及超重、超高、超长车辆；
（五）机动车、非机动车在人行道上行驶、乱停放；
（六）在非指定路段上停车、试刹车；
（七）倾倒垃圾、排放污水、冲洗车辆；
（八）擅自在道路设施上张贴或悬挂标语、广告、设置阅报栏、电话亭等；
（九）擅自建设各种建（构）筑物；
（十）焚烧杂物、晾晒碾打农作物，拌和混凝土和水泥砂浆、冲洗砂石等有损道路投施的各种作业；
（十一）损坏、挪动、遮挡路名牌；
（十二）擅自在车行道和人行道之间的台阶处建斜坡；
（十三）损害、侵占道路设施的其它行为。
分项禁止 · 「在城市道路管理范围内不得有下列行为：」
-/
def check_8307063fe04e_7 := review .prohibition 13
theorem rule_8307063fe04e_7 (xs : List Item) :
    check_8307063fe04e_7 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_8307063fe04e_7 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_8307063fe04e_7 (List.replicate 13 .no) = .clear := by decide
example : check_8307063fe04e_7 (List.replicate 13 .unknown) = .pending := by decide
example : check_8307063fe04e_7 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《南宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf
原文
第九条　经批准临时占用道路的单位和个人，应当遵守下列规定：
（一）不得压占或损坏其它市政公用设施；
（二）不得堆放有碍人身健康和污染环境的物料；
（三）临时搭建棚房、堆放物料、施工作业的，应当按要求设置防护设施、悬挂许可证；
（四）占用期满应当及时清理现场，报请市政主管部门进行验收，缴销城市道路占用许可证。
分项义务 · 「经批准临时占用道路的单位和个人，应当遵守下列规定：」
-/
def check_8307063fe04e_9 := review .obligation 4
theorem rule_8307063fe04e_9 (xs : List Item) :
    check_8307063fe04e_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8307063fe04e_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8307063fe04e_9 (List.replicate 4 .yes) = .clear := by decide
example : check_8307063fe04e_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_8307063fe04e_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《南宁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b07ebfb7c675b
原文
第二条　本条例适用于本市行政区域内开展的志愿服务以及与志愿服务有关的活动。
地域和事项 · 「本条例适用于本市行政区域内开展的志愿服务以及与志愿服务有关的活动。」
-/
def domain_7f8e15064049_2 : Domain := ⟨"广西壮族自治区", "南宁市", "开展的志愿服务以及与志愿服务有关的活动", false⟩
def check_7f8e15064049_2 := route domain_7f8e15064049_2
theorem rule_7f8e15064049_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7f8e15064049_2 p c fact other = .included ↔ territory domain_7f8e15064049_2 p c ∧
    fact domain_7f8e15064049_2.subject = .yes ∧ (domain_7f8e15064049_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7f8e15064049_2 p c fact other
example : check_7f8e15064049_2 "广西壮族自治区" "南宁市" (fun _ => .yes) .no = .included := by decide
example : check_7f8e15064049_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7f8e15064049_2 "广西壮族自治区" "南宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南宁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e03ae9f020521
原文
第二条　本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。
本条例所称扬尘污染是指因建设工程施工、建（构）筑物拆除、采石取土、物料运输与堆存、道路保洁、园林绿化等活动以及因土地裸露产生的粉尘颗粒对大气环境造成的污染。
地域和事项 · 「本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。」
-/
def domain_24ad716a342c_2 : Domain := ⟨"广西壮族自治区", "南宁市", "扬尘污染防治及其监督管理活动", false⟩
def check_24ad716a342c_2 := route domain_24ad716a342c_2
theorem rule_24ad716a342c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_24ad716a342c_2 p c fact other = .included ↔ territory domain_24ad716a342c_2 p c ∧
    fact domain_24ad716a342c_2.subject = .yes ∧ (domain_24ad716a342c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_24ad716a342c_2 p c fact other
example : check_24ad716a342c_2 "广西壮族自治区" "南宁市" (fun _ => .yes) .no = .included := by decide
example : check_24ad716a342c_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_24ad716a342c_2 "广西壮族自治区" "南宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南宁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e03ae9f020521
原文
第十条　运输水泥、石灰、石膏、砂石、矿石、垃圾、渣土、土方、灰浆、煤炭、煤矸石、煤渣、煤灰等散装、流体物料的车辆，应当遵守下列规定：
（一）采取密闭运输或者覆盖等其他防止物料遗撒的措施；
（二）冲洗干净后方可驶出作业场所；
（三）装载物不得超过车厢挡板高度，不得超限、超载上路，运输途中不得沿途撒漏；
（四）按照公安机关交通管理部门规定的运输时间、路线行驶；
（五）不得随意倾倒、抛撒或者堆放；
（六）安装卫星定位系统，并保证其正常运行。
分项义务 · 「运输水泥、石灰、石膏、砂石、矿石、垃圾、渣土、土方、灰浆、煤炭、煤矸石、煤渣、煤灰等散装、流体物料的车辆，应当遵守下列规定：」
-/
def check_24ad716a342c_10 := review .obligation 6
theorem rule_24ad716a342c_10 (xs : List Item) :
    check_24ad716a342c_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_24ad716a342c_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_24ad716a342c_10 (List.replicate 6 .yes) = .clear := by decide
example : check_24ad716a342c_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_24ad716a342c_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《南宁市扬美古镇保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2
原文
第五条　古镇保护管理机构负责古镇保护管理的具体工作，并履行下列职责：
（一）建立和完善古镇保护对象档案；
（二）组织编制和实施古镇建筑维护修缮计划和外部修缮技术导则；
（三）组织编制古镇户外设施设备设置导则；
（四）发掘、研究、保护和传承古镇历史文化遗产；
（五）开展日常巡查，劝阻、制止违反古镇保护管理规定的行为，劝阻、制止无效的，及时向江西镇人民政府或者城市管理综合行政执法等有关部门报告；
（六）建立投诉举报制度，及时受理投诉举报；
（七）涉及古镇保护管理的其他工作。
分项义务 · 「古镇保护管理机构负责古镇保护管理的具体工作，并履行下列职责：」
-/
def check_7983f969d207_5 := review .obligation 7
theorem rule_7983f969d207_5 (xs : List Item) :
    check_7983f969d207_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_7983f969d207_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_7983f969d207_5 (List.replicate 7 .yes) = .clear := by decide
example : check_7983f969d207_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_7983f969d207_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《南宁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ade6ac5f50edb
原文
第二条　本条例适用于本市行政区域内机动车和非道路移动机械的排气污染防治。
本条例所称机动车和非道路移动机械排气污染，是指由机动车和非道路移动机械排气管、曲轴箱和燃油燃气系统向大气排放、蒸发污染物所造成的污染。
本条例所称非道路移动机械是指装配有发动机的移动机械和可运输工业设备。包括工程机械、农业机械、小型通用机械、柴油发电机组等。
地域和事项 · 「本条例适用于本市行政区域内机动车和非道路移动机械的排气污染防治。」
-/
def domain_3e0acf13b01c_2 : Domain := ⟨"广西壮族自治区", "南宁市", "机动车和非道路移动机械的排气污染防治", false⟩
def check_3e0acf13b01c_2 := route domain_3e0acf13b01c_2
theorem rule_3e0acf13b01c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3e0acf13b01c_2 p c fact other = .included ↔ territory domain_3e0acf13b01c_2 p c ∧
    fact domain_3e0acf13b01c_2.subject = .yes ∧ (domain_3e0acf13b01c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3e0acf13b01c_2 p c fact other
example : check_3e0acf13b01c_2 "广西壮族自治区" "南宁市" (fun _ => .yes) .no = .included := by decide
example : check_3e0acf13b01c_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3e0acf13b01c_2 "广西壮族自治区" "南宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南宁市水土保持若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e5c5ee4039a
原文
第二条　在本市行政区域内的水土保持活动，适用本规定。
地域和事项 · 「在本市行政区域内的水土保持活动，适用本规定。」
-/
def domain_760497c8118b_2 : Domain := ⟨"广西壮族自治区", "南宁市", "的水土保持活动", false⟩
def check_760497c8118b_2 := route domain_760497c8118b_2
theorem rule_760497c8118b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_760497c8118b_2 p c fact other = .included ↔ territory domain_760497c8118b_2 p c ∧
    fact domain_760497c8118b_2.subject = .yes ∧ (domain_760497c8118b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_760497c8118b_2 p c fact other
example : check_760497c8118b_2 "广西壮族自治区" "南宁市" (fun _ => .yes) .no = .included := by decide
example : check_760497c8118b_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_760497c8118b_2 "广西壮族自治区" "南宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d
原文
第二条　本条例适用于本市行政区域内的消防工作和相关应急救援工作。
地域和事项 · 「本条例适用于本市行政区域内的消防工作和相关应急救援工作。」
-/
def domain_4ce3e9d15f02_2 : Domain := ⟨"广西壮族自治区", "南宁市", "的消防工作和相关应急救援工作", false⟩
def check_4ce3e9d15f02_2 := route domain_4ce3e9d15f02_2
theorem rule_4ce3e9d15f02_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4ce3e9d15f02_2 p c fact other = .included ↔ territory domain_4ce3e9d15f02_2 p c ∧
    fact domain_4ce3e9d15f02_2.subject = .yes ∧ (domain_4ce3e9d15f02_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4ce3e9d15f02_2 p c fact other
example : check_4ce3e9d15f02_2 "广西壮族自治区" "南宁市" (fun _ => .yes) .no = .included := by decide
example : check_4ce3e9d15f02_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4ce3e9d15f02_2 "广西壮族自治区" "南宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d
原文
第二十五条　消防救援机构在消防监督检查中发现火灾隐患的，应当通知有关单位或者个人立即采取措施消除隐患。
相关部位或者场所具有下列情形之一，不及时消除隐患可能严重威胁公共安全的，应当采取临时查封措施：
（一）人员密集场所违反消防安全规定擅自拆除、停用消防设施的；
（二）可燃物资仓库和生产、储存、装卸、经营、使用易燃易爆危险品的场所存在重大火灾隐患的；
（三）生产、储存、装卸、经营易燃易爆危险品的场所与居住场所设置在同一建筑物内或者安全距离内的；
（四）其他可能严重威胁公共安全的火灾隐患。
临时查封期限不得超过三十日；情况复杂的，经消防救援机构负责人批准，可以延长，但是延长期限不得超过三十日。法律、行政法规另有规定的除外。
列举情形之一 · 「相关部位或者场所具有下列情形之一，不及时消除隐患可能严重威胁公共安全的，应当采取临时查封措施：」
-/
def check_4ce3e9d15f02_25 := review .alternative 4
theorem rule_4ce3e9d15f02_25 (xs : List Item) :
    check_4ce3e9d15f02_25 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_4ce3e9d15f02_25 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_4ce3e9d15f02_25 (List.replicate 4 .no) = .clear := by decide
example : check_4ce3e9d15f02_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_4ce3e9d15f02_25 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《南宁市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9aa876132b
原文
第十五条　从事建设工程的新建、改建、扩建活动的，建设单位在开工前应当查明建设工程施工范围内地下燃气管线的相关情况，管道燃气经营企业应当及时提供。
在燃气设施安全保护范围内进行建设工程施工的，应当遵守下列规定：
（一）建设单位应当在建设工程开工前组织施工单位、监理单位、管道燃气经营企业共同制定燃气设施保护方案；需要对已建成道路进行挖掘、顶进作业的，建设单位应当向市政设施行政主管部门提交保护方案；
（二）建设单位进行现场探测或者施工开挖时，应当采取相应的安全保护措施，施工范围内有地下燃气管线的，应当通知管道燃气经营企业派专业技术人员进行现场指导；
（三）施工中不得擅自移动和启闭调压箱、管道阀门等燃气设施；
（四）施工中不得使用机械铲、空气锤、挖掘机、推土机、风镐等机械设备进行作业，不得占压、碰撞燃气设施；
（五）施工中造成燃气设施漏气的，当事人应当立即采取防护措施，保护现场，及时通知燃气经营企业，报告住房和城乡建设行政主管部门和消防救援机构，并协助抢险抢修。
因施工造成管道燃气设施损坏的，有关责任人应当赔偿燃气经营企业因此产生的气量损失、抢修费用等经济损失。
燃气设施安全保护范围由市住房和城乡建设行政主管部门依法划定并公布。
分项义务 · 「在燃气设施安全保护范围内进行建设工程施工的，应当遵守下列规定：」
-/
def check_03e98c852a3e_15 := review .obligation 5
theorem rule_03e98c852a3e_15 (xs : List Item) :
    check_03e98c852a3e_15 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_03e98c852a3e_15 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_03e98c852a3e_15 (List.replicate 5 .yes) = .clear := by decide
example : check_03e98c852a3e_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_03e98c852a3e_15 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文
第二条　本市行政区域内开展的爱国卫生运动，适用本条例。
地域和事项 · 「本市行政区域内开展的爱国卫生运动，适用本条例。」
-/
def domain_5c3f6b84805c_2 : Domain := ⟨"广西壮族自治区", "南宁市", "开展的爱国卫生运动", false⟩
def check_5c3f6b84805c_2 := route domain_5c3f6b84805c_2
theorem rule_5c3f6b84805c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5c3f6b84805c_2 p c fact other = .included ↔ territory domain_5c3f6b84805c_2 p c ∧
    fact domain_5c3f6b84805c_2.subject = .yes ∧ (domain_5c3f6b84805c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5c3f6b84805c_2 p c fact other
example : check_5c3f6b84805c_2 "广西壮族自治区" "南宁市" (fun _ => .yes) .no = .included := by decide
example : check_5c3f6b84805c_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5c3f6b84805c_2 "广西壮族自治区" "南宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文
第二十一条　禁止吸烟场所和区域的管理者或者经营者应当履行下列义务：
（一）建立控制吸烟管理制度，指定控制吸烟监督员，开展控制吸烟宣传教育活动；
（二）不得配备与吸烟有关的器具或者附有烟草广告的物品；
（三）在场所和区域的入口及其他显著位置设置醒目、清晰的禁止吸烟标识，公布投诉举报电话；
（四）对在场所和区域内吸烟的人予以劝阻，对不听劝阻的及时向有关部门报告。
分项义务 · 「禁止吸烟场所和区域的管理者或者经营者应当履行下列义务：」
-/
def check_5c3f6b84805c_21 := review .obligation 4
theorem rule_5c3f6b84805c_21 (xs : List Item) :
    check_5c3f6b84805c_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_5c3f6b84805c_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_5c3f6b84805c_21 (List.replicate 4 .yes) = .clear := by decide
example : check_5c3f6b84805c_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_5c3f6b84805c_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《南宁市特种行业治安管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929e1248c54ae6
原文
第二条　本规定适用于本市行政区域内特种行业的治安管理。
地域和事项 · 「本规定适用于本市行政区域内特种行业的治安管理。」
-/
def domain_18dd069506f0_2 : Domain := ⟨"广西壮族自治区", "南宁市", "特种行业的治安管理", false⟩
def check_18dd069506f0_2 := route domain_18dd069506f0_2
theorem rule_18dd069506f0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_18dd069506f0_2 p c fact other = .included ↔ territory domain_18dd069506f0_2 p c ∧
    fact domain_18dd069506f0_2.subject = .yes ∧ (domain_18dd069506f0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_18dd069506f0_2 p c fact other
example : check_18dd069506f0_2 "广西壮族自治区" "南宁市" (fun _ => .yes) .no = .included := by decide
example : check_18dd069506f0_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_18dd069506f0_2 "广西壮族自治区" "南宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南宁市特种行业治安管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929e1248c54ae6
原文
第十五条　按摩服务业的经营场所应当符合下列规定：
（一）包厢、包间内不得设置阻碍展现室内整体环境的屏风、隔扇、板壁等隔断，除卫生间外不得设立任何形式的房中房；
（二）包厢、包间的门窗，应当使用或者部分使用透明材质，确保能够由外而内观察按摩区域整体情况；
（三）营业大厅、包厢、包间内的照明灯亮度能够清晰辨明室内整体情况，在营业状态下不得关闭照明灯；
（四）包厢、包间门不得安装阻碍执法人员检查的装置；
（五）不得设置用于逃避、阻碍日常检查的暗道等设施；
（六）张贴治安管理相关标识；
（七）法律、法规的其他规定。
分项义务 · 「按摩服务业的经营场所应当符合下列规定：」
-/
def check_18dd069506f0_15 := review .obligation 7
theorem rule_18dd069506f0_15 (xs : List Item) :
    check_18dd069506f0_15 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_18dd069506f0_15 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_18dd069506f0_15 (List.replicate 7 .yes) = .clear := by decide
example : check_18dd069506f0_15 (List.replicate 7 .unknown) = .pending := by decide
example : check_18dd069506f0_15 (List.replicate 6 .no) = .wrongCount := by decide

/- 《南宁市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde2463b80e5f
原文
第二条　本市行政区域内的无偿献血及其相关活动，适用本条例。
地域和事项 · 「本市行政区域内的无偿献血及其相关活动，适用本条例。」
-/
def domain_5e714a29ce6d_2 : Domain := ⟨"广西壮族自治区", "南宁市", "的无偿献血及其相关活动", false⟩
def check_5e714a29ce6d_2 := route domain_5e714a29ce6d_2
theorem rule_5e714a29ce6d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5e714a29ce6d_2 p c fact other = .included ↔ territory domain_5e714a29ce6d_2 p c ∧
    fact domain_5e714a29ce6d_2.subject = .yes ∧ (domain_5e714a29ce6d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5e714a29ce6d_2 p c fact other
example : check_5e714a29ce6d_2 "广西壮族自治区" "南宁市" (fun _ => .yes) .no = .included := by decide
example : check_5e714a29ce6d_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5e714a29ce6d_2 "广西壮族自治区" "南宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文
第二十六条　在城市噪声敏感建筑物集中区域内，任何单位和个人不得实施下列行为：
（一）商业经营场所使用音响器材播放音乐和广告或者采用扩音喇叭及其他高噪声的方法招揽顾客；
（二）非特种车辆使用外挂式音响设备或车载喇叭；
（三）在夜市摊点高声喧哗、播放音乐、唱歌造成环境噪声污染；
（四）饲养动物造成环境噪声污染；
（五）其他产生环境噪声扰民的行为。
分项禁止 · 「在城市噪声敏感建筑物集中区域内，任何单位和个人不得实施下列行为：」
-/
def check_19822b9404c3_26 := review .prohibition 5
theorem rule_19822b9404c3_26 (xs : List Item) :
    check_19822b9404c3_26 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_19822b9404c3_26 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_19822b9404c3_26 (List.replicate 5 .no) = .clear := by decide
example : check_19822b9404c3_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_19822b9404c3_26 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文
第二条　本市行政区域内生活垃圾的分类投放、收集、运输、处置及其监督管理活动，适用本条例。
本条例所称生活垃圾，是指单位和个人在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。
地域和事项 · 「本市行政区域内生活垃圾的分类投放、收集、运输、处置及其监督管理活动，适用本条例。」
-/
def domain_6a263c1c4962_2 : Domain := ⟨"广西壮族自治区", "南宁市", "生活垃圾的分类投放、收集、运输、处置及其监督管理活动", false⟩
def check_6a263c1c4962_2 := route domain_6a263c1c4962_2
theorem rule_6a263c1c4962_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6a263c1c4962_2 p c fact other = .included ↔ territory domain_6a263c1c4962_2 p c ∧
    fact domain_6a263c1c4962_2.subject = .yes ∧ (domain_6a263c1c4962_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6a263c1c4962_2 p c fact other
example : check_6a263c1c4962_2 "广西壮族自治区" "南宁市" (fun _ => .yes) .no = .included := by decide
example : check_6a263c1c4962_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6a263c1c4962_2 "广西壮族自治区" "南宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文
第十九条　生活垃圾分类投放管理责任人应当履行下列管理职责：
（一）建立责任区生活垃圾分类投放日常管理制度，公布不同类别生活垃圾的投放时间、投放地点、投放方式等；
（二）按照规定设置生活垃圾分类收集容器，并保持收集容器齐全、完好、整洁；
（三）对生活垃圾分类投放活动进行指导监督，制止、纠正不符合分类投放要求的行为；对拒不改正的行为，应当报告城市管理综合行政执法部门或者县环境卫生主管部门；
（四）制止混合已分类投放的生活垃圾的行为；
（五）指导、督促保洁人员按照生活垃圾分类标准进行分类收集；
（六）按照环境卫生主管部门的要求及时报送生活垃圾分类投放的相关数据。
前期物业服务合同、物业服务合同应当约定生活垃圾分类投放的具体要求。
分项义务 · 「生活垃圾分类投放管理责任人应当履行下列管理职责：」
-/
def check_6a263c1c4962_19 := review .obligation 6
theorem rule_6a263c1c4962_19 (xs : List Item) :
    check_6a263c1c4962_19 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6a263c1c4962_19 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6a263c1c4962_19 (List.replicate 6 .yes) = .clear := by decide
example : check_6a263c1c4962_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_6a263c1c4962_19 (List.replicate 5 .no) = .wrongCount := by decide

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文
第二条　本市行政区域内电动自行车的生产、销售、维修、注册登记、道路通行和消防安全等管理活动，适用本条例。
地域和事项 · 「本市行政区域内电动自行车的生产、销售、维修、注册登记、道路通行和消防安全等管理活动，适用本条例。」
-/
def domain_35a80e532b79_2 : Domain := ⟨"广西壮族自治区", "南宁市", "电动自行车的生产、销售、维修、注册登记、道路通行和消防安全等管理活动", false⟩
def check_35a80e532b79_2 := route domain_35a80e532b79_2
theorem rule_35a80e532b79_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_35a80e532b79_2 p c fact other = .included ↔ territory domain_35a80e532b79_2 p c ∧
    fact domain_35a80e532b79_2.subject = .yes ∧ (domain_35a80e532b79_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_35a80e532b79_2 p c fact other
example : check_35a80e532b79_2 "广西壮族自治区" "南宁市" (fun _ => .yes) .no = .included := by decide
example : check_35a80e532b79_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_35a80e532b79_2 "广西壮族自治区" "南宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文
第二十四条　驾驶电动自行车，不得有下列行为：
（一）故意遮挡、污损车辆号牌；
（二）不按照交通信号灯通行；
（三）违反限制通行、禁止通行或者交通管制规定；
（四）逆向行驶或者超速行驶；
（五）在道路上实施互相追逐、竞驶、竞技、驾驶表演等危害道路交通安全行为；
（六）醉酒、服用国家管制的精神药品或者麻醉药品后驾驶电动自行车；
（七）牵引、攀扶车辆或者被其他车辆牵引；
（八）牵引动物或者不使用容器搭载动物；
（九）以手持方式使用通讯工具，手离车把、手中持物或者在车把上悬挂物品，以及吸烟、饮食等妨碍安全驾驶的行为；
（十）向道路上抛洒物品；
（十一）驾驶改变车辆结构、尺寸和主要技术参数或者安装妨碍道路交通安全装置的电动自行车上道路行驶；
（十二）从事道路客运经营活动；
（十三）法律、法规、规章规定的其他禁止行为。
分项禁止 · 「驾驶电动自行车，不得有下列行为：」
-/
def check_35a80e532b79_24 := review .prohibition 13
theorem rule_35a80e532b79_24 (xs : List Item) :
    check_35a80e532b79_24 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_35a80e532b79_24 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_35a80e532b79_24 (List.replicate 13 .no) = .clear := by decide
example : check_35a80e532b79_24 (List.replicate 13 .unknown) = .pending := by decide
example : check_35a80e532b79_24 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《南宁市科技创新促进规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1f6f385814
原文
第二条　本规定适用于本市行政区域内科技创新促进及其相关活动。
地域和事项 · 「本规定适用于本市行政区域内科技创新促进及其相关活动。」
-/
def domain_2148dbf131d9_2 : Domain := ⟨"广西壮族自治区", "南宁市", "科技创新促进及其相关活动", false⟩
def check_2148dbf131d9_2 := route domain_2148dbf131d9_2
theorem rule_2148dbf131d9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2148dbf131d9_2 p c fact other = .included ↔ territory domain_2148dbf131d9_2 p c ∧
    fact domain_2148dbf131d9_2.subject = .yes ∧ (domain_2148dbf131d9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2148dbf131d9_2 p c fact other
example : check_2148dbf131d9_2 "广西壮族自治区" "南宁市" (fun _ => .yes) .no = .included := by decide
example : check_2148dbf131d9_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2148dbf131d9_2 "广西壮族自治区" "南宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南宁市违法小广告查处规定》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b07fe5ecf2892
原文
第二条　本市行政区域内违反城乡容貌和环境卫生管理有关规定，悬挂、张贴、喷涂、刻画、散发小广告（以下统称违法小广告）的查处，适用本规定。
地域和事项 · 「本市行政区域内违反城乡容貌和环境卫生管理有关规定，悬挂、张贴、喷涂、刻画、散发小广告（以下统称违法小广告）的查处，适用本规定。」
-/
def domain_cdbf14db2846_2 : Domain := ⟨"广西壮族自治区", "南宁市", "违反城乡容貌和环境卫生管理有关规定，悬挂、张贴、喷涂、刻画、散发小广告（以下统称违法小广告）的查处", false⟩
def check_cdbf14db2846_2 := route domain_cdbf14db2846_2
theorem rule_cdbf14db2846_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cdbf14db2846_2 p c fact other = .included ↔ territory domain_cdbf14db2846_2 p c ∧
    fact domain_cdbf14db2846_2.subject = .yes ∧ (domain_cdbf14db2846_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cdbf14db2846_2 p c fact other
example : check_cdbf14db2846_2 "广西壮族自治区" "南宁市" (fun _ => .yes) .no = .included := by decide
example : check_cdbf14db2846_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cdbf14db2846_2 "广西壮族自治区" "南宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南宁市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d632ae152f
原文
第十八条　违法建（构）筑物不能拆除的，查处机关应当依法作出处罚。
违法建（构）筑物有下列情形之一的，属于不能拆除：
（一）因建（构）筑物不可分离性难以实施拆除，或者拆除影响其他部分安全的；
（二）现有拆除技术条件或者地理环境无法实施拆除的；
（三）拆除将对公共利益造成重大损害或者产生其他严重后果的。
不能拆除的违法建（构）筑物由查处机关组织有关部门和专家认定；情况重大、复杂的，应当报本级人民政府认定。乡（镇）人民政府作为查处机关的，应当报城区人民政府认定。
列举情形之一 · 「违法建（构）筑物有下列情形之一的，属于不能拆除：」
-/
def check_c3eb31063bae_18 := review .alternative 3
theorem rule_c3eb31063bae_18 (xs : List Item) :
    check_c3eb31063bae_18 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_c3eb31063bae_18 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_c3eb31063bae_18 (List.replicate 3 .no) = .clear := by decide
example : check_c3eb31063bae_18 (List.replicate 3 .unknown) = .pending := by decide
example : check_c3eb31063bae_18 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文
第二十七条　机动车在城市快速路上行驶的，应当遵守下列规定：
（一）除小型客车外，不得在主车道最左侧车道行驶，利用主车道最左侧车道超车的，超越前车后应当及时驶离；
（二）不得停车装卸货物；
（三）不得在主车道停车上下人员；
（四）进出主车道时，按出入口的方向行驶。
分项义务 · 「机动车在城市快速路上行驶的，应当遵守下列规定：」
-/
def check_c0ea741b3101_27 := review .obligation 4
theorem rule_c0ea741b3101_27 (xs : List Item) :
    check_c0ea741b3101_27 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c0ea741b3101_27 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c0ea741b3101_27 (List.replicate 4 .yes) = .clear := by decide
example : check_c0ea741b3101_27 (List.replicate 4 .unknown) = .pending := by decide
example : check_c0ea741b3101_27 (List.replicate 3 .no) = .wrongCount := by decide

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
原文
第二十九条　各级人民政府及其有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员给予行政处分：
(一）包庇水环境违法行为的；
(二）伪造或者指使伪造监测数据的；
(三）不依法公开环境信息的；
(四）不及时查处举报的环境违法行为的；
(五）不依法作出限期治理或者责令停业、关闭的决定的；
(六）违反法律、法规规定的其他行为。
列举情形之一 · 「各级人民政府及其有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员给予行政处分：」
-/
def check_04302eb74247_29 := review .alternative 6
theorem rule_04302eb74247_29 (xs : List Item) :
    check_04302eb74247_29 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_04302eb74247_29 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_04302eb74247_29 (List.replicate 6 .no) = .clear := by decide
example : check_04302eb74247_29 (List.replicate 6 .unknown) = .pending := by decide
example : check_04302eb74247_29 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文
第二十一条　在饮用水水源二级保护区内，除禁止本条例第二十条规定的行为外，还禁止下列行为：
（一）设置污水排放口；
（二）堆放、填埋、倾倒高毒、高残留农药等危险废物，及工业废物、生活垃圾、粪便、建筑垃圾和其它废弃物；
（三）设立油库（加油站）、化学品仓库、装卸有毒有害物品的码头以及停靠加油船；
（四）建设排放污染物的建设项目；
（五）破坏植被；
（六）淘金、采矿、开山采石、围水造田和在五度以上坡地开垦种植农作物；
（七）建设屠宰场；
（八）设立风景区（点）；
（九）利用渗坑、渗井、裂隙、溶洞以及其他不正当方式排放污染物；
（十）建立墓地；
（十一）违反法律、法规对饮用水水源保护规定的其他行为。
前款规定范围内现有设施，应当限期拆除或者搬迁。
分项禁止 · 「在饮用水水源二级保护区内，除禁止本条例第二十条规定的行为外，还禁止下列行为：」
-/
def check_0c6ee43ad832_21 := review .prohibition 11
theorem rule_0c6ee43ad832_21 (xs : List Item) :
    check_0c6ee43ad832_21 xs = .prohibited ↔ xs.length = 11 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 11 xs
example : check_0c6ee43ad832_21 (.yes :: List.replicate 10 .unknown) = .prohibited := by decide
example : check_0c6ee43ad832_21 (List.replicate 11 .no) = .clear := by decide
example : check_0c6ee43ad832_21 (List.replicate 11 .unknown) = .pending := by decide
example : check_0c6ee43ad832_21 (List.replicate 10 .yes) = .wrongCount := by decide

/- 《南宁横州市茉莉花保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e03b3547d05bb
原文
第十四条　茉莉花种植基地内禁止下列行为：
（一）倾倒、堆放、焚烧、填埋废弃物或者有毒有害的其他物质；
（二）建坟、采矿、挖沙、取土；
（三）损坏茉莉花植株；
（四）侵占或者损坏基地的基础设施；
（五）侵占、破坏基地的其他行为。
在茉莉花种植基地及其周边，禁止建设污染环境、损害茉莉花种植的项目。
分项禁止 · 「茉莉花种植基地内禁止下列行为：」
-/
def check_849bde8cc364_14 := review .prohibition 5
theorem rule_849bde8cc364_14 (xs : List Item) :
    check_849bde8cc364_14 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_849bde8cc364_14 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_849bde8cc364_14 (List.replicate 5 .no) = .clear := by decide
example : check_849bde8cc364_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_849bde8cc364_14 (List.replicate 4 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
