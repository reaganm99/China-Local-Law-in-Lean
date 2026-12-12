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

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文
第七十三条　有下列情形之一的，市人民代表大会常务委员会应当组织对地方性法规进行清理：
（一）全国人民代表大会常务委员会、国务院和省人民代表大会常务委员会明确要求进行清理的；
（二）法律、行政法规和省地方性法规制定、修改或者废止后，地方性法规与其不一致的；
（三）因经济社会发展、重大政策调整，地方性法规存在明显不适应的；
（四）地方性法规之间对同一事项规定不一致或者不协调的；
（五）其他需要进行清理的情形。
对现行有效的地方性法规进行清理，可以采用集中修改或者废止的方式，对多件地方性法规一并提出修改案或者废止案。
法规清理具体工作由市人民代表大会常务委员会法制工作机构负责实施。
列举情形之一 · 「有下列情形之一的，市人民代表大会常务委员会应当组织对地方性法规进行清理：」
-/
def check_4aa6790e2e10_73 := review .alternative 5
theorem rule_4aa6790e2e10_73 (xs : List Item) :
    check_4aa6790e2e10_73 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_4aa6790e2e10_73 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_4aa6790e2e10_73 (List.replicate 5 .no) = .clear := by decide
example : check_4aa6790e2e10_73 (List.replicate 5 .unknown) = .pending := by decide
example : check_4aa6790e2e10_73 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《辽阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164833b538a0185
原文
第二条　在本市行政区域内的各级机关和有关部门、单位及其工作人员履行优化营商环境职责，适用本条例。
地域和事项 · 「在本市行政区域内的各级机关和有关部门、单位及其工作人员履行优化营商环境职责，适用本条例。」
-/
def domain_f0533ce8fba7_2 : Domain := ⟨"辽宁省", "辽阳市", "的各级机关和有关部门、单位及其工作人员履行优化营商环境职责", false⟩
def check_f0533ce8fba7_2 := route domain_f0533ce8fba7_2
theorem rule_f0533ce8fba7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f0533ce8fba7_2 p c fact other = .included ↔ territory domain_f0533ce8fba7_2 p c ∧
    fact domain_f0533ce8fba7_2.subject = .yes ∧ (domain_f0533ce8fba7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f0533ce8fba7_2 p c fact other
example : check_f0533ce8fba7_2 "辽宁省" "辽阳市" (fun _ => .yes) .no = .included := by decide
example : check_f0533ce8fba7_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f0533ce8fba7_2 "辽宁省" "辽阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
原文
第二条　在本市行政区域内历史文化名城的保护、规划和利用等有关活动，适用本条例。
地域和事项 · 「在本市行政区域内历史文化名城的保护、规划和利用等有关活动，适用本条例。」
-/
def domain_645ab9e87136_2 : Domain := ⟨"辽宁省", "辽阳市", "历史文化名城的保护、规划和利用等有关活动", false⟩
def check_645ab9e87136_2 := route domain_645ab9e87136_2
theorem rule_645ab9e87136_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_645ab9e87136_2 p c fact other = .included ↔ territory domain_645ab9e87136_2 p c ∧
    fact domain_645ab9e87136_2.subject = .yes ∧ (domain_645ab9e87136_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_645ab9e87136_2 p c fact other
example : check_645ab9e87136_2 "辽宁省" "辽阳市" (fun _ => .yes) .no = .included := by decide
example : check_645ab9e87136_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_645ab9e87136_2 "辽宁省" "辽阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文
第十三条　经批准后的控制性详细规划具有法定效力。有下列情形之一的，组织编制机关可
对控制性详细规划进行修改：
（一）因上位的城乡总体规划发生变化，对用地布局和功能产生重大影响的；
（二）实施国家或者省、市、县（市）重点建设项目需要修改的；
（三）实施基础设施、公共服务设施和防灾救灾工程等民生工程建设需要修改的；
（四）法律、法规规定的其他情形。
修改控制性详细规划应当按照下列程序进行：
1.  组织编制机关应当对控制性详细规划修改的必要性进行专题论证；
2.  组织编制机关应当采用多种方式征求规划地段内利害关系人的意见，必要时应当组织听证；
3.  组织编制机关提出修改控制性详细规划的建议，并向原审批机关提出专题报告，经原审批机关同意后，方可组织编制修改方案；
4.  修改后应当按法定程序报送审批。报批材料中应当附具规划地段内利害关系人意见及处理结果。
控制性详细规划修改涉及城市、镇总体规划的强制性内容的，应当先修改城市、镇总体规划。
列举情形之一 · 「有下列情形之一的，组织编制机关可对控制性详细规划进行修改：」
-/
def check_bfe44ea86808_13 := review .alternative 4
theorem rule_bfe44ea86808_13 (xs : List Item) :
    check_bfe44ea86808_13 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_bfe44ea86808_13 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_bfe44ea86808_13 (List.replicate 4 .no) = .clear := by decide
example : check_bfe44ea86808_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_bfe44ea86808_13 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《辽阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd935ea377eb5
原文
第二条　本条例适用于本市行政区域内的学前教育。
本条例所称学前教育，是指对三周岁以上学龄前儿童实施的保育和教育。
本条例所称幼儿园，是指对三周岁以上学龄前儿童实施保育和教育的学前教育机构。
地域和事项 · 「本条例适用于本市行政区域内的学前教育。」
-/
def domain_fc7537a5f477_2 : Domain := ⟨"辽宁省", "辽阳市", "的学前教育", false⟩
def check_fc7537a5f477_2 := route domain_fc7537a5f477_2
theorem rule_fc7537a5f477_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fc7537a5f477_2 p c fact other = .included ↔ territory domain_fc7537a5f477_2 p c ∧
    fact domain_fc7537a5f477_2.subject = .yes ∧ (domain_fc7537a5f477_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fc7537a5f477_2 p c fact other
example : check_fc7537a5f477_2 "辽宁省" "辽阳市" (fun _ => .yes) .no = .included := by decide
example : check_fc7537a5f477_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fc7537a5f477_2 "辽宁省" "辽阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b48490083
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_94b247d91894_2 : Domain := ⟨"辽宁省", "辽阳市", "的文明行为促进工作", false⟩
def check_94b247d91894_2 := route domain_94b247d91894_2
theorem rule_94b247d91894_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_94b247d91894_2 p c fact other = .included ↔ territory domain_94b247d91894_2 p c ∧
    fact domain_94b247d91894_2.subject = .yes ∧ (domain_94b247d91894_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_94b247d91894_2 p c fact other
example : check_94b247d91894_2 "辽宁省" "辽阳市" (fun _ => .yes) .no = .included := by decide
example : check_94b247d91894_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_94b247d91894_2 "辽宁省" "辽阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽阳市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818196d399360196f25fad1e10f9
原文
第二条　本市行政区域内有关促进旅游发展的规划与产业引导、服务保障、市场规范等活动，以及对旅游经营活动的监督管理，适用本条例。
地域和事项 · 「本市行政区域内有关促进旅游发展的规划与产业引导、服务保障、市场规范等活动，以及对旅游经营活动的监督管理，适用本条例。」
-/
def domain_a1555adecda5_2 : Domain := ⟨"辽宁省", "辽阳市", "有关促进旅游发展的规划与产业引导、服务保障、市场规范等活动，以及对旅游经营活动的监督管理", false⟩
def check_a1555adecda5_2 := route domain_a1555adecda5_2
theorem rule_a1555adecda5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a1555adecda5_2 p c fact other = .included ↔ territory domain_a1555adecda5_2 p c ∧
    fact domain_a1555adecda5_2.subject = .yes ∧ (domain_a1555adecda5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a1555adecda5_2 p c fact other
example : check_a1555adecda5_2 "辽宁省" "辽阳市" (fun _ => .yes) .no = .included := by decide
example : check_a1555adecda5_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a1555adecda5_2 "辽宁省" "辽阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽阳市汤河水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba84de4a71056
原文
第九条　在准保护区内，禁止下列行为：
（一）新建、扩建小型造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼汞、炼油、电镀、农药、石棉、水泥、玻璃、钢铁、火电以及其他严重污染水环境的生产项目，改建增加排污量的建设项目；
（二）在水域内清洗装载过有毒有害物品的车辆、船舶、机械和容器等；
（三）超过国家或者省规定的污染物排放标准和总量控制指标排放水污染物；
（四）新设采矿权和商业性探矿权；
（五）设置易溶性、有毒有害废弃物暂存和转运站；
（六）破坏水源涵养林、护岸林等与水源保护相关植被的活动；
（七）法律、法规规定的其他可能污染准保护区内水源的活动。
已建成的对水体污染严重的建设项目，由县级以上人民政府组织制定迁出方案并逐步实施。
分项禁止 · 「在准保护区内，禁止下列行为：」
-/
def check_474d8c5b5e06_9 := review .prohibition 7
theorem rule_474d8c5b5e06_9 (xs : List Item) :
    check_474d8c5b5e06_9 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_474d8c5b5e06_9 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_474d8c5b5e06_9 (List.replicate 7 .no) = .clear := by decide
example : check_474d8c5b5e06_9 (List.replicate 7 .unknown) = .pending := by decide
example : check_474d8c5b5e06_9 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《辽阳市汤河水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba84de4a71056
原文
第十条　在二级保护区内，除准保护区内禁止的行为外，禁止下列行为：
（一）新建、改建、扩建排放污染物的建设项目；
（二）设置排污口；
（三）在耕地、林地上施用高毒、高残留农药；
（四）使用含磷洗涤用品；
（五）建设畜禽养殖场、养殖小区；
（六）倾倒、堆放、贮存危险化学品、工业固体废弃物和其他有毒、有害废弃物；
（七）设立装卸垃圾、油类及其他有毒有害物品的码头；
（八）处置城镇生活垃圾；
（九）未采取防渗漏措施设置生活垃圾转运站；
（十）法律、法规规定的其他可能污染二级保护区内水源的活动。
已建成的排放污染物的建设项目，由县级以上人民政府责令拆除或者关闭。
分项禁止 · 「在二级保护区内，除准保护区内禁止的行为外，禁止下列行为：」
-/
def check_474d8c5b5e06_10 := review .prohibition 10
theorem rule_474d8c5b5e06_10 (xs : List Item) :
    check_474d8c5b5e06_10 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_474d8c5b5e06_10 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_474d8c5b5e06_10 (List.replicate 10 .no) = .clear := by decide
example : check_474d8c5b5e06_10 (List.replicate 10 .unknown) = .pending := by decide
example : check_474d8c5b5e06_10 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《辽阳市汤河水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba84de4a71056
原文
第十一条　在一级保护区内，除准保护区、二级保护区内禁止的行为外，禁止下列行为：
（一）新建、扩建、改建与供水设施和保护水源无关的建设项目；
（二）向水体排放污染物；
（三）可能造成水体污染的船舶通行以及设置码头；
（四）从事旅游、游泳、垂钓、露营、野炊、烧烤和其他可能污染饮用水水体活动；
（五）使用化肥、农药；
（六）网箱养殖、水面围网养殖等活动；
（七）堆放垃圾、粪便和其他可能污染水源的废弃物；
（八）采石、挖砂、取土；
（九）设置油库、加油站和加气站；
（十）建立墓地和掩埋动物尸体；
（十一）新增农业种植和经济林；
（十二）法律、法规规定的其他可能污染一级保护区内水源的活动。
已建成的与供水设施和保护水源无关的建设项目，由县级以上人民政府责令拆除或者关闭。
分项禁止 · 「在一级保护区内，除准保护区、二级保护区内禁止的行为外，禁止下列行为：」
-/
def check_474d8c5b5e06_11 := review .prohibition 12
theorem rule_474d8c5b5e06_11 (xs : List Item) :
    check_474d8c5b5e06_11 xs = .prohibited ↔ xs.length = 12 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 12 xs
example : check_474d8c5b5e06_11 (.yes :: List.replicate 11 .unknown) = .prohibited := by decide
example : check_474d8c5b5e06_11 (List.replicate 12 .no) = .clear := by decide
example : check_474d8c5b5e06_11 (List.replicate 12 .unknown) = .pending := by decide
example : check_474d8c5b5e06_11 (List.replicate 11 .yes) = .wrongCount := by decide

/- 《辽阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
原文
第二条　在本市行政区域内生活垃圾的源头减量、分类投放、分类收集、分类运输、分类处置、资源化利用及相关设施的规划建设的监督管理等活动，适用本条例。
地域和事项 · 「在本市行政区域内生活垃圾的源头减量、分类投放、分类收集、分类运输、分类处置、资源化利用及相关设施的规划建设的监督管理等活动，适用本条例。」
-/
def domain_83e6d764a761_2 : Domain := ⟨"辽宁省", "辽阳市", "生活垃圾的源头减量、分类投放、分类收集、分类运输、分类处置、资源化利用及相关设施的规划建设的监督管理等活动", false⟩
def check_83e6d764a761_2 := route domain_83e6d764a761_2
theorem rule_83e6d764a761_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_83e6d764a761_2 p c fact other = .included ↔ territory domain_83e6d764a761_2 p c ∧
    fact domain_83e6d764a761_2.subject = .yes ∧ (domain_83e6d764a761_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_83e6d764a761_2 p c fact other
example : check_83e6d764a761_2 "辽宁省" "辽阳市" (fun _ => .yes) .no = .included := by decide
example : check_83e6d764a761_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_83e6d764a761_2 "辽宁省" "辽阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
原文
第二十九条　生活垃圾分类收集、运输单位应当遵守下列规定：
（一）根据收集、运输的生活垃圾种类，配备符合生活垃圾分类运输要求和标准的运输车辆、收集工具及作业人员；
（二）收集、运输生活垃圾应及时清理收集容器、作业场地，保持容器和场地整洁，不得对路面、水面等公共场所造成污染；
（三）将生活垃圾按照规定的时间、地点、线路分类收集、运输至符合规定的转运设施或者处置场所，禁止在收集、运输过程中对生活垃圾随意倾倒、抛撒、堆放、焚烧及沿途丢弃、遗撒；
（四）对收集、运输生活垃圾的作业车辆应当涂装分类标识，保持密闭、完好，并按照规定定期进行清洁与消毒；
（五）建立生活垃圾收集、运输台账，记录收集、运输生活垃圾的时间、来源、种类、数量、去向等情况，并报送住房和城乡建设部门备案；
（六）法律、法规规定的生活垃圾分类收集、运输的其他规定。
分项义务 · 「生活垃圾分类收集、运输单位应当遵守下列规定：」
-/
def check_83e6d764a761_29 := review .obligation 6
theorem rule_83e6d764a761_29 (xs : List Item) :
    check_83e6d764a761_29 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_83e6d764a761_29 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_83e6d764a761_29 (List.replicate 6 .yes) = .clear := by decide
example : check_83e6d764a761_29 (List.replicate 6 .unknown) = .pending := by decide
example : check_83e6d764a761_29 (List.replicate 5 .no) = .wrongCount := by decide

/- 《辽阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
原文
第三十一条　生活垃圾处置单位处置生活垃圾应当遵守下列规定：
（一）按照国家有关规定和技术标准配备生活垃圾处置设备、设施及管理、作业人员，分类处置生活垃圾；
（二）严格按照国家技术操作规范和污染控制标准处置生活垃圾，及时对处置过程中产生的废水、废气、废渣等进行无害化处理；
（三）建立生活垃圾分类处置台账，记录处置生活垃圾的数量等相关信息、数据，并报送住房和城乡建设部门；
（四）按照生活垃圾分类标准接收收集、运输单位交付的生活垃圾，不得无故拒绝接收；
（五）法律、法规规定的生活垃圾分类处置的其他规定。
分项义务 · 「生活垃圾处置单位处置生活垃圾应当遵守下列规定：」
-/
def check_83e6d764a761_31 := review .obligation 5
theorem rule_83e6d764a761_31 (xs : List Item) :
    check_83e6d764a761_31 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_83e6d764a761_31 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_83e6d764a761_31 (List.replicate 5 .yes) = .clear := by decide
example : check_83e6d764a761_31 (List.replicate 5 .unknown) = .pending := by decide
example : check_83e6d764a761_31 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement
