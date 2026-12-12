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

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文
第二条　本市行政区域内城乡污水处理的规划，城乡污水处理设施的建设、运营、维护、保护，适用本条例。
本条例所称污水处理是指对城乡生产经营废水和生活污水进行收集、输送、净化、排放的活动，城乡污水处理设施是指城乡污水集中处理设施、污水管网以及相关附属设施。
地域和事项 · 「本市行政区域内城乡污水处理的规划，城乡污水处理设施的建设、运营、维护、保护，适用本条例。」
-/
def domain_fde7b61664bb_2 : Domain := ⟨"四川省", "巴中市", "城乡污水处理的规划，城乡污水处理设施的建设、运营、维护、保护", false⟩
def check_fde7b61664bb_2 := route domain_fde7b61664bb_2
theorem rule_fde7b61664bb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fde7b61664bb_2 p c fact other = .included ↔ territory domain_fde7b61664bb_2 p c ∧
    fact domain_fde7b61664bb_2.subject = .yes ∧ (domain_fde7b61664bb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fde7b61664bb_2 p c fact other
example : check_fde7b61664bb_2 "四川省" "巴中市" (fun _ => .yes) .no = .included := by decide
example : check_fde7b61664bb_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fde7b61664bb_2 "四川省" "巴中市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
原文
第十八条　在城市饮用水水源二级保护区内，除本条例第十八条禁止的行为外，还禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）填库、围库、拦截水库支流；
（四）从事经营性取土、采石（砂）等行为；
（五）修建墓地、丢弃及掩埋动物尸体；
（六）使用农药，丢弃农药、农药包装物，清洗施药器械；
（七）滥用化肥；
（八）网箱养殖，施肥养殖，滥用抗生素、激素类化学药品养殖和超标准养殖等污染饮用水水体的行为；
（九）建设畜禽养殖场、养殖小区；
（十）法律、法规规定的其他可能污染饮用水水源的行为。
已建成的排放污染物的建设项目，由市或者县级人民政府依法责令拆除或者关闭。
分项禁止 · 「在城市饮用水水源二级保护区内，除本条例第十八条禁止的行为外，还禁止下列行为：」
-/
def check_c5f5dd99b720_18 := review .prohibition 10
theorem rule_c5f5dd99b720_18 (xs : List Item) :
    check_c5f5dd99b720_18 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_c5f5dd99b720_18 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_c5f5dd99b720_18 (List.replicate 10 .no) = .clear := by decide
example : check_c5f5dd99b720_18 (List.replicate 10 .unknown) = .pending := by decide
example : check_c5f5dd99b720_18 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文
第二条　本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。
本条例所称扬尘污染，是指因建设工程施工、建（构）筑物拆除、物料堆放与运输、园林绿化与养护、道路养护与保洁、装饰装修、矿产资源开采与加工、预拌混凝土（砂浆）生产、工业生产等活动产生的颗粒物对大气环境造成的污染。
地域和事项 · 「本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。」
-/
def domain_8e7a61b3b04c_2 : Domain := ⟨"四川省", "巴中市", "扬尘污染防治及其监督管理活动", false⟩
def check_8e7a61b3b04c_2 := route domain_8e7a61b3b04c_2
theorem rule_8e7a61b3b04c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8e7a61b3b04c_2 p c fact other = .included ↔ territory domain_8e7a61b3b04c_2 p c ∧
    fact domain_8e7a61b3b04c_2.subject = .yes ∧ (domain_8e7a61b3b04c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8e7a61b3b04c_2 p c fact other
example : check_8e7a61b3b04c_2 "四川省" "巴中市" (fun _ => .yes) .no = .included := by decide
example : check_8e7a61b3b04c_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8e7a61b3b04c_2 "四川省" "巴中市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《巴中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173506a50a01db8
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
本条例所称文明行为，是指以社会主义核心价值观为引领，遵守宪法和法律、法规规定，践行社会主义道德，维护公序良俗、引领社会风尚、推动社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_fcefaa2f431f_2 : Domain := ⟨"四川省", "巴中市", "的文明行为促进工作", false⟩
def check_fcefaa2f431f_2 := route domain_fcefaa2f431f_2
theorem rule_fcefaa2f431f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fcefaa2f431f_2 p c fact other = .included ↔ territory domain_fcefaa2f431f_2 p c ∧
    fact domain_fcefaa2f431f_2.subject = .yes ∧ (domain_fcefaa2f431f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fcefaa2f431f_2 p c fact other
example : check_fcefaa2f431f_2 "四川省" "巴中市" (fun _ => .yes) .no = .included := by decide
example : check_fcefaa2f431f_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fcefaa2f431f_2 "四川省" "巴中市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《巴中市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047817a3e3731
原文
第九条　燃放烟花爆竹应当按照燃放说明规范、安全、文明燃放，不得有下列行为：
（一）在城镇居民集中居住区住宅的阳台、楼道燃放；
（二）在建筑物、构筑物内燃放或者从建筑物、构筑物向外燃放、抛掷烟花爆竹；
（三）向行人、车辆、航空器、建筑物、构筑物、公共绿地、地下管网、化粪池、沼气池以及其他公用设施抛掷烟花爆竹；
（四）妨碍行人、车辆、航空器安全通行；
（五）采用其他危害公共安全和人身、财产安全的方式燃放烟花爆竹。
烟花爆竹燃放结束后，应当立即熄灭燃放遗留的火种。
燃放A、B级和需要加工安装的C、D级专业燃放类烟花爆竹，应当由具有相应资质的人员进行燃放作业；无民事行为能力人或者限制民事行为能力人燃放烟花爆竹的，应当由监护人或者其他完全民事行为能力人陪同看护。
分项禁止 · 「燃放烟花爆竹应当按照燃放说明规范、安全、文明燃放，不得有下列行为：」
-/
def check_7226f18ca2a7_9 := review .prohibition 5
theorem rule_7226f18ca2a7_9 (xs : List Item) :
    check_7226f18ca2a7_9 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_7226f18ca2a7_9 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_7226f18ca2a7_9 (List.replicate 5 .no) = .clear := by decide
example : check_7226f18ca2a7_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_7226f18ca2a7_9 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文
第二条　本市行政区域内红军文物的保护、管理和利用，适用本条例。
地域和事项 · 「本市行政区域内红军文物的保护、管理和利用，适用本条例。」
-/
def domain_05d6aa0fa83f_2 : Domain := ⟨"四川省", "巴中市", "红军文物的保护、管理和利用", false⟩
def check_05d6aa0fa83f_2 := route domain_05d6aa0fa83f_2
theorem rule_05d6aa0fa83f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_05d6aa0fa83f_2 p c fact other = .included ↔ territory domain_05d6aa0fa83f_2 p c ∧
    fact domain_05d6aa0fa83f_2.subject = .yes ∧ (domain_05d6aa0fa83f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_05d6aa0fa83f_2 p c fact other
example : check_05d6aa0fa83f_2 "四川省" "巴中市" (fun _ => .yes) .no = .included := by decide
example : check_05d6aa0fa83f_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_05d6aa0fa83f_2 "四川省" "巴中市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文
第二十三条　红军文物保护管理责任人负责红军文物的修缮、保养及其安全管理。
红军文物保护责任人在红军文物的修缮、保养及其安全管理过程中应当遵守下列规定：
（一）不得改变红军文物原建筑立面、结构体系、色彩色调、基本平面布局和有特色的内部装饰等；
（二）不得损毁和擅自改建、添建或者拆除与红军文物相关的建筑物以及其他设施，确需进行改建、添建或者拆除的，应当依法报相关行政主管部门批准；
（三）不得擅自对红军文物进行装饰、装修，确需进行装饰、装修的，应当依法报市、县级人民政府文物行政主管部门批准；
（四）发现危害红军文物安全的险情时，立即采取有效救护措施并在二十四小时内向市、县级人民政府文物行政主管部门报告，按照文物行政主管部门的要求及时排除险情；
（五）法律法规的其他规定。
分项义务 · 「红军文物保护责任人在红军文物的修缮、保养及其安全管理过程中应当遵守下列规定：」
-/
def check_05d6aa0fa83f_23 := review .obligation 5
theorem rule_05d6aa0fa83f_23 (xs : List Item) :
    check_05d6aa0fa83f_23 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_05d6aa0fa83f_23 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_05d6aa0fa83f_23 (List.replicate 5 .yes) = .clear := by decide
example : check_05d6aa0fa83f_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_05d6aa0fa83f_23 (List.replicate 4 .no) = .wrongCount := by decide

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文
第二十五条　红军文物保护工程经费的承担应当遵守下列规定：
（一）国有红军文物保护单位的文物保护工程所需经费由使用人承担；经费不足的，使用人可以根据文物保护级别，向同级人民政府文物行政主管部门申请补助；
（二）非国有红军文物保护单位的文物保护工程所需经费由所有权人承担；所有权人确有困难的，可以根据文物保护级别，向同级人民政府文物行政主管部门申请补助，或者向有关社会组织、社会公益基金申请资助；
（三）非国有不可移动红军文物有损毁危险，其所有权人具备修缮能力而拒不依法履行修缮义务的，市、县级人民政府可以进行抢救性修缮，所需费用由所有权人承担；
（四）没有使用人的国有不可移动红军文物或者所有权人不明确的红军文物，由所在地县级人民政府文物行政主管部门承担文物保护工程经费。
分项义务 · 「红军文物保护工程经费的承担应当遵守下列规定：」
-/
def check_05d6aa0fa83f_25 := review .obligation 4
theorem rule_05d6aa0fa83f_25 (xs : List Item) :
    check_05d6aa0fa83f_25 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_05d6aa0fa83f_25 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_05d6aa0fa83f_25 (List.replicate 4 .yes) = .clear := by decide
example : check_05d6aa0fa83f_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_05d6aa0fa83f_25 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement
