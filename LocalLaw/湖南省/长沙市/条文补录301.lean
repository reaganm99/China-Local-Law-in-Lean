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

/- 《岳麓山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06017026a37e5
原文
第二十条　风景名胜区内禁止下列行为：
（一）违反规划设立开发区、度假区；
（二）修建破坏景观、污染环境、妨碍游览的工程项目；
（三）填塞或者污染桃子湖、咸嘉湖、后湖、顺塘水库等水域；
（四）开山、采石、开矿、开荒、取土、围湖造地、修坟立碑等破坏景观、植被和地形地貌的活动；
（五）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（六）在景物或者设施上刻划、涂污；
（七）乱扔垃圾；
（八）燃放孔明灯等带有明火的空中飘移物，在禁火区内吸烟、生火、野炊、烧香点烛、燃放烟花爆竹；
（九）砍伐或者擅自移植古树名木、珍稀植物；
（十）损毁或者擅自移动界桩、界碑、标志、标牌、坐椅、垃圾箱等公共设施；
（十一）擅自进入未开发、未开放区域，进行游览、攀爬、越野等破坏风景名胜资源或者影响人身安全的活动；
（十二）违反市容环境卫生要求散发广告传单；
（十三）其他破坏景观、污染环境、妨碍游览的活动。
分项禁止 · 「风景名胜区内禁止下列行为：」
-/
def check_b07c18552faf_20 := review .prohibition 13
theorem rule_b07c18552faf_20 (xs : List Item) :
    check_b07c18552faf_20 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_b07c18552faf_20 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_b07c18552faf_20 (List.replicate 13 .no) = .clear := by decide
example : check_b07c18552faf_20 (List.replicate 13 .unknown) = .pending := by decide
example : check_b07c18552faf_20 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《岳麓山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06017026a37e5
原文
第二十一条　核心景区内除遵守第十九条、第二十条规定外，还禁止下列行为：
（一）建设宾馆、招待所、培训中心、疗养院以及与风景名胜资源保护无关的其他建（构）筑物；
（二）新迁入住户；
（三）伪造、变造或者倒卖景区准入凭证，扰乱景区管理秩序。
前款第一项的建（构）筑物，已经建设的，应当按照风景名胜区规划逐步迁出。市、区人民政府应当建立核心景区内需迁出住户住宅名册，根据住户居住情况、住宅安全状况和规划实施需求，制定逐步迁出的实施计划和具体措施。
分项禁止 · 「核心景区内除遵守第十九条、第二十条规定外，还禁止下列行为：」
-/
def check_b07c18552faf_21 := review .prohibition 3
theorem rule_b07c18552faf_21 (xs : List Item) :
    check_b07c18552faf_21 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_b07c18552faf_21 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_b07c18552faf_21 (List.replicate 3 .no) = .clear := by decide
example : check_b07c18552faf_21 (List.replicate 3 .unknown) = .pending := by decide
example : check_b07c18552faf_21 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《长沙市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a43dba384ee5
原文
第二条　本市行政区域内会展业的支持发展、服务保障、规范管理，适用本条例。
本条例所称会展业，是指通过举办会展活动，促进工业、农业、贸易、投资、科技、旅游、教育、文化、体育、医疗、物流等领域发展的现代服务业。
本条例所称会展活动，是指举办单位在特定场所和一定期限内通过举办会议、展览等，为参与者提供交流合作、展示推介、商务洽谈、现场体验等服务的活动。
地域和事项 · 「本市行政区域内会展业的支持发展、服务保障、规范管理，适用本条例。」
-/
def domain_3f2aa6336533_2 : Domain := ⟨"湖南省", "长沙市", "会展业的支持发展、服务保障、规范管理", false⟩
def check_3f2aa6336533_2 := route domain_3f2aa6336533_2
theorem rule_3f2aa6336533_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3f2aa6336533_2 p c fact other = .included ↔ territory domain_3f2aa6336533_2 p c ∧
    fact domain_3f2aa6336533_2.subject = .yes ∧ (domain_3f2aa6336533_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3f2aa6336533_2 p c fact other
example : check_3f2aa6336533_2 "湖南省" "长沙市" (fun _ => .yes) .no = .included := by decide
example : check_3f2aa6336533_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3f2aa6336533_2 "湖南省" "长沙市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文
第二条　本条例适用于本市行政区域内住房公积金的缴存、提取、使用、管理和监督。
地域和事项 · 「本条例适用于本市行政区域内住房公积金的缴存、提取、使用、管理和监督。」
-/
def domain_1d3b17c1168b_2 : Domain := ⟨"湖南省", "长沙市", "住房公积金的缴存、提取、使用、管理和监督", false⟩
def check_1d3b17c1168b_2 := route domain_1d3b17c1168b_2
theorem rule_1d3b17c1168b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1d3b17c1168b_2 p c fact other = .included ↔ territory domain_1d3b17c1168b_2 p c ∧
    fact domain_1d3b17c1168b_2.subject = .yes ∧ (domain_1d3b17c1168b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1d3b17c1168b_2 p c fact other
example : check_1d3b17c1168b_2 "湖南省" "长沙市" (fun _ => .yes) .no = .included := by decide
example : check_1d3b17c1168b_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1d3b17c1168b_2 "湖南省" "长沙市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文
第二十九条　缴存住房公积金的职工在本市行政区域内购买、建造、翻建、大修自住住房，首次申请住房公积金贷款的，应当符合下列条件：
（一）申请贷款前正常缴存住房公积金达到管委会规定的年限；
（二）购房首付款不低于管委会规定的比例；
（三）信誉良好，具有稳定的经济收入和贷款偿还能力；
（四）具有合法有效的购买、建造、翻建、大修自住住房的合同或者有关手续；
（五）提供担保。
还清首次住房公积金贷款后再次申请住房公积金贷款的，除符合前款条件外，还应当符合管委会规定的其他条件。
职工申请住房公积金贷款，不得超过管委会规定的最高贷款比例和最高贷款额度。
分项义务 · 「缴存住房公积金的职工在本市行政区域内购买、建造、翻建、大修自住住房，首次申请住房公积金贷款的，应当符合下列条件：」
-/
def check_1d3b17c1168b_29 := review .obligation 5
theorem rule_1d3b17c1168b_29 (xs : List Item) :
    check_1d3b17c1168b_29 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1d3b17c1168b_29 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1d3b17c1168b_29 (List.replicate 5 .yes) = .clear := by decide
example : check_1d3b17c1168b_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_1d3b17c1168b_29 (List.replicate 4 .no) = .wrongCount := by decide

/- 《长沙市公路管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128729da630a1
原文
第二条　本规定适用于本市行政区域内的国道、省道、县道和乡道的管理。
地域和事项 · 「本规定适用于本市行政区域内的国道、省道、县道和乡道的管理。」
-/
def domain_6a80de6dc6a8_2 : Domain := ⟨"湖南省", "长沙市", "的国道、省道、县道和乡道的管理", false⟩
def check_6a80de6dc6a8_2 := route domain_6a80de6dc6a8_2
theorem rule_6a80de6dc6a8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6a80de6dc6a8_2 p c fact other = .included ↔ territory domain_6a80de6dc6a8_2 p c ∧
    fact domain_6a80de6dc6a8_2.subject = .yes ∧ (domain_6a80de6dc6a8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6a80de6dc6a8_2 p c fact other
example : check_6a80de6dc6a8_2 "湖南省" "长沙市" (fun _ => .yes) .no = .included := by decide
example : check_6a80de6dc6a8_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6a80de6dc6a8_2 "湖南省" "长沙市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长沙市公路管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128729da630a1
原文
第十三条　在公路、公路用地范围内，禁止下列行为：
（一）设置摊点、倾倒垃圾；
（二）采石取土、开沟引水、制坯、拉丝及其他类似的作业；
（三）在公路上设置障碍、碾压、晾晒物资、利用公路边沟排放污物、拌和浆料，或者进行其他损坏、污染公路和影响公路畅通的行为；
（四）利用公路作试刹车场地；
（五）移动或损坏公路标志、界碑、护栏、林木及其他公路附属设施。
非公路建设和养护需要，不得在公路、公路用地范围内堆放建筑材料及其他堆积物，设置维修场所及其他临时设施。
分项禁止 · 「在公路、公路用地范围内，禁止下列行为：」
-/
def check_6a80de6dc6a8_13 := review .prohibition 5
theorem rule_6a80de6dc6a8_13 (xs : List Item) :
    check_6a80de6dc6a8_13 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_6a80de6dc6a8_13 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_6a80de6dc6a8_13 (List.replicate 5 .no) = .clear := by decide
example : check_6a80de6dc6a8_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_6a80de6dc6a8_13 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《长沙市关于集会游行示威的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fff3c39e3
原文
第五条　依法申请集会、游行、示威，其负责人必须在举行日期的五日前向主管机关递交书面申请。申请书应当载明下列事项：
（一）负责人的姓名、性别、年龄、职业、住址、所在单位；
（二）集会、游行、示威的目的、方式、标语、口号、人数、标语牌规格及其他宣传品的内容；
（三）集会、游行、示威的起止时间、地点（包括集合地、停留地、解散地）及行进的路线；
（四）车辆数量，机动车辆的车型及牌照号码，使用音响设备的种类和数量；
（五）维持集会、游行、示威秩序的措施，包括维持秩序的人数及佩戴的标志；
（六）申请集会、游行、示威的负责人认为需要说明的其他事项。
以电话、电报、电传、信函、委托等方式申请的，主管机关不予接受。
分项义务 · 「申请书应当载明下列事项：」
-/
def check_0871af04e981_5 := review .obligation 6
theorem rule_0871af04e981_5 (xs : List Item) :
    check_0871af04e981_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_0871af04e981_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_0871af04e981_5 (List.replicate 6 .yes) = .clear := by decide
example : check_0871af04e981_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_0871af04e981_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文
第六条　公安机关应当履行下列职责：
（一）办理养犬许可；
（二）捕杀狂犬，处置流浪犬；
（三）查处犬只扰民、放任犬只恐吓他人、纵犬伤人等违反治安管理的行为；
（四）查处未经许可养犬、违法携犬出户等违法行为；
（五）法律、法规规定的其他职责。
分项义务 · 「公安机关应当履行下列职责：」
-/
def check_ec363f4c69fb_6 := review .obligation 5
theorem rule_ec363f4c69fb_6 (xs : List Item) :
    check_ec363f4c69fb_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ec363f4c69fb_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ec363f4c69fb_6 (List.replicate 5 .yes) = .clear := by decide
example : check_ec363f4c69fb_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_ec363f4c69fb_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文
第七条　农业（畜牧）行政管理部门应当履行下列职责：
（一）负责犬只免疫监管，按照便民原则设置犬只免疫点；
（二）负责犬只检疫，根据检疫申报依法对犬只出具检疫证明；
（三）建立犬只疫情监测网络，对犬只疫情进行监测；
（四）依法监督管理犬只诊疗、规模养殖等活动；
（五）依法审查和监督管理犬只留检场所的动物防疫条件执行情况；
（六）法律、法规规定的其他职责。
分项义务 · 「农业（畜牧）行政管理部门应当履行下列职责：」
-/
def check_ec363f4c69fb_7 := review .obligation 6
theorem rule_ec363f4c69fb_7 (xs : List Item) :
    check_ec363f4c69fb_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ec363f4c69fb_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ec363f4c69fb_7 (List.replicate 6 .yes) = .clear := by decide
example : check_ec363f4c69fb_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_ec363f4c69fb_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文
第九条　城市管理部门应当履行下列职责：
（一）查处影响城市市容和环境卫生的养犬行为；
（二）查处违法占道进行犬只经营活动的行为；
（三）指导和监督公园、广场等公共场所设置犬只禁入标识；
（四）法律、法规规定的其他职责。
分项义务 · 「城市管理部门应当履行下列职责：」
-/
def check_ec363f4c69fb_9 := review .obligation 4
theorem rule_ec363f4c69fb_9 (xs : List Item) :
    check_ec363f4c69fb_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ec363f4c69fb_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ec363f4c69fb_9 (List.replicate 4 .yes) = .clear := by decide
example : check_ec363f4c69fb_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_ec363f4c69fb_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文
第十七条　申请办理养犬许可，应当具备下列条件：
（一）具有完全民事行为能力；
（二）饲养区域、饲养犬只的品种和数量符合本条例规定；
（三）在本市有固定住所且独户居住。
申请养犬许可不得具有本条例第四十四条第二款、第四十八条规定的不予许可养犬的情形。
分项义务 · 「申请办理养犬许可，应当具备下列条件：」
-/
def check_ec363f4c69fb_17 := review .obligation 3
theorem rule_ec363f4c69fb_17 (xs : List Item) :
    check_ec363f4c69fb_17 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_ec363f4c69fb_17 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_ec363f4c69fb_17 (List.replicate 3 .yes) = .clear := by decide
example : check_ec363f4c69fb_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_ec363f4c69fb_17 (List.replicate 2 .no) = .wrongCount := by decide

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文
第十八条　申请办理养犬许可，应当提供下列材料：
（一）养犬人身份证明；
（二）养犬人住所证明；
（三）有效的犬只免疫信息；
（四）犬只站立侧面全身彩色照片。
养犬人申请办理养犬许可的，还应当填写《依法文明养犬承诺书》。
分项义务 · 「申请办理养犬许可，应当提供下列材料：」
-/
def check_ec363f4c69fb_18 := review .obligation 4
theorem rule_ec363f4c69fb_18 (xs : List Item) :
    check_ec363f4c69fb_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ec363f4c69fb_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ec363f4c69fb_18 (List.replicate 4 .yes) = .clear := by decide
example : check_ec363f4c69fb_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_ec363f4c69fb_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文
第二十二条　养犬人应当遵守下列规定：
（一）按规定进行犬只免疫并取得养犬许可；
（二）不得放任犬吠影响他人正常生活；
（三）不得放任、驱使犬只恐吓、伤害他人；
（四）不得放任犬只在城市道路上乱跑影响交通秩序和安全；
（五）不得携带危险犬只进入严格管理区；
（六）不得携带犬只进入本条例规定的禁入单位和场所；
（七）不得遗弃、虐待犬只；
（八）不得伪造、变造、冒用、转让、买卖养犬管理相关证件；
（九）一般管理区内饲养獒犬等具有较强攻击性的危险犬只，应当圈养、拴养；
（十）法律、法规的其他规定。
分项义务 · 「养犬人应当遵守下列规定：」
-/
def check_ec363f4c69fb_22 := review .obligation 10
theorem rule_ec363f4c69fb_22 (xs : List Item) :
    check_ec363f4c69fb_22 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_ec363f4c69fb_22 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_ec363f4c69fb_22 (List.replicate 10 .yes) = .clear := by decide
example : check_ec363f4c69fb_22 (List.replicate 10 .unknown) = .pending := by decide
example : check_ec363f4c69fb_22 (List.replicate 9 .no) = .wrongCount := by decide

/- 《长沙市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a
原文
第十五条　村民有下列情形之一的，可以依法申请建设住宅：
（一）具备立户条件需要建设住宅的；
（二）现有住宅属于危旧房需要拆除重建的；
（三）现有住宅因灾毁需要重建的；
（四）因国家、集体建设需要搬迁或者按照政策规定实行移民搬迁需要建设住宅的；
（五）自愿退出现有宅基地，向村民集中居住区集聚需要建设住宅的；
（六）法律、法规、规章规定的其他情形。
村民申请建设住宅的资格认定具体办法，由区县（市）人民政府制定。
列举情形之一 · 「村民有下列情形之一的，可以依法申请建设住宅：」
-/
def check_3b7e8ad42dc8_15 := review .alternative 6
theorem rule_3b7e8ad42dc8_15 (xs : List Item) :
    check_3b7e8ad42dc8_15 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_3b7e8ad42dc8_15 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_3b7e8ad42dc8_15 (List.replicate 6 .no) = .clear := by decide
example : check_3b7e8ad42dc8_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_3b7e8ad42dc8_15 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文
第二条　本市行政区域内历史文化名城的保护及其管理、利用，适用本条例。
地域和事项 · 「本市行政区域内历史文化名城的保护及其管理、利用，适用本条例。」
-/
def domain_8cd18d6a2722_2 : Domain := ⟨"湖南省", "长沙市", "历史文化名城的保护及其管理、利用", false⟩
def check_8cd18d6a2722_2 := route domain_8cd18d6a2722_2
theorem rule_8cd18d6a2722_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8cd18d6a2722_2 p c fact other = .included ↔ territory domain_8cd18d6a2722_2 p c ∧
    fact domain_8cd18d6a2722_2.subject = .yes ∧ (domain_8cd18d6a2722_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8cd18d6a2722_2 p c fact other
example : check_8cd18d6a2722_2 "湖南省" "长沙市" (fun _ => .yes) .no = .included := by decide
example : check_8cd18d6a2722_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8cd18d6a2722_2 "湖南省" "长沙市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长沙市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185863a30881b02
原文
第十条　规划配套的中小学校、幼儿园规模的标准，应当符合下列规定：
（一）每千人口中按80---90名中学生计算配建相应规模中学；
（二）每千人口中按80---90名小学生计算配建相应规模小学；
（三）每千人口中按40---45名学龄前儿童计算配建相应规模幼儿园。
分项义务 · 「规划配套的中小学校、幼儿园规模的标准，应当符合下列规定：」
-/
def check_d68ae3c5c176_10 := review .obligation 3
theorem rule_d68ae3c5c176_10 (xs : List Item) :
    check_d68ae3c5c176_10 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_d68ae3c5c176_10 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_d68ae3c5c176_10 (List.replicate 3 .yes) = .clear := by decide
example : check_d68ae3c5c176_10 (List.replicate 3 .unknown) = .pending := by decide
example : check_d68ae3c5c176_10 (List.replicate 2 .no) = .wrongCount := by decide

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文
第三十四条　城市公共汽车经营者，应当遵守下列规定：
（一）执行城市公共汽车服务标准，向乘客提供安全、方便、准点和连续稳定的服务；
（二）按照批准的线路、站点、班次、时间、价格、车型、车辆数组织运营；
（三）按照规定设置客运服务标志；
（四）实行无人售票的公共汽车，在车上设置符合规定的投币箱、电子读卡机和电子报站设备，并保持其完好；投币箱旁备有车票；
（五）在客运车辆内设置老、弱、病、残、孕专用座位和禁烟标志；
（六）按照国家有关规定加强对客运车辆的维护和检测，保持车辆技术、安全性能符合有关标准；
（七）不得聘用不符合法律法规规定条件的人员从事客运业务；
（八）对从业人员进行管理、教育、培训和考核；
（九）不得要求从业人员违法违章作业。
分项义务 · 「城市公共汽车经营者，应当遵守下列规定：」
-/
def check_186f49e2f736_34 := review .obligation 9
theorem rule_186f49e2f736_34 (xs : List Item) :
    check_186f49e2f736_34 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_186f49e2f736_34 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_186f49e2f736_34 (List.replicate 9 .yes) = .clear := by decide
example : check_186f49e2f736_34 (List.replicate 9 .unknown) = .pending := by decide
example : check_186f49e2f736_34 (List.replicate 8 .no) = .wrongCount := by decide

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文
第三十六条　出租汽车经营者应当遵守下列规定：
（一）执行行业服务标准和规范，制定和实施车辆维修、安全行车、治安防范、卫生防疫和文明服务等制度；
（二）执行规定的收费标准，使用统一车费凭证；
（三）不得将出租汽车交给无客运资格证件的人员驾驶；
（四）对从业人员进行管理、教育、培训和考核；
（五）不得要求从业人员违法违章作业。
分项义务 · 「出租汽车经营者应当遵守下列规定：」
-/
def check_186f49e2f736_36 := review .obligation 5
theorem rule_186f49e2f736_36 (xs : List Item) :
    check_186f49e2f736_36 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_186f49e2f736_36 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_186f49e2f736_36 (List.replicate 5 .yes) = .clear := by decide
example : check_186f49e2f736_36 (List.replicate 5 .unknown) = .pending := by decide
example : check_186f49e2f736_36 (List.replicate 4 .no) = .wrongCount := by decide

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文
第三十七条　城市公共汽车驾驶人、乘务员从事运营服务时，应当遵守下列规定：
（一）按照规定的线路、班次运行，正确、及时播报线路名称、走向和停靠站点；依次进站停靠，有停靠站台的应当进入站台上下乘客；不得滞站揽客或者站外带客；不得溜站拒载、中途甩客；
（二）按规定向乘车人提供当次有效的车费凭证；
（三）运营途中无正当理由不得中断服务，因故障不能继续运行的，安排乘客免费换乘同线路其他车辆；
（四）保持车辆内外整洁卫生，劝阻乘车人吸烟和向车外抛撒垃圾；
（五）将拾得的遗失物及时归还乘车人；
（六）发现车内有危及乘车人生命财产安全的行为，予以制止；对涉嫌违法犯罪的行为，及时报告公安部门并协助调查取证；
（七）公共客运主管部门制定的运营服务规范。
分项义务 · 「城市公共汽车驾驶人、乘务员从事运营服务时，应当遵守下列规定：」
-/
def check_186f49e2f736_37 := review .obligation 7
theorem rule_186f49e2f736_37 (xs : List Item) :
    check_186f49e2f736_37 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_186f49e2f736_37 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_186f49e2f736_37 (List.replicate 7 .yes) = .clear := by decide
example : check_186f49e2f736_37 (List.replicate 7 .unknown) = .pending := by decide
example : check_186f49e2f736_37 (List.replicate 6 .no) = .wrongCount := by decide

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文
第二十四条　地下管线权属单位负责地下管线的运行维护管理，履行下列职责：
(一）开展地下管线日常管理和维护工作，做好巡查和维护记录，及时采取措施消除隐患；
(二）按照有关规定和标准设置安全技术防范设施，定期进行运行状态评估，严格执行安全技术规程；
(三）建立健全隐患排查、治理和风险管理机制；
(四）发生地下管线安全事故后，按照应急预案实施抢修，并向市城乡建设及相应主管部门报告；
(五）建立地下管线信息档案制度，及时更新并报送信息；
(六）法律、法规规定的其他职责。
分项义务 · 「地下管线权属单位负责地下管线的运行维护管理，履行下列职责：」
-/
def check_526bc4b7236d_24 := review .obligation 6
theorem rule_526bc4b7236d_24 (xs : List Item) :
    check_526bc4b7236d_24 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_526bc4b7236d_24 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_526bc4b7236d_24 (List.replicate 6 .yes) = .clear := by decide
example : check_526bc4b7236d_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_526bc4b7236d_24 (List.replicate 5 .no) = .wrongCount := by decide

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文
第三十三条　在本市市区内设置的机动车辆清洗场所应当符合下列规定：
（一）洗车场所必须有车辆专用进出通道；
（二）作业面积不得少于一百平方米，露天洗车场所应当有围墙遮挡；
（三）场内有污水沉淀处理设施。
清洗机动车辆时不得占用市政道路设施，不得将污水直接向下水道和路面排放。
分项义务 · 「在本市市区内设置的机动车辆清洗场所应当符合下列规定：」
-/
def check_010ccf4d1ae8_33 := review .obligation 3
theorem rule_010ccf4d1ae8_33 (xs : List Item) :
    check_010ccf4d1ae8_33 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_010ccf4d1ae8_33 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_010ccf4d1ae8_33 (List.replicate 3 .yes) = .clear := by decide
example : check_010ccf4d1ae8_33 (List.replicate 3 .unknown) = .pending := by decide
example : check_010ccf4d1ae8_33 (List.replicate 2 .no) = .wrongCount := by decide

/- 《长沙市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f86b760fe
原文
第十一条　在城市桥梁、隧道及其附属设施上禁止下列行为：
（一）擅自修建建（构）筑物或者占用、挖掘桥面和隧道路面；
（二）擅自设置广告或者移动附属设施；
（三）在城市桥梁上垂钓；
（四）利用城市桥梁及其附属设施进行围栏、吊装、牵拉等施工作业（排险、救护、养护维修除外）；
（五）在城市桥梁上架设压力在0.4兆帕（4公斤／平方厘米）以上的燃气管道、10千伏以上的高压电力线和其他易燃易爆及有毒有害气体、液体的管道；
（六）在城市隧道内铺设高压电线和输送易燃、易爆或者其他有毒有害气体、液体的管道；
（七）违规在城市隧道内明火作业；
（八）其他损害、侵占城市桥梁、隧道及其附属设施的行为。
分项禁止 · 「在城市桥梁、隧道及其附属设施上禁止下列行为：」
-/
def check_96d06283357f_11 := review .prohibition 8
theorem rule_96d06283357f_11 (xs : List Item) :
    check_96d06283357f_11 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_96d06283357f_11 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_96d06283357f_11 (List.replicate 8 .no) = .clear := by decide
example : check_96d06283357f_11 (List.replicate 8 .unknown) = .pending := by decide
example : check_96d06283357f_11 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文
第十五条　承运生活垃圾、建筑垃圾、砂石、预拌商品混凝土等散装流体物品的，应当使用规定的专用运输车辆，并保持车辆外形完好、整洁。
承运建筑垃圾的车辆，还应当遵守下列规定：
（一）安装车载定位等装置并保持正常运行；
（二）按照核准的运输线路、时间运往建筑垃圾处置场所。
分项义务 · 「承运建筑垃圾的车辆，还应当遵守下列规定：」
-/
def check_936d43f730bf_15 := review .obligation 2
theorem rule_936d43f730bf_15 (xs : List Item) :
    check_936d43f730bf_15 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_936d43f730bf_15 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_936d43f730bf_15 (List.replicate 2 .yes) = .clear := by decide
example : check_936d43f730bf_15 (List.replicate 2 .unknown) = .pending := by decide
example : check_936d43f730bf_15 (List.replicate 1 .no) = .wrongCount := by decide

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文
第三十条　城市绿化养护管理责任人应当履行下列职责：
（一）建立健全绿化管理制度；
（二）落实城市绿化保护管理费用；
（三）按照绿化养护技术规范实施养护并做好记录；
（四）做好防火和防治病虫害工作，保持良好的生态和景观；
（五）法律、法规规定的其他有关职责。
分项义务 · 「城市绿化养护管理责任人应当履行下列职责：」
-/
def check_d1bb891ad64f_30 := review .obligation 5
theorem rule_d1bb891ad64f_30 (xs : List Item) :
    check_d1bb891ad64f_30 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d1bb891ad64f_30 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d1bb891ad64f_30 (List.replicate 5 .yes) = .clear := by decide
example : check_d1bb891ad64f_30 (List.replicate 5 .unknown) = .pending := by decide
example : check_d1bb891ad64f_30 (List.replicate 4 .no) = .wrongCount := by decide

/- 《长沙市城市道路车辆通行若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb1eff917939
原文
第十一条　电动车上道路行驶时还应当遵守下列规定：
（一）通过有交通信号（含交通信号灯、交通标志、交通标线和交通警察的指挥，下同）控制的交叉路口，遇有放行信号时，让先于本放行信号放行的车辆、行人先行；遇有交通警察现场指挥时，服从交通警察指挥；
（二）通过没有交通信号控制的交叉路口，在路口外慢行或者停车瞭望，让右方道路的来车先行；
（三）相对方向行驶的右转弯的车辆让左转弯的车辆先行；
（四）与相邻行驶的车辆保持安全距离，在与行人混行的道路上或者行经人行横道时避让行人；
（五）设有转向灯的，转弯前开启转向灯；
（六）制动器失效的，下车推行。
分项义务 · 「电动车上道路行驶时还应当遵守下列规定：」
-/
def check_35bf5e19674b_11 := review .obligation 6
theorem rule_35bf5e19674b_11 (xs : List Item) :
    check_35bf5e19674b_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_35bf5e19674b_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_35bf5e19674b_11 (List.replicate 6 .yes) = .clear := by decide
example : check_35bf5e19674b_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_35bf5e19674b_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文
第二条　本市行政区域内居家养老服务及其监督管理，适用本条例。
本条例所称居家养老服务，是指以家庭为基础，以社区（村）为依托，以社会保障制度为支撑，由政府基本公共服务、企业事业单位和社会组织专业化服务、基层群众性自治组织和志愿者公益服务共同组成的，为居家老年人提供生活照料、家庭护理、精神慰藉等内容的社会服务。
地域和事项 · 「本市行政区域内居家养老服务及其监督管理，适用本条例。」
-/
def domain_74641ee329ee_2 : Domain := ⟨"湖南省", "长沙市", "居家养老服务及其监督管理", false⟩
def check_74641ee329ee_2 := route domain_74641ee329ee_2
theorem rule_74641ee329ee_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_74641ee329ee_2 p c fact other = .included ↔ territory domain_74641ee329ee_2 p c ∧
    fact domain_74641ee329ee_2.subject = .yes ∧ (domain_74641ee329ee_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_74641ee329ee_2 p c fact other
example : check_74641ee329ee_2 "湖南省" "长沙市" (fun _ => .yes) .no = .included := by decide
example : check_74641ee329ee_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_74641ee329ee_2 "湖南省" "长沙市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文
第二条　本市行政区域内的文明行为促进活动，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进活动，适用本条例。」
-/
def domain_e183ce488332_2 : Domain := ⟨"湖南省", "长沙市", "的文明行为促进活动", false⟩
def check_e183ce488332_2 := route domain_e183ce488332_2
theorem rule_e183ce488332_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e183ce488332_2 p c fact other = .included ↔ territory domain_e183ce488332_2 p c ∧
    fact domain_e183ce488332_2.subject = .yes ∧ (domain_e183ce488332_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e183ce488332_2 p c fact other
example : check_e183ce488332_2 "湖南省" "长沙市" (fun _ => .yes) .no = .included := by decide
example : check_e183ce488332_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e183ce488332_2 "湖南省" "长沙市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长沙市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec2b5f5c
原文
第二条　本市行政区域内机动车和非道路移动机械排放大气污染物的防治，适用本条例。
地域和事项 · 「本市行政区域内机动车和非道路移动机械排放大气污染物的防治，适用本条例。」
-/
def domain_007f4facfc71_2 : Domain := ⟨"湖南省", "长沙市", "机动车和非道路移动机械排放大气污染物的防治", false⟩
def check_007f4facfc71_2 := route domain_007f4facfc71_2
theorem rule_007f4facfc71_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_007f4facfc71_2 p c fact other = .included ↔ territory domain_007f4facfc71_2 p c ∧
    fact domain_007f4facfc71_2.subject = .yes ∧ (domain_007f4facfc71_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_007f4facfc71_2 p c fact other
example : check_007f4facfc71_2 "湖南省" "长沙市" (fun _ => .yes) .no = .included := by decide
example : check_007f4facfc71_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_007f4facfc71_2 "湖南省" "长沙市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长沙市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ea78776d44
原文
第二条　本市行政区域内从事档案收集、整理、保护、利用及其监督管理活动，适用本规定。
地域和事项 · 「本市行政区域内从事档案收集、整理、保护、利用及其监督管理活动，适用本规定。」
-/
def domain_d59dc1d78fec_2 : Domain := ⟨"湖南省", "长沙市", "从事档案收集、整理、保护、利用及其监督管理活动", false⟩
def check_d59dc1d78fec_2 := route domain_d59dc1d78fec_2
theorem rule_d59dc1d78fec_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d59dc1d78fec_2 p c fact other = .included ↔ territory domain_d59dc1d78fec_2 p c ∧
    fact domain_d59dc1d78fec_2.subject = .yes ∧ (domain_d59dc1d78fec_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d59dc1d78fec_2 p c fact other
example : check_d59dc1d78fec_2 "湖南省" "长沙市" (fun _ => .yes) .no = .included := by decide
example : check_d59dc1d78fec_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d59dc1d78fec_2 "湖南省" "长沙市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长沙市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c03d52c305ad
原文
第二条　本市行政区域内的湿地保护，适用本条例。
本条例所称湿地，是指适宜喜湿野生生物生存、具有较强生态调控功能的常年积水或者季节性积水的地域，包括河流、湖泊、水库、河口三角洲、滩涂、沼泽、池塘、湿草甸等自然湿地和人工湿地。
地域和事项 · 「本市行政区域内的湿地保护，适用本条例。」
-/
def domain_b8f0e46ee953_2 : Domain := ⟨"湖南省", "长沙市", "的湿地保护", false⟩
def check_b8f0e46ee953_2 := route domain_b8f0e46ee953_2
theorem rule_b8f0e46ee953_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b8f0e46ee953_2 p c fact other = .included ↔ territory domain_b8f0e46ee953_2 p c ∧
    fact domain_b8f0e46ee953_2.subject = .yes ∧ (domain_b8f0e46ee953_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b8f0e46ee953_2 p c fact other
example : check_b8f0e46ee953_2 "湖南省" "长沙市" (fun _ => .yes) .no = .included := by decide
example : check_b8f0e46ee953_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b8f0e46ee953_2 "湖南省" "长沙市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文
第二十一条　燃气用户及相关单位和个人不得有下列行为：
（一）擅自操作公用燃气阀门；
（二）将燃气管道作为负重支架或者接地引线；
（三）安装、使用不符合气源要求的燃气燃烧器具；
（四）擅自安装、改装、拆除或者拆迁户内燃气设施、管道燃气设施和燃气器具、改换气瓶检验标记或者进行危害燃气设施安全的装饰装修等活动；
（五）在不具备安全条件的场所使用、储存燃气；
（六）改变燃气用途或者转供燃气；
（七）加热、曝晒、摔砸、滚动、倒卧、倒置气瓶或者拆修瓶阀等附件；
（八）倒灌瓶装燃气、倾倒瓶装燃气残液；
（九）在安装燃气计量表具、阀门等燃气设施的房间内堆放易燃易爆物品、居住和办公，在燃气设施的专用房间内使用明火；
（十）发现燃气设施或者用气设备异常、燃气泄漏、意外停气时，在现场使用明火、开关电器或者拨打电话；
（十一）无正当理由拒不整改用气安全隐患；
（十二）向未取得本市燃气经营许可证的单位或者个人购买燃气；
（十三）法律、法规规定的其他行为。
分项禁止 · 「燃气用户及相关单位和个人不得有下列行为：」
-/
def check_a17f0c8551a5_21 := review .prohibition 13
theorem rule_a17f0c8551a5_21 (xs : List Item) :
    check_a17f0c8551a5_21 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_a17f0c8551a5_21 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_a17f0c8551a5_21 (List.replicate 13 .no) = .clear := by decide
example : check_a17f0c8551a5_21 (List.replicate 13 .unknown) = .pending := by decide
example : check_a17f0c8551a5_21 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《长沙市爱国卫生工作若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfce57d943e56
原文
第二条　本市行政区域内的爱国卫生工作，适用本规定。
地域和事项 · 「本市行政区域内的爱国卫生工作，适用本规定。」
-/
def domain_372cb2d91895_2 : Domain := ⟨"湖南省", "长沙市", "的爱国卫生工作", false⟩
def check_372cb2d91895_2 := route domain_372cb2d91895_2
theorem rule_372cb2d91895_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_372cb2d91895_2 p c fact other = .included ↔ territory domain_372cb2d91895_2 p c ∧
    fact domain_372cb2d91895_2.subject = .yes ∧ (domain_372cb2d91895_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_372cb2d91895_2 p c fact other
example : check_372cb2d91895_2 "湖南省" "长沙市" (fun _ => .yes) .no = .included := by decide
example : check_372cb2d91895_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_372cb2d91895_2 "湖南省" "长沙市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长沙市爱国卫生工作若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfce57d943e56
原文
第四条　市、区县（市）爱国卫生运动委员会（以下简称爱卫会）由本级人民政府有关部门、单位组成，负责规划、部署、协调爱国卫生工作，具体履行下列职责：
（一）贯彻实施有关爱国卫生工作的法律、法规、规章和政策；
（二）开展健康教育和健康促进活动；
（三）动员组织公众参与爱国卫生活动；
（四）组织开展爱国卫生创建活动；
（五）指导、督促、检查爱国卫生工作开展情况；
（六）对在爱国卫生工作中取得显著成绩的单位和个人给予表彰、奖励；
（七）开展与爱国卫生有关的其他工作。
分项义务 · 「市、区县（市）爱国卫生运动委员会（以下简称爱卫会）由本级人民政府有关部门、单位组成，负责规划、部署、协调爱国卫生工作，具体履行下列职责：」
-/
def check_372cb2d91895_4 := review .obligation 7
theorem rule_372cb2d91895_4 (xs : List Item) :
    check_372cb2d91895_4 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_372cb2d91895_4 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_372cb2d91895_4 (List.replicate 7 .yes) = .clear := by decide
example : check_372cb2d91895_4 (List.replicate 7 .unknown) = .pending := by decide
example : check_372cb2d91895_4 (List.replicate 6 .no) = .wrongCount := by decide

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文
第二条　本市行政区域内生活垃圾的源头减量、分类投放、分类收集、分类运输、分类处理及其保障监督活动，适用本条例。
本条例所称生活垃圾，是指单位和个人在日常生活中或者为日常生活提供服务的活动中产生的固体废弃物，以及法律、行政法规规定视为生活垃圾的固体废弃物。
地域和事项 · 「本市行政区域内生活垃圾的源头减量、分类投放、分类收集、分类运输、分类处理及其保障监督活动，适用本条例。」
-/
def domain_9a13eacbc090_2 : Domain := ⟨"湖南省", "长沙市", "生活垃圾的源头减量、分类投放、分类收集、分类运输、分类处理及其保障监督活动", false⟩
def check_9a13eacbc090_2 := route domain_9a13eacbc090_2
theorem rule_9a13eacbc090_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9a13eacbc090_2 p c fact other = .included ↔ territory domain_9a13eacbc090_2 p c ∧
    fact domain_9a13eacbc090_2.subject = .yes ∧ (domain_9a13eacbc090_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9a13eacbc090_2 p c fact other
example : check_9a13eacbc090_2 "湖南省" "长沙市" (fun _ => .yes) .no = .included := by decide
example : check_9a13eacbc090_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9a13eacbc090_2 "湖南省" "长沙市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长沙市自动驾驶汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4
原文
第二条　本市行政区域内自动驾驶汽车的发展促进、基础设施建设、上路通行管理、安全保障等活动，适用本条例。
本条例所称自动驾驶汽车，是指按照国家标准，在设计运行条件下，可以由自动驾驶系统操作的汽车。
地域和事项 · 「本市行政区域内自动驾驶汽车的发展促进、基础设施建设、上路通行管理、安全保障等活动，适用本条例。」
-/
def domain_4f34282a3343_2 : Domain := ⟨"湖南省", "长沙市", "自动驾驶汽车的发展促进、基础设施建设、上路通行管理、安全保障等活动", false⟩
def check_4f34282a3343_2 := route domain_4f34282a3343_2
theorem rule_4f34282a3343_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4f34282a3343_2 p c fact other = .included ↔ territory domain_4f34282a3343_2 p c ∧
    fact domain_4f34282a3343_2.subject = .yes ∧ (domain_4f34282a3343_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4f34282a3343_2 p c fact other
example : check_4f34282a3343_2 "湖南省" "长沙市" (fun _ => .yes) .no = .included := by decide
example : check_4f34282a3343_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4f34282a3343_2 "湖南省" "长沙市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长沙市自动驾驶汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4
原文
第三十条　自动驾驶汽车道路测试、示范应用主体开展道路测试、示范应用活动，应当按照规定配备安全员、平台安全监控人员。安全员、平台安全监控人员应当遵守道路交通安全法律、法规，履行下列职责：
（一）按照操作规范监测车辆运行；
（二）掌握车辆运行时的交通环境，根据平台安全监测、汽车系统提示和道路交通突发情况，及时发出预警并接管车辆控制权；
（三）发生交通事故时，配合公安机关交通管理部门做好事故责任认定、处理等工作；
（四）其他应当履行的职责。
分项义务 · 「安全员、平台安全监控人员应当遵守道路交通安全法律、法规，履行下列职责：」
-/
def check_4f34282a3343_30 := review .obligation 4
theorem rule_4f34282a3343_30 (xs : List Item) :
    check_4f34282a3343_30 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4f34282a3343_30 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4f34282a3343_30 (List.replicate 4 .yes) = .clear := by decide
example : check_4f34282a3343_30 (List.replicate 4 .unknown) = .pending := by decide
example : check_4f34282a3343_30 (List.replicate 3 .no) = .wrongCount := by decide

/- 《长沙市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817db085877
原文
第十六条　有下列情形之一的，公民、法人和其他组织可以向市、区、县（市）蔬菜行政主管部门申请蔬菜基地扶持资金：
（一）新建蔬菜基地的；
（二）扩建和提质改造现有蔬菜基地的；
（三）推广科学种菜、育苗，进行技术培训、科研实验、技术推广的；
（四）因自然灾害造成蔬菜基地重大损失的；
（五）其他政策性支持的项目。
享受本市蔬菜基地扶持资金的，应当优先保障本市蔬菜供应。
列举情形之一 · 「有下列情形之一的，公民、法人和其他组织可以向市、区、县（市）蔬菜行政主管部门申请蔬菜基地扶持资金：」
-/
def check_3da03c6a3dc5_16 := review .alternative 5
theorem rule_3da03c6a3dc5_16 (xs : List Item) :
    check_3da03c6a3dc5_16 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_3da03c6a3dc5_16 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_3da03c6a3dc5_16 (List.replicate 5 .no) = .clear := by decide
example : check_3da03c6a3dc5_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_3da03c6a3dc5_16 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文
第三十三条　市交通运输行政主管部门主要履行下列职责：
（一）制定轨道交通服务规范；
（二）制定轨道交通乘客守则；
（三）对轨道交通服务质量进行监督和考核，并向社会公布；
（四）制定轨道交通沿线各站点公交线路接驳换乘方案并负责组织实施；
（五）监督轨道交通运营单位履行安全运营责任；
（六）受理公众对轨道交通运营单位的投诉；
（七）依法查处轨道交通运营管理中的违法行为；
（八）对轨道交通运营单位的执法工作进行指导、监督和协调；
（九）法律、法规、规章和市人民政府规定的其他职责。
分项义务 · 「市交通运输行政主管部门主要履行下列职责：」
-/
def check_22e2bec29548_33 := review .obligation 9
theorem rule_22e2bec29548_33 (xs : List Item) :
    check_22e2bec29548_33 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_22e2bec29548_33 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_22e2bec29548_33 (List.replicate 9 .yes) = .clear := by decide
example : check_22e2bec29548_33 (List.replicate 9 .unknown) = .pending := by decide
example : check_22e2bec29548_33 (List.replicate 8 .no) = .wrongCount := by decide

/- 《长沙市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907
原文
第七条　市120急救（指挥）中心负责全市院前医疗急救的业务管理，具体履行下列职责：
（一）负责全市院前医疗急救的协调监督和指挥调度；
（二）制定院前医疗急救工作流程、服务规范和应急预案等管理制度；
（三）承担市区范围内院前医疗急救的直接指挥和调度；
（四）对县（市）120急救（指挥）中心和市区范围内各急救网络医院进行业务指导；
（五）定期组织应急演练，开展急救医学新技术的研究和推广；
（六）管理应急储备物资、装备；
（七）组织开展医疗急救知识科普宣传；
（八）组织开展医疗急救专业培训和公益培训；
（九）有关法律、法规和市人民政府规定的其他职责。
分项义务 · 「市120急救（指挥）中心负责全市院前医疗急救的业务管理，具体履行下列职责：」
-/
def check_83b81b3316f7_7 := review .obligation 9
theorem rule_83b81b3316f7_7 (xs : List Item) :
    check_83b81b3316f7_7 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_83b81b3316f7_7 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_83b81b3316f7_7 (List.replicate 9 .yes) = .clear := by decide
example : check_83b81b3316f7_7 (List.replicate 9 .unknown) = .pending := by decide
example : check_83b81b3316f7_7 (List.replicate 8 .no) = .wrongCount := by decide

/- 《长沙市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907
原文
第十条　急救网络医院应当规范开展院前医疗急救工作，并服从120急救（指挥）中心的统一指挥调度。具体履行下列职责：
（一）对急、危、重伤病员实施现场抢救和运送途中的紧急救治，与接诊医院办理交接手续；
（二）按照有关规定对120救护车及急救药品、器械、设备和人员等进行日常管理；
（三）实行二十四小时值班制度；
（四）做好院前医疗急救信息登记、统计、保管和报告工作；
（五）法律、法规规定的其他职责。
分项义务 · 「具体履行下列职责：」
-/
def check_83b81b3316f7_10 := review .obligation 5
theorem rule_83b81b3316f7_10 (xs : List Item) :
    check_83b81b3316f7_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_83b81b3316f7_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_83b81b3316f7_10 (List.replicate 5 .yes) = .clear := by decide
example : check_83b81b3316f7_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_83b81b3316f7_10 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement
