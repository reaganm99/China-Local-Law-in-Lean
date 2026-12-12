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

/- 《昌都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3
原文
第二条　本市行政区域内的文明行为促进及其相关工作，适用本条例。
本条例所称文明行为，是指以社会主义核心价值观为引领，遵守宪法和法律、法规规定，践行社会主义道德，维护公序良俗，引领文明风尚，加强民族团结，推动社会文明进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进及其相关工作，适用本条例。」
-/
def domain_e4ea37d0610d_2 : Domain := ⟨"西藏自治区", "昌都市", "的文明行为促进及其相关工作", false⟩
def check_e4ea37d0610d_2 := route domain_e4ea37d0610d_2
theorem rule_e4ea37d0610d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e4ea37d0610d_2 p c fact other = .included ↔ territory domain_e4ea37d0610d_2 p c ∧
    fact domain_e4ea37d0610d_2.subject = .yes ∧ (domain_e4ea37d0610d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e4ea37d0610d_2 p c fact other
example : check_e4ea37d0610d_2 "西藏自治区" "昌都市" (fun _ => .yes) .no = .included := by decide
example : check_e4ea37d0610d_2 "西藏自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e4ea37d0610d_2 "西藏自治区" "昌都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《昌都市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9
原文
第七条　河道采砂规划应当包括下列内容：
（一）河道演变分析，可利用砂石总量，以及砂石补给分析；
（二）可采区、禁采区，可采期、禁采期；
（三）采砂控制总量、年度采砂控制总量、开采范围、控制开采高程；
（四）开采作业方式，采砂船舶、设备，以及工具的种类、功率和控制数量；
（五）生产加工区堆砂场的控制数量以及布局；
（六）弃料处理、河道清理和修复要求；
（七）采砂影响分析评价；
（八）规划实施与管理；
（九）法律法规规定的其他内容。
分项义务 · 「河道采砂规划应当包括下列内容：」
-/
def check_0bb8b763f17f_7 := review .obligation 9
theorem rule_0bb8b763f17f_7 (xs : List Item) :
    check_0bb8b763f17f_7 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_0bb8b763f17f_7 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_0bb8b763f17f_7 (List.replicate 9 .yes) = .clear := by decide
example : check_0bb8b763f17f_7 (List.replicate 9 .unknown) = .pending := by decide
example : check_0bb8b763f17f_7 (List.replicate 8 .no) = .wrongCount := by decide

/- 《昌都市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9
原文
第十二条　市、县（区）人民政府水行政主管部门应当根据批准的河道采砂规划，制定年度采砂实施方案，经本级人民政府同意后予以公告，并向上一级人民政府水行政主管部门备案。
年度采砂实施方案应当包括下列内容：
（一）可采区基本情况，许可方式、许可期限；
（二）年度采砂控制总量，开采范围、控制开采高程；
（三）开采作业方式、船舶（机具）数量以及采砂设备种类、功率；
（四）临时堆砂点位置、面积、数量以及存放时限；
（五）河道清理、修复方案；
（六）开采区现场监管方案；
（七）其他需要明确的事项。
分项义务 · 「年度采砂实施方案应当包括下列内容：」
-/
def check_0bb8b763f17f_12 := review .obligation 7
theorem rule_0bb8b763f17f_12 (xs : List Item) :
    check_0bb8b763f17f_12 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_0bb8b763f17f_12 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_0bb8b763f17f_12 (List.replicate 7 .yes) = .clear := by decide
example : check_0bb8b763f17f_12 (List.replicate 7 .unknown) = .pending := by decide
example : check_0bb8b763f17f_12 (List.replicate 6 .no) = .wrongCount := by decide

/- 《昌都市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9
原文
第二十二条　从事河道采砂的单位和个人应当遵守下列规定：
（一）按照河道采砂许可的时间、地点、采砂控制量、开采范围、控制开采高程、开采作业方式以及采运设备数量、功率等进行开采；
（二）在采砂现场和采区边界设立明显标志；
（三）不得危及防洪安全、生态安全、水利工程设施安全和涉水工程安全；
（四）及时清运开采的砂石，不得在河道管理范围内擅自设置砂场、堆积砂石或者弃料；
（五）及时平整作业场地，修复河道；
（六）法律法规的其他规定。
分项义务 · 「从事河道采砂的单位和个人应当遵守下列规定：」
-/
def check_0bb8b763f17f_22 := review .obligation 6
theorem rule_0bb8b763f17f_22 (xs : List Item) :
    check_0bb8b763f17f_22 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_0bb8b763f17f_22 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_0bb8b763f17f_22 (List.replicate 6 .yes) = .clear := by decide
example : check_0bb8b763f17f_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_0bb8b763f17f_22 (List.replicate 5 .no) = .wrongCount := by decide

/- 《昌都市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784
原文
第十九条　红色资源保护责任人应当履行下列责任：
（一）做好红色资源的日常维护、修缮、修复；
（二）配合有关部门进行监督检查、宣传教育等工作；
（三）采取防火、防盗、防损坏等安全措施；
（四）发现重大安全隐患，立即采取相应抢救保护措施，并及时向有关部门或者乡镇人民政府、街道办事处报告；
（五）法律、法规规定的其他保护责任。
分项义务 · 「红色资源保护责任人应当履行下列责任：」
-/
def check_4524668c2df9_19 := review .obligation 5
theorem rule_4524668c2df9_19 (xs : List Item) :
    check_4524668c2df9_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_4524668c2df9_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_4524668c2df9_19 (List.replicate 5 .yes) = .clear := by decide
example : check_4524668c2df9_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_4524668c2df9_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《昌都市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f
原文
第二条　本条例适用于本市行政区域内饮用水水源地的保护及其监督管理活动。
本条例所称饮用水水源地，是指用于或者规划用于城乡居民生活饮用的取水水域和密切相关的陆域，包括饮用水地表水源地和饮用水地下水源地。
地域和事项 · 「本条例适用于本市行政区域内饮用水水源地的保护及其监督管理活动。」
-/
def domain_a12d7e6b2700_2 : Domain := ⟨"西藏自治区", "昌都市", "饮用水水源地的保护及其监督管理活动", false⟩
def check_a12d7e6b2700_2 := route domain_a12d7e6b2700_2
theorem rule_a12d7e6b2700_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a12d7e6b2700_2 p c fact other = .included ↔ territory domain_a12d7e6b2700_2 p c ∧
    fact domain_a12d7e6b2700_2.subject = .yes ∧ (domain_a12d7e6b2700_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a12d7e6b2700_2 p c fact other
example : check_a12d7e6b2700_2 "西藏自治区" "昌都市" (fun _ => .yes) .no = .included := by decide
example : check_a12d7e6b2700_2 "西藏自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a12d7e6b2700_2 "西藏自治区" "昌都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《昌都市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f
原文
第二十一条　在饮用水水源一级保护区内，除禁止本条例第十九条、第二十条规定的行为外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）从事网箱养殖、旅游、游泳、垂钓、餐饮、放养畜禽或者其他可能污染饮用水水体的活动；
（三）法律法规禁止的其他行为。
在饮用水水源一级保护区内，已建成的与供水设施和保护水源无关的建设项目，由市、县（区）人民政府责令拆除或者关闭。
分项禁止 · 「在饮用水水源一级保护区内，除禁止本条例第十九条、第二十条规定的行为外，还禁止下列行为：」
-/
def check_a12d7e6b2700_21 := review .prohibition 3
theorem rule_a12d7e6b2700_21 (xs : List Item) :
    check_a12d7e6b2700_21 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_a12d7e6b2700_21 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_a12d7e6b2700_21 (List.replicate 3 .no) = .clear := by decide
example : check_a12d7e6b2700_21 (List.replicate 3 .unknown) = .pending := by decide
example : check_a12d7e6b2700_21 (List.replicate 2 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
