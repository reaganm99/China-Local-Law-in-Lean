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

/- 《吉安市“井冈山”农产品区域公用品牌促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd0da62ef1834
原文
第二条　本市行政区域内“井冈山”农产品区域公用品牌的建设、保护和发展等活动，适用本条例。
本条例所称“井冈山”农产品区域公用品牌，是指依托吉安市独特的自然禀赋和良好的生态环境，以特色优质农产品为基础，以区域公用品牌、企业品牌和产品品牌为支撑，由相关组织所有，由市域内多个农业经营主体共同使用的农产品品牌。
地域和事项 · 「本市行政区域内“井冈山”农产品区域公用品牌的建设、保护和发展等活动，适用本条例。」
-/
def domain_f1694e5fcd24_2 : Domain := ⟨"江西省", "吉安市", "“井冈山”农产品区域公用品牌的建设、保护和发展等活动", false⟩
def check_f1694e5fcd24_2 := route domain_f1694e5fcd24_2
theorem rule_f1694e5fcd24_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f1694e5fcd24_2 p c fact other = .included ↔ territory domain_f1694e5fcd24_2 p c ∧
    fact domain_f1694e5fcd24_2.subject = .yes ∧ (domain_f1694e5fcd24_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f1694e5fcd24_2 p c fact other
example : check_f1694e5fcd24_2 "江西省" "吉安市" (fun _ => .yes) .no = .included := by decide
example : check_f1694e5fcd24_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f1694e5fcd24_2 "江西省" "吉安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文
第二条　本市行政区域内住宅物业管理及其监督管理活动，适用本条例。
本条例所称住宅物业管理（以下简称物业管理），是指住宅区内的业主通过选聘物业服务人，由业主和物业服务人按照物业服务合同约定，对建筑物、构筑物及其配套的设施设备和相关场地进行维修、养护、管理，为业主提供服务，维护物业服务区域内的环境卫生和相关秩序的活动。
本条例所称业主，是指房屋的所有权人。业主身份的确认，以不动产登记簿或者法律、行政法规规定的其他有效证明为依据。
本条例所称物业服务人包括物业服务企业和其他管理人。
地域和事项 · 「本市行政区域内住宅物业管理及其监督管理活动，适用本条例。」
-/
def domain_a557d4ea7abe_2 : Domain := ⟨"江西省", "吉安市", "住宅物业管理及其监督管理活动", false⟩
def check_a557d4ea7abe_2 := route domain_a557d4ea7abe_2
theorem rule_a557d4ea7abe_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a557d4ea7abe_2 p c fact other = .included ↔ territory domain_a557d4ea7abe_2 p c ∧
    fact domain_a557d4ea7abe_2.subject = .yes ∧ (domain_a557d4ea7abe_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a557d4ea7abe_2 p c fact other
example : check_a557d4ea7abe_2 "江西省" "吉安市" (fun _ => .yes) .no = .included := by decide
example : check_a557d4ea7abe_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a557d4ea7abe_2 "江西省" "吉安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文
第二十一条　业主有下列情形之一的，不得担任业主委员会成员：
（一）本人及其配偶、直系亲属与本物业服务区域物业服务企业有利害关系的；
（二）有损坏房屋承重结构、违法搭建、破坏房屋外貌或者擅自改变物业使用性质等物业不当使用行为且未改正的；
（三）索取、非法收受建设单位、物业服务企业等单位或者有利害关系的业主提供的财物或者其他利益的；
（四）有不良信用记录情节严重的；
（五）有违反临时管理规约、管理规约、业主大会议事规则，或者其他不宜担任业主委员会成员情形的。
业主认为业主委员会成员不符合规定条件的，可以向业主大会、业主委员会提出异议，也可以向物业所在地街道办事处、乡镇人民政府提出异议，由街道办事处、乡镇人民政府协调解决。
列举情形之一 · 「业主有下列情形之一的，不得担任业主委员会成员：」
-/
def check_a557d4ea7abe_21 := review .alternative 5
theorem rule_a557d4ea7abe_21 (xs : List Item) :
    check_a557d4ea7abe_21 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_a557d4ea7abe_21 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_a557d4ea7abe_21 (List.replicate 5 .no) = .clear := by decide
example : check_a557d4ea7abe_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_a557d4ea7abe_21 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文
第五十一条　物业服务区域内禁止下列行为：
（一）损坏或者擅自改变房屋承重结构、主体结构；
（二）违法搭建建筑物、构筑物，违法挖掘地下空间，破坏或者擅自改变房屋外观；
（三）改变设计图纸确定的卫生间、厨房位置，将没有防水功能的房间或者阳台改为卫生间、厨房，或者将卫生间改在下层住户的客厅、厨房、卧室、书房的上方；
（四）擅自改变按照规划建设的公共建筑和公用设施设备用途；
（五）擅自占用、挖掘物业服务区域内道路、场地，损害业主共同利益；
（六）擅自利用物业公用部位、公用设施设备进行经营；
（七）高空抛物，堆放不符合安全标准的易燃、易爆、剧毒、放射性、腐蚀性物质的物品，排放有毒、有害、异味物质等；
（八）夜间（晚20时至晨8时）和午间（12时至14时）在交付使用的住宅楼进行产生噪声污染的装饰装修活动，或者发出严重干扰周围居民生活的环境噪声；
（九）损坏或者擅自停用消防设施和器材，占用、堵塞、封闭安全出口、消防通道、消防登高场地等消防场地；
（十）侵占公共绿地、毁坏绿化和绿化设施，或者在共用场地擅自种植；
（十一）违反规定倾倒垃圾、污水和抛掷杂物，焚烧垃圾；
（十二）违规饲养动物和家禽家畜，影响物业服务区域环境卫生和业主正常生活；
（十三）法律、法规和临时管理规约或者管理规约禁止的其他行为。
违反前款规定的，业主、物业使用人有权劝阻并通知业主委员会、物业服务企业；业主委员会、物业服务企业应当及时制止。制止无效的，物业服务企业、业主委员会应当在二十四小时内报告物业管理主管部门或者有关部门。
分项禁止 · 「物业服务区域内禁止下列行为：」
-/
def check_a557d4ea7abe_51 := review .prohibition 13
theorem rule_a557d4ea7abe_51 (xs : List Item) :
    check_a557d4ea7abe_51 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_a557d4ea7abe_51 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_a557d4ea7abe_51 (List.replicate 13 .no) = .clear := by decide
example : check_a557d4ea7abe_51 (List.replicate 13 .unknown) = .pending := by decide
example : check_a557d4ea7abe_51 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文
第二条　本条例适用于本市行政区域内城市建成区、经济开发区、工业园区，以及县级以上人民政府划定并公布的实行城市化管理的区域。
地域和事项 · 「本条例适用于本市行政区域内城市建成区、经济开发区、工业园区，以及县级以上人民政府划定并公布的实行城市化管理的区域。」
-/
def domain_8c7b31f3f7b5_2 : Domain := ⟨"江西省", "吉安市", "城市建成区、经济开发区、工业园区，以及县级以上人民政府划定并公布的实行城市化管理的区域", false⟩
def check_8c7b31f3f7b5_2 := route domain_8c7b31f3f7b5_2
theorem rule_8c7b31f3f7b5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8c7b31f3f7b5_2 p c fact other = .included ↔ territory domain_8c7b31f3f7b5_2 p c ∧
    fact domain_8c7b31f3f7b5_2.subject = .yes ∧ (domain_8c7b31f3f7b5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8c7b31f3f7b5_2 p c fact other
example : check_8c7b31f3f7b5_2 "江西省" "吉安市" (fun _ => .yes) .no = .included := by decide
example : check_8c7b31f3f7b5_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8c7b31f3f7b5_2 "江西省" "吉安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文
第二十一条　建设工程施工单位应当遵守下列规定：
（一）如实记录施工工地建筑垃圾和工程渣土运输情况，运营台账齐全；
（二）实行封闭施工，在施工工地设置围墙或者硬质密闭围挡，主要路段的设置高度不低于2.5米，次要路段的设置高度不低于1.8米，立面书写或者张贴公益广告占比面积不得少于百分之三十；
（三）施工现场内主要道路、物料堆放场地和出入口应当硬化，保持整洁、完好；
（四）设置车辆冲洗平台，配备高压喷淋冲洗设备，保持有效使用；
（五）合理设置排污设施，不得将渣土、泥浆等废弃物直接排入城市市政设施管网；
（六）工程竣工后，应当及时拆除临时建筑及施工设施，清理和平整土地，清理淤泥、污物。
暂时不能开工的建设用地，建设单位应当对裸露地面进行覆盖；超过三个月的，应当进行绿化、铺装或者遮盖。
分项义务 · 「建设工程施工单位应当遵守下列规定：」
-/
def check_8c7b31f3f7b5_21 := review .obligation 6
theorem rule_8c7b31f3f7b5_21 (xs : List Item) :
    check_8c7b31f3f7b5_21 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8c7b31f3f7b5_21 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8c7b31f3f7b5_21 (List.replicate 6 .yes) = .clear := by decide
example : check_8c7b31f3f7b5_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_8c7b31f3f7b5_21 (List.replicate 5 .no) = .wrongCount := by decide

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文
第三十五条　从事生活垃圾经营性清扫、收集、运输活动的企业应当遵守下列规定：
（一）按照环境卫生作业标准、作业规范在规定的时间内清扫、收运或者运输生活垃圾；
（二）将收集的生活垃圾运到市容和环境卫生主管部门确定的处置（消纳）场所；
（三）作业后及时对垃圾收集、处置设施进行保洁复位，清理作业场地，保持垃圾收集设施和周边环境的干净整洁。
分项义务 · 「从事生活垃圾经营性清扫、收集、运输活动的企业应当遵守下列规定：」
-/
def check_8c7b31f3f7b5_35 := review .obligation 3
theorem rule_8c7b31f3f7b5_35 (xs : List Item) :
    check_8c7b31f3f7b5_35 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_8c7b31f3f7b5_35 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_8c7b31f3f7b5_35 (List.replicate 3 .yes) = .clear := by decide
example : check_8c7b31f3f7b5_35 (List.replicate 3 .unknown) = .pending := by decide
example : check_8c7b31f3f7b5_35 (List.replicate 2 .no) = .wrongCount := by decide

end LocalLaw.Supplement
