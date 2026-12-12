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

/- 《阳江市公园绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2f8b9d85f37
原文
第二十八条　游客应当文明游园，爱护公园绿地的绿化和设施，遵守公园绿地管理规定。公园绿地内不得有下列行为：
（一）在建（构）筑物、园内其他设施和树木、山石等自然景物上乱涂写、乱刻划、乱张贴、乱搭挂的；
（二）敲钉、折枝、剥损树皮等损坏树木的；
（三）随意堆放杂物，随地吐痰、便溺，乱扔果皮、果核、烟头、口香糖、饮料罐、包装盒、塑料袋等废弃物的；
（四）不按垃圾分类规定投放垃圾的；
（五）损坏树木支架、栏杆、花基、座椅、园灯、建筑小品、垃圾箱、供排水等设施的；
（六）擅自搭建各类设施、建（构）筑物的；
（七）焚烧树枝树叶、垃圾及其他物质的；
（八）携带易燃、易爆或者其他危害公园绿地及公众安全的危险物品的；
（九）倾倒、排放有毒有害物质的；
（十）非法采石、取土的；
（十一）以水泥、沥青等硬化树穴的；
（十二）违反有关规范截除树木主干、去除树冠、破坏树木根系的；
（十三）其他破坏或者影响公园绿地绿化、设施和公共秩序的行为。
分项禁止 · 「公园绿地内不得有下列行为：」
-/
def check_556298360920_28 := review .prohibition 13
theorem rule_556298360920_28 (xs : List Item) :
    check_556298360920_28 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_556298360920_28 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_556298360920_28 (List.replicate 13 .no) = .clear := by decide
example : check_556298360920_28 (List.replicate 13 .unknown) = .pending := by decide
example : check_556298360920_28 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《阳江市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f2bd3a1f0e1d
原文
第十六条　收集、运输农村生活垃圾的单位应当遵守下列规定：
（一）按时收集、运输生活垃圾；
（二）不得将已分类投放的生活垃圾混合收集，不得将已分类收集的生活垃圾混合运输；
（三）使用密闭、具备分类收贮生活垃圾功能的作业车辆，或者按照分类后不同的生活垃圾类别分别配置相应的作业车辆；
（四）在作业车辆上标示明显的分类标识，并保持作业车辆功能完好、外观整洁；
（五）运输过程中不得沿途丢弃、遗撒生活垃圾以及滴漏污水；
（六）将分类垃圾分别运送至垃圾收集点、转运站或者相应的回收网点、处置场所；
（七）及时清扫作业场地，保持垃圾收集容器、垃圾收集点、转运站及周边环境干净整洁；
（八）法律、法规的其他有关规定。
分项义务 · 「收集、运输农村生活垃圾的单位应当遵守下列规定：」
-/
def check_aa080c3b1eb4_16 := review .obligation 8
theorem rule_aa080c3b1eb4_16 (xs : List Item) :
    check_aa080c3b1eb4_16 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_aa080c3b1eb4_16 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_aa080c3b1eb4_16 (List.replicate 8 .yes) = .clear := by decide
example : check_aa080c3b1eb4_16 (List.replicate 8 .unknown) = .pending := by decide
example : check_aa080c3b1eb4_16 (List.replicate 7 .no) = .wrongCount := by decide

/- 《阳江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e76c02800f8
原文
第二条　本条例适用于本市行政区域内扬尘污染防治及其监督管理。
本条例所称扬尘污染，是指建设工程施工、建（构）筑物拆除、预拌混凝土和砂浆生产、物料运输与堆放、矿产资源开采与加工、露天公共场所和道路保洁、养护绿化、农业生产等活动以及地面裸露产生粉尘颗粒物对大气环境造成的污染。
地域和事项 · 「本条例适用于本市行政区域内扬尘污染防治及其监督管理。」
-/
def domain_d72094e7abe1_2 : Domain := ⟨"广东省", "阳江市", "扬尘污染防治及其监督管理", false⟩
def check_d72094e7abe1_2 := route domain_d72094e7abe1_2
theorem rule_d72094e7abe1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d72094e7abe1_2 p c fact other = .included ↔ territory domain_d72094e7abe1_2 p c ∧
    fact domain_d72094e7abe1_2.subject = .yes ∧ (domain_d72094e7abe1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d72094e7abe1_2 p c fact other
example : check_d72094e7abe1_2 "广东省" "阳江市" (fun _ => .yes) .no = .included := by decide
example : check_d72094e7abe1_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d72094e7abe1_2 "广东省" "阳江市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《阳江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e76c02800f8
原文
第十四条　建设单位应当履行下列职责：
（一）依法进行环境影响评价的，在提交的建设项目环境影响评价文件中，应当包括扬尘污染的评估和防治措施；
（二）根据工程总量等因素，将扬尘污染防治经费列入工程造价，实行单列支付；
（三）在招标文件中要求投标人制定施工现场扬尘污染防治措施；
（四）在施工承包合同中明确施工单位的扬尘污染防治责任；
（五）将扬尘污染防治内容纳入工程监理合同；
（六）监督施工单位按照合同落实扬尘污染防治措施，监督监理单位按照合同落实扬尘污染防治监管责任；
（七）暂时不能开工的建设用地，对裸露地面进行覆盖；超过三个月不能开工建设的，进行临时绿化、铺装或遮盖；
（八）法律、法规规定的其他职责。
分项义务 · 「建设单位应当履行下列职责：」
-/
def check_d72094e7abe1_14 := review .obligation 8
theorem rule_d72094e7abe1_14 (xs : List Item) :
    check_d72094e7abe1_14 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_d72094e7abe1_14 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_d72094e7abe1_14 (List.replicate 8 .yes) = .clear := by decide
example : check_d72094e7abe1_14 (List.replicate 8 .unknown) = .pending := by decide
example : check_d72094e7abe1_14 (List.replicate 7 .no) = .wrongCount := by decide

/- 《阳江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e76c02800f8
原文
第十五条　施工单位应当履行下列职责：
（一）制定具体的扬尘污染防治实施方案，在方案中明确施工工地周围的保洁责任区，施工单位保洁责任区为施工工地围挡范围内，并按照方案落实各项扬尘污染防治措施；
（二）在施工工地出入口或者其他显著位置设置扬尘污染防治公示牌，公示扬尘污染防治措施、负责人、扬尘污染防治监督管理主管部门等信息，接受社会监督；
（三）建筑工程总承包单位依法将承包工程中的部分工程发包给具有相应资质条件的分包单位后，应对分包单位的扬尘污染防治工作负责，并与分包单位签订相关管理协议，督促分包单位落实各项扬尘污染防治措施；
（四）法律、法规规定的其他职责。
分项义务 · 「施工单位应当履行下列职责：」
-/
def check_d72094e7abe1_15 := review .obligation 4
theorem rule_d72094e7abe1_15 (xs : List Item) :
    check_d72094e7abe1_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d72094e7abe1_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d72094e7abe1_15 (List.replicate 4 .yes) = .clear := by decide
example : check_d72094e7abe1_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_d72094e7abe1_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《阳江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186df4d51457c2e
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作及相关活动。
本条例所称文明行为，是指遵守宪法和法律法规，践行社会主义核心价值观，符合社会主义道德要求，遵循公序良俗，推动社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作及相关活动。」
-/
def domain_f9df0532b0de_2 : Domain := ⟨"广东省", "阳江市", "的文明行为促进工作及相关活动", false⟩
def check_f9df0532b0de_2 := route domain_f9df0532b0de_2
theorem rule_f9df0532b0de_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f9df0532b0de_2 p c fact other = .included ↔ territory domain_f9df0532b0de_2 p c ∧
    fact domain_f9df0532b0de_2.subject = .yes ∧ (domain_f9df0532b0de_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f9df0532b0de_2 p c fact other
example : check_f9df0532b0de_2 "广东省" "阳江市" (fun _ => .yes) .no = .included := by decide
example : check_f9df0532b0de_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f9df0532b0de_2 "广东省" "阳江市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《阳江市春砂仁保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b5f7ea56951
原文
第二条　本条例适用于本市行政区域内春砂仁的保护、产业发展、文化传承以及监督管理等活动。
本条例所称春砂仁，是指在国家公告的地理标志产品产地范围内以阳春砂成熟果实为原料，采用特定工艺加工而成，具有独特品质的砂仁。
本条例所称阳春砂，是指在国家公告的地理标志产品产地范围内种植的一种姜科豆蔻属多年生常绿草本植物。
地域和事项 · 「本条例适用于本市行政区域内春砂仁的保护、产业发展、文化传承以及监督管理等活动。」
-/
def domain_d2e7cee29fa4_2 : Domain := ⟨"广东省", "阳江市", "春砂仁的保护、产业发展、文化传承以及监督管理等活动", false⟩
def check_d2e7cee29fa4_2 := route domain_d2e7cee29fa4_2
theorem rule_d2e7cee29fa4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d2e7cee29fa4_2 p c fact other = .included ↔ territory domain_d2e7cee29fa4_2 p c ∧
    fact domain_d2e7cee29fa4_2.subject = .yes ∧ (domain_d2e7cee29fa4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d2e7cee29fa4_2 p c fact other
example : check_d2e7cee29fa4_2 "广东省" "阳江市" (fun _ => .yes) .no = .included := by decide
example : check_d2e7cee29fa4_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d2e7cee29fa4_2 "广东省" "阳江市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《阳江市水产养殖尾水污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194ded876aa037b
原文
第二条　本规定适用于本市行政区域内池塘养殖、工厂化养殖等水产养殖方式的养殖尾水污染防治及其监督管理活动。
本规定所称水产养殖尾水，是指水产养殖过程中或者养殖结束后，由养殖池塘、工厂化养殖车间等向外环境排出的养殖水。
地域和事项 · 「本规定适用于本市行政区域内池塘养殖、工厂化养殖等水产养殖方式的养殖尾水污染防治及其监督管理活动。」
-/
def domain_9c88f3b46281_2 : Domain := ⟨"广东省", "阳江市", "池塘养殖、工厂化养殖等水产养殖方式的养殖尾水污染防治及其监督管理活动", false⟩
def check_9c88f3b46281_2 := route domain_9c88f3b46281_2
theorem rule_9c88f3b46281_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9c88f3b46281_2 p c fact other = .included ↔ territory domain_9c88f3b46281_2 p c ∧
    fact domain_9c88f3b46281_2.subject = .yes ∧ (domain_9c88f3b46281_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9c88f3b46281_2 p c fact other
example : check_9c88f3b46281_2 "广东省" "阳江市" (fun _ => .yes) .no = .included := by decide
example : check_9c88f3b46281_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9c88f3b46281_2 "广东省" "阳江市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《阳江市漠阳江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9212f8b6946
原文
第二条　本条例适用于本市行政区域内漠阳江流域的干流、支流、湖泊、水库、渠道等地表水体以及地下水体的水质保护。
本条例所称漠阳江流域是指漠阳江流经本市阳春市、江城区、阳东区干流及支流的集雨面积。具体的流域范围由市人民政府划定，并向社会公布。
地域和事项 · 「本条例适用于本市行政区域内漠阳江流域的干流、支流、湖泊、水库、渠道等地表水体以及地下水体的水质保护。」
-/
def domain_324fa73f4996_2 : Domain := ⟨"广东省", "阳江市", "漠阳江流域的干流、支流、湖泊、水库、渠道等地表水体以及地下水体的水质保护", false⟩
def check_324fa73f4996_2 := route domain_324fa73f4996_2
theorem rule_324fa73f4996_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_324fa73f4996_2 p c fact other = .included ↔ territory domain_324fa73f4996_2 p c ∧
    fact domain_324fa73f4996_2.subject = .yes ∧ (domain_324fa73f4996_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_324fa73f4996_2 p c fact other
example : check_324fa73f4996_2 "广东省" "阳江市" (fun _ => .yes) .no = .included := by decide
example : check_324fa73f4996_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_324fa73f4996_2 "广东省" "阳江市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《阳江市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a772eaf7e0a43
原文
第二条　本条例适用于本市行政区域内畜禽养殖场、养殖专业户、养殖散户的养殖污染防治及其监督管理活动。
本条例所称畜禽养殖污染，是指畜禽养殖产生的粪便、污水、恶臭气体、畜禽尸体等对生态环境造成的危害和破坏。
地域和事项 · 「本条例适用于本市行政区域内畜禽养殖场、养殖专业户、养殖散户的养殖污染防治及其监督管理活动。」
-/
def domain_7819ce498627_2 : Domain := ⟨"广东省", "阳江市", "畜禽养殖场、养殖专业户、养殖散户的养殖污染防治及其监督管理活动", false⟩
def check_7819ce498627_2 := route domain_7819ce498627_2
theorem rule_7819ce498627_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7819ce498627_2 p c fact other = .included ↔ territory domain_7819ce498627_2 p c ∧
    fact domain_7819ce498627_2.subject = .yes ∧ (domain_7819ce498627_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7819ce498627_2 p c fact other
example : check_7819ce498627_2 "广东省" "阳江市" (fun _ => .yes) .no = .included := by decide
example : check_7819ce498627_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7819ce498627_2 "广东省" "阳江市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
