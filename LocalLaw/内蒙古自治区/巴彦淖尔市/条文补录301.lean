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

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文
第四十八条　流域内禁止从事下列行为：
（一）违法取用水资源；
（二）围湖造地、围垦河道、填埋河湖；
（三）非法侵占和违法利用、占用河湖水域和岸线；
（四）在河湖、沟渠、水库内弃置、堆放阻碍行洪的物体和种植阻碍行洪的林木及高秆作物；
（五）开（围）垦、排干自然湿地，永久性截断自然湿地水源；
（六）擅自填埋自然湿地，擅自采砂、采矿、取土；
（七）破坏、侵占、毁损灌排渠（沟）道等灌区水利工程设施或者擅自移动和使用测流量水、水文水质监测、信息化等其他相关设施；
（八）在饮用水水源保护区内设置排污口；
（九）向水体排放油类、酸液、碱液或者剧毒废液；
（十）在水体清洗装贮过油类或者有毒污染物的车辆和容器；
（十一）向水体排放、倾倒工业废渣、城镇垃圾和其他废弃物；
（十二）将含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣向水体排放、倾倒或者直接埋入地下；
（十三）随意弃置病死动物、病害动物产品；
（十四）丢弃农药、农药包装废弃物或者在水体清洗施药器械；
（十五）法律、法规禁止的其他行为。
分项禁止 · 「流域内禁止从事下列行为：」
-/
def check_48e279dddc45_48 := review .prohibition 15
theorem rule_48e279dddc45_48 (xs : List Item) :
    check_48e279dddc45_48 xs = .prohibited ↔ xs.length = 15 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 15 xs
example : check_48e279dddc45_48 (.yes :: List.replicate 14 .unknown) = .prohibited := by decide
example : check_48e279dddc45_48 (List.replicate 15 .no) = .clear := by decide
example : check_48e279dddc45_48 (List.replicate 15 .unknown) = .pending := by decide
example : check_48e279dddc45_48 (List.replicate 14 .yes) = .wrongCount := by decide

/- 《巴彦淖尔市农田灌溉用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf6135634e59
原文
第二条　本市行政区域内农田灌溉水资源的利用、节约、保护及其监督管理等活动，适用本条例。
本条例所称农田灌溉水资源，包括地表水和地下水。
地域和事项 · 「本市行政区域内农田灌溉水资源的利用、节约、保护及其监督管理等活动，适用本条例。」
-/
def domain_9230279037de_2 : Domain := ⟨"内蒙古自治区", "巴彦淖尔市", "农田灌溉水资源的利用、节约、保护及其监督管理等活动", false⟩
def check_9230279037de_2 := route domain_9230279037de_2
theorem rule_9230279037de_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9230279037de_2 p c fact other = .included ↔ territory domain_9230279037de_2 p c ∧
    fact domain_9230279037de_2.subject = .yes ∧ (domain_9230279037de_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9230279037de_2 p c fact other
example : check_9230279037de_2 "内蒙古自治区" "巴彦淖尔市" (fun _ => .yes) .no = .included := by decide
example : check_9230279037de_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9230279037de_2 "内蒙古自治区" "巴彦淖尔市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《巴彦淖尔市农药污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf
原文
第二条　本条例适用于本市行政区域内农药生产、经营、使用及其包装废弃物的回收处置和监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内农药生产、经营、使用及其包装废弃物的回收处置和监督管理活动。」
-/
def domain_96e963d41a3b_2 : Domain := ⟨"内蒙古自治区", "巴彦淖尔市", "农药生产、经营、使用及其包装废弃物的回收处置和监督管理活动", false⟩
def check_96e963d41a3b_2 := route domain_96e963d41a3b_2
theorem rule_96e963d41a3b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_96e963d41a3b_2 p c fact other = .included ↔ territory domain_96e963d41a3b_2 p c ∧
    fact domain_96e963d41a3b_2.subject = .yes ∧ (domain_96e963d41a3b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_96e963d41a3b_2 p c fact other
example : check_96e963d41a3b_2 "内蒙古自治区" "巴彦淖尔市" (fun _ => .yes) .no = .included := by decide
example : check_96e963d41a3b_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_96e963d41a3b_2 "内蒙古自治区" "巴彦淖尔市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《巴彦淖尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018543e56f9034b9
原文
第十三条　养犬人应当遵守下列规定：
（一）不得放任犬吠干扰他人正常生活；
（二）不得放任、驱使犬只恐吓、伤害他人；
（三）不得虐待、遗弃犬只；
（四）不得占用楼道等共有区域养犬；
（五）法律、法规的其他规定。
分项义务 · 「养犬人应当遵守下列规定：」
-/
def check_dd0c30e2b8cb_13 := review .obligation 5
theorem rule_dd0c30e2b8cb_13 (xs : List Item) :
    check_dd0c30e2b8cb_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_dd0c30e2b8cb_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_dd0c30e2b8cb_13 (List.replicate 5 .yes) = .clear := by decide
example : check_dd0c30e2b8cb_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_dd0c30e2b8cb_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《巴彦淖尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018543e56f9034b9
原文
第十四条　携犬出户时应当遵守下列规定：
（一）由完全民事行为能力人用束犬链（绳）牵领，佩戴犬牌，并主动避让他人特别是老年人、残疾人、孕妇和未成年人，及时清除粪便；
（二）在楼道、电梯及其他拥挤场合，为犬只佩戴嘴套、怀抱犬只或者收紧犬绳并贴身携带犬只；
（三）不得放任犬只在城市道路上影响交通秩序和安全；
（四）法律、法规的其他规定。
分项义务 · 「携犬出户时应当遵守下列规定：」
-/
def check_dd0c30e2b8cb_14 := review .obligation 4
theorem rule_dd0c30e2b8cb_14 (xs : List Item) :
    check_dd0c30e2b8cb_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_dd0c30e2b8cb_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_dd0c30e2b8cb_14 (List.replicate 4 .yes) = .clear := by decide
example : check_dd0c30e2b8cb_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_dd0c30e2b8cb_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文
第二条　本条例适用于本市行政区域内的城市公共汽电车、巡游出租汽车、网约出租汽车的运营、服务、监督管理及其相关活动。
地域和事项 · 「本条例适用于本市行政区域内的城市公共汽电车、巡游出租汽车、网约出租汽车的运营、服务、监督管理及其相关活动。」
-/
def domain_b15b544c0e05_2 : Domain := ⟨"内蒙古自治区", "巴彦淖尔市", "的城市公共汽电车、巡游出租汽车、网约出租汽车的运营、服务、监督管理及其相关活动", false⟩
def check_b15b544c0e05_2 := route domain_b15b544c0e05_2
theorem rule_b15b544c0e05_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b15b544c0e05_2 p c fact other = .included ↔ territory domain_b15b544c0e05_2 p c ∧
    fact domain_b15b544c0e05_2.subject = .yes ∧ (domain_b15b544c0e05_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b15b544c0e05_2 p c fact other
example : check_b15b544c0e05_2 "内蒙古自治区" "巴彦淖尔市" (fun _ => .yes) .no = .included := by decide
example : check_b15b544c0e05_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b15b544c0e05_2 "内蒙古自治区" "巴彦淖尔市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文
第十条　城市公共交通企业直接涉及运营安全的驾驶员、乘务员、调度员、值班员等重点岗位人员应当符合下列条件：
（一）具有履行岗位职责的能力；
（二）无可能危及运营安全的疾病；
（三）无暴力犯罪和吸毒行为记录；
（四）国务院城市公共交通主管部门规定的其他条件。
除符合前款规定条件外，城市公共汽电车驾驶员还应当取得相应准驾车型机动车驾驶证。
分项义务 · 「城市公共交通企业直接涉及运营安全的驾驶员、乘务员、调度员、值班员等重点岗位人员应当符合下列条件：」
-/
def check_b15b544c0e05_10 := review .obligation 4
theorem rule_b15b544c0e05_10 (xs : List Item) :
    check_b15b544c0e05_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b15b544c0e05_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b15b544c0e05_10 (List.replicate 4 .yes) = .clear := by decide
example : check_b15b544c0e05_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_b15b544c0e05_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文
第十六条　城市公共交通企业应当遵守下列规定：
（一）执行相关法律、法规、规章和服务规范，向乘客提供安全、便利、稳定的服务，维护乘客的合法权益；
（二）加强对运营车辆的维护和检测，保持车辆技术、安全性能符合有关标准；
（三）通过便于公众知晓的方式，及时公开运营线路、停靠站点、运营时间、发车间隔、票价等信息；
（四）依照法律、法规和国家有关规定，对相关群体乘坐公共交通工具提供便利和优待；
（五）运营车辆因故障不能正常行驶的，应当及时组织乘客免费转乘同线路其他车辆或者调派车辆；
（六）因特殊原因需要临时变更运营线路、停靠站点、运营时间或者暂时中断运营服务的，除发生突发事件或者为保障运营安全等采取紧急措施外，应当提前向社会公告，并向交通运输主管部门报告；
（七）建立投诉举报制度，及时处理乘客投诉；
（八）法律、法规的其他规定。
分项义务 · 「城市公共交通企业应当遵守下列规定：」
-/
def check_b15b544c0e05_16 := review .obligation 8
theorem rule_b15b544c0e05_16 (xs : List Item) :
    check_b15b544c0e05_16 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_b15b544c0e05_16 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_b15b544c0e05_16 (List.replicate 8 .yes) = .clear := by decide
example : check_b15b544c0e05_16 (List.replicate 8 .unknown) = .pending := by decide
example : check_b15b544c0e05_16 (List.replicate 7 .no) = .wrongCount := by decide

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文
第十七条　城市公共汽电车客运驾驶员应当遵守下列规定：
（一）统一着装，衣着整洁，按照规定佩带服务标志，语言文明，主动问候，保持车辆整洁；
（二）及时准确报清线路名称、行驶方向和停靠站点名称，提示安全注意事项，为老、幼、病、残、孕乘客提供必要的乘车帮助；
（三）按照核准的线路、车次、时间发车和运营，依次进站停靠，不得滞站揽客、中途甩客，不得在站点外随意停车上下乘客；
（四）在运营中不得有影响安全驾驶的行为；
（五）及时采取措施，处置突发情况；
（六）法律、法规的其他规定。
分项义务 · 「城市公共汽电车客运驾驶员应当遵守下列规定：」
-/
def check_b15b544c0e05_17 := review .obligation 6
theorem rule_b15b544c0e05_17 (xs : List Item) :
    check_b15b544c0e05_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b15b544c0e05_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b15b544c0e05_17 (List.replicate 6 .yes) = .clear := by decide
example : check_b15b544c0e05_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_b15b544c0e05_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文
第十八条　乘客应当遵守下列规定：
（一）在规定的站点按秩序乘车，主动按照规定票价支付车费，或者出示有效乘车凭证；
（二）爱护公共环境，保持公共卫生，不得在公共汽电车内有饮酒、吸烟、随地吐痰、乱扔废弃物等不文明行为；
（三）不得有影响车辆正常运营、危害公共安全的行为；
（四）不得携带易燃、易爆、毒害性、放射性、腐蚀性以及其他可能危及人身和财产安全的危险物品乘车；
（五）除工作犬外，不得携带犬只乘车；
（六）法律、法规的其他规定。
分项义务 · 「乘客应当遵守下列规定：」
-/
def check_b15b544c0e05_18 := review .obligation 6
theorem rule_b15b544c0e05_18 (xs : List Item) :
    check_b15b544c0e05_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b15b544c0e05_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b15b544c0e05_18 (List.replicate 6 .yes) = .clear := by decide
example : check_b15b544c0e05_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_b15b544c0e05_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文
第二十二条　申请巡游出租汽车经营应当符合下列条件：
（一）依法设立的经营者；
（二）合法持有车辆经营权；
（三）有与车辆经营权数量相匹配的驾驶员；
（四）有与经营规模相适应的经营场所和停车场地；
（五）有健全的经营管理、车辆维护、安全生产、服务质量保障等制度；
（六）法律、法规规定的其他条件。
申请从事巡游出租汽车经营的，应当作出信用承诺并向社会公开，接受社会监督。
分项义务 · 「申请巡游出租汽车经营应当符合下列条件：」
-/
def check_b15b544c0e05_22 := review .obligation 6
theorem rule_b15b544c0e05_22 (xs : List Item) :
    check_b15b544c0e05_22 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b15b544c0e05_22 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b15b544c0e05_22 (List.replicate 6 .yes) = .clear := by decide
example : check_b15b544c0e05_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_b15b544c0e05_22 (List.replicate 5 .no) = .wrongCount := by decide

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文
第三十一条　出租汽车经营者应当遵守下列规定：
（一）提供运营服务的车辆、驾驶员须配备有效证件；
（二）车辆按照规定进行安全性能检测，保持车辆技术状况良好、设施设备正常、巡游出租汽车运营标志完好；
（三）依法与驾驶员签订劳动合同或者经营合同；
（四）对驾驶员开展有关法律、法规、职业道德、服务规范、安全运营等教育培训；
（五）建立投诉处理制度，及时受理乘客咨询、投诉、遗失物协助查找等事宜；
（六）按照要求报送相关资料，配合执法部门监督检查，及时履行处理决定；
（七）发生运输安全事故按照规定及时报告、处置，遇有抢险、救灾、重要活动等应急保障任务时，服从相关部门统一调度；
（八）定期开展运营服务检查，对存在安全隐患及发生严重服务质量事件的，及时通过教育培训、限期纠正、消除影响等措施进行整改；
（九）法律、法规的其他规定。
分项义务 · 「出租汽车经营者应当遵守下列规定：」
-/
def check_b15b544c0e05_31 := review .obligation 9
theorem rule_b15b544c0e05_31 (xs : List Item) :
    check_b15b544c0e05_31 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_b15b544c0e05_31 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_b15b544c0e05_31 (List.replicate 9 .yes) = .clear := by decide
example : check_b15b544c0e05_31 (List.replicate 9 .unknown) = .pending := by decide
example : check_b15b544c0e05_31 (List.replicate 8 .no) = .wrongCount := by decide

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文
第三十三条　从事出租汽车经营的驾驶员在运营中应当遵守下列规定：
（一）按照批准的经营范围、类别和区域从事运营服务；
（二）车容车貌整洁完好，车内卫生环境整洁；
（三）不得擅自喷涂、张贴、悬挂破坏车容车貌的广告、宣传品；
（四）巡游出租汽车应当在规定位置张贴运营标志；
（五）在机场、车站、景区等公共场所候客时，服从调度管理，到指定区域按序营运，不得私自揽客，不得离开驾驶座位招揽乘客；
（六）未经乘客同意不得招揽他人同乘，不得议价、中途甩客、绕道行驶，不得擅自更换运输车辆；
（七）按照规定使用车载智能终端、计程计价器、待租显示、顶灯等设施设备，按照公布的运价标准和计费金额收取费用，提供符合税务部门规定的当次乘车发票；
（八）发现乘客遗失物品应当主动归还失主，难以确定失主的，应当在二十四小时内交给所属经营者或者公安等有关部门；
（九）法律、法规的其他规定。
分项义务 · 「从事出租汽车经营的驾驶员在运营中应当遵守下列规定：」
-/
def check_b15b544c0e05_33 := review .obligation 9
theorem rule_b15b544c0e05_33 (xs : List Item) :
    check_b15b544c0e05_33 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_b15b544c0e05_33 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_b15b544c0e05_33 (List.replicate 9 .yes) = .clear := by decide
example : check_b15b544c0e05_33 (List.replicate 9 .unknown) = .pending := by decide
example : check_b15b544c0e05_33 (List.replicate 8 .no) = .wrongCount := by decide

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文
第三十八条　有下列情形之一的，交通运输主管部门应当及时办理出租汽车道路运输证注销手续：
（一）车辆所有人申请退出巡游出租汽车经营的；
（二）车辆已达到机动车报废标准的；
（三）车辆经营权发生变更的；
（四）车辆经营权使用期限届满或者被依法收回的；
（五）机动车行驶证依法被撤销、吊销的。
出租汽车道路运输证被注销后车辆继续使用的，车辆所有人应当按照有关规定向公安机关申请机动车行驶证变更登记，清除相关运营专用装置、标志、标识。
列举情形之一 · 「有下列情形之一的，交通运输主管部门应当及时办理出租汽车道路运输证注销手续：」
-/
def check_b15b544c0e05_38 := review .alternative 5
theorem rule_b15b544c0e05_38 (xs : List Item) :
    check_b15b544c0e05_38 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_b15b544c0e05_38 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_b15b544c0e05_38 (List.replicate 5 .no) = .clear := by decide
example : check_b15b544c0e05_38 (List.replicate 5 .unknown) = .pending := by decide
example : check_b15b544c0e05_38 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文
第十条　市容和环境卫生责任人应当履行下列职责：
（一）保持责任区内市容整洁有序，无乱设摊行为；
（二）实行包门前卫生、包绿化美化硬化、包管理的“三包”制度，保持责任区内环境卫生整洁，无暴露垃圾、粪便、污水、污迹、渣土、积雪等；
（三）按照规定摆放环境卫生设施，并保持完好、整洁；
（四）法律法规规定的市容和环境卫生责任人应当履行的其他义务。
分项义务 · 「市容和环境卫生责任人应当履行下列职责：」
-/
def check_08783636acd4_10 := review .obligation 4
theorem rule_08783636acd4_10 (xs : List Item) :
    check_08783636acd4_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_08783636acd4_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_08783636acd4_10 (List.replicate 4 .yes) = .clear := by decide
example : check_08783636acd4_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_08783636acd4_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文
第十三条　任何单位和个人不得擅自在道路两侧和公共场地搭建建筑物、构筑物或者其他设施，不得占用盲道。
经市容和环境卫生行政主管部门允许搭建的建筑物、构筑物的容貌应当符合下列规定：
（一）符合城市容貌标准要求，与周边环境相协调；
（二）建筑物顶部、外走廊、楼道等保持整洁，无堆放物；
（三）除依法批准设置的物品外，不得在建筑物、构筑物的顶部、外墙立面上安装设施，放置、悬挂、搭建物品；
（四）安装防护栏的，不得超出建筑物墙体；
（五）主要街道两侧和重点地区的建筑物的顶部、阳台外和窗外不得吊挂、晾晒物品，平台、开放式阳台堆放的物品不得超出护栏的高度。
因特殊需要，在道路两侧和公共场地设置候车点、岗亭、报刊亭以及供电、通信、广播电视、道路名牌等专用设施，应当按行业规范优化设置，便利通行，依法办理相关手续，不得擅自改变用途，并保持完好和整洁。
分项义务 · 「经市容和环境卫生行政主管部门允许搭建的建筑物、构筑物的容貌应当符合下列规定：」
-/
def check_08783636acd4_13 := review .obligation 5
theorem rule_08783636acd4_13 (xs : List Item) :
    check_08783636acd4_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_08783636acd4_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_08783636acd4_13 (List.replicate 5 .yes) = .clear := by decide
example : check_08783636acd4_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_08783636acd4_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《巴彦淖尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc
原文
第二条　本条例适用于本市行政区域内集中式饮用水水源的保护和监督管理活动。
本条例所称集中式饮用水水源（以下简称饮用水水源），是指通过输水管网提供用户使用的和具有一定供水规模（供水人口一千人以上）的饮用水水源。
地域和事项 · 「本条例适用于本市行政区域内集中式饮用水水源的保护和监督管理活动。」
-/
def domain_53f7e8d3f7b3_2 : Domain := ⟨"内蒙古自治区", "巴彦淖尔市", "集中式饮用水水源的保护和监督管理活动", false⟩
def check_53f7e8d3f7b3_2 := route domain_53f7e8d3f7b3_2
theorem rule_53f7e8d3f7b3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_53f7e8d3f7b3_2 p c fact other = .included ↔ territory domain_53f7e8d3f7b3_2 p c ∧
    fact domain_53f7e8d3f7b3_2.subject = .yes ∧ (domain_53f7e8d3f7b3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_53f7e8d3f7b3_2 p c fact other
example : check_53f7e8d3f7b3_2 "内蒙古自治区" "巴彦淖尔市" (fun _ => .yes) .no = .included := by decide
example : check_53f7e8d3f7b3_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_53f7e8d3f7b3_2 "内蒙古自治区" "巴彦淖尔市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《巴彦淖尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc
原文
第十五条　在饮用水水源二级保护区内，禁止下列行为：
（一）本条例第十四条中规定的在准保护区内禁止的行为；
（二）新建、改建、扩建排放污染物的建设项目；
（三）运输危险化学品的车辆未经批准擅自通行；
（四）法律、法规规定的其他在二级保护区内禁止的行为。
对二级保护区内前款第二项规定的已建项目，由市、旗县区人民政府责令拆除或者关闭。
分项禁止 · 「在饮用水水源二级保护区内，禁止下列行为：」
-/
def check_53f7e8d3f7b3_15 := review .prohibition 4
theorem rule_53f7e8d3f7b3_15 (xs : List Item) :
    check_53f7e8d3f7b3_15 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_53f7e8d3f7b3_15 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_53f7e8d3f7b3_15 (List.replicate 4 .no) = .clear := by decide
example : check_53f7e8d3f7b3_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_53f7e8d3f7b3_15 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《巴彦淖尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc
原文
第十六条　在饮用水水源一级保护区内，禁止下列行为：
（一）本条例第十四条、第十五条中规定的在准保护区、二级保护区内禁止的行为；
（二）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（三）种植非防护林；
（四）从事网箱养殖、坑塘养殖、旅游、游泳、垂钓、放生、露营、野炊、集训或者其他可能污染饮用水水体的行为；
（五）法律、法规规定的其他在一级保护区内禁止的行为。
对一级保护区内前款第二项规定的已建项目，由市、旗县区人民政府责令拆除或者关闭。
分项禁止 · 「在饮用水水源一级保护区内，禁止下列行为：」
-/
def check_53f7e8d3f7b3_16 := review .prohibition 5
theorem rule_53f7e8d3f7b3_16 (xs : List Item) :
    check_53f7e8d3f7b3_16 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_53f7e8d3f7b3_16 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_53f7e8d3f7b3_16 (List.replicate 5 .no) = .clear := by decide
example : check_53f7e8d3f7b3_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_53f7e8d3f7b3_16 (List.replicate 4 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
