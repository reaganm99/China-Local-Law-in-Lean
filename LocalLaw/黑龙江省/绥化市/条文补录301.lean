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

/- 《绥化市中小学校校园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
原文
第二条　本市行政区域内的普通小学、普通中学、中等职业学校和特殊教育学校等中小学校校园周边环境管理，适用本条例。
本条例所称的中小学校校园周边环境是指中小学校校园周边范围内与中小学生学习、成长、身心健康密切相关的自然和社会因素的总和。
地域和事项 · 「本市行政区域内的普通小学、普通中学、中等职业学校和特殊教育学校等中小学校校园周边环境管理，适用本条例。」
-/
def domain_3b7ebb80b7b3_2 : Domain := ⟨"黑龙江省", "绥化市", "的普通小学、普通中学、中等职业学校和特殊教育学校等中小学校校园周边环境管理", false⟩
def check_3b7ebb80b7b3_2 := route domain_3b7ebb80b7b3_2
theorem rule_3b7ebb80b7b3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3b7ebb80b7b3_2 p c fact other = .included ↔ territory domain_3b7ebb80b7b3_2 p c ∧
    fact domain_3b7ebb80b7b3_2.subject = .yes ∧ (domain_3b7ebb80b7b3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3b7ebb80b7b3_2 p c fact other
example : check_3b7ebb80b7b3_2 "黑龙江省" "绥化市" (fun _ => .yes) .no = .included := by decide
example : check_3b7ebb80b7b3_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3b7ebb80b7b3_2 "黑龙江省" "绥化市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《绥化市中小学校校园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
原文
第五条　县级以上人民政府教育行政部门依法履行下列职责：
（一）负责中小学校校园周边环境安全保障和风险防控联席会议日常工作；
（二）指导、监督中小学校建立健全校园周边安全管理制度以及突发事件、意外伤害应急处置机制；
（三）指导中小学校开展安全教育和应急演练，定期组织对中小学校负责人、安全保卫人员进行安全培训；
（四）依照《校车安全管理条例》履行校车安全管理的相关职责；
（五）法律、法规规定的其他工作职责。
自然资源、民政、体育、烟草专卖、住建、公安、交通运输、城市管理、生态环境、文化和旅游、卫生健康、市场监管等部门按照各自职责，做好与中小学校校园周边环境相关的监督管理工作。
分项义务 · 「县级以上人民政府教育行政部门依法履行下列职责：」
-/
def check_3b7ebb80b7b3_5 := review .obligation 5
theorem rule_3b7ebb80b7b3_5 (xs : List Item) :
    check_3b7ebb80b7b3_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3b7ebb80b7b3_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3b7ebb80b7b3_5 (List.replicate 5 .yes) = .clear := by decide
example : check_3b7ebb80b7b3_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_3b7ebb80b7b3_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《绥化市中小学校校园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
原文
第十六条　在中小学校校园周边一定范围内进行规划建设活动，应当遵守下列规定：
（一）中小学校校园边界任意一点向外沿直线延伸二百米范围内，不得新建车站、集贸市场等嘈杂场所；
（二）中小学校校园边界任意一点向外沿直线延伸一千米范围内，不得新建殡仪馆、污水处理厂、垃圾填埋场；
（三）不得进行其他可能影响学校教学秩序和安全的规划建设活动。
分项义务 · 「在中小学校校园周边一定范围内进行规划建设活动，应当遵守下列规定：」
-/
def check_3b7ebb80b7b3_16 := review .obligation 3
theorem rule_3b7ebb80b7b3_16 (xs : List Item) :
    check_3b7ebb80b7b3_16 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_3b7ebb80b7b3_16 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_3b7ebb80b7b3_16 (List.replicate 3 .yes) = .clear := by decide
example : check_3b7ebb80b7b3_16 (List.replicate 3 .unknown) = .pending := by decide
example : check_3b7ebb80b7b3_16 (List.replicate 2 .no) = .wrongCount := by decide

/- 《绥化市中小学校校园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
原文
第二十六条　公安机关交通管理部门、城市管理部门应当按照各自职责范围履行下列职责：
（一）在地处交通复杂路段的中小学校上下学时间，应当根据需要部署警力或者交通协管人员维护道路交通秩序，防止交通拥堵；
（二）依照有关法律、法规、规章、标准，在中小学校校园周边道路上设置利于保障交通安全和畅通的道路交通设施，包括交通信号灯、交通标志和标线、人行设施、分隔设施、停车设施、监控设施等；
（三）中小学校校园周边路段应当设置路灯；受条件限制的农村地区中小学校校园周边路段无法设置路灯的，应当在校园出入口设置反光或者发光交通设施。
分项义务 · 「公安机关交通管理部门、城市管理部门应当按照各自职责范围履行下列职责：」
-/
def check_3b7ebb80b7b3_26 := review .obligation 3
theorem rule_3b7ebb80b7b3_26 (xs : List Item) :
    check_3b7ebb80b7b3_26 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_3b7ebb80b7b3_26 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_3b7ebb80b7b3_26 (List.replicate 3 .yes) = .clear := by decide
example : check_3b7ebb80b7b3_26 (List.replicate 3 .unknown) = .pending := by decide
example : check_3b7ebb80b7b3_26 (List.replicate 2 .no) = .wrongCount := by decide

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文
第七十四条　适用地方性法规时，应当遵循下列原则：
（一）下位法与上位法规定不一致的，适用上位法的规定；
（二）特别规定与一般规定不一致的，适用特别规定；
（三）新的规定与旧的规定不一致的，适用新的规定；
（四）不溯及既往，但为了更好地保护公民、法人和其他组织的权利和利益而作的特别规定除外。
分项义务 · 「适用地方性法规时，应当遵循下列原则：」
-/
def check_6afa2c987780_74 := review .obligation 4
theorem rule_6afa2c987780_74 (xs : List Item) :
    check_6afa2c987780_74 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_6afa2c987780_74 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_6afa2c987780_74 (List.replicate 4 .yes) = .clear := by decide
example : check_6afa2c987780_74 (List.replicate 4 .unknown) = .pending := by decide
example : check_6afa2c987780_74 (List.replicate 3 .no) = .wrongCount := by decide

/- 《绥化市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682749d2a00163
原文
第二条　本条例适用于本市行政区域内城市公园的规划、建设、保护和管理。
地域和事项 · 「本条例适用于本市行政区域内城市公园的规划、建设、保护和管理。」
-/
def domain_e1337683b5ad_2 : Domain := ⟨"黑龙江省", "绥化市", "城市公园的规划、建设、保护和管理", false⟩
def check_e1337683b5ad_2 := route domain_e1337683b5ad_2
theorem rule_e1337683b5ad_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e1337683b5ad_2 p c fact other = .included ↔ territory domain_e1337683b5ad_2 p c ∧
    fact domain_e1337683b5ad_2.subject = .yes ∧ (domain_e1337683b5ad_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e1337683b5ad_2 p c fact other
example : check_e1337683b5ad_2 "黑龙江省" "绥化市" (fun _ => .yes) .no = .included := by decide
example : check_e1337683b5ad_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e1337683b5ad_2 "黑龙江省" "绥化市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《绥化市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682749d2a00163
原文
第十三条　城市公园管理单位应当履行下列职责：
（一）建立健全城市公园管理制度；
（二）制定城市公园突发事件应急预案和防灾避难预案；
（三）维护和管理城市公园设备、设施和绿化景观，制止破坏城市公园设施、景观等行为；
（四）做好安全管理、卫生保洁，维护城市公园的游览秩序；
（五）管理和规范城市公园游憩健身、文化娱乐及商业配套服务等活动；
（六）其他应当履行的职责。
分项义务 · 「城市公园管理单位应当履行下列职责：」
-/
def check_e1337683b5ad_13 := review .obligation 6
theorem rule_e1337683b5ad_13 (xs : List Item) :
    check_e1337683b5ad_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e1337683b5ad_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e1337683b5ad_13 (List.replicate 6 .yes) = .clear := by decide
example : check_e1337683b5ad_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_e1337683b5ad_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《绥化市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682749d2a00163
原文
第二十六条　城市公园内禁止下列行为：
（一）攀爬树木，翻越栏杆（围墙）、绿篱，随地吐痰、便溺，乱扔餐盒、食品袋、果皮、纸屑、口香糖等垃圾；
（二）在非吸烟区吸烟、禁火区使用明火；
（三）在非指定区域游泳、滑冰（雪）、垂钓、烧烤、露营、宿营；
（四）在非宗教场所进行宗教活动；
（五）在非体育运动场地进行轮滑、打陀螺、甩鞭子、放风筝等体育活动；
（六）乱涂写、乱刻画、乱喷涂，随意悬挂、张贴、散发广告品等；
（七）携带管制刀具、易燃易爆和危险品入园，燃放烟花爆竹、孔明灯、热气球、打弹弓等危险活动；
（八）携带犬类(盲人携带的导盲犬除外)或者其他具有攻击性的宠物以及可能对游人造成伤害、惊吓的动物入园；
（九）采石取土，损毁花草树木，损坏园内各类设备设施；
（十）放牧畜禽，捕捉伤害动物或者在非投喂区投喂动物等；
（十一）倾倒、抛洒废弃物或者排放污水、废水、废气、烟尘等；
（十二）其他违反法律、法规规定和公序良俗的行为或者活动。
分项禁止 · 「城市公园内禁止下列行为：」
-/
def check_e1337683b5ad_26 := review .prohibition 12
theorem rule_e1337683b5ad_26 (xs : List Item) :
    check_e1337683b5ad_26 xs = .prohibited ↔ xs.length = 12 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 12 xs
example : check_e1337683b5ad_26 (.yes :: List.replicate 11 .unknown) = .prohibited := by decide
example : check_e1337683b5ad_26 (List.replicate 12 .no) = .clear := by decide
example : check_e1337683b5ad_26 (List.replicate 12 .unknown) = .pending := by decide
example : check_e1337683b5ad_26 (List.replicate 11 .yes) = .wrongCount := by decide

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文
第二条　本条例适用于本市行政区域内市、县（市、区）城市建成区和其他实行城市化管理的区域。
地域和事项 · 「本条例适用于本市行政区域内市、县（市、区）城市建成区和其他实行城市化管理的区域。」
-/
def domain_210b5451dcb0_2 : Domain := ⟨"黑龙江省", "绥化市", "市、县（市、区）城市建成区和其他实行城市化管理的区域", false⟩
def check_210b5451dcb0_2 := route domain_210b5451dcb0_2
theorem rule_210b5451dcb0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_210b5451dcb0_2 p c fact other = .included ↔ territory domain_210b5451dcb0_2 p c ∧
    fact domain_210b5451dcb0_2.subject = .yes ∧ (domain_210b5451dcb0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_210b5451dcb0_2 p c fact other
example : check_210b5451dcb0_2 "黑龙江省" "绥化市" (fun _ => .yes) .no = .included := by decide
example : check_210b5451dcb0_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_210b5451dcb0_2 "黑龙江省" "绥化市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文
第九条　市容和环境卫生责任人应当履行下列职责：
（一）保持责任区容貌整洁，无乱设摊、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放物品等行为，保持责任区地面、建（构）筑物外立面完好整洁，保持绿地清洁；
（二）保持责任区环境卫生清洁，无焚烧等行为引起的烟尘污染，无暴露垃圾、粪便、污水、污迹、渣土和其他杂物；
（三）保持市政设施、环境卫生、景观、健身（休闲）等公共设施完好，并与周围环境相协调；
（四）法律、法规规定的其他职责。
责任区内道路冰雪的清除、堆放和处置，依照《黑龙江省城市清除冰雪条例》执行。《黑龙江省城市清除冰雪条例》没有规定的，由本条例确定的责任人负责清除和堆放，由市容环境主管部门负责组织运输和处置。
城市市容和环境卫生责任人对责任区内违反城市市容和环境卫生管理规定行为的，应当予以口头劝阻、制止；劝阻、制止无效的，应当及时向市容环境主管部门以及相关部门投诉或者举报。
分项义务 · 「市容和环境卫生责任人应当履行下列职责：」
-/
def check_210b5451dcb0_9 := review .obligation 4
theorem rule_210b5451dcb0_9 (xs : List Item) :
    check_210b5451dcb0_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_210b5451dcb0_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_210b5451dcb0_9 (List.replicate 4 .yes) = .clear := by decide
example : check_210b5451dcb0_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_210b5451dcb0_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文
第二十一条　设置户外牌匾、广告应当符合下列规定：
（一）应当按照批准的时限、外形尺寸、材质及景观效果图制作设置，并安装牢固；
（二）商业街路的广告和营业场所的牌匾应当按照审批规范设置亮化设施，并按时开关灯饰；
（三）车载广告色彩和画面应当简洁明快、整洁美观，不得设置于前后风挡和车窗玻璃上，不得使用反光材料，不得影响车辆识别和乘坐；
（四）设置牌匾应当一店一匾，多面临街的单位和一处场所有多个单位的除外。
分项义务 · 「设置户外牌匾、广告应当符合下列规定：」
-/
def check_210b5451dcb0_21 := review .obligation 4
theorem rule_210b5451dcb0_21 (xs : List Item) :
    check_210b5451dcb0_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_210b5451dcb0_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_210b5451dcb0_21 (List.replicate 4 .yes) = .clear := by decide
example : check_210b5451dcb0_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_210b5451dcb0_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文
第二十五条　任何单位和个人都应当保护城市照明设施，不得实施下列行为：
（一）在城市照明设施上刻划、涂污；
（二）擅自在城市照明设施上张贴、悬挂、设置宣传品、广告；
（三）擅自在城市照明设施上架设线缆、安置其它设施或者接用电源；
（四）擅自迁移、拆除、利用城市景观照明设施；
（五）其他可能影响城市照明设施正常运行的行为。
分项禁止 · 「任何单位和个人都应当保护城市照明设施，不得实施下列行为：」
-/
def check_210b5451dcb0_25 := review .prohibition 5
theorem rule_210b5451dcb0_25 (xs : List Item) :
    check_210b5451dcb0_25 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_210b5451dcb0_25 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_210b5451dcb0_25 (List.replicate 5 .no) = .clear := by decide
example : check_210b5451dcb0_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_210b5451dcb0_25 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《绥化市小型农田水利设施建设与管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9d148ef4e6f
原文
第二条　本市行政区域内小型农田水利设施的规划、建设、管理、保护等活动，适用本条例。
本条例所称小型农田水利设施，是指以保障农田灌溉排水、调控分配农业水资源以及防治农田旱、涝、渍和盐碱灾害为目的，在农田及其周边布设的小型蓄水池、塘坝、灌溉渠、退水渠、桥涵、泵站以及喷灌、微灌、管道输水灌溉、渠道防渗输水灌溉、机井、水质监测、用水计量等设施的总称。
地域和事项 · 「本市行政区域内小型农田水利设施的规划、建设、管理、保护等活动，适用本条例。」
-/
def domain_eb61a839c594_2 : Domain := ⟨"黑龙江省", "绥化市", "小型农田水利设施的规划、建设、管理、保护等活动", false⟩
def check_eb61a839c594_2 := route domain_eb61a839c594_2
theorem rule_eb61a839c594_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eb61a839c594_2 p c fact other = .included ↔ territory domain_eb61a839c594_2 p c ∧
    fact domain_eb61a839c594_2.subject = .yes ∧ (domain_eb61a839c594_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_eb61a839c594_2 p c fact other
example : check_eb61a839c594_2 "黑龙江省" "绥化市" (fun _ => .yes) .no = .included := by decide
example : check_eb61a839c594_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eb61a839c594_2 "黑龙江省" "绥化市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《绥化市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
原文
第三十三条　经营性公共停车场的管理人应当遵守下列规定：
（一）在经营场所显著位置设置统一标价牌，标明停车服务收费定价主体、收费标准、计费方式、收费依据、投诉举报电话等信息；
（二）制定车辆停放、安全保障、消防等管理制度；
（三）确保照明、排水、消防、监控等设施的正常运行，保持场内交通标志和标线的清晰准确、醒目和完好；
（四）根据实际需要配备相应的管理人员，维护停车秩序；
（五）在按照标准设置的停车位数量范围内接受车辆停放，无正当理由不得拒绝提供车辆停放服务；
（六）法律法规的其他相关规定。
分项义务 · 「经营性公共停车场的管理人应当遵守下列规定：」
-/
def check_ccd3b0747a7a_33 := review .obligation 6
theorem rule_ccd3b0747a7a_33 (xs : List Item) :
    check_ccd3b0747a7a_33 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ccd3b0747a7a_33 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ccd3b0747a7a_33 (List.replicate 6 .yes) = .clear := by decide
example : check_ccd3b0747a7a_33 (List.replicate 6 .unknown) = .pending := by decide
example : check_ccd3b0747a7a_33 (List.replicate 5 .no) = .wrongCount := by decide

/- 《绥化市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201770536ead5080c
原文
第二十条　餐厨废弃物产生单位应当遵守下列规定：
（一）将餐厨废弃物单独投放于专用收集容器内，密闭储存，不得混入餐具、玻璃、废纸、塑料等其他废弃物；
（二）与取得餐厨废弃物收集、运输、处置特许经营权的单位签订餐厨废弃物收集、运输、处置协议，并按照协议约定将餐厨废弃物交由具备相应资质条件的单位；
（三）不得将餐厨废弃物随意倾倒、堆放，或者排放到公共污水管道、公共厕所和其他生活垃圾收集设施以及湖泊、水库、河道等场所。
分项义务 · 「餐厨废弃物产生单位应当遵守下列规定：」
-/
def check_da97ba154304_20 := review .obligation 3
theorem rule_da97ba154304_20 (xs : List Item) :
    check_da97ba154304_20 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_da97ba154304_20 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_da97ba154304_20 (List.replicate 3 .yes) = .clear := by decide
example : check_da97ba154304_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_da97ba154304_20 (List.replicate 2 .no) = .wrongCount := by decide

/- 《绥化市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201770536ead5080c
原文
第二十一条　餐厨废弃物收集、运输单位应当遵守下列规定：
（一）按照餐厨废弃物收集、运输协议约定的时间和频次收集、运输餐厨废弃物；
（二）使用安装卫星定位装置、喷涂标识的专用密闭车辆收集、运输餐厨废弃物，并保持车辆和车上设施完好、整洁；
（三）不得将餐厨废弃物与其他生活废弃物混合收集；不得在运输过程中散落、滴漏；不得随意改变倾倒地点；
（四）不得将收集、运输的餐厨废弃物交由不具备相应资质条件的单位或者个人处置；
（五）每季度末向所在地市容环境卫生主管部门报送收集、运输台账汇总信息。
分项义务 · 「餐厨废弃物收集、运输单位应当遵守下列规定：」
-/
def check_da97ba154304_21 := review .obligation 5
theorem rule_da97ba154304_21 (xs : List Item) :
    check_da97ba154304_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_da97ba154304_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_da97ba154304_21 (List.replicate 5 .yes) = .clear := by decide
example : check_da97ba154304_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_da97ba154304_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《绥化市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201770536ead5080c
原文
第三十二条　市容环境卫生主管部门和其他负有餐厨废弃物管理职责的部门及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员依照有关法律、法规和相关规定追究行政责任：
（一）未依法作出餐厨废弃物经营性收集、运输、处置行政许可或者办理批准文件的；
（二）应当依法公开餐厨废弃物管理信息而未公开的；
（三）篡改、伪造或者指使篡改、伪造监测数据的；
（四）发现违法行为或者接到违法行为的举报后不予查处的；
（五）对餐厨废弃物违法利用引发食品安全案件，应当移送公安机关立案侦查而不移送的；
（六）对移送立案侦查的案件应当接收而不接收的；
（七）有其他滥用职权、玩忽职守、徇私舞弊等违法行为的。
依照本条例规定应当作出行政处罚决定而未作出的，上级主管部门可以直接作出行政处罚决定。
列举情形之一 · 「市容环境卫生主管部门和其他负有餐厨废弃物管理职责的部门及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员依照有关法律、法规和相关规定追究行政责任：」
-/
def check_da97ba154304_32 := review .alternative 7
theorem rule_da97ba154304_32 (xs : List Item) :
    check_da97ba154304_32 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_da97ba154304_32 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_da97ba154304_32 (List.replicate 7 .no) = .clear := by decide
example : check_da97ba154304_32 (List.replicate 7 .unknown) = .pending := by decide
example : check_da97ba154304_32 (List.replicate 6 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
