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

/- 《丽江市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc163a17f5a72
原文
第六条　乡（镇）人民政府、街道办事处负责本辖区的乡村清洁，履行下列职责：
（一）制定和组织实施乡村清洁工作计划；
（二）组织开展垃圾清扫、收集、转运、处理和公厕管护，组织收集、处理被随意丢弃的死亡畜禽尸体并溯源；
（三）建立落实乡村清洁日和巡查、举报等制度；
（四）划分乡村清洁责任区并监督执行；
（五）维护和管理乡村清洁设施、设备；
（六）指导村（居）民委员会和辖区内有关单位开展乡村清洁工作；
（七）其他有关乡村清洁的事项。
分项义务 · 「乡（镇）人民政府、街道办事处负责本辖区的乡村清洁，履行下列职责：」
-/
def check_7f8750089561_6 := review .obligation 7
theorem rule_7f8750089561_6 (xs : List Item) :
    check_7f8750089561_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_7f8750089561_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_7f8750089561_6 (List.replicate 7 .yes) = .clear := by decide
example : check_7f8750089561_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_7f8750089561_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《丽江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
原文
第二十三条　管理责任人应当履行下列职责：
（一）建立生活垃圾分类投放日常管理制度，在显著位置公示管理制度以及投放指南、收运时间等；
（二）按照规定设置和管理生活垃圾分类收集容器，保持收集容器完好以及周边环境整洁；
（三）开展生活垃圾分类知识宣传，引导、指导、督促生活垃圾分类投放；
（四）对不符合分类投放要求或者翻拣、混合已分类投放的生活垃圾的行为予以劝告、制止；
（五）将分类投放的生活垃圾交付分类收集单位；
（六）发现分类收集、运输单位违反规定，将已经分类的生活垃圾混装混运的，要求其改正，拒不改正的，应当向所在地市容环境卫生行政主管部门报告。
分项义务 · 「管理责任人应当履行下列职责：」
-/
def check_8aaffd0a314c_23 := review .obligation 6
theorem rule_8aaffd0a314c_23 (xs : List Item) :
    check_8aaffd0a314c_23 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8aaffd0a314c_23 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8aaffd0a314c_23 (List.replicate 6 .yes) = .clear := by decide
example : check_8aaffd0a314c_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_8aaffd0a314c_23 (List.replicate 5 .no) = .wrongCount := by decide

/- 《丽江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
原文
第二十七条　从事生活垃圾经营性清扫、收集、运输的单位，应当遵守下列规定：
（一）按照环境卫生作业标准和作业规范，在规定的时间内及时清扫、收运生活垃圾；
（二）分类投放的生活垃圾不得混合收集、中转、运输；
（三）清扫、收运生活垃圾后，对生活垃圾收集设施及时保洁、复位，清理作业场地，保持生活垃圾收集设施和周边环境的干净整洁；
（四）用于收集、运输生活垃圾的车辆、船舶应当做到密闭、完好和整洁；
（五）运输过程中不得沿途丢弃、遗撒生活垃圾；
（六）法律、法规和规章中有关生活垃圾清扫、收集、运输的其他规定。
分项义务 · 「从事生活垃圾经营性清扫、收集、运输的单位，应当遵守下列规定：」
-/
def check_8aaffd0a314c_27 := review .obligation 6
theorem rule_8aaffd0a314c_27 (xs : List Item) :
    check_8aaffd0a314c_27 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8aaffd0a314c_27 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8aaffd0a314c_27 (List.replicate 6 .yes) = .clear := by decide
example : check_8aaffd0a314c_27 (List.replicate 6 .unknown) = .pending := by decide
example : check_8aaffd0a314c_27 (List.replicate 5 .no) = .wrongCount := by decide

/- 《丽江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
原文
第二十九条　从事生活垃圾经营性处置的单位，应当遵守下列规定：
（一）严格按照国家有关规定和技术标准处置生活垃圾；
（二）按照规定处理处置过程中产生的污水、废气、废渣、粉尘等，防止二次污染；
（三）按照市容环境卫生行政主管部门规定的时间和要求接收生活垃圾；
（四）按照要求配备生活垃圾处置设备、设施，保证设备、设施运行良好；
（五）保证生活垃圾处置站、场（厂）环境整洁；
（六）按照要求配备合格的管理人员及操作人员；
（七）对每日收运、进出场站、处置的生活垃圾进行计量，按照要求将统计数据和报表报送所在地市容环境卫生行政主管部门；
（八）按照要求进行水、气、土壤等环境影响监测，对生活垃圾处理设施的性能和环保指标进行检测、评价，向所在地生态环境部门报告检测、评价结果，依法公开污染排放数据；
（九）建立控制污染和应对设施故障、处置事故等突发事件的预案；
（十）法律、法规和规章中有关生活垃圾处置的其他规定。
鼓励处置单位配套建设相应的参观、宣传、科普设施，在规定的公众开放日接待社会公众参观、访问。
分项义务 · 「从事生活垃圾经营性处置的单位，应当遵守下列规定：」
-/
def check_8aaffd0a314c_29 := review .obligation 10
theorem rule_8aaffd0a314c_29 (xs : List Item) :
    check_8aaffd0a314c_29 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_8aaffd0a314c_29 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_8aaffd0a314c_29 (List.replicate 10 .yes) = .clear := by decide
example : check_8aaffd0a314c_29 (List.replicate 10 .unknown) = .pending := by decide
example : check_8aaffd0a314c_29 (List.replicate 9 .no) = .wrongCount := by decide

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文
第二十条　城市管线应当符合下列要求：
（一）设置规范，标识清晰，不得妨碍城市道路交通安全、影响城市道路整体景观；
（二）出现老化、脱落、断裂、损坏等，应当及时修复；
（三）各类管线工程资料应当移交住房城乡建设行政部门统一管理。
分项义务 · 「城市管线应当符合下列要求：」
-/
def check_66e083786c55_20 := review .obligation 3
theorem rule_66e083786c55_20 (xs : List Item) :
    check_66e083786c55_20 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_66e083786c55_20 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_66e083786c55_20 (List.replicate 3 .yes) = .clear := by decide
example : check_66e083786c55_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_66e083786c55_20 (List.replicate 2 .no) = .wrongCount := by decide

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文
第二十五条　县（区）人民政府在不影响城市交通和居民生活的前提下，可以划定临时设摊经营区域。
临时设摊经营区域的经营者应当遵守下列规定：
（一）按照规定的时间、地点、范围经营；
（二）按照规定配备经营设施和卫生设施；
（三）按照规定处理废弃物和污水，保持地面清洁，摆放有序；
（四）使用清洁能源。
分项义务 · 「临时设摊经营区域的经营者应当遵守下列规定：」
-/
def check_66e083786c55_25 := review .obligation 4
theorem rule_66e083786c55_25 (xs : List Item) :
    check_66e083786c55_25 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_66e083786c55_25 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_66e083786c55_25 (List.replicate 4 .yes) = .clear := by decide
example : check_66e083786c55_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_66e083786c55_25 (List.replicate 3 .no) = .wrongCount := by decide

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文
第三十三条　园林绿化应当符合下列要求：
（一）园林绿化工程的设计、建设符合相关规范，注重景观、文化、生态、遮阴、游憩、防灾等功能，兼顾城市区域功能和生物多样性；
（二）严格执行绿地系统规划，达到城市绿地建设的相应技术指标；
（三）行道树不得影响交通信号和路灯等设施的使用，不得妨碍道路交通安全；
（四）绿地内出现缺株应当及时进行补植；
（五）园林绿化建设应当因地制宜，坚持适地适树，优先选用本土树种，不得擅自挖取和移栽野生树木作为绿化苗木；
（六）园林绿化施工、养护作业产生的垃圾、渣土、树枝、落叶应当及时清理，不得随意焚烧；
（七）园林绿化应当配套绿地服务设施。
分项义务 · 「园林绿化应当符合下列要求：」
-/
def check_66e083786c55_33 := review .obligation 7
theorem rule_66e083786c55_33 (xs : List Item) :
    check_66e083786c55_33 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_66e083786c55_33 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_66e083786c55_33 (List.replicate 7 .yes) = .clear := by decide
example : check_66e083786c55_33 (List.replicate 7 .unknown) = .pending := by decide
example : check_66e083786c55_33 (List.replicate 6 .no) = .wrongCount := by decide

/- 《丽江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5
原文
第二条　本条例适用于本市行政区域内文明行为促进工作。
地域和事项 · 「本条例适用于本市行政区域内文明行为促进工作。」
-/
def domain_7e89b130f6b0_2 : Domain := ⟨"云南省", "丽江市", "文明行为促进工作", false⟩
def check_7e89b130f6b0_2 := route domain_7e89b130f6b0_2
theorem rule_7e89b130f6b0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7e89b130f6b0_2 p c fact other = .included ↔ territory domain_7e89b130f6b0_2 p c ∧
    fact domain_7e89b130f6b0_2.subject = .yes ∧ (domain_7e89b130f6b0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7e89b130f6b0_2 p c fact other
example : check_7e89b130f6b0_2 "云南省" "丽江市" (fun _ => .yes) .no = .included := by decide
example : check_7e89b130f6b0_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7e89b130f6b0_2 "云南省" "丽江市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《丽江市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3
原文
第二条　本市行政区域内涉及旅游的规划建设、资源保护与开发、旅游活动、经营服务和监督管理等，适用本条例。
地域和事项 · 「本市行政区域内涉及旅游的规划建设、资源保护与开发、旅游活动、经营服务和监督管理等，适用本条例。」
-/
def domain_d62a4ddcdbe3_2 : Domain := ⟨"云南省", "丽江市", "涉及旅游的规划建设、资源保护与开发、旅游活动、经营服务和监督管理等", false⟩
def check_d62a4ddcdbe3_2 := route domain_d62a4ddcdbe3_2
theorem rule_d62a4ddcdbe3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d62a4ddcdbe3_2 p c fact other = .included ↔ territory domain_d62a4ddcdbe3_2 p c ∧
    fact domain_d62a4ddcdbe3_2.subject = .yes ∧ (domain_d62a4ddcdbe3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d62a4ddcdbe3_2 p c fact other
example : check_d62a4ddcdbe3_2 "云南省" "丽江市" (fun _ => .yes) .no = .included := by decide
example : check_d62a4ddcdbe3_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d62a4ddcdbe3_2 "云南省" "丽江市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《丽江市漾弓江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198981dfd7b0bdc
原文
第二条　本条例适用于本市行政区域内漾弓江流域水生态环境保护、水污染防治等活动。
本条例所称漾弓江流域，是指漾弓江自发源地玉龙纳西族自治县（以下简称县）白沙镇至古城区（以下简称区）七河镇龙兴村出界口河段的干流及支流形成的集水区域，具体范围由市人民政府组织划定并向社会公布。
漾弓江流域内的自然保护区、集中式饮用水水源地等的保护管理活动，按照相关法律、法规的规定执行，重叠区域按照最严格的规定执行。
地域和事项 · 「本条例适用于本市行政区域内漾弓江流域水生态环境保护、水污染防治等活动。」
-/
def domain_05e1837b6982_2 : Domain := ⟨"云南省", "丽江市", "漾弓江流域水生态环境保护、水污染防治等活动", false⟩
def check_05e1837b6982_2 := route domain_05e1837b6982_2
theorem rule_05e1837b6982_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_05e1837b6982_2 p c fact other = .included ↔ territory domain_05e1837b6982_2 p c ∧
    fact domain_05e1837b6982_2.subject = .yes ∧ (domain_05e1837b6982_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_05e1837b6982_2 p c fact other
example : check_05e1837b6982_2 "云南省" "丽江市" (fun _ => .yes) .no = .included := by decide
example : check_05e1837b6982_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_05e1837b6982_2 "云南省" "丽江市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《丽江市漾弓江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198981dfd7b0bdc
原文
第七条　市、县（区）人民政府有关主管部门在漾弓江流域水生态环境保护工作中履行下列职责：
（一）生态环境主管部门负责漾弓江流域水污染防治的统一监督管理；
（二）住房城乡建设主管部门负责漾弓江流域城镇公共排水和污水处理设施建设、管理的监督指导；
（三）水行政主管部门负责漾弓江流域水资源、水域岸线保护和水工程安全的监督管理；
（四）农业农村主管部门负责漾弓江流域农业面源污染防治的指导、协调和服务；
（五）自然资源和规划主管部门负责按照各级各类国土空间规划对漾弓江流域国土空间保护和利用进行监督管理；
（六）发展改革、林草、文化和旅游、市场监管、工业和信息化、财政、教育体育、公安、交通运输、卫生健康、应急管理等部门按照各自职责分工，依法履行漾弓江流域水生态环境保护职责。
分项义务 · 「市、县（区）人民政府有关主管部门在漾弓江流域水生态环境保护工作中履行下列职责：」
-/
def check_05e1837b6982_7 := review .obligation 6
theorem rule_05e1837b6982_7 (xs : List Item) :
    check_05e1837b6982_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_05e1837b6982_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_05e1837b6982_7 (List.replicate 6 .yes) = .clear := by decide
example : check_05e1837b6982_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_05e1837b6982_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《丽江市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70
原文
第二条　本条例适用于本市行政区域内集中式饮用水水源地保护和管理活动。
本条例所称的集中式饮用水水源地，是指进入输水管网送到用户和具有一定取水规模（供水人口一般大于1000人）的在用、备用和规划水源地，包括地表水、地下水饮用水水源地。
地域和事项 · 「本条例适用于本市行政区域内集中式饮用水水源地保护和管理活动。」
-/
def domain_c3ea6ddcb00c_2 : Domain := ⟨"云南省", "丽江市", "集中式饮用水水源地保护和管理活动", false⟩
def check_c3ea6ddcb00c_2 := route domain_c3ea6ddcb00c_2
theorem rule_c3ea6ddcb00c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c3ea6ddcb00c_2 p c fact other = .included ↔ territory domain_c3ea6ddcb00c_2 p c ∧
    fact domain_c3ea6ddcb00c_2.subject = .yes ∧ (domain_c3ea6ddcb00c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c3ea6ddcb00c_2 p c fact other
example : check_c3ea6ddcb00c_2 "云南省" "丽江市" (fun _ => .yes) .no = .included := by decide
example : check_c3ea6ddcb00c_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c3ea6ddcb00c_2 "云南省" "丽江市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
