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

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文
第四十八条　乡、镇人民代表大会代表有下列情形之一的，暂时停止执行代表职务：
（一）因刑事案件被羁押正在受侦查、起诉、审判的；
（二）被依法判处管制、拘役或者有期徒刑而没有附加剥夺政治权利，正在服刑的。
前款所列情形在代表任期内消失后，恢复其执行代表职务，但代表资格终止者除外。
列举情形之一 · 「乡、镇人民代表大会代表有下列情形之一的，暂时停止执行代表职务：」
-/
def check_5b8472ceeae1_48 := review .alternative 2
theorem rule_5b8472ceeae1_48 (xs : List Item) :
    check_5b8472ceeae1_48 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_5b8472ceeae1_48 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_5b8472ceeae1_48 (List.replicate 2 .no) = .clear := by decide
example : check_5b8472ceeae1_48 (List.replicate 2 .unknown) = .pending := by decide
example : check_5b8472ceeae1_48 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文
第四十九条　乡、镇人民代表大会代表在任期内有下列情形之一的，其代表资格自行终止：
（一）调离或者迁出本行政区域的；
（二）辞职被接受的；
（三）未经批准两次不出席本级人民代表大会会议的；
（四）被罢免的；
（五）丧失中华人民共和国国籍的；
（六）依照法律被剥夺政治权利的。
乡、镇人民代表大会代表资格的终止，由代表资格审查委员会报本级人民代表大会，由本级人民代表大会予以公告。
列举情形之一 · 「乡、镇人民代表大会代表在任期内有下列情形之一的，其代表资格自行终止：」
-/
def check_5b8472ceeae1_49 := review .alternative 6
theorem rule_5b8472ceeae1_49 (xs : List Item) :
    check_5b8472ceeae1_49 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_5b8472ceeae1_49 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_5b8472ceeae1_49 (List.replicate 6 .no) = .clear := by decide
example : check_5b8472ceeae1_49 (List.replicate 6 .unknown) = .pending := by decide
example : check_5b8472ceeae1_49 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《大同市人民防空工程建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744dda79bb0a00
原文
第二条　本市行政区域内人民防空工程的建设、使用、维护及相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内人民防空工程的建设、使用、维护及相关管理活动，适用本条例。」
-/
def domain_487e52c86d28_2 : Domain := ⟨"山西省", "大同市", "人民防空工程的建设、使用、维护及相关管理活动", false⟩
def check_487e52c86d28_2 := route domain_487e52c86d28_2
theorem rule_487e52c86d28_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_487e52c86d28_2 p c fact other = .included ↔ territory domain_487e52c86d28_2 p c ∧
    fact domain_487e52c86d28_2.subject = .yes ∧ (domain_487e52c86d28_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_487e52c86d28_2 p c fact other
example : check_487e52c86d28_2 "山西省" "大同市" (fun _ => .yes) .no = .included := by decide
example : check_487e52c86d28_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_487e52c86d28_2 "山西省" "大同市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大同市促进博物馆发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5b563d63379e
原文
第二条　本市行政区域内促进博物馆发展以及相关保障、管理和服务等活动，适用本条例。
本条例所称博物馆，包括各类博物馆、纪念馆、展览馆、陈列馆等（以下统称博物馆）。
地域和事项 · 「本市行政区域内促进博物馆发展以及相关保障、管理和服务等活动，适用本条例。」
-/
def domain_40e50f5f2d1b_2 : Domain := ⟨"山西省", "大同市", "促进博物馆发展以及相关保障、管理和服务等活动", false⟩
def check_40e50f5f2d1b_2 := route domain_40e50f5f2d1b_2
theorem rule_40e50f5f2d1b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_40e50f5f2d1b_2 p c fact other = .included ↔ territory domain_40e50f5f2d1b_2 p c ∧
    fact domain_40e50f5f2d1b_2.subject = .yes ∧ (domain_40e50f5f2d1b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_40e50f5f2d1b_2 p c fact other
example : check_40e50f5f2d1b_2 "山西省" "大同市" (fun _ => .yes) .no = .included := by decide
example : check_40e50f5f2d1b_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_40e50f5f2d1b_2 "山西省" "大同市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大同市促进博物馆发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5b563d63379e
原文
第七条　博物馆设立应当具备下列条件：
（一）具有固定的馆址、符合国家规定的展览场所和库房，展览场所的面积与展览规模相适应并适宜对外开放；
（二）具有必要的办馆资金及稳定的经费来源；
（三）具有与本馆性质相符、有一定数量和代表性、成系统的藏品以及必要的研究资料，并能够形成陈列展览体系；
（四）具有与博物馆主要职能相适应的专业技术人员，具有大专以上学历或者研究有专长；
（五）具有保障参观人员人身安全的设施、制度以及应急预案；
（六）法律、法规规定的其他条件。
博物馆的设立、变更、终止应当依法备案。未经依法备案的博物馆，不得以博物馆名义进行活动。
分项义务 · 「博物馆设立应当具备下列条件：」
-/
def check_40e50f5f2d1b_7 := review .obligation 6
theorem rule_40e50f5f2d1b_7 (xs : List Item) :
    check_40e50f5f2d1b_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_40e50f5f2d1b_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_40e50f5f2d1b_7 (List.replicate 6 .yes) = .clear := by decide
example : check_40e50f5f2d1b_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_40e50f5f2d1b_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《大同市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a
原文
第三条　本市行政区域内再生资源的回收利用及其监督管理，适用本条例。
地域和事项 · 「本市行政区域内再生资源的回收利用及其监督管理，适用本条例。」
-/
def domain_b32ac3500a45_3 : Domain := ⟨"山西省", "大同市", "再生资源的回收利用及其监督管理", false⟩
def check_b32ac3500a45_3 := route domain_b32ac3500a45_3
theorem rule_b32ac3500a45_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b32ac3500a45_3 p c fact other = .included ↔ territory domain_b32ac3500a45_3 p c ∧
    fact domain_b32ac3500a45_3.subject = .yes ∧ (domain_b32ac3500a45_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_b32ac3500a45_3 p c fact other
example : check_b32ac3500a45_3 "山西省" "大同市" (fun _ => .yes) .no = .included := by decide
example : check_b32ac3500a45_3 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b32ac3500a45_3 "山西省" "大同市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文
第二条　本条例适用于本市行政区域内农村公路（包括县道、乡道、村道）的养护管理。
地域和事项 · 「本条例适用于本市行政区域内农村公路（包括县道、乡道、村道）的养护管理。」
-/
def domain_fdc9dd0261d6_2 : Domain := ⟨"山西省", "大同市", "农村公路（包括县道、乡道、村道）的养护管理", false⟩
def check_fdc9dd0261d6_2 := route domain_fdc9dd0261d6_2
theorem rule_fdc9dd0261d6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fdc9dd0261d6_2 p c fact other = .included ↔ territory domain_fdc9dd0261d6_2 p c ∧
    fact domain_fdc9dd0261d6_2.subject = .yes ∧ (domain_fdc9dd0261d6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fdc9dd0261d6_2 p c fact other
example : check_fdc9dd0261d6_2 "山西省" "大同市" (fun _ => .yes) .no = .included := by decide
example : check_fdc9dd0261d6_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fdc9dd0261d6_2 "山西省" "大同市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大同市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f673fc4761b25
原文
第二条　本市行政区域内对在宅基地上已建以及新建、改建、扩建、翻建农村自建房屋的质量监督管理，适用本条例。
地域和事项 · 「本市行政区域内对在宅基地上已建以及新建、改建、扩建、翻建农村自建房屋的质量监督管理，适用本条例。」
-/
def domain_ffef50bce652_2 : Domain := ⟨"山西省", "大同市", "对在宅基地上已建以及新建、改建、扩建、翻建农村自建房屋的质量监督管理", false⟩
def check_ffef50bce652_2 := route domain_ffef50bce652_2
theorem rule_ffef50bce652_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ffef50bce652_2 p c fact other = .included ↔ territory domain_ffef50bce652_2 p c ∧
    fact domain_ffef50bce652_2.subject = .yes ∧ (domain_ffef50bce652_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ffef50bce652_2 p c fact other
example : check_ffef50bce652_2 "山西省" "大同市" (fun _ => .yes) .no = .included := by decide
example : check_ffef50bce652_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ffef50bce652_2 "山西省" "大同市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文
第七十八条　未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，由市、县城乡规划主管部门责令停止建设；可以采取改正措施消除对规划实施的影响的，责令限期改正，处建设工程造价百分之五以上百分之十以下的罚款。逾期不采取改正措施或者无法采取改正措施消除影响的，责令限期拆除；不能拆除的，没收实物或者违法收入，可以并处建设工程造价百分之十以下的罚款。
前款所指可以采取改正措施的违法建设工程，应当符合下列条件：
（一）处于城乡规划确定的建设用地范围内，且不影响控制性详细规划实施的；
（二）不危害公共安全、公共卫生，不影响基础设施和公共服务设施正常运行的；
（三）不违反城乡规划确定的自然与历史文化资源保护要求的；
（四）没有引起相邻纠纷、不良社会影响，或者经过改正后可以消除的；
（五）市、县人民政府规定的其他条件。
施工单位违反本条例规定进行建设的，在收到城乡规划主管部门责令停止建设的决定后继续施工的，由项目所在地城乡规划主管部门处工程合同价款百分之一以上百分之三以下的罚款。
分项义务 · 「前款所指可以采取改正措施的违法建设工程，应当符合下列条件：」
-/
def check_f61218c63b89_78 := review .obligation 5
theorem rule_f61218c63b89_78 (xs : List Item) :
    check_f61218c63b89_78 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f61218c63b89_78 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f61218c63b89_78 (List.replicate 5 .yes) = .clear := by decide
example : check_f61218c63b89_78 (List.replicate 5 .unknown) = .pending := by decide
example : check_f61218c63b89_78 (List.replicate 4 .no) = .wrongCount := by decide

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文
第三十七条　禁止下列危害城市供水设施的行为：
（一）擅自启闭公共供水阀门；
（二）擅自拆动、改移用户结算水表位置；
（三）在公共供水管道上直接装水泵加压；
（四）圈占、埋压城市供水设施及其标志；
（五）其他危害公共供水设施的行为。
任何单位和个人都有保护城市供水设施的义务，发现城市供水设施出现故障应当及时通知有关单位；对违反本条例规定的行为，有权制止和检举。
分项禁止 · 「禁止下列危害城市供水设施的行为：」
-/
def check_5134dad0058b_37 := review .prohibition 5
theorem rule_5134dad0058b_37 (xs : List Item) :
    check_5134dad0058b_37 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_5134dad0058b_37 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_5134dad0058b_37 (List.replicate 5 .no) = .clear := by decide
example : check_5134dad0058b_37 (List.replicate 5 .unknown) = .pending := by decide
example : check_5134dad0058b_37 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文
第三十六条　从事犬只养殖、销售、诊疗、美容、寄养、训练等经营活动的，应当遵守下列规定：
（一）依法办理市场主体登记、检疫等有关手续；
（二）有笼养或者圈养设施；
（三）不得占用道路、桥梁、人行天桥、地下通道等公共场所；
（四）不得设置在居民住宅内；
（五）从事犬只养殖、销售的，应当按照规定时限为犬只接种狂犬病疫苗，并建立包括犬只产地、品种、数量、饲养者、检疫证明编号、购买人、购销日期等事项的档案，确保犬只信息可追溯；
（六）法律、法规规定的其他要求。
分项义务 · 「从事犬只养殖、销售、诊疗、美容、寄养、训练等经营活动的，应当遵守下列规定：」
-/
def check_5432534a8641_36 := review .obligation 6
theorem rule_5432534a8641_36 (xs : List Item) :
    check_5432534a8641_36 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5432534a8641_36 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5432534a8641_36 (List.replicate 6 .yes) = .clear := by decide
example : check_5432534a8641_36 (List.replicate 6 .unknown) = .pending := by decide
example : check_5432534a8641_36 (List.replicate 5 .no) = .wrongCount := by decide

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文
第二十一条　城市水域的容貌应当符合下列要求：
（一）保持水域清洁，水面无漂浮垃圾、杂物；
（二）坡岸、护栏、涵闸、泵站、亲水平台、码头等设施外观与周围环境相协调，无违规悬挂物品，无存积污物、垃圾；
（三）各类船舶保持外观容貌整洁。
分项义务 · 「城市水域的容貌应当符合下列要求：」
-/
def check_c4f271ab3711_21 := review .obligation 3
theorem rule_c4f271ab3711_21 (xs : List Item) :
    check_c4f271ab3711_21 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_c4f271ab3711_21 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_c4f271ab3711_21 (List.replicate 3 .yes) = .clear := by decide
example : check_c4f271ab3711_21 (List.replicate 3 .unknown) = .pending := by decide
example : check_c4f271ab3711_21 (List.replicate 2 .no) = .wrongCount := by decide

/- 《大同市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9413daf5037
原文
第二条　本市行政区域内的大气污染防治及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内的大气污染防治及其监督管理活动，适用本条例。」
-/
def domain_6937638dab03_2 : Domain := ⟨"山西省", "大同市", "的大气污染防治及其监督管理活动", false⟩
def check_6937638dab03_2 := route domain_6937638dab03_2
theorem rule_6937638dab03_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6937638dab03_2 p c fact other = .included ↔ territory domain_6937638dab03_2 p c ∧
    fact domain_6937638dab03_2.subject = .yes ∧ (domain_6937638dab03_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6937638dab03_2 p c fact other
example : check_6937638dab03_2 "山西省" "大同市" (fun _ => .yes) .no = .included := by decide
example : check_6937638dab03_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6937638dab03_2 "山西省" "大同市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文
第二十五条　经批准占用、挖掘城市道路的单位和个人应当遵守下列规定：
（一）将批准文书在现场显著位置公示；
（二）按照批准的位置、面积、期限占用或者挖掘，需要移动位置、扩大面积、延长时间的，应当提前办理变更审批手续；
（三）在施工现场设置明显标志和安全防围设施；
（四）采取有效措施控制施工扬尘和路面污染；
（五）临时占道堆放施工材料、建筑渣土和搭建临时工棚的，应当保持规范、整洁。
分项义务 · 「经批准占用、挖掘城市道路的单位和个人应当遵守下列规定：」
-/
def check_945a181b61ed_25 := review .obligation 5
theorem rule_945a181b61ed_25 (xs : List Item) :
    check_945a181b61ed_25 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_945a181b61ed_25 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_945a181b61ed_25 (List.replicate 5 .yes) = .clear := by decide
example : check_945a181b61ed_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_945a181b61ed_25 (List.replicate 4 .no) = .wrongCount := by decide

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文
第三十九条　城市公共停车场的经营管理应当遵守下列规定：
（一）在停车场出入口的显著位置设置停车场标识，载明服务项目、监督电话、停车场管理责任和管理制度；
（二）接入机动车停车管理信息平台，采集并实时传输停车数据；
（三）保持停车环境整洁，相关配套设施完善，并定期维护保养，确保正常使用；
（四）工作人员佩戴标志上岗；
（五）其他法律、法规的有关规定。
城市公共停车场实行有偿服务的，应当按照价格主管部门确定的标准收费，并在停车场入口和交费处醒目位置明码标价。
有关行政主管部门应当按照职责分工加强对城市公共停车场管理工作的监督检查。
分项义务 · 「城市公共停车场的经营管理应当遵守下列规定：」
-/
def check_945a181b61ed_39 := review .obligation 5
theorem rule_945a181b61ed_39 (xs : List Item) :
    check_945a181b61ed_39 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_945a181b61ed_39 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_945a181b61ed_39 (List.replicate 5 .yes) = .clear := by decide
example : check_945a181b61ed_39 (List.replicate 5 .unknown) = .pending := by decide
example : check_945a181b61ed_39 (List.replicate 4 .no) = .wrongCount := by decide

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文
第四十条　车辆停放者应当遵守下列规定：
（一）服从管理人员的指挥，有序将车辆停放在泊位线内；
（二）不得损坏停车设施、设备；
（三）不得停放载有易燃、易爆、剧毒、放射或者污染物品的车辆；
（四）不得占用、堵塞、封闭消防通道；
（五）其他法律、法规的有关规定。
分项义务 · 「车辆停放者应当遵守下列规定：」
-/
def check_945a181b61ed_40 := review .obligation 5
theorem rule_945a181b61ed_40 (xs : List Item) :
    check_945a181b61ed_40 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_945a181b61ed_40 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_945a181b61ed_40 (List.replicate 5 .yes) = .clear := by decide
example : check_945a181b61ed_40 (List.replicate 5 .unknown) = .pending := by decide
example : check_945a181b61ed_40 (List.replicate 4 .no) = .wrongCount := by decide

/- 《大同市建筑安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174340b76847cea
原文
第二条　本市行政区域内从事建设工程的新建、扩建、改建等有关活动和实施对建设工程的安全监督管理，适用本条例。
本条例所称建设工程，是指建筑工程、市政工程、线路管道和设备安装工程、装修工程。
地域和事项 · 「本市行政区域内从事建设工程的新建、扩建、改建等有关活动和实施对建设工程的安全监督管理，适用本条例。」
-/
def domain_163982b22200_2 : Domain := ⟨"山西省", "大同市", "从事建设工程的新建、扩建、改建等有关活动和实施对建设工程的安全监督管理", false⟩
def check_163982b22200_2 := route domain_163982b22200_2
theorem rule_163982b22200_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_163982b22200_2 p c fact other = .included ↔ territory domain_163982b22200_2 p c ∧
    fact domain_163982b22200_2.subject = .yes ∧ (domain_163982b22200_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_163982b22200_2 p c fact other
example : check_163982b22200_2 "山西省" "大同市" (fun _ => .yes) .no = .included := by decide
example : check_163982b22200_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_163982b22200_2 "山西省" "大同市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
原文
第二条　在本市行政区域内从事建筑的新建（改建、扩建）、既有建筑节能改造及建筑用能系统运行管理等活动及实施对建筑节能的监督管理，适用本条例。
地域和事项 · 「在本市行政区域内从事建筑的新建（改建、扩建）、既有建筑节能改造及建筑用能系统运行管理等活动及实施对建筑节能的监督管理，适用本条例。」
-/
def domain_f8c9cf8043e2_2 : Domain := ⟨"山西省", "大同市", "从事建筑的新建（改建、扩建）、既有建筑节能改造及建筑用能系统运行管理等活动及实施对建筑节能的监督管理", false⟩
def check_f8c9cf8043e2_2 := route domain_f8c9cf8043e2_2
theorem rule_f8c9cf8043e2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f8c9cf8043e2_2 p c fact other = .included ↔ territory domain_f8c9cf8043e2_2 p c ∧
    fact domain_f8c9cf8043e2_2.subject = .yes ∧ (domain_f8c9cf8043e2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f8c9cf8043e2_2 p c fact other
example : check_f8c9cf8043e2_2 "山西省" "大同市" (fun _ => .yes) .no = .included := by decide
example : check_f8c9cf8043e2_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f8c9cf8043e2_2 "山西省" "大同市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
原文
第二十五条　既有建筑节能改造应当遵循下列原则：
（一）技术可行，经济合理；
（二）建筑围护结构改造应当与用能系统改造同步进行；
（三）符合建筑节能强制性标准要求；
（四）确保结构安全，不影响建筑使用功能。
分项义务 · 「既有建筑节能改造应当遵循下列原则：」
-/
def check_f8c9cf8043e2_25 := review .obligation 4
theorem rule_f8c9cf8043e2_25 (xs : List Item) :
    check_f8c9cf8043e2_25 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_f8c9cf8043e2_25 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_f8c9cf8043e2_25 (List.replicate 4 .yes) = .clear := by decide
example : check_f8c9cf8043e2_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_f8c9cf8043e2_25 (List.replicate 3 .no) = .wrongCount := by decide

/- 《大同市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768e7c24b31daf
原文
第二条　本市行政区域内的文明行为规范、促进工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为规范、促进工作，适用本条例。」
-/
def domain_bfb042dda410_2 : Domain := ⟨"山西省", "大同市", "的文明行为规范、促进工作", false⟩
def check_bfb042dda410_2 := route domain_bfb042dda410_2
theorem rule_bfb042dda410_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bfb042dda410_2 p c fact other = .included ↔ territory domain_bfb042dda410_2 p c ∧
    fact domain_bfb042dda410_2.subject = .yes ∧ (domain_bfb042dda410_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bfb042dda410_2 p c fact other
example : check_bfb042dda410_2 "山西省" "大同市" (fun _ => .yes) .no = .included := by decide
example : check_bfb042dda410_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bfb042dda410_2 "山西省" "大同市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文
第二条　本市行政区域内游览、度假、休闲等形式的旅游活动，为旅游活动提供服务的经营活动，以及相关监督管理，适用本条例。
地域和事项 · 「本市行政区域内游览、度假、休闲等形式的旅游活动，为旅游活动提供服务的经营活动，以及相关监督管理，适用本条例。」
-/
def domain_6749ea80942f_2 : Domain := ⟨"山西省", "大同市", "游览、度假、休闲等形式的旅游活动，为旅游活动提供服务的经营活动，以及相关监督管理", false⟩
def check_6749ea80942f_2 := route domain_6749ea80942f_2
theorem rule_6749ea80942f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6749ea80942f_2 p c fact other = .included ↔ territory domain_6749ea80942f_2 p c ∧
    fact domain_6749ea80942f_2.subject = .yes ∧ (domain_6749ea80942f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6749ea80942f_2 p c fact other
example : check_6749ea80942f_2 "山西省" "大同市" (fun _ => .yes) .no = .included := by decide
example : check_6749ea80942f_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6749ea80942f_2 "山西省" "大同市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文
第十六条　从事旅游经营活动，应当遵守下列规定：
（一）依法经营、明码标价，公平交易；
（二）提供真实、准确的旅游服务信息；
（三）严格按照约定的服务项目和标准提供服务；
（四）对旅游者个人信息予以保密；
（五）尊重旅游者自主选择商品和服务的权利；
（六）尊重旅游者的民族风俗习惯；
（七）其他法律、法规的相关规定。
分项义务 · 「从事旅游经营活动，应当遵守下列规定：」
-/
def check_6749ea80942f_16 := review .obligation 7
theorem rule_6749ea80942f_16 (xs : List Item) :
    check_6749ea80942f_16 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_6749ea80942f_16 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_6749ea80942f_16 (List.replicate 7 .yes) = .clear := by decide
example : check_6749ea80942f_16 (List.replicate 7 .unknown) = .pending := by decide
example : check_6749ea80942f_16 (List.replicate 6 .no) = .wrongCount := by decide

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文
第二条　本市行政区域内智慧城市建设和管理活动，适用本条例。
地域和事项 · 「本市行政区域内智慧城市建设和管理活动，适用本条例。」
-/
def domain_e5835f755be7_2 : Domain := ⟨"山西省", "大同市", "智慧城市建设和管理活动", false⟩
def check_e5835f755be7_2 := route domain_e5835f755be7_2
theorem rule_e5835f755be7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e5835f755be7_2 p c fact other = .included ↔ territory domain_e5835f755be7_2 p c ∧
    fact domain_e5835f755be7_2.subject = .yes ∧ (domain_e5835f755be7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e5835f755be7_2 p c fact other
example : check_e5835f755be7_2 "山西省" "大同市" (fun _ => .yes) .no = .included := by decide
example : check_e5835f755be7_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e5835f755be7_2 "山西省" "大同市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大同市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b680a006bf8
原文
第二条　本市行政区域内从事档案收集、整理、保护、利用、公布、信息化建设及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内从事档案收集、整理、保护、利用、公布、信息化建设及其监督管理活动，适用本条例。」
-/
def domain_ce4ce292a7cb_2 : Domain := ⟨"山西省", "大同市", "从事档案收集、整理、保护、利用、公布、信息化建设及其监督管理活动", false⟩
def check_ce4ce292a7cb_2 := route domain_ce4ce292a7cb_2
theorem rule_ce4ce292a7cb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ce4ce292a7cb_2 p c fact other = .included ↔ territory domain_ce4ce292a7cb_2 p c ∧
    fact domain_ce4ce292a7cb_2.subject = .yes ∧ (domain_ce4ce292a7cb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ce4ce292a7cb_2 p c fact other
example : check_ce4ce292a7cb_2 "山西省" "大同市" (fun _ => .yes) .no = .included := by decide
example : check_ce4ce292a7cb_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ce4ce292a7cb_2 "山西省" "大同市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大同市气象设施和探测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744db9de220c69
原文
第二条　本市行政区域内气象设施和探测环境的保护，适用本条例。
地域和事项 · 「本市行政区域内气象设施和探测环境的保护，适用本条例。」
-/
def domain_1559e72d6e75_2 : Domain := ⟨"山西省", "大同市", "气象设施和探测环境的保护", false⟩
def check_1559e72d6e75_2 := route domain_1559e72d6e75_2
theorem rule_1559e72d6e75_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1559e72d6e75_2 p c fact other = .included ↔ territory domain_1559e72d6e75_2 p c ∧
    fact domain_1559e72d6e75_2.subject = .yes ∧ (domain_1559e72d6e75_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1559e72d6e75_2 p c fact other
example : check_1559e72d6e75_2 "山西省" "大同市" (fun _ => .yes) .no = .included := by decide
example : check_1559e72d6e75_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1559e72d6e75_2 "山西省" "大同市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大同市气象设施和探测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744db9de220c69
原文
第十三条　禁止实施下列危害国家基本气象站探测环境的行为：
（一）在观测场周边一千米探测环境保护范围内修建高度超过与观测场距离十分之一的建筑物、构筑物；
（二）在观测场周边五百米范围内设置垃圾场、排污口等干扰源；
（三）在观测场周边二百米范围内修建铁路；
（四）在观测场周边一百米范围内挖筑水塘等；
（五）在观测场周边五十米范围内修建公路、种植高度超过一米的树木和作物等。
分项禁止 · 「禁止实施下列危害国家基本气象站探测环境的行为：」
-/
def check_1559e72d6e75_13 := review .prohibition 5
theorem rule_1559e72d6e75_13 (xs : List Item) :
    check_1559e72d6e75_13 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_1559e72d6e75_13 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_1559e72d6e75_13 (List.replicate 5 .no) = .clear := by decide
example : check_1559e72d6e75_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_1559e72d6e75_13 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《大同市气象设施和探测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744db9de220c69
原文
第十四条　禁止实施下列危害国家一般气象站探测环境的行为：
（一）在观测场周边八百米探测环境保护范围内修建高度超过与观测场距离八分之一的建筑物、构筑物；
（二）在观测场周边二百米范围内设置垃圾场、排污口等干扰源；   
（三）在观测场周边一百米范围内修建铁路；
（四）在观测场周边五十米范围内挖筑水塘等；
（五）在观测场周边三十米范围内修建公路、种植高度超过一米的树木和作物等。
分项禁止 · 「禁止实施下列危害国家一般气象站探测环境的行为：」
-/
def check_1559e72d6e75_14 := review .prohibition 5
theorem rule_1559e72d6e75_14 (xs : List Item) :
    check_1559e72d6e75_14 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_1559e72d6e75_14 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_1559e72d6e75_14 (List.replicate 5 .no) = .clear := by decide
example : check_1559e72d6e75_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_1559e72d6e75_14 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《大同市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171634a53d33499
原文
第二条　本市行政区域内保护水土资源，防止水土流失，适用本条例。
地域和事项 · 「本市行政区域内保护水土资源，防止水土流失，适用本条例。」
-/
def domain_361576ddd06d_2 : Domain := ⟨"山西省", "大同市", "保护水土资源，防止水土流失", false⟩
def check_361576ddd06d_2 := route domain_361576ddd06d_2
theorem rule_361576ddd06d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_361576ddd06d_2 p c fact other = .included ↔ territory domain_361576ddd06d_2 p c ∧
    fact domain_361576ddd06d_2.subject = .yes ∧ (domain_361576ddd06d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_361576ddd06d_2 p c fact other
example : check_361576ddd06d_2 "山西省" "大同市" (fun _ => .yes) .no = .included := by decide
example : check_361576ddd06d_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_361576ddd06d_2 "山西省" "大同市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大同市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8
原文
第二条　本市行政区域内的河流、湖泊、渠道、水库、湿地等地表水体以及地下水体的污染防治，适用本条例。
地域和事项 · 「本市行政区域内的河流、湖泊、渠道、水库、湿地等地表水体以及地下水体的污染防治，适用本条例。」
-/
def domain_e3b261dde8e6_2 : Domain := ⟨"山西省", "大同市", "的河流、湖泊、渠道、水库、湿地等地表水体以及地下水体的污染防治", false⟩
def check_e3b261dde8e6_2 := route domain_e3b261dde8e6_2
theorem rule_e3b261dde8e6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e3b261dde8e6_2 p c fact other = .included ↔ territory domain_e3b261dde8e6_2 p c ∧
    fact domain_e3b261dde8e6_2.subject = .yes ∧ (domain_e3b261dde8e6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e3b261dde8e6_2 p c fact other
example : check_e3b261dde8e6_2 "山西省" "大同市" (fun _ => .yes) .no = .included := by decide
example : check_e3b261dde8e6_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e3b261dde8e6_2 "山西省" "大同市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大同市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018beac93682017e
原文
第二条　本市行政区域内从事水资源开发、利用、节约、保护、管理等活动，适用本条例。
地域和事项 · 「本市行政区域内从事水资源开发、利用、节约、保护、管理等活动，适用本条例。」
-/
def domain_479b0ee48358_2 : Domain := ⟨"山西省", "大同市", "从事水资源开发、利用、节约、保护、管理等活动", false⟩
def check_479b0ee48358_2 := route domain_479b0ee48358_2
theorem rule_479b0ee48358_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_479b0ee48358_2 p c fact other = .included ↔ territory domain_479b0ee48358_2 p c ∧
    fact domain_479b0ee48358_2.subject = .yes ∧ (domain_479b0ee48358_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_479b0ee48358_2 p c fact other
example : check_479b0ee48358_2 "山西省" "大同市" (fun _ => .yes) .no = .included := by decide
example : check_479b0ee48358_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_479b0ee48358_2 "山西省" "大同市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大同市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9421a53504d
原文
第二条　在本市行政区域内实施河道管理，适用本条例。
地域和事项 · 「在本市行政区域内实施河道管理，适用本条例。」
-/
def domain_3d83fec97de0_2 : Domain := ⟨"山西省", "大同市", "实施河道管理", false⟩
def check_3d83fec97de0_2 := route domain_3d83fec97de0_2
theorem rule_3d83fec97de0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3d83fec97de0_2 p c fact other = .included ↔ territory domain_3d83fec97de0_2 p c ∧
    fact domain_3d83fec97de0_2.subject = .yes ∧ (domain_3d83fec97de0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3d83fec97de0_2 p c fact other
example : check_3d83fec97de0_2 "山西省" "大同市" (fun _ => .yes) .no = .included := by decide
example : check_3d83fec97de0_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3d83fec97de0_2 "山西省" "大同市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大同市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f6744fcb73e88
原文
第二条　本市行政区域内水神堂、城头会、神头等泉域水资源的开发、利用、保护和管理活动，适用本条例。
地域和事项 · 「本市行政区域内水神堂、城头会、神头等泉域水资源的开发、利用、保护和管理活动，适用本条例。」
-/
def domain_0d75c8bb2881_2 : Domain := ⟨"山西省", "大同市", "水神堂、城头会、神头等泉域水资源的开发、利用、保护和管理活动", false⟩
def check_0d75c8bb2881_2 := route domain_0d75c8bb2881_2
theorem rule_0d75c8bb2881_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0d75c8bb2881_2 p c fact other = .included ↔ territory domain_0d75c8bb2881_2 p c ∧
    fact domain_0d75c8bb2881_2.subject = .yes ∧ (domain_0d75c8bb2881_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0d75c8bb2881_2 p c fact other
example : check_0d75c8bb2881_2 "山西省" "大同市" (fun _ => .yes) .no = .included := by decide
example : check_0d75c8bb2881_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0d75c8bb2881_2 "山西省" "大同市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大同市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bec30beed6404
原文
第二条　本市行政区域内的海绵城市规划建设、运行维护和监督管理，适用本条例。
本条例所称海绵城市，是指通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
地域和事项 · 「本市行政区域内的海绵城市规划建设、运行维护和监督管理，适用本条例。」
-/
def domain_f1fbfd5b9a98_2 : Domain := ⟨"山西省", "大同市", "的海绵城市规划建设、运行维护和监督管理", false⟩
def check_f1fbfd5b9a98_2 := route domain_f1fbfd5b9a98_2
theorem rule_f1fbfd5b9a98_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f1fbfd5b9a98_2 p c fact other = .included ↔ territory domain_f1fbfd5b9a98_2 p c ∧
    fact domain_f1fbfd5b9a98_2.subject = .yes ∧ (domain_f1fbfd5b9a98_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f1fbfd5b9a98_2 p c fact other
example : check_f1fbfd5b9a98_2 "山西省" "大同市" (fun _ => .yes) .no = .included := by decide
example : check_f1fbfd5b9a98_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f1fbfd5b9a98_2 "山西省" "大同市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大同市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bec2b37490b8f
原文
第二条　本市行政区域内从事湿地保护、利用、修复及监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内从事湿地保护、利用、修复及监督管理活动，适用本条例。」
-/
def domain_cf50ac249548_2 : Domain := ⟨"山西省", "大同市", "从事湿地保护、利用、修复及监督管理活动", false⟩
def check_cf50ac249548_2 := route domain_cf50ac249548_2
theorem rule_cf50ac249548_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cf50ac249548_2 p c fact other = .included ↔ territory domain_cf50ac249548_2 p c ∧
    fact domain_cf50ac249548_2.subject = .yes ∧ (domain_cf50ac249548_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cf50ac249548_2 p c fact other
example : check_cf50ac249548_2 "山西省" "大同市" (fun _ => .yes) .no = .included := by decide
example : check_cf50ac249548_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cf50ac249548_2 "山西省" "大同市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文
第二十九条　煤炭矿山企业的地质测量机构应当履行下列职责：
（一）进行矿井采区回采率自检；
（二）填绘矿井井上、井下工程对照图和采掘工程平面图；
（三）计算和分析煤炭资源采出量和损失量，管理本矿山企业煤炭资源；
（四）法律、法规、规章规定的其他职责。
分项义务 · 「煤炭矿山企业的地质测量机构应当履行下列职责：」
-/
def check_a58592d3c24a_29 := review .obligation 4
theorem rule_a58592d3c24a_29 (xs : List Item) :
    check_a58592d3c24a_29 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a58592d3c24a_29 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a58592d3c24a_29 (List.replicate 4 .yes) = .clear := by decide
example : check_a58592d3c24a_29 (List.replicate 4 .unknown) = .pending := by decide
example : check_a58592d3c24a_29 (List.replicate 3 .no) = .wrongCount := by decide

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文
第二条　本市行政区域内的物业管理、使用及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内的物业管理、使用及其监督管理活动，适用本条例。」
-/
def domain_e3545483c009_2 : Domain := ⟨"山西省", "大同市", "的物业管理、使用及其监督管理活动", false⟩
def check_e3545483c009_2 := route domain_e3545483c009_2
theorem rule_e3545483c009_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e3545483c009_2 p c fact other = .included ↔ territory domain_e3545483c009_2 p c ∧
    fact domain_e3545483c009_2.subject = .yes ∧ (domain_e3545483c009_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e3545483c009_2 p c fact other
example : check_e3545483c009_2 "山西省" "大同市" (fun _ => .yes) .no = .included := by decide
example : check_e3545483c009_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e3545483c009_2 "山西省" "大同市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文
第十三条　业主大会会议每年至少召开一次。有下列情形之一的，业主委员会应当组织召开业主大会临时会议：
（一）有百分之二十以上业主提议的；
（二）发生重大事故或者紧急事件需要及时处理的；
（三）业主大会议事规则或者管理规约规定的其他情形。
业主委员会不履行召集义务的，街道办事处、乡镇人民政府应当督促或者组织召开业主大会会议。
列举情形之一 · 「有下列情形之一的，业主委员会应当组织召开业主大会临时会议：」
-/
def check_e3545483c009_13 := review .alternative 3
theorem rule_e3545483c009_13 (xs : List Item) :
    check_e3545483c009_13 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_e3545483c009_13 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_e3545483c009_13 (List.replicate 3 .no) = .clear := by decide
example : check_e3545483c009_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_e3545483c009_13 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文
第十七条　业主委员会对业主大会负责，依法履行下列职责：
（一）召集和主持业主大会，报告物业管理年度工作；
（二）代表业主与业主大会选聘或者解聘的物业服务企业签订、变更或者解除物业服务合同；
（三）监督物业服务企业履行物业服务合同，协助物业服务企业开展物业服务；
（四）及时了解业主、使用人的意见和建议，协调业主与物业服务企业的关系；
（五）监督业主、使用人履行管理规约；
（六）业主大会赋予的其他职责。
分项义务 · 「业主委员会对业主大会负责，依法履行下列职责：」
-/
def check_e3545483c009_17 := review .obligation 6
theorem rule_e3545483c009_17 (xs : List Item) :
    check_e3545483c009_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e3545483c009_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e3545483c009_17 (List.replicate 6 .yes) = .clear := by decide
example : check_e3545483c009_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_e3545483c009_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《大同市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812
原文
第十九条　单位和个人分类投放生活垃圾应当遵守下列规定：
（一）可回收物投入有可回收物标识的收集容器或者指定投放（收集）点，也可以预约回收单位或者个人回收；
（二）厨余垃圾应当投放至厨余垃圾收集容器，不得混入一次性餐饮具、餐巾纸、酒水饮料容器、塑料台布等垃圾，不得将厨余垃圾排入雨水、污水排水管道；
（三）荧光灯管、水银产品等易碎或者含有液体的有害垃圾采取防止破损或者渗漏措施后投放；
（四）废弃的电器电子产品按照产品、说明书或者产品销售者、维修机构、售后服务机构的营业场所标注的回收处理提示信息预约回收，或者投放至指定的回收点；
（五）废弃的花卉绿植应当按照花盆、植物和泥土等成分进行分离，分别投放至可回收物、厨余垃圾和其他垃圾收集容器，或者按照指定的时间和地点投放；
（六）体积大、整体性强或者需要拆分再处理的大件废弃家具，投放至指定的回收点，也可以预约回收单位或者个人、生活垃圾分类收集单位回收；
（七）法律、法规的其他规定。
单位和个人不得随意倾倒、抛撒、堆放或者焚烧生活垃圾。
分项义务 · 「单位和个人分类投放生活垃圾应当遵守下列规定：」
-/
def check_08e395906c66_19 := review .obligation 7
theorem rule_08e395906c66_19 (xs : List Item) :
    check_08e395906c66_19 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_08e395906c66_19 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_08e395906c66_19 (List.replicate 7 .yes) = .clear := by decide
example : check_08e395906c66_19 (List.replicate 7 .unknown) = .pending := by decide
example : check_08e395906c66_19 (List.replicate 6 .no) = .wrongCount := by decide

/- 《大同市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812
原文
第二十九条　生活垃圾处理单位应当遵守下列规定：
（一）按照规定的要求接收生活垃圾，按照有关规定和技术标准分类处理生活垃圾，规范处置生活垃圾处理过程中产生的污染物；
（二）保持生活垃圾处理设施设备正常运行，配备合格的管理人员、操作人员和必要的安全设施；
（三）按照有关规定安装污染物排放在线监测设备，实时监测污染物排放情况，将污染排放数据实时公开，监测设备应当与所在地生态环境主管部门的监控设备联网；
（四）建立管理台账，记录每日接收、处理生活垃圾的数量、类别、处理方式和处理结果、可回收物去向及排放的废弃物情况，定期向市、县（区）人民政府市容环境卫生、商务等主管部门报送信息；
（五）保持生活垃圾处理场所环境整洁；
（六）法律、法规的其他规定。
生活垃圾处理单位在接收生活垃圾收集、运输单位交付的生活垃圾时，发现不符合分类标准的，可以要求改正；拒不改正的，生活垃圾处理单位应当向市、县（区）人民政府市容环境卫生主管部门报告。
分项义务 · 「生活垃圾处理单位应当遵守下列规定：」
-/
def check_08e395906c66_29 := review .obligation 6
theorem rule_08e395906c66_29 (xs : List Item) :
    check_08e395906c66_29 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_08e395906c66_29 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_08e395906c66_29 (List.replicate 6 .yes) = .clear := by decide
example : check_08e395906c66_29 (List.replicate 6 .unknown) = .pending := by decide
example : check_08e395906c66_29 (List.replicate 5 .no) = .wrongCount := by decide

/- 《大同市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59
原文
第三条　在本市行政区域内，电动车的生产、销售、维修、登记及通行管理，适用本条例。
地域和事项 · 「在本市行政区域内，电动车的生产、销售、维修、登记及通行管理，适用本条例。」
-/
def domain_e5991f501558_3 : Domain := ⟨"山西省", "大同市", "，电动车的生产、销售、维修、登记及通行管理", false⟩
def check_e5991f501558_3 := route domain_e5991f501558_3
theorem rule_e5991f501558_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e5991f501558_3 p c fact other = .included ↔ territory domain_e5991f501558_3 p c ∧
    fact domain_e5991f501558_3.subject = .yes ∧ (domain_e5991f501558_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_e5991f501558_3 p c fact other
example : check_e5991f501558_3 "山西省" "大同市" (fun _ => .yes) .no = .included := by decide
example : check_e5991f501558_3 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e5991f501558_3 "山西省" "大同市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大同市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59
原文
第十九条　驾驶电动车上路行驶时，应当遵守下列规定：
（一）在规定位置悬挂号牌并保持清晰、完整；
（二）遵守交通信号灯、交通标志、交通标线，服从交通警察指挥；
（三）遵守通行路段、通行时间的管理规定；
（四）电动自行车、电动三轮低速载货车应当在非机动车道行驶，在没有划设非机动车道的道路上应当靠车行道的右侧行驶；在十字路口有绿色行车区域的，应当在安全行车区域内行驶，不得跨越其他区域行驶；
（五）行驶受阻不能正常行驶时，在可以通行和确保安全的情况下，可临时借用相邻的车道行驶，待行车正常后应当立即返回规定行驶的车道；
（六）电动自行车驾驶人、搭乘人应当正确佩戴质量合格的安全头盔。
分项义务 · 「驾驶电动车上路行驶时，应当遵守下列规定：」
-/
def check_e5991f501558_19 := review .obligation 6
theorem rule_e5991f501558_19 (xs : List Item) :
    check_e5991f501558_19 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e5991f501558_19 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e5991f501558_19 (List.replicate 6 .yes) = .clear := by decide
example : check_e5991f501558_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_e5991f501558_19 (List.replicate 5 .no) = .wrongCount := by decide

/- 《大同市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59
原文
第二十条　驾驶电动车上路行驶时，不得实施下列行为：
（一）驾驶无号牌的电动车，驾驶伪造、变造号牌的电动车；
（二）故意遮挡、污损号牌；
（三）在非机动车道行驶时最高时速超过十五公里；
（四）逆向行驶；
（五）饮酒后驾驶电动三轮低速载货车、小型低速电动汽车，醉酒后驾驶电动自行车；
（六）驾驶未达到城市快速路规定的行驶速度的电动车驶入城市快速路；
（七）未关闭车门、车箱、围板时行车；
（八）在电动三轮低速载货车、小型低速电动汽车驾驶室的前后窗范围内悬挂、放置妨碍驾驶人视线的物品；
（九）拨打接听手持电话等妨碍安全驾驶的行为；
（十）向道路上抛撒物品；
（十一）手离车把或者在车把上悬挂物品妨碍安全驾驶的；
（十二）在禁止鸣喇叭的区域或者路段鸣喇叭。
分项禁止 · 「驾驶电动车上路行驶时，不得实施下列行为：」
-/
def check_e5991f501558_20 := review .prohibition 12
theorem rule_e5991f501558_20 (xs : List Item) :
    check_e5991f501558_20 xs = .prohibited ↔ xs.length = 12 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 12 xs
example : check_e5991f501558_20 (.yes :: List.replicate 11 .unknown) = .prohibited := by decide
example : check_e5991f501558_20 (List.replicate 12 .no) = .clear := by decide
example : check_e5991f501558_20 (List.replicate 12 .unknown) = .pending := by decide
example : check_e5991f501558_20 (List.replicate 11 .yes) = .wrongCount := by decide

/- 《大同市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
原文
第二条　本市行政区域内从事电梯生产（含设计、制造、安装、改造和修理）、经营、使用、维保、检验检测、安全评估、事故救援处理、监督管理等活动，适用本条例。
本条例所称电梯，包括载人（载货）电梯、自动扶梯和自动人行道等，具体范围按照国务院特种设备目录确定；非公共场所安装且仅供单一家庭使用的电梯参照本条例执行。
地域和事项 · 「本市行政区域内从事电梯生产（含设计、制造、安装、改造和修理）、经营、使用、维保、检验检测、安全评估、事故救援处理、监督管理等活动，适用本条例。」
-/
def domain_939d1fcd30ea_2 : Domain := ⟨"山西省", "大同市", "从事电梯生产（含设计、制造、安装、改造和修理）、经营、使用、维保、检验检测、安全评估、事故救援处理、监督管理等活动", false⟩
def check_939d1fcd30ea_2 := route domain_939d1fcd30ea_2
theorem rule_939d1fcd30ea_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_939d1fcd30ea_2 p c fact other = .included ↔ territory domain_939d1fcd30ea_2 p c ∧
    fact domain_939d1fcd30ea_2.subject = .yes ∧ (domain_939d1fcd30ea_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_939d1fcd30ea_2 p c fact other
example : check_939d1fcd30ea_2 "山西省" "大同市" (fun _ => .yes) .no = .included := by decide
example : check_939d1fcd30ea_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_939d1fcd30ea_2 "山西省" "大同市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大同市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
原文
第十九条　乘客使用电梯时不得有下列行为：
（一）违反电梯安全警示标志操作电梯；
（二）乘坐明示处于非正常状态的电梯；
（三）采用扒、撬等非正常手段开启电梯层门、轿门；
（四）拆除、破坏电梯的安全警示标志、检验合格标志、报警装置、安全部件及其他附属设施；
（五）在乘用电梯时拉扯、打闹、跳跃、追跑；
（六）在超过额定载重量时乘坐电梯；
（七）在遭遇地震、火灾、水灾等灾害时乘用电梯；
（八）其他危及电梯安全运行和他人乘坐安全的行为。
学龄前儿童、行动不便人员等不宜单独乘用电梯的，应当在成年人陪同下乘用电梯。
分项禁止 · 「乘客使用电梯时不得有下列行为：」
-/
def check_939d1fcd30ea_19 := review .prohibition 8
theorem rule_939d1fcd30ea_19 (xs : List Item) :
    check_939d1fcd30ea_19 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_939d1fcd30ea_19 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_939d1fcd30ea_19 (List.replicate 8 .no) = .clear := by decide
example : check_939d1fcd30ea_19 (List.replicate 8 .unknown) = .pending := by decide
example : check_939d1fcd30ea_19 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《大同市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f
原文
第三条　本市行政区域内行政执法机关和法律、法规授权的组织的执法责任制工作，适用本条例。
地域和事项 · 「本市行政区域内行政执法机关和法律、法规授权的组织的执法责任制工作，适用本条例。」
-/
def domain_5fe93e8bc769_3 : Domain := ⟨"山西省", "大同市", "行政执法机关和法律、法规授权的组织的执法责任制工作", false⟩
def check_5fe93e8bc769_3 := route domain_5fe93e8bc769_3
theorem rule_5fe93e8bc769_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5fe93e8bc769_3 p c fact other = .included ↔ territory domain_5fe93e8bc769_3 p c ∧
    fact domain_5fe93e8bc769_3.subject = .yes ∧ (domain_5fe93e8bc769_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_5fe93e8bc769_3 p c fact other
example : check_5fe93e8bc769_3 "山西省" "大同市" (fun _ => .yes) .no = .included := by decide
example : check_5fe93e8bc769_3 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5fe93e8bc769_3 "山西省" "大同市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大同市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281872db5928
原文
第三条　本市行政区域内的预防和制止家庭暴力工作，适用本条例。
地域和事项 · 「本市行政区域内的预防和制止家庭暴力工作，适用本条例。」
-/
def domain_2efcf87bd8c9_3 : Domain := ⟨"山西省", "大同市", "的预防和制止家庭暴力工作", false⟩
def check_2efcf87bd8c9_3 := route domain_2efcf87bd8c9_3
theorem rule_2efcf87bd8c9_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2efcf87bd8c9_3 p c fact other = .included ↔ territory domain_2efcf87bd8c9_3 p c ∧
    fact domain_2efcf87bd8c9_3.subject = .yes ∧ (domain_2efcf87bd8c9_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_2efcf87bd8c9_3 p c fact other
example : check_2efcf87bd8c9_3 "山西省" "大同市" (fun _ => .yes) .no = .included := by decide
example : check_2efcf87bd8c9_3 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2efcf87bd8c9_3 "山西省" "大同市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大同市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173460037981837
原文
第三条　本市行政区域内餐厨废弃物的产生、收集、运输和处置及相关的管理活动，适用本条例。
地域和事项 · 「本市行政区域内餐厨废弃物的产生、收集、运输和处置及相关的管理活动，适用本条例。」
-/
def domain_484ceb686cc5_3 : Domain := ⟨"山西省", "大同市", "餐厨废弃物的产生、收集、运输和处置及相关的管理活动", false⟩
def check_484ceb686cc5_3 := route domain_484ceb686cc5_3
theorem rule_484ceb686cc5_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_484ceb686cc5_3 p c fact other = .included ↔ territory domain_484ceb686cc5_3 p c ∧
    fact domain_484ceb686cc5_3.subject = .yes ∧ (domain_484ceb686cc5_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_484ceb686cc5_3 p c fact other
example : check_484ceb686cc5_3 "山西省" "大同市" (fun _ => .yes) .no = .included := by decide
example : check_484ceb686cc5_3 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_484ceb686cc5_3 "山西省" "大同市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大同市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173460037981837
原文
第十二条　餐厨废弃物的产生单位和个人应当遵守下列规定：
（一）设置符合标准和足够数量的餐厨废弃物收集容器；
（二）将餐厨废弃物和非餐厨废弃物分类单独存放，按规定设置油水分离器或者隔油池等污染防治设施；
（三）保证收集容器完好、封闭、整洁，并放置在便于装运的位置；
（四）做到日产日清，在餐厨废弃物产生二十四小时内，交付给餐厨废弃物收集运输单位；
（五）建立餐厨废弃物排放登记台账。每日登记实际产生的种类、数量和流向等情况。
分项义务 · 「餐厨废弃物的产生单位和个人应当遵守下列规定：」
-/
def check_484ceb686cc5_12 := review .obligation 5
theorem rule_484ceb686cc5_12 (xs : List Item) :
    check_484ceb686cc5_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_484ceb686cc5_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_484ceb686cc5_12 (List.replicate 5 .yes) = .clear := by decide
example : check_484ceb686cc5_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_484ceb686cc5_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《大同市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173460037981837
原文
第十六条　餐厨废弃物收集、运输单位应当遵守下列规定：
（一）按照环境卫生作业标准和规范，在规定或者约定的时间内，及时收运餐厨废弃物；
（二）将餐厨废弃物按照规定的时间、路线，运送到特许经营的处置场所，不得交由企业或者个人用于食品生产或者作为畜禽饲料；
（三）用于收集、运输餐厨废弃物的容器和车辆，确保密闭和整洁，并喷涂统一的标识标志；
（四）在运输过程中不得滴漏、抛撒和丢弃餐厨废弃物；
（五）建立餐厨废弃物收运台账；
（六）未经市城市管理部门同意不得擅自停业、歇业。
分项义务 · 「餐厨废弃物收集、运输单位应当遵守下列规定：」
-/
def check_484ceb686cc5_16 := review .obligation 6
theorem rule_484ceb686cc5_16 (xs : List Item) :
    check_484ceb686cc5_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_484ceb686cc5_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_484ceb686cc5_16 (List.replicate 6 .yes) = .clear := by decide
example : check_484ceb686cc5_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_484ceb686cc5_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《大同市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744ca81c4f0a77
原文
第二条　本市行政区域内的饮用水水源保护管理工作，适用本条例。
地域和事项 · 「本市行政区域内的饮用水水源保护管理工作，适用本条例。」
-/
def domain_c27d2bfe9133_2 : Domain := ⟨"山西省", "大同市", "的饮用水水源保护管理工作", false⟩
def check_c27d2bfe9133_2 := route domain_c27d2bfe9133_2
theorem rule_c27d2bfe9133_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c27d2bfe9133_2 p c fact other = .included ↔ territory domain_c27d2bfe9133_2 p c ∧
    fact domain_c27d2bfe9133_2.subject = .yes ∧ (domain_c27d2bfe9133_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c27d2bfe9133_2 p c fact other
example : check_c27d2bfe9133_2 "山西省" "大同市" (fun _ => .yes) .no = .included := by decide
example : check_c27d2bfe9133_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c27d2bfe9133_2 "山西省" "大同市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大同市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744ca81c4f0a77
原文
第九条　饮用水地表水水源保护区的水质标准，应当符合下列规定：
（一）一级保护区的水质，应当不低于国家《地表水环境质量标准》的Ⅱ类水质标准；
（二）二级保护区的水质，应当不低于国家《地表水环境质量标准》的Ⅲ类水质标准；
（三）准保护区的水质，按照国家《地表水环境质量标准》的Ⅲ类水质标准控制。
分项义务 · 「饮用水地表水水源保护区的水质标准，应当符合下列规定：」
-/
def check_c27d2bfe9133_9 := review .obligation 3
theorem rule_c27d2bfe9133_9 (xs : List Item) :
    check_c27d2bfe9133_9 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_c27d2bfe9133_9 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_c27d2bfe9133_9 (List.replicate 3 .yes) = .clear := by decide
example : check_c27d2bfe9133_9 (List.replicate 3 .unknown) = .pending := by decide
example : check_c27d2bfe9133_9 (List.replicate 2 .no) = .wrongCount := by decide

/- 《大同市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744ca81c4f0a77
原文
第十条　饮用水地下水水源保护区的水质标准，应当符合下列规定：
（一）一级保护区的水质，应当不低于国家《地下水质量标准》的Ⅱ类水质标准；
（二）二级保护区的水质，应当不低于国家《地下水质量标准》的Ⅲ类水质标准；
（三）准保护区的水质，按照国家《地下水质量标准》的Ⅲ类水质标准控制。
分项义务 · 「饮用水地下水水源保护区的水质标准，应当符合下列规定：」
-/
def check_c27d2bfe9133_10 := review .obligation 3
theorem rule_c27d2bfe9133_10 (xs : List Item) :
    check_c27d2bfe9133_10 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_c27d2bfe9133_10 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_c27d2bfe9133_10 (List.replicate 3 .yes) = .clear := by decide
example : check_c27d2bfe9133_10 (List.replicate 3 .unknown) = .pending := by decide
example : check_c27d2bfe9133_10 (List.replicate 2 .no) = .wrongCount := by decide

/- 《大同市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744ca81c4f0a77
原文
第十三条　集中式饮用水水源准保护区内，除要遵守本条例第十二条规定外，应当遵守下列规定：
（一）禁止新建、扩建对水体污染严重的建设项目；
（二）改建建设项目，不得增加排污量；
（三）禁止进行矿物的勘探、开采活动以及大规模挖沙、采石、取土等有可能严重影响地下水的活动；
（四）禁止非更新性砍伐破坏水源涵养林、护岸林及保护区植被；
（五）禁止利用工业废水和城镇污水进行直接灌溉。
市、县（区）人民政府应当根据保护饮用水水源的实际需要，在准保护区内采取工程措施或者建造湿地、水源涵养林等生态保护措施，防止水污染物直接排入饮用水水源保护区水体，确保饮用水安全。
分项义务 · 「集中式饮用水水源准保护区内，除要遵守本条例第十二条规定外，应当遵守下列规定：」
-/
def check_c27d2bfe9133_13 := review .obligation 5
theorem rule_c27d2bfe9133_13 (xs : List Item) :
    check_c27d2bfe9133_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c27d2bfe9133_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c27d2bfe9133_13 (List.replicate 5 .yes) = .clear := by decide
example : check_c27d2bfe9133_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_c27d2bfe9133_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《大同市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744ca81c4f0a77
原文
第十四条　集中式饮用水水源二级保护区内，除要遵守本条例第十二条、第十三条有关规定外，必须遵守下列规定：
（一）禁止新建、改建、扩建排放污染物的建设项目；
（二）禁止开凿与饮用水无关的水井；
（三）禁止在保护区水体清洗车辆；
（四）禁止设置化工原料、矿物油类及有毒有害矿产品的贮存场所，以及生活垃圾、工业固体废物和危险废物的堆放场所和转运站；
（五）禁止建设无隔离设施的输油管道；
（六）禁止进行挖沙、采石取土等有可能影响地下水的活动；
（七）限制使用农药和化肥；
（八）从事网箱养殖、旅游等活动的，应当按照规定采取措施，防止污染饮用水水体。
对已建成的排放污染物的建设项目，由市、县（区）人民政府责令拆除或者关闭。
分项义务 · 「集中式饮用水水源二级保护区内，除要遵守本条例第十二条、第十三条有关规定外，必须遵守下列规定：」
-/
def check_c27d2bfe9133_14 := review .obligation 8
theorem rule_c27d2bfe9133_14 (xs : List Item) :
    check_c27d2bfe9133_14 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_c27d2bfe9133_14 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_c27d2bfe9133_14 (List.replicate 8 .yes) = .clear := by decide
example : check_c27d2bfe9133_14 (List.replicate 8 .unknown) = .pending := by decide
example : check_c27d2bfe9133_14 (List.replicate 7 .no) = .wrongCount := by decide

/- 《大同市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744ca81c4f0a77
原文
第十五条　集中式饮用水水源一级保护区内，除要遵守本条例第十二条、第十三条和第十四条有关规定外，还必须遵守下列规定：
（一）禁止新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）禁止使用农药和化肥；
（三）禁止建立墓地、丢弃及掩埋动物尸体；
（四）禁止从事网箱养殖、旅游、游泳、垂钓或者其他可能污染饮用水水体的活动。
对已经建成的与供水设施和保护水源无关的建设项目，由市、县（区）人民政府责令拆除或者关闭。
分项义务 · 「集中式饮用水水源一级保护区内，除要遵守本条例第十二条、第十三条和第十四条有关规定外，还必须遵守下列规定：」
-/
def check_c27d2bfe9133_15 := review .obligation 4
theorem rule_c27d2bfe9133_15 (xs : List Item) :
    check_c27d2bfe9133_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c27d2bfe9133_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c27d2bfe9133_15 (List.replicate 4 .yes) = .clear := by decide
example : check_c27d2bfe9133_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_c27d2bfe9133_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《恒山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee
原文
第六条　恒山风景名胜区管理机构，负责恒山风景名胜区的保护、建设、利用和管理的具体工作，履行下列职责：
（一）宣传、贯彻有关法律、法规，组织实施《恒山风景名胜区总体规划》；
（二）建立健全和落实风景名胜资源保护制度，调查和组织鉴定景区内的重要景观，保护和开发利用风景名胜资源，保护民族民间传统文化；
（三）建立健全景区生态保护制度，落实保护责任；
（四）建立电子监控体系，对景区内的建设、游览等活动实行动态监测；
（五）依法审核景区内的建设活动和其他影响景区生态、景观的活动；
（六）建设、维护和管理风景名胜区基础及公共服务设施；
（七）制定和落实风景名胜区的管理制度，维护景区秩序，保障游览安全，依法在景区内行使相关行政处罚权；
（八）法律、法规和县级以上人民政府赋予的其他职责。
分项义务 · 「恒山风景名胜区管理机构，负责恒山风景名胜区的保护、建设、利用和管理的具体工作，履行下列职责：」
-/
def check_3c85cd6c83a1_6 := review .obligation 8
theorem rule_3c85cd6c83a1_6 (xs : List Item) :
    check_3c85cd6c83a1_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_3c85cd6c83a1_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_3c85cd6c83a1_6 (List.replicate 8 .yes) = .clear := by decide
example : check_3c85cd6c83a1_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_3c85cd6c83a1_6 (List.replicate 7 .no) = .wrongCount := by decide

end LocalLaw.Supplement
