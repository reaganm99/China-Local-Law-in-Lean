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

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文
第二十八条　南汀河保护管理范围内禁止下列行为：
（一）非法占用林地、草地，擅自变更林地、草地用途；
（二）非法占用湿地；
（三）猎捕、杀害国家和省重点保护的野生动物；
（四）毁林开垦、盗伐、滥伐、烧炭等破坏森林资源的行为；
（五）非法占用基本农田地；
（六）未经批准在本条例第十六条规定范围内采石、挖砂、取土等露天开采矿产资源；
（七）溜砂；
（八）擅自新建、改建、扩建入河排污口；
（九）直接或者间接向水体排放油类、酸液、碱液和有毒废液等；
（十）在河道内清洗装贮油类或者装贮有毒污染物的车辆、容器、包装物等；
（十一）使用国家明令禁止的农药及其他农业投入品；
（十二）随地丢弃农药包装物、农药废弃物；
（十三）法律、法规禁止的其他行为。
分项禁止 · 「南汀河保护管理范围内禁止下列行为：」
-/
def check_48c4a5102875_28 := review .prohibition 13
theorem rule_48c4a5102875_28 (xs : List Item) :
    check_48c4a5102875_28 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_48c4a5102875_28 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_48c4a5102875_28 (List.replicate 13 .no) = .clear := by decide
example : check_48c4a5102875_28 (List.replicate 13 .unknown) = .pending := by decide
example : check_48c4a5102875_28 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文
第四十条　在河道从事采砂经营活动的，除具备有关法律法规规定的条件外，还应当符合下列要求：
（一）应当在采砂作业场所设立公示牌，载明采砂许可证号、采砂人姓名、单位名称、采砂范围、采砂期限、作业方式、作业时间、堆砂地点、弃料处理方式、监督举报电话等，并设置警示标志；
（二）按照批准机关规定的地点、范围、开采量和作业方式进行；
（三）采砂设备的安置不影响防洪安全，采砂作业不对河堤、护堤造成损坏。
分项义务 · 「在河道从事采砂经营活动的，除具备有关法律法规规定的条件外，还应当符合下列要求：」
-/
def check_48c4a5102875_40 := review .obligation 3
theorem rule_48c4a5102875_40 (xs : List Item) :
    check_48c4a5102875_40 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_48c4a5102875_40 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_48c4a5102875_40 (List.replicate 3 .yes) = .clear := by decide
example : check_48c4a5102875_40 (List.replicate 3 .unknown) = .pending := by decide
example : check_48c4a5102875_40 (List.replicate 2 .no) = .wrongCount := by decide

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文
第五条　市、县（区）住房和城乡建设行政主管部门、县（区）城市管理综合执法机构在城乡清洁管理工作中履行下列职责：
（一）城乡清洁设施建设和管理；
（二）城乡清洁执法工作；
（三）管理清洁服务机构；
（四）组织开展垃圾清扫、分类、转运、处理，污水收集、处理和公厕清洁维护；
（五）宣传城乡清洁法律法规；
（六）其他法律法规规定的清洁职责。
分项义务 · 「市、县（区）住房和城乡建设行政主管部门、县（区）城市管理综合执法机构在城乡清洁管理工作中履行下列职责：」
-/
def check_8ddda9670c42_5 := review .obligation 6
theorem rule_8ddda9670c42_5 (xs : List Item) :
    check_8ddda9670c42_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8ddda9670c42_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8ddda9670c42_5 (List.replicate 6 .yes) = .clear := by decide
example : check_8ddda9670c42_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_8ddda9670c42_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文
第七条　乡（镇）人民政府、街道办事处、农场管理委员会在乡村清洁管理工作中履行下列职责：
（一）规划、建设和管理清洁设施；
（二）组织开展垃圾清扫、分类、转运、处理，污水收集、处理和公厕清洁维护；
（三）指导村（居）民委员会开展清洁工作；
（四）督促单位和个人履行清洁义务，引导公众参与清洁公益义务劳动；
（五）宣传城乡清洁法律法规；
（六）其他法律法规规定的清洁职责。
分项义务 · 「乡（镇）人民政府、街道办事处、农场管理委员会在乡村清洁管理工作中履行下列职责：」
-/
def check_8ddda9670c42_7 := review .obligation 6
theorem rule_8ddda9670c42_7 (xs : List Item) :
    check_8ddda9670c42_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8ddda9670c42_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8ddda9670c42_7 (List.replicate 6 .yes) = .clear := by decide
example : check_8ddda9670c42_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_8ddda9670c42_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文
第二十八条　城市建成区范围内禁止下列行为：
（一）规模化饲养、放养家禽家畜，放养宠物或者集中收留流浪动物；
（二）携带宠物（导盲犬、警犬等特种犬除外）进入机关、学校、医院、商场、宾馆、饭店、影剧院、公共车站、公交车辆、机场等公共场所；
（三）饲养人不及时清除宠物在城市道路和公共场所排放的粪便。
分项禁止 · 「城市建成区范围内禁止下列行为：」
-/
def check_8ddda9670c42_28 := review .prohibition 3
theorem rule_8ddda9670c42_28 (xs : List Item) :
    check_8ddda9670c42_28 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_8ddda9670c42_28 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_8ddda9670c42_28 (List.replicate 3 .no) = .clear := by decide
example : check_8ddda9670c42_28 (List.replicate 3 .unknown) = .pending := by decide
example : check_8ddda9670c42_28 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《临沧市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9e9a752a5421
原文
第十四条　申请河道采砂许可证应当提交下列材料：
（一）河道采砂许可申请书；
（二）申请人或者法定代表人身份证明；
（三）采砂实施方案、堆砂场设置方案、河道修复方案；
（四）采砂与第三方有利害关系的，与第三方达成的协议或者相关证明材料；
（五）采砂方式为船采的应当提供船舶登记证书、船舶检验证书、船员证书；
（六）法律、法规规定的其他条件。
分项义务 · 「申请河道采砂许可证应当提交下列材料：」
-/
def check_6d735a5fd9fc_14 := review .obligation 6
theorem rule_6d735a5fd9fc_14 (xs : List Item) :
    check_6d735a5fd9fc_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6d735a5fd9fc_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6d735a5fd9fc_14 (List.replicate 6 .yes) = .clear := by decide
example : check_6d735a5fd9fc_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_6d735a5fd9fc_14 (List.replicate 5 .no) = .wrongCount := by decide

/- 《临沧市网络餐饮服务食品安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7bd8ce237c6
原文
第二条　本市行政区域内，网络餐饮服务第三方平台提供者（以下简称第三方平台提供者）和入网餐饮服务提供者，利用互联网提供餐饮服务的食品安全监督管理，适用本规定。
本规定所称入网餐饮服务提供者，是指通过第三方平台、自建网站提供餐饮服务的餐饮服务经营者。
地域和事项 · 「本市行政区域内，网络餐饮服务第三方平台提供者（以下简称第三方平台提供者）和入网餐饮服务提供者，利用互联网提供餐饮服务的食品安全监督管理，适用本规定。」
-/
def domain_15836e2851bd_2 : Domain := ⟨"云南省", "临沧市", "，网络餐饮服务第三方平台提供者（以下简称第三方平台提供者）和入网餐饮服务提供者，利用互联网提供餐饮服务的食品安全监督管理", false⟩
def check_15836e2851bd_2 := route domain_15836e2851bd_2
theorem rule_15836e2851bd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_15836e2851bd_2 p c fact other = .included ↔ territory domain_15836e2851bd_2 p c ∧
    fact domain_15836e2851bd_2.subject = .yes ∧ (domain_15836e2851bd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_15836e2851bd_2 p c fact other
example : check_15836e2851bd_2 "云南省" "临沧市" (fun _ => .yes) .no = .included := by decide
example : check_15836e2851bd_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_15836e2851bd_2 "云南省" "临沧市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《临沧市网络餐饮服务食品安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7bd8ce237c6
原文
第十条　送餐人员应当遵守下列规定：
（一）依法取得健康证明，保持个人卫生；
（二）使用清洁、安全的配送容器，并及时清洗、消毒，配送容器应当专用；
（三）在取餐时核对配送食品，保证配送过程中食品不受污染。
分项义务 · 「送餐人员应当遵守下列规定：」
-/
def check_15836e2851bd_10 := review .obligation 3
theorem rule_15836e2851bd_10 (xs : List Item) :
    check_15836e2851bd_10 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_15836e2851bd_10 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_15836e2851bd_10 (List.replicate 3 .yes) = .clear := by decide
example : check_15836e2851bd_10 (List.replicate 3 .unknown) = .pending := by decide
example : check_15836e2851bd_10 (List.replicate 2 .no) = .wrongCount := by decide

/- 《临沧市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017664625348789a
原文
第二条　本条例适用于本市行政区域内集中式饮用水水源地的保护及相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内集中式饮用水水源地的保护及相关管理活动。」
-/
def domain_4911e91e39dc_2 : Domain := ⟨"云南省", "临沧市", "集中式饮用水水源地的保护及相关管理活动", false⟩
def check_4911e91e39dc_2 := route domain_4911e91e39dc_2
theorem rule_4911e91e39dc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4911e91e39dc_2 p c fact other = .included ↔ territory domain_4911e91e39dc_2 p c ∧
    fact domain_4911e91e39dc_2.subject = .yes ∧ (domain_4911e91e39dc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4911e91e39dc_2 p c fact other
example : check_4911e91e39dc_2 "云南省" "临沧市" (fun _ => .yes) .no = .included := by decide
example : check_4911e91e39dc_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4911e91e39dc_2 "云南省" "临沧市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《临沧市鲁史古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a806bb665c1
原文
第十九条　核心保护区内除本条例第十七条、第十八条禁止的行为外，还禁止下列行为：
（一）新建、扩建建筑物或者其他设施，必要的基础设施、公共服务设施建设除外；
（二）在建筑物屋顶及外立面架设损害古镇风貌的阳光棚、雨棚、钢架房、铁皮房、太阳能设备、水塔等附属设施；
（三）燃放烟花爆竹、撒火把；
（四）放养家禽家畜。
分项禁止 · 「核心保护区内除本条例第十七条、第十八条禁止的行为外，还禁止下列行为：」
-/
def check_eee20221e20c_19 := review .prohibition 4
theorem rule_eee20221e20c_19 (xs : List Item) :
    check_eee20221e20c_19 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_eee20221e20c_19 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_eee20221e20c_19 (List.replicate 4 .no) = .clear := by decide
example : check_eee20221e20c_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_eee20221e20c_19 (List.replicate 3 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
