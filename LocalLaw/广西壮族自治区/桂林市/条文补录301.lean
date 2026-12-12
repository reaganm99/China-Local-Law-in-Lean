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

/- 《桂林市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814820aac43a6e
原文
第二十条　养犬人应当遵守下列规定：
（一）限制养犬区内，个人饲养的犬只应当在住（居）所内饲养，单位饲养的犬只应当圈养或者拴养；
（二）养犬一般管理区内，烈性犬和大型犬应当圈养或者拴养；
（三）不得干扰他人正常生活，犬吠时应当及时制止；
（四）不得在住宅小区公共区域饲养犬只；
（五）不得虐待、遗弃犬只。
犬只伤害他人的，养犬人应当立即将被伤害人送至医疗机构诊治。
分项义务 · 「养犬人应当遵守下列规定：」
-/
def check_01e2342ef382_20 := review .obligation 5
theorem rule_01e2342ef382_20 (xs : List Item) :
    check_01e2342ef382_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_01e2342ef382_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_01e2342ef382_20 (List.replicate 5 .yes) = .clear := by decide
example : check_01e2342ef382_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_01e2342ef382_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《桂林市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176abf1c6033687
原文
第二条　在本市行政区域内城乡规划的制定、实施、修改、监督检查以及在规划区内进行建设活动，适用本条例。
地域和事项 · 「在本市行政区域内城乡规划的制定、实施、修改、监督检查以及在规划区内进行建设活动，适用本条例。」
-/
def domain_086cb1fe16be_2 : Domain := ⟨"广西壮族自治区", "桂林市", "城乡规划的制定、实施、修改、监督检查以及在规划区内进行建设活动", false⟩
def check_086cb1fe16be_2 := route domain_086cb1fe16be_2
theorem rule_086cb1fe16be_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_086cb1fe16be_2 p c fact other = .included ↔ territory domain_086cb1fe16be_2 p c ∧
    fact domain_086cb1fe16be_2.subject = .yes ∧ (domain_086cb1fe16be_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_086cb1fe16be_2 p c fact other
example : check_086cb1fe16be_2 "广西壮族自治区" "桂林市" (fun _ => .yes) .no = .included := by decide
example : check_086cb1fe16be_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_086cb1fe16be_2 "广西壮族自治区" "桂林市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《桂林市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176abf1c6033687
原文
第十六条　申请在历史文化街区、名镇、名村核心保护范围内拆除历史建筑以外的建筑物、构筑物或者其他设施的审批，应当提交下列材料：
（一）书面申请；
（二）授权委托书、身份证明；
（三）现状地形图；
（四）权属证明及其附图；
（五）具备相应资质的单位编制建筑物的方案及论证报告；
（六）法律、法规规定的其他材料。
分项义务 · 「申请在历史文化街区、名镇、名村核心保护范围内拆除历史建筑以外的建筑物、构筑物或者其他设施的审批，应当提交下列材料：」
-/
def check_086cb1fe16be_16 := review .obligation 6
theorem rule_086cb1fe16be_16 (xs : List Item) :
    check_086cb1fe16be_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_086cb1fe16be_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_086cb1fe16be_16 (List.replicate 6 .yes) = .clear := by decide
example : check_086cb1fe16be_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_086cb1fe16be_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《桂林市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176abf1c6033687
原文
第十七条　申请历史建筑外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质审批，应当提交下列材料：
（一）书面申请；
（二）授权委托书、身份证明；
（三）项目立项批准、核准、备案文件；
（四）现状地形图；
（五）权属证明及其附图；
（六）具备相应资质的单位编制设计方案文件；
（七）具备相应资质的单位编制的专题论证报告；
（八）法律、法规规定的其他材料。
分项义务 · 「申请历史建筑外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质审批，应当提交下列材料：」
-/
def check_086cb1fe16be_17 := review .obligation 8
theorem rule_086cb1fe16be_17 (xs : List Item) :
    check_086cb1fe16be_17 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_086cb1fe16be_17 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_086cb1fe16be_17 (List.replicate 8 .yes) = .clear := by decide
example : check_086cb1fe16be_17 (List.replicate 8 .unknown) = .pending := by decide
example : check_086cb1fe16be_17 (List.replicate 7 .no) = .wrongCount := by decide

/- 《桂林市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176abf1c6033687
原文
第十八条　申请历史建筑实施原址保护审批，应当提交下列材料：
（一）书面申请；
（二）授权委托书、身份证明；
（三）项目立项批准、核准、备案文件；
（四）现状地形图；
（五）权属证明及其附图；
（六）具备相应资质的设计单位编制的设计方案文本；
（七）具备相应资质的设计单位编制的专题论证报告；
（八）法律、法规规定的其他材料。
分项义务 · 「申请历史建筑实施原址保护审批，应当提交下列材料：」
-/
def check_086cb1fe16be_18 := review .obligation 8
theorem rule_086cb1fe16be_18 (xs : List Item) :
    check_086cb1fe16be_18 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_086cb1fe16be_18 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_086cb1fe16be_18 (List.replicate 8 .yes) = .clear := by decide
example : check_086cb1fe16be_18 (List.replicate 8 .unknown) = .pending := by decide
example : check_086cb1fe16be_18 (List.replicate 7 .no) = .wrongCount := by decide

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文
第十三条　城市道路以及其他设施应当符合下列标准：
（一）道路路面、桥面、人行步道应当平坦、整洁，道缘石整齐、无缺损；
（二）交通护栏、交通指示牌、路街名牌等设施保持整洁；
（三）城市道路上设置的检查井（箱）盖、雨箅等保持齐全，不堵塞并与路面平整。
分项义务 · 「城市道路以及其他设施应当符合下列标准：」
-/
def check_ce749d8b58c7_13 := review .obligation 3
theorem rule_ce749d8b58c7_13 (xs : List Item) :
    check_ce749d8b58c7_13 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_ce749d8b58c7_13 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_ce749d8b58c7_13 (List.replicate 3 .yes) = .clear := by decide
example : check_ce749d8b58c7_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_ce749d8b58c7_13 (List.replicate 2 .no) = .wrongCount := by decide

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文
第二条　本条例适用于本市行政区域内开展旅游活动和为旅游活动提供餐饮、住宿、交通、游览、购物、娱乐等产品和服务的经营活动，以及旅游市场秩序的监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内开展旅游活动和为旅游活动提供餐饮、住宿、交通、游览、购物、娱乐等产品和服务的经营活动，以及旅游市场秩序的监督管理活动。」
-/
def domain_21f5f5333ce7_2 : Domain := ⟨"广西壮族自治区", "桂林市", "开展旅游活动和为旅游活动提供餐饮、住宿、交通、游览、购物、娱乐等产品和服务的经营活动，以及旅游市场秩序的监督管理活动", false⟩
def check_21f5f5333ce7_2 := route domain_21f5f5333ce7_2
theorem rule_21f5f5333ce7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_21f5f5333ce7_2 p c fact other = .included ↔ territory domain_21f5f5333ce7_2 p c ∧
    fact domain_21f5f5333ce7_2.subject = .yes ∧ (domain_21f5f5333ce7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_21f5f5333ce7_2 p c fact other
example : check_21f5f5333ce7_2 "广西壮族自治区" "桂林市" (fun _ => .yes) .no = .included := by decide
example : check_21f5f5333ce7_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_21f5f5333ce7_2 "广西壮族自治区" "桂林市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文
第十七条　旅游经营者及其从业人员应当遵守下列规定：
（一）旅行社在停业整顿期间不得继续招徕旅游者、签订旅游合同、提供地接服务，但继续履行已签订的旅游合同除外；
（二）旅游经营者应当积极配合旅游主管部门依法实施的监督检查，不得隐瞒有关情况、故意提供虚假材料或者拒绝提供反映其活动情况的真实材料。
分项义务 · 「旅游经营者及其从业人员应当遵守下列规定：」
-/
def check_21f5f5333ce7_17 := review .obligation 2
theorem rule_21f5f5333ce7_17 (xs : List Item) :
    check_21f5f5333ce7_17 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_21f5f5333ce7_17 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_21f5f5333ce7_17 (List.replicate 2 .yes) = .clear := by decide
example : check_21f5f5333ce7_17 (List.replicate 2 .unknown) = .pending := by decide
example : check_21f5f5333ce7_17 (List.replicate 1 .no) = .wrongCount := by decide

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文
第二十二条　旅行社指定具体购物场所、或者增加另行付费旅游项目的，应当选择合格的供应商。供应商应当符合下列规定：
（一）已经向社会公众开放，并且具备法律、法规规定需要办理的营业执照、税务登记、消防安全许可、食品安全许可等相关证照；
（二）具备开具发票或者其他购物凭证等相应条件；
（三）不存在损害消费者、旅游者权益记录或者欺骗、强制购物和强制消费等其他违法经营行为。
分项义务 · 「供应商应当符合下列规定：」
-/
def check_21f5f5333ce7_22 := review .obligation 3
theorem rule_21f5f5333ce7_22 (xs : List Item) :
    check_21f5f5333ce7_22 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_21f5f5333ce7_22 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_21f5f5333ce7_22 (List.replicate 3 .yes) = .clear := by decide
example : check_21f5f5333ce7_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_21f5f5333ce7_22 (List.replicate 2 .no) = .wrongCount := by decide

/- 《桂林市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175d0ad846306e1
原文
第二条　本条例适用于本市行政区域内机动车船和非道路移动机械排气污染防治。
本条例所称机动车船和非道路移动机械排气污染，是指由排气管、曲轴箱和燃油燃气系统向大气排放、蒸发污染物所造成的污染。
本条例所称非道路移动机械是指装配有发动机的移动机械和可运输工业设备，主要包括挖掘机、起重机、推土机、装载机、压路机、摊铺机、平地机、叉车、桩工机械、堆高机、牵引车、摆渡车、场内车辆、农业机械等。
地域和事项 · 「本条例适用于本市行政区域内机动车船和非道路移动机械排气污染防治。」
-/
def domain_8c644459e7ab_2 : Domain := ⟨"广西壮族自治区", "桂林市", "机动车船和非道路移动机械排气污染防治", false⟩
def check_8c644459e7ab_2 := route domain_8c644459e7ab_2
theorem rule_8c644459e7ab_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8c644459e7ab_2 p c fact other = .included ↔ territory domain_8c644459e7ab_2 p c ∧
    fact domain_8c644459e7ab_2.subject = .yes ∧ (domain_8c644459e7ab_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8c644459e7ab_2 p c fact other
example : check_8c644459e7ab_2 "广西壮族自治区" "桂林市" (fun _ => .yes) .no = .included := by decide
example : check_8c644459e7ab_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8c644459e7ab_2 "广西壮族自治区" "桂林市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《桂林市桂林米粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1612263900146
原文
第二条　本条例适用于本市行政区域内桂林米粉的文化保护传承、品牌建设推广、产业发展服务、市场监督管理等相关活动。
本条例所称桂林米粉，是指发源于桂林，以桂林卤菜米粉为代表，以鲜湿米粉或者干米粉等为主要原料，加入以桂林特有技艺制作卤水以及辅料的桂林传统风味特色食品。
本条例所称桂林米粉产业，是指桂林米粉原料、辅料、卤水、设施、设备、器皿、餐具、包装等产品的生产、加工、流通、销售，桂林米粉餐饮服务，以及相关技术研发、文化传承、品牌建设、配套服务等系列业态和活动。
本条第二款、第三款所称辅料包括卤肉、酱腌菜、辣椒、油炸黄豆、油炸花生等。
地域和事项 · 「本条例适用于本市行政区域内桂林米粉的文化保护传承、品牌建设推广、产业发展服务、市场监督管理等相关活动。」
-/
def domain_5b2b4ccb410b_2 : Domain := ⟨"广西壮族自治区", "桂林市", "桂林米粉的文化保护传承、品牌建设推广、产业发展服务、市场监督管理等相关活动", false⟩
def check_5b2b4ccb410b_2 := route domain_5b2b4ccb410b_2
theorem rule_5b2b4ccb410b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5b2b4ccb410b_2 p c fact other = .included ↔ territory domain_5b2b4ccb410b_2 p c ∧
    fact domain_5b2b4ccb410b_2.subject = .yes ∧ (domain_5b2b4ccb410b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5b2b4ccb410b_2 p c fact other
example : check_5b2b4ccb410b_2 "广西壮族自治区" "桂林市" (fun _ => .yes) .no = .included := by decide
example : check_5b2b4ccb410b_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5b2b4ccb410b_2 "广西壮族自治区" "桂林市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《桂林市漓江洲岛滩涂保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ed0a7515e4d
原文
第八条　除相关法律、法规规定的禁止行为以外，在洲岛、滩涂还禁止下列行为：
（一）搭建影响自然景观的平台等设施；
（二）驾驶、停放机动车。
应急抢险救援活动和生态保护修复治理项目不受前款限制，洲岛原住居民的日常生产生活可以不受前款第二项限制。
分项禁止 · 「除相关法律、法规规定的禁止行为以外，在洲岛、滩涂还禁止下列行为：」
-/
def check_72284afa040c_8 := review .prohibition 2
theorem rule_72284afa040c_8 (xs : List Item) :
    check_72284afa040c_8 xs = .prohibited ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 2 xs
example : check_72284afa040c_8 (.yes :: List.replicate 1 .unknown) = .prohibited := by decide
example : check_72284afa040c_8 (List.replicate 2 .no) = .clear := by decide
example : check_72284afa040c_8 (List.replicate 2 .unknown) = .pending := by decide
example : check_72284afa040c_8 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文
第四十四条　本市行政区域内各历史时期在岩壁上遗存的壁书的保护，适用本条例。
地域和事项 · 「本市行政区域内各历史时期在岩壁上遗存的壁书的保护，适用本条例。」
-/
def domain_3054a57c1cae_44 : Domain := ⟨"广西壮族自治区", "桂林市", "各历史时期在岩壁上遗存的壁书的保护", false⟩
def check_3054a57c1cae_44 := route domain_3054a57c1cae_44
theorem rule_3054a57c1cae_44 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3054a57c1cae_44 p c fact other = .included ↔ territory domain_3054a57c1cae_44 p c ∧
    fact domain_3054a57c1cae_44.subject = .yes ∧ (domain_3054a57c1cae_44.hasReferral = false ∨ other = .no) :=
  included_iff domain_3054a57c1cae_44 p c fact other
example : check_3054a57c1cae_44 "广西壮族自治区" "桂林市" (fun _ => .yes) .no = .included := by decide
example : check_3054a57c1cae_44 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3054a57c1cae_44 "广西壮族自治区" "桂林市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《桂林市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172cc47e2540d05
原文
第八条　相关单位和个人应当遵守下列规定：
（一）运输建筑垃圾单位、出售预拌混凝土单位不得向没有建设工程规划许可证或者乡村建设规划许可证的建设项目提供服务；
（二）自来水、电力、燃气、电信、有线电视等公共服务单位办理服务手续时，应当查验建设工程的规划许可证件或者不动产登记证明，对没有规划许可证件或者不动产登记证明的，不得提供相应服务;未取得规划许可的建设项目进行施工的，自来水、电力服务单位及其他单位不得提供施工用水、用电；
（三）自来水、电力、燃气、电信、有线电视等用户不得为违法建设提供转接服务；
（四）不得将没有规划许可证件或者不动产登记证明的建筑物、构筑物作为生产经营场所使用。
分项义务 · 「相关单位和个人应当遵守下列规定：」
-/
def check_7dd1fb7a5705_8 := review .obligation 4
theorem rule_7dd1fb7a5705_8 (xs : List Item) :
    check_7dd1fb7a5705_8 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7dd1fb7a5705_8 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7dd1fb7a5705_8 (List.replicate 4 .yes) = .clear := by decide
example : check_7dd1fb7a5705_8 (List.replicate 4 .unknown) = .pending := by decide
example : check_7dd1fb7a5705_8 (List.replicate 3 .no) = .wrongCount := by decide

/- 《桂林市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade63ace70ed1
原文
第二条　本市行政区域内销售、燃放烟花爆竹的活动，适用本条例。
地域和事项 · 「本市行政区域内销售、燃放烟花爆竹的活动，适用本条例。」
-/
def domain_a10ba7c18188_2 : Domain := ⟨"广西壮族自治区", "桂林市", "销售、燃放烟花爆竹的活动", false⟩
def check_a10ba7c18188_2 := route domain_a10ba7c18188_2
theorem rule_a10ba7c18188_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a10ba7c18188_2 p c fact other = .included ↔ territory domain_a10ba7c18188_2 p c ∧
    fact domain_a10ba7c18188_2.subject = .yes ∧ (domain_a10ba7c18188_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a10ba7c18188_2 p c fact other
example : check_a10ba7c18188_2 "广西壮族自治区" "桂林市" (fun _ => .yes) .no = .included := by decide
example : check_a10ba7c18188_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a10ba7c18188_2 "广西壮族自治区" "桂林市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
