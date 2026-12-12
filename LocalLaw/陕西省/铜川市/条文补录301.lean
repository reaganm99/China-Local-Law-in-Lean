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

/- 《铜川市野生鸟类保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28e6bb120221
原文
第四条　市、县（区）林业主管部门主管本行政区域内野生鸟类保护工作，履行下列职责：
（一）野生鸟类资源的调查、监测、评估，建立健全野生动物及其栖息地档案；
（二）野生鸟类疫源疫病的监测和防控；
（三）收容救护伤、病、受困和移交的野生鸟类，依法规范野生鸟类放生行为；
（四）野生鸟类保护宣传、培训；
（五）法律法规规定的其他职责。
公安机关负责依法查处非法猎捕、杀害、交易野生鸟类及其制品的违法犯罪行为。
市场监督管理主管部门负责监督管理集贸市场、花鸟市场及网络电商、社交媒体等线上线下经营主体的经营活动，查处非法交易、食用、利用野生鸟类及其制品的违法行为。
农业农村主管部门负责监督农田、果园、鱼塘等区域防鸟网、防雹网的规范使用，负责家禽与野生鸟类共患疫源疫病中家禽的监测和防控。
交通运输、邮政主管部门负责对携带、运输、邮寄野生鸟类及其制品行为的监督检查，对非法携带、运输、邮寄野生鸟类及其制品的行为予以制止，并报告林业主管部门。
其他有关部门依照各自的职责共同做好与野生鸟类保护有关的工作。
分项义务 · 「市、县（区）林业主管部门主管本行政区域内野生鸟类保护工作，履行下列职责：」
-/
def check_032095b10e67_4 := review .obligation 5
theorem rule_032095b10e67_4 (xs : List Item) :
    check_032095b10e67_4 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_032095b10e67_4 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_032095b10e67_4 (List.replicate 5 .yes) = .clear := by decide
example : check_032095b10e67_4 (List.replicate 5 .unknown) = .pending := by decide
example : check_032095b10e67_4 (List.replicate 4 .no) = .wrongCount := by decide

/- 《铜川市野生鸟类保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28e6bb120221
原文
第七条　禁止下列危害野生鸟类的行为：
（一）使用麻醉药、农药、弹弓、弓箭、弩、猎笼、拍笼等工具猎捕野生鸟类，法律另有规定的除外；
（二）以模仿鸟类声音、投喂食物以及使用高频声波等方式猎捕野生鸟类；
（三）实施人工投食、诱导拍摄、无人飞行器惊扰、驱赶以及在栖息地烧烤、露营、越野等干扰野生鸟类栖息、繁衍及迁徙的行为；
（四）侵占、破坏湿地、河流或者重要栖息地等野生鸟类原生境的行为；
（五）非法捡拾和掏取鸟蛋、破坏鸟巢、捕捉野生幼鸟；
（六）随意放生、丢弃鸟类；
（七）法律法规规定禁止的其他行为。
放生鸟类的，应当在县（区）林业主管部门评估指导下进行。
分项禁止 · 「禁止下列危害野生鸟类的行为：」
-/
def check_032095b10e67_7 := review .prohibition 7
theorem rule_032095b10e67_7 (xs : List Item) :
    check_032095b10e67_7 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_032095b10e67_7 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_032095b10e67_7 (List.replicate 7 .no) = .clear := by decide
example : check_032095b10e67_7 (List.replicate 7 .unknown) = .pending := by decide
example : check_032095b10e67_7 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《铜川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49809b73d66
原文
第四条　公安机关是养犬管理工作的主管部门，主要履行下列职责：
（一）负责养犬登记，植入电子标识等；
（二）捕杀狂犬、伤人犬，捕捉流浪犬；
（三）收容禁养犬、流浪犬；
（四）管理犬只收容留检场所；
（五）查处违反本条例规定的相关违法行为。
城市管理执法部门负责查处未即时清理犬只粪便、随意丢弃犬只尸体、占道经营犬只等影响市容环境卫生的相关违法行为。
农业农村部门负责犬只免疫、检疫、疫情处置、犬只尸体无害化处理等工作，依法实施动物诊疗许可。
发展改革、民政、财政、自然资源、住房和城乡建设、文化和旅游、卫生健康、市场监管、行政审批服务等部门按照各自职责，做好养犬管理相关工作。
分项义务 · 「公安机关是养犬管理工作的主管部门，主要履行下列职责：」
-/
def check_2ce4053916b3_4 := review .obligation 5
theorem rule_2ce4053916b3_4 (xs : List Item) :
    check_2ce4053916b3_4 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2ce4053916b3_4 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2ce4053916b3_4 (List.replicate 5 .yes) = .clear := by decide
example : check_2ce4053916b3_4 (List.replicate 5 .unknown) = .pending := by decide
example : check_2ce4053916b3_4 (List.replicate 4 .no) = .wrongCount := by decide

/- 《铜川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49809b73d66
原文
第十条　养犬人应当遵守下列规定：
（一）不得占用住宅小区楼顶（房顶）屋面、公共通道、楼道、地下室、车库、绿化带等公共区域和单位集体宿舍、开放式阳台以及城市绿地、道路等公共区域饲养犬只；
（二）采取有效措施防止犬吠、产生异味等；
（三）不得放任、驱使犬只恐吓、伤害他人；
（四）不得遗弃、虐待犬只；
（五）不得放任犬只自行出户；
（六）法律、法规的其他规定。
分项义务 · 「养犬人应当遵守下列规定：」
-/
def check_2ce4053916b3_10 := review .obligation 6
theorem rule_2ce4053916b3_10 (xs : List Item) :
    check_2ce4053916b3_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2ce4053916b3_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2ce4053916b3_10 (List.replicate 6 .yes) = .clear := by decide
example : check_2ce4053916b3_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_2ce4053916b3_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《铜川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49809b73d66
原文
第十二条　携犬出户应当遵守下列规定：
（一）佩戴犬牌并由完全民事行为能力人使用不超过1.5米的犬绳（链）牵领；遇到行人或者车辆提前收紧犬绳，主动避让，不得放任犬只在公共道路上活动，影响交通秩序和安全；
（二）携犬进入楼道、电梯及其他人员密集场所，应当避开出行高峰时间、采取怀抱、佩戴嘴套、装入犬袋或者犬笼等约束措施；
（三）不得在地下车库遛犬；
（四）即时清理犬只粪便；
（五）单位养犬的，应当圈养或者拴养，非因免疫、诊疗需要，禁止外出；
（六）法律、法规的其他规定。
分项义务 · 「携犬出户应当遵守下列规定：」
-/
def check_2ce4053916b3_12 := review .obligation 6
theorem rule_2ce4053916b3_12 (xs : List Item) :
    check_2ce4053916b3_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2ce4053916b3_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2ce4053916b3_12 (List.replicate 6 .yes) = .clear := by decide
example : check_2ce4053916b3_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_2ce4053916b3_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《铜川市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd656c2a13830
原文
第二条　本条例适用于本市行政区域内的大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内的大气污染防治及其监督管理活动。」
-/
def domain_4b13ea9cd0e2_2 : Domain := ⟨"陕西省", "铜川市", "的大气污染防治及其监督管理活动", false⟩
def check_4b13ea9cd0e2_2 := route domain_4b13ea9cd0e2_2
theorem rule_4b13ea9cd0e2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4b13ea9cd0e2_2 p c fact other = .included ↔ territory domain_4b13ea9cd0e2_2 p c ∧
    fact domain_4b13ea9cd0e2_2.subject = .yes ∧ (domain_4b13ea9cd0e2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4b13ea9cd0e2_2 p c fact other
example : check_4b13ea9cd0e2_2 "陕西省" "铜川市" (fun _ => .yes) .no = .included := by decide
example : check_4b13ea9cd0e2_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4b13ea9cd0e2_2 "陕西省" "铜川市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《铜川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_f20c5e627f87_2 : Domain := ⟨"陕西省", "铜川市", "的文明行为促进工作", false⟩
def check_f20c5e627f87_2 := route domain_f20c5e627f87_2
theorem rule_f20c5e627f87_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f20c5e627f87_2 p c fact other = .included ↔ territory domain_f20c5e627f87_2 p c ∧
    fact domain_f20c5e627f87_2.subject = .yes ∧ (domain_f20c5e627f87_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f20c5e627f87_2 p c fact other
example : check_f20c5e627f87_2 "陕西省" "铜川市" (fun _ => .yes) .no = .included := by decide
example : check_f20c5e627f87_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f20c5e627f87_2 "陕西省" "铜川市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《铜川市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348e3feb67dab
原文
第二条　本条例适用于本市行政区域内河道（包括人工水道、行洪区）的整治、保护、利用及其相关的管理活动。
地域和事项 · 「本条例适用于本市行政区域内河道（包括人工水道、行洪区）的整治、保护、利用及其相关的管理活动。」
-/
def domain_a8855950f0cf_2 : Domain := ⟨"陕西省", "铜川市", "河道（包括人工水道、行洪区）的整治、保护、利用及其相关的管理活动", false⟩
def check_a8855950f0cf_2 := route domain_a8855950f0cf_2
theorem rule_a8855950f0cf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a8855950f0cf_2 p c fact other = .included ↔ territory domain_a8855950f0cf_2 p c ∧
    fact domain_a8855950f0cf_2.subject = .yes ∧ (domain_a8855950f0cf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a8855950f0cf_2 p c fact other
example : check_a8855950f0cf_2 "陕西省" "铜川市" (fun _ => .yes) .no = .included := by decide
example : check_a8855950f0cf_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a8855950f0cf_2 "陕西省" "铜川市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《铜川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6478bd34be9
原文
第三条　本条例适用于本市行政区域内海绵城市的规划建设、运行维护和监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内海绵城市的规划建设、运行维护和监督管理活动。」
-/
def domain_68bf4bd9a833_3 : Domain := ⟨"陕西省", "铜川市", "海绵城市的规划建设、运行维护和监督管理活动", false⟩
def check_68bf4bd9a833_3 := route domain_68bf4bd9a833_3
theorem rule_68bf4bd9a833_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_68bf4bd9a833_3 p c fact other = .included ↔ territory domain_68bf4bd9a833_3 p c ∧
    fact domain_68bf4bd9a833_3.subject = .yes ∧ (domain_68bf4bd9a833_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_68bf4bd9a833_3 p c fact other
example : check_68bf4bd9a833_3 "陕西省" "铜川市" (fun _ => .yes) .no = .included := by decide
example : check_68bf4bd9a833_3 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_68bf4bd9a833_3 "陕西省" "铜川市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文
第二条　本市行政区域内生活垃圾的源头减量、分类投放、分类收集、分类运输、分类处理、资源化利用及其相关监督管理等活动，适用本条例。
地域和事项 · 「本市行政区域内生活垃圾的源头减量、分类投放、分类收集、分类运输、分类处理、资源化利用及其相关监督管理等活动，适用本条例。」
-/
def domain_b3e9e3a88205_2 : Domain := ⟨"陕西省", "铜川市", "生活垃圾的源头减量、分类投放、分类收集、分类运输、分类处理、资源化利用及其相关监督管理等活动", false⟩
def check_b3e9e3a88205_2 := route domain_b3e9e3a88205_2
theorem rule_b3e9e3a88205_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b3e9e3a88205_2 p c fact other = .included ↔ territory domain_b3e9e3a88205_2 p c ∧
    fact domain_b3e9e3a88205_2.subject = .yes ∧ (domain_b3e9e3a88205_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b3e9e3a88205_2 p c fact other
example : check_b3e9e3a88205_2 "陕西省" "铜川市" (fun _ => .yes) .no = .included := by decide
example : check_b3e9e3a88205_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b3e9e3a88205_2 "陕西省" "铜川市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《铜川市耀州窑陶瓷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a16154000d23ad
原文
第二条　本条例适用于本市行政区域内耀州窑陶瓷文化保护传承、产业创新发展等相关活动。
地域和事项 · 「本条例适用于本市行政区域内耀州窑陶瓷文化保护传承、产业创新发展等相关活动。」
-/
def domain_5f837c21fe33_2 : Domain := ⟨"陕西省", "铜川市", "耀州窑陶瓷文化保护传承、产业创新发展等相关活动", false⟩
def check_5f837c21fe33_2 := route domain_5f837c21fe33_2
theorem rule_5f837c21fe33_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5f837c21fe33_2 p c fact other = .included ↔ territory domain_5f837c21fe33_2 p c ∧
    fact domain_5f837c21fe33_2.subject = .yes ∧ (domain_5f837c21fe33_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5f837c21fe33_2 p c fact other
example : check_5f837c21fe33_2 "陕西省" "铜川市" (fun _ => .yes) .no = .included := by decide
example : check_5f837c21fe33_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5f837c21fe33_2 "陕西省" "铜川市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《铜川市耀州窑陶瓷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a16154000d23ad
原文
第十六条　文化和旅游主管部门负责耀州窑陶瓷文化旅游融合发展工作，履行下列职责：
（一）将耀州窑陶瓷文化纳入旅游发展规划，开发耀州窑陶瓷文化旅游线路、研学基地等；
（二）会同有关部门、机构对与耀州窑陶瓷文化有关的工业遗产、古窑遗址等活化利用；
（三）支持与耀州窑陶瓷文化有关的博物馆、非遗馆、园区和企业等开发具有历史人文与科普教育、生产流程体验、文创产品开发推广等功能的旅游项目；
（四）其他有利于耀州窑陶瓷文化旅游融合发展的工作。
分项义务 · 「文化和旅游主管部门负责耀州窑陶瓷文化旅游融合发展工作，履行下列职责：」
-/
def check_5f837c21fe33_16 := review .obligation 4
theorem rule_5f837c21fe33_16 (xs : List Item) :
    check_5f837c21fe33_16 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_5f837c21fe33_16 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_5f837c21fe33_16 (List.replicate 4 .yes) = .clear := by decide
example : check_5f837c21fe33_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_5f837c21fe33_16 (List.replicate 3 .no) = .wrongCount := by decide

/- 《铜川市耀州窑陶瓷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a16154000d23ad
原文
第十七条　工业和信息化主管部门负责耀州窑陶瓷产业集聚发展工作，履行下列职责：
（一）会同发展改革等部门引导陶瓷产业合理布局，推动完善产业链、供应链，形成各类陶瓷经营主体协同发展、上下游产业配套衔接的产业格局；
（二）会同科学技术等部门推动产业研发设计、创新孵化、中试验证、检验检测等公共服务体系建设，为耀州窑陶瓷产业发展提供专业服务和技术支撑；
（三）支持建立陶瓷产业联盟，会同市场监督管理等部门引导陶瓷经营主体制定原料、器型、色彩等团体标准；
（四）指导和支持共享研发设备、共享生产线建设；
（五）推动耀州窑陶瓷产业数字化发展，支持企业技术和智能化改造；
（六）促进耀州窑传统技艺与现代科技、时尚元素深度融合；
（七）其他有利于耀州窑陶瓷产业集聚发展的工作。
分项义务 · 「工业和信息化主管部门负责耀州窑陶瓷产业集聚发展工作，履行下列职责：」
-/
def check_5f837c21fe33_17 := review .obligation 7
theorem rule_5f837c21fe33_17 (xs : List Item) :
    check_5f837c21fe33_17 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_5f837c21fe33_17 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_5f837c21fe33_17 (List.replicate 7 .yes) = .clear := by decide
example : check_5f837c21fe33_17 (List.replicate 7 .unknown) = .pending := by decide
example : check_5f837c21fe33_17 (List.replicate 6 .no) = .wrongCount := by decide

/- 《铜川市耀州窑陶瓷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a16154000d23ad
原文
第十八条　人力资源和社会保障主管部门负责耀州窑陶瓷人才服务保障工作，履行下列职责：
（一）会同教育、工业和信息化等部门加强陶瓷领域技术技能人才队伍建设，推动耀州窑陶瓷人才培养体系建设；
（二）会同教育、科学技术等部门推动各类学校、科研机构与企业合作开展人才培养、技术创新；
（三）开展陶瓷相关职业技能等级认定，支持和推广特色劳务品牌建设与耀州窑陶瓷文化产业协同发展；
（四）举办耀州窑陶瓷技能大赛、设计大赛等活动；
（五）鼓励和支持从业人员参加国内外培训、交流、研修等活动；
（六）耀州窑陶瓷人才服务保障的其他工作。
分项义务 · 「人力资源和社会保障主管部门负责耀州窑陶瓷人才服务保障工作，履行下列职责：」
-/
def check_5f837c21fe33_18 := review .obligation 6
theorem rule_5f837c21fe33_18 (xs : List Item) :
    check_5f837c21fe33_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5f837c21fe33_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5f837c21fe33_18 (List.replicate 6 .yes) = .clear := by decide
example : check_5f837c21fe33_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_5f837c21fe33_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文
第十七条　照金革命旧址保护管理责任人应当履行下列责任：
（一）定期组织开展日常巡查，检查旧址本体的安全状况，排查安全、消防隐患；有必要的，应当开展持续的技术监测；
（二）做好旧址本体的日常养护；
（三）对保护标志和界碑进行必要的维护；
（四）定期更新记录档案，实施动态管理；
（五）根据需要组织开展旧址修缮、环境整治、陈列展示等项目；
（六）旧址对外开放的，组织做好必要的游客管理。
文物行政主管部门应当依法对照金革命旧址保护管理责任人进行指导和培训，帮助照金革命旧址保护管理责任人不断提高文物保护意识、提升文物保护能力。
分项义务 · 「照金革命旧址保护管理责任人应当履行下列责任：」
-/
def check_0b59817a509b_17 := review .obligation 6
theorem rule_0b59817a509b_17 (xs : List Item) :
    check_0b59817a509b_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_0b59817a509b_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_0b59817a509b_17 (List.replicate 6 .yes) = .clear := by decide
example : check_0b59817a509b_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_0b59817a509b_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文
第二十七条　在照金革命旧址举办陈列展览，应当遵守下列规定：
（一）主题和内容围绕弘扬照金精神、传承红色基因、培育和践行社会主义核心价值观；
（二）突出陈列展览地旧址文物特色；
（三）运用适当的展示方法，形式与内容和谐统一；
（四）法律、法规的其他有关规定。
照金革命旧址及相关纪念场馆的陈列展览说明和解说词应当按照程序进行审查，并根据最新研究成果及时完善补充，做到准确、完整、规范。
鼓励在照金革命旧址的陈列展览中适度运用现代科技手段，增强互动性、体验性。
分项义务 · 「在照金革命旧址举办陈列展览，应当遵守下列规定：」
-/
def check_0b59817a509b_27 := review .obligation 4
theorem rule_0b59817a509b_27 (xs : List Item) :
    check_0b59817a509b_27 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0b59817a509b_27 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0b59817a509b_27 (List.replicate 4 .yes) = .clear := by decide
example : check_0b59817a509b_27 (List.replicate 4 .unknown) = .pending := by decide
example : check_0b59817a509b_27 (List.replicate 3 .no) = .wrongCount := by decide

/- 《铜川市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28ea00490d39
原文
第二条　本条例适用于本市行政区域内饮用水水源地的保护及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内饮用水水源地的保护及其监督管理活动。」
-/
def domain_7cbd50ff406f_2 : Domain := ⟨"陕西省", "铜川市", "饮用水水源地的保护及其监督管理活动", false⟩
def check_7cbd50ff406f_2 := route domain_7cbd50ff406f_2
theorem rule_7cbd50ff406f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7cbd50ff406f_2 p c fact other = .included ↔ territory domain_7cbd50ff406f_2 p c ∧
    fact domain_7cbd50ff406f_2.subject = .yes ∧ (domain_7cbd50ff406f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7cbd50ff406f_2 p c fact other
example : check_7cbd50ff406f_2 "陕西省" "铜川市" (fun _ => .yes) .no = .included := by decide
example : check_7cbd50ff406f_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7cbd50ff406f_2 "陕西省" "铜川市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《铜川市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28ea00490d39
原文
第八条　有关行政主管部门应当履行下列职责：
（一）生态环境主管部门对饮用水水源地污染防治实施统一监督管理；会同水行政等部门按照相关规定对饮用水水质安全、水源水量、环境风险等情况进行定期评估，并将评估结果报告本级人民政府和上级生态环境、水行政等部门；对于因受污染达不到饮用水水源水质要求，经论证难以恢复饮用水功能的水源地，应当按照相关规定及时进行撤销和调整，并向社会公布；
（二）水行政主管部门对饮用水水资源实施统一管理和监督；负责水源地水源工程建设的监督管理和水源地水量的监测；推进饮用水应急水源、备用水源建设，保障供水安全；
（三）农业农村主管部门应当配合做好饮用水水源地农业面源污染防治工作；负责指导饮用水水源二级保护区、准保护区和分散式饮用水水源保护范围内种植户建立化肥施用台账，确定化肥合理用量；
（四）交通运输主管部门负责监督饮用水水源保护区内交通道路减速装置、防撞护栏、事故导流槽、应急池等设施的设置建设，并加强管理，定期巡查，发现问题及时处置；定期对穿越饮用水水源保护区的交通道路积尘杂物进行清理。
其他有关部门依照各自的职责共同做好与饮用水水源地保护有关的工作。
分项义务 · 「有关行政主管部门应当履行下列职责：」
-/
def check_7cbd50ff406f_8 := review .obligation 4
theorem rule_7cbd50ff406f_8 (xs : List Item) :
    check_7cbd50ff406f_8 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7cbd50ff406f_8 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7cbd50ff406f_8 (List.replicate 4 .yes) = .clear := by decide
example : check_7cbd50ff406f_8 (List.replicate 4 .unknown) = .pending := by decide
example : check_7cbd50ff406f_8 (List.replicate 3 .no) = .wrongCount := by decide

/- 《铜川市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16149da290480
原文
第二条　本条例适用于本市行政区域内魏长城的保护、管理、传承、利用等活动。
本条例所称魏长城，是指位于今宜君县区域内战国时期魏国修筑的长城遗存，包括墙体、烽火台、城址以及相关设施。
魏长城保护范围和建设控制地带，按照省人民政府公布的范围执行。
地域和事项 · 「本条例适用于本市行政区域内魏长城的保护、管理、传承、利用等活动。」
-/
def domain_81a53972a5c9_2 : Domain := ⟨"陕西省", "铜川市", "魏长城的保护、管理、传承、利用等活动", false⟩
def check_81a53972a5c9_2 := route domain_81a53972a5c9_2
theorem rule_81a53972a5c9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_81a53972a5c9_2 p c fact other = .included ↔ territory domain_81a53972a5c9_2 p c ∧
    fact domain_81a53972a5c9_2.subject = .yes ∧ (domain_81a53972a5c9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_81a53972a5c9_2 p c fact other
example : check_81a53972a5c9_2 "陕西省" "铜川市" (fun _ => .yes) .no = .included := by decide
example : check_81a53972a5c9_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_81a53972a5c9_2 "陕西省" "铜川市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
