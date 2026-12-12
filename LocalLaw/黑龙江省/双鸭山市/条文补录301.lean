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

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文
第二十四条　任何单位和个人都应当保护市政公用设施，不得实施下列行为：
（一）在市政公用设施上刻画、涂写；
（二）侵占、拆毁、损坏市政公用设施；
（三）在市政公用设施范围内擅自摆摊、搭棚、盖房或者修建其他建（构）筑物，挖砂、取土、采石等方式损害市政公用设施安全。
分项禁止 · 「任何单位和个人都应当保护市政公用设施，不得实施下列行为：」
-/
def check_b51ae05c5074_24 := review .prohibition 3
theorem rule_b51ae05c5074_24 (xs : List Item) :
    check_b51ae05c5074_24 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_b51ae05c5074_24 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_b51ae05c5074_24 (List.replicate 3 .no) = .clear := by decide
example : check_b51ae05c5074_24 (List.replicate 3 .unknown) = .pending := by decide
example : check_b51ae05c5074_24 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文
第二十六条　环境噪声污染防治应当符合下列要求：
（一）在商业经营活动中使用空调器、排风扇、冷却塔等可能产生环境噪声污染的设备、设施的，其边界噪声不超过国家规定的环境噪声排放标准；
（二）禁止任何单位、个人在机关、医院、学校、住宅小区等噪声敏感建筑物集中区域内使用高音广播喇叭；
（三）二十二时至次日六时禁止在噪声敏感建筑物集中区域内从事产生环境噪声污染的建筑施工作业，但抢修、抢险作业要求或特殊需要必须连续作业并经有关部门批准的除外。
重大社会活动期间，市、县（区）人民政府可以对噪声排放采取临时性管制措施。
分项义务 · 「环境噪声污染防治应当符合下列要求：」
-/
def check_b51ae05c5074_26 := review .obligation 3
theorem rule_b51ae05c5074_26 (xs : List Item) :
    check_b51ae05c5074_26 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b51ae05c5074_26 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b51ae05c5074_26 (List.replicate 3 .yes) = .clear := by decide
example : check_b51ae05c5074_26 (List.replicate 3 .unknown) = .pending := by decide
example : check_b51ae05c5074_26 (List.replicate 2 .no) = .wrongCount := by decide

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文
第三十三条　城市建成区内饲养宠物应当遵守下列规定：
（一）不得在共用场地、公共场所和区域散养或者拴养犬只；
（二）不得携犬在禁止遛犬区域内活动；
（三）不得携犬乘坐公共汽车等公共交通工具，乘坐出租汽车的，应当征得驾驶人员同意，导盲犬除外；
（四）携犬到户外活动时应当及时清除排泄物；
禁止养犬区域、禁止遛犬区域，由市人民政府规定。
分项义务 · 「城市建成区内饲养宠物应当遵守下列规定：」
-/
def check_b51ae05c5074_33 := review .obligation 4
theorem rule_b51ae05c5074_33 (xs : List Item) :
    check_b51ae05c5074_33 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b51ae05c5074_33 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b51ae05c5074_33 (List.replicate 4 .yes) = .clear := by decide
example : check_b51ae05c5074_33 (List.replicate 4 .unknown) = .pending := by decide
example : check_b51ae05c5074_33 (List.replicate 3 .no) = .wrongCount := by decide

/- 《双鸭山市中心城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f40449f22a38
原文
第十四条　设置道路停车泊位应当符合下列要求：
（一）不影响行人、车辆通行；
（二）不得占用绿地和盲道；
（三）不得影响市政公用设施正常使用；
（四）符合区域道路停车总量控制要求；
（五）与区域停车需求情况、车辆通行条件和道路承载能力相适应；
（六）法律法规规定具备的其他情形。
分项义务 · 「设置道路停车泊位应当符合下列要求：」
-/
def check_f8e95ad0b481_14 := review .obligation 6
theorem rule_f8e95ad0b481_14 (xs : List Item) :
    check_f8e95ad0b481_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f8e95ad0b481_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f8e95ad0b481_14 (List.replicate 6 .yes) = .clear := by decide
example : check_f8e95ad0b481_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_f8e95ad0b481_14 (List.replicate 5 .no) = .wrongCount := by decide

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文
第四条　市物业行政主管部门组织实施本条例，负责本市行政区域内物业管理活动的监督管理工作，具体履行下列职责：
（一）制定物业管理相关政策和物业服务行业规范；
（二）建立物业服务诚信评价制度；
（三）建筑物及其附属设施的维修资金（以下简称维修资金）的监督管理工作；
（四）组织物业管理相关人员业务培训；
（五）指导和监督县（区）物业行政主管部门开展物业管理活动的监督管理工作；
（六）指导和监督本市物业服务行业协会开展行业自律和服务工作；
（七）调处重大物业管理矛盾纠纷；
（八）依法承担的其他职责。
分项义务 · 「市物业行政主管部门组织实施本条例，负责本市行政区域内物业管理活动的监督管理工作，具体履行下列职责：」
-/
def check_a18a1f7e6601_4 := review .obligation 8
theorem rule_a18a1f7e6601_4 (xs : List Item) :
    check_a18a1f7e6601_4 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_a18a1f7e6601_4 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_a18a1f7e6601_4 (List.replicate 8 .yes) = .clear := by decide
example : check_a18a1f7e6601_4 (List.replicate 8 .unknown) = .pending := by decide
example : check_a18a1f7e6601_4 (List.replicate 7 .no) = .wrongCount := by decide

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文
第五条　县（区）物业行政主管部门负责本行政区域内物业管理活动的监督管理工作，具体履行下列职责：
（一）监督管理前期物业服务招标投标、物业承接查验、维修资金交存和管理、使用等物业管理活动；
（二）物业管理区域、物业服务合同备案；
（三）开展物业服务企业及其项目负责人的信用信息征集、核查和监管；
（四）对物业企业的服务等级进行评定；
（五）组织本行政区域内物业管理相关人员业务培训；
（六）指导和监督街道办事处、乡镇人民政府开展物业管理相关工作；
（七）调处物业管理矛盾纠纷；
（八）依法承担的其他职责。
分项义务 · 「县（区）物业行政主管部门负责本行政区域内物业管理活动的监督管理工作，具体履行下列职责：」
-/
def check_a18a1f7e6601_5 := review .obligation 8
theorem rule_a18a1f7e6601_5 (xs : List Item) :
    check_a18a1f7e6601_5 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_a18a1f7e6601_5 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_a18a1f7e6601_5 (List.replicate 8 .yes) = .clear := by decide
example : check_a18a1f7e6601_5 (List.replicate 8 .unknown) = .pending := by decide
example : check_a18a1f7e6601_5 (List.replicate 7 .no) = .wrongCount := by decide

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文
第七条　街道办事处、乡镇人民政府应当指导、协调和监督辖区内物业管理活动，统筹推进社区建设、社区管理和物业管理，具体履行下列职责：
（一）指导和协助业主召开业主大会会议、选举业主委员会；
（二）指导和监督业主大会和业主委员会依法履行职责；
（三）组织业主表决、聘请专业物业服务企业或者其他管理人为老旧住宅小区提供基本物业服务；
（四）协助县（区）物业行政主管部门做好物业服务企业日常监管、物业承接查验备案、物业服务交接、物业服务企业及其项目负责人信用信息采集等工作；
（五）召集物业管理联席会议，协调解决应急维修等重大物业管理问题和调处物业管理矛盾纠纷；
（六）依法承担的其他职责。
居民委员会、村民委员会在街道办事处、乡镇人民政府的指导下开展与物业管理有关的具体工作。
分项义务 · 「街道办事处、乡镇人民政府应当指导、协调和监督辖区内物业管理活动，统筹推进社区建设、社区管理和物业管理，具体履行下列职责：」
-/
def check_a18a1f7e6601_7 := review .obligation 6
theorem rule_a18a1f7e6601_7 (xs : List Item) :
    check_a18a1f7e6601_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a18a1f7e6601_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a18a1f7e6601_7 (List.replicate 6 .yes) = .clear := by decide
example : check_a18a1f7e6601_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_a18a1f7e6601_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文
第十四条　业主委员会是业主大会的执行机构，对全体业主负责，接受业主监督，除履行法律法规规定的职责外，应当履行下列职责：
（一）执行业主大会会议的决定；
（二）协调、处理涉及物业管理的共同事务；
（三）监督物业管理区域内物业共用部位、共用设施设备的使用；
（四）督促物业服务人制定并实施突发公共卫生事件等突发事件应急预案；
（五）督促业主配合或者执行政府依法实施的应急处置措施和其他管理措施；
（六）依法维护业主合法权益；
（七）依照管理规约或者业主大会的决定对公共收益的收支情况进行管理，以业主大会或者业主委员会名义依照有关规定开立银行账户。
分项义务 · 「业主委员会是业主大会的执行机构，对全体业主负责，接受业主监督，除履行法律法规规定的职责外，应当履行下列职责：」
-/
def check_a18a1f7e6601_14 := review .obligation 7
theorem rule_a18a1f7e6601_14 (xs : List Item) :
    check_a18a1f7e6601_14 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_a18a1f7e6601_14 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_a18a1f7e6601_14 (List.replicate 7 .yes) = .clear := by decide
example : check_a18a1f7e6601_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_a18a1f7e6601_14 (List.replicate 6 .no) = .wrongCount := by decide

/- 《双鸭山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018ab1645efd5d08
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作及其相关活动。
本条例所称文明行为，是指遵守宪法和法律法规，坚持社会主义核心价值体系，符合社会主义道德要求，维护公序良俗、引领社会风尚、推动社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作及其相关活动。」
-/
def domain_bfd708fa97c9_2 : Domain := ⟨"黑龙江省", "双鸭山市", "的文明行为促进工作及其相关活动", false⟩
def check_bfd708fa97c9_2 := route domain_bfd708fa97c9_2
theorem rule_bfd708fa97c9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bfd708fa97c9_2 p c fact other = .included ↔ territory domain_bfd708fa97c9_2 p c ∧
    fact domain_bfd708fa97c9_2.subject = .yes ∧ (domain_bfd708fa97c9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bfd708fa97c9_2 p c fact other
example : check_bfd708fa97c9_2 "黑龙江省" "双鸭山市" (fun _ => .yes) .no = .included := by decide
example : check_bfd708fa97c9_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bfd708fa97c9_2 "黑龙江省" "双鸭山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《双鸭山市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9bce5a25a76
原文
第六条　市、县（区）人民政府有关部门应当履行下列职责：
（一）生态环境主管部门负责对本行政区域煤矸石污染环境防治工作实施统一监督管理；
（二）发展和改革主管部门负责推动本行政区域煤矸石综合利用产业发展，对符合条件的煤矸石综合利用项目争取政策性资金支持；
（三）工业和信息化主管部门负责组织推广减少煤矸石产生量和降低煤矸石危害性的生产工艺和设备，推广煤矸石综合利用技术、工艺、设备，组织开展煤矸石资源综合利用评价，配合推动煤矸石综合利用；
（四）自然资源主管部门负责对煤炭矿山开采生产的煤矸石在耕地上堆放的行为进行监督管理；
（五）煤炭生产安全主管部门负责组织煤炭行业新技术、新工艺、新装备的引进、推广和应用，督导煤矿企业遏制煤矸石新增量；
（六）交通运输主管部门负责对在公路上行驶的运输煤矸石造成污染的车辆实施监督管理；
（七）城市管理主管部门负责对在县级以上人民政府所在地城市规划区和其他实行城市化管理区域运输车辆造成煤矸石遗撒、泄漏污染道路的行为进行监督管理；
（八）林业和草原主管部门负责对在林地、湿地、草地上堆放煤矸石的行为进行监督管理。
分项义务 · 「市、县（区）人民政府有关部门应当履行下列职责：」
-/
def check_b9de4df9ca9e_6 := review .obligation 8
theorem rule_b9de4df9ca9e_6 (xs : List Item) :
    check_b9de4df9ca9e_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_b9de4df9ca9e_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_b9de4df9ca9e_6 (List.replicate 8 .yes) = .clear := by decide
example : check_b9de4df9ca9e_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_b9de4df9ca9e_6 (List.replicate 7 .no) = .wrongCount := by decide

/- 《双鸭山市赫哲族鱼皮技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a006a146d51a2
原文
第二条　本市行政区域内赫哲族鱼皮技艺的保护、传承、创新和发展等活动，适用本条例。
地域和事项 · 「本市行政区域内赫哲族鱼皮技艺的保护、传承、创新和发展等活动，适用本条例。」
-/
def domain_deaf38dfb11d_2 : Domain := ⟨"黑龙江省", "双鸭山市", "赫哲族鱼皮技艺的保护、传承、创新和发展等活动", false⟩
def check_deaf38dfb11d_2 := route domain_deaf38dfb11d_2
theorem rule_deaf38dfb11d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_deaf38dfb11d_2 p c fact other = .included ↔ territory domain_deaf38dfb11d_2 p c ∧
    fact domain_deaf38dfb11d_2.subject = .yes ∧ (domain_deaf38dfb11d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_deaf38dfb11d_2 p c fact other
example : check_deaf38dfb11d_2 "黑龙江省" "双鸭山市" (fun _ => .yes) .no = .included := by decide
example : check_deaf38dfb11d_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_deaf38dfb11d_2 "黑龙江省" "双鸭山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《双鸭山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185852b664116a5
原文
第十条　餐厨垃圾产生单位应当遵守下列规定：
（一）将餐厨垃圾交由取得特许经营权的企业收运，并签订收运合同；
（二）使用符合标准、有醒目标识的餐厨垃圾专用收集容器，保持专用收集容器功能完好、干净整洁；
（三）按照规定单独收集、密闭存放餐厨垃圾，不得将餐具、玻璃、塑料、废纸等其他垃圾混入餐厨垃圾中；
（四）不得随意倾倒、抛撒、堆放餐厨垃圾，不得将其直接排入公共排水设施、河道、公共厕所和其他生活垃圾收集设施；
（五）法律、法规的其他规定。
分项义务 · 「餐厨垃圾产生单位应当遵守下列规定：」
-/
def check_0a4ac5aa7591_10 := review .obligation 5
theorem rule_0a4ac5aa7591_10 (xs : List Item) :
    check_0a4ac5aa7591_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0a4ac5aa7591_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0a4ac5aa7591_10 (List.replicate 5 .yes) = .clear := by decide
example : check_0a4ac5aa7591_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_0a4ac5aa7591_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《双鸭山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185852b664116a5
原文
第十二条　餐厨垃圾处置单位应当遵守下列规定：
（一）按照要求配备餐厨垃圾处置设备、设施，保证设备、设施运行良好；
（二）按照国家有关规定和标准处置餐厨垃圾；
（三）遵守环境保护的有关规定，采取措施防止处置过程中产生的废水、废气、废渣、粉尘、噪声等造成二次污染；
（四）对餐厨垃圾进行资源化利用所生产的产品，应当符合国家规定的用途和相关质量标准；
（五）不得将餐厨垃圾交由未取得特许经营权的企业处置；
（六）法律、法规的其他规定。
分项义务 · 「餐厨垃圾处置单位应当遵守下列规定：」
-/
def check_0a4ac5aa7591_12 := review .obligation 6
theorem rule_0a4ac5aa7591_12 (xs : List Item) :
    check_0a4ac5aa7591_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_0a4ac5aa7591_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_0a4ac5aa7591_12 (List.replicate 6 .yes) = .clear := by decide
example : check_0a4ac5aa7591_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_0a4ac5aa7591_12 (List.replicate 5 .no) = .wrongCount := by decide

end LocalLaw.Supplement
