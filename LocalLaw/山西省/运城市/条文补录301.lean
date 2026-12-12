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

/- 《运城市伍姓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f53bd85a84fef
原文
第二条　本条例适用于本市行政区域内伍姓湖的保护管理和开发利用等活动。
地域和事项 · 「本条例适用于本市行政区域内伍姓湖的保护管理和开发利用等活动。」
-/
def domain_20af533136c1_2 : Domain := ⟨"山西省", "运城市", "伍姓湖的保护管理和开发利用等活动", false⟩
def check_20af533136c1_2 := route domain_20af533136c1_2
theorem rule_20af533136c1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_20af533136c1_2 p c fact other = .included ↔ territory domain_20af533136c1_2 p c ∧
    fact domain_20af533136c1_2.subject = .yes ∧ (domain_20af533136c1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_20af533136c1_2 p c fact other
example : check_20af533136c1_2 "山西省" "运城市" (fun _ => .yes) .no = .included := by decide
example : check_20af533136c1_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_20af533136c1_2 "山西省" "运城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《运城市农村环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef
原文
第二条　本办法适用于本市行政区域内的集镇、村庄、河道和城乡结合部有关垃圾、厕所粪污、畜禽粪污、生活污水和村容村貌等方面事项的管理。
地域和事项 · 「本办法适用于本市行政区域内的集镇、村庄、河道和城乡结合部有关垃圾、厕所粪污、畜禽粪污、生活污水和村容村貌等方面事项的管理。」
-/
def domain_d49ce57f65e5_2 : Domain := ⟨"山西省", "运城市", "的集镇、村庄、河道和城乡结合部有关垃圾、厕所粪污、畜禽粪污、生活污水和村容村貌等方面事项的管理", false⟩
def check_d49ce57f65e5_2 := route domain_d49ce57f65e5_2
theorem rule_d49ce57f65e5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d49ce57f65e5_2 p c fact other = .included ↔ territory domain_d49ce57f65e5_2 p c ∧
    fact domain_d49ce57f65e5_2.subject = .yes ∧ (domain_d49ce57f65e5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d49ce57f65e5_2 p c fact other
example : check_d49ce57f65e5_2 "山西省" "运城市" (fun _ => .yes) .no = .included := by decide
example : check_d49ce57f65e5_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d49ce57f65e5_2 "山西省" "运城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《运城市古堆泉水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831b48c454f75
原文
第二条　本市行政区域内古堆泉水资源的保护、利用、管理和监督等活动，适用本条例。
地域和事项 · 「本市行政区域内古堆泉水资源的保护、利用、管理和监督等活动，适用本条例。」
-/
def domain_a5a2842ebe55_2 : Domain := ⟨"山西省", "运城市", "古堆泉水资源的保护、利用、管理和监督等活动", false⟩
def check_a5a2842ebe55_2 := route domain_a5a2842ebe55_2
theorem rule_a5a2842ebe55_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a5a2842ebe55_2 p c fact other = .included ↔ territory domain_a5a2842ebe55_2 p c ∧
    fact domain_a5a2842ebe55_2.subject = .yes ∧ (domain_a5a2842ebe55_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a5a2842ebe55_2 p c fact other
example : check_a5a2842ebe55_2 "山西省" "运城市" (fun _ => .yes) .no = .included := by decide
example : check_a5a2842ebe55_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a5a2842ebe55_2 "山西省" "运城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《运城市古堆泉水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831b48c454f75
原文
第九条　在古堆泉水资源重点保护区范围内，禁止从事下列行为：
（一）采煤、开矿、开山采石；
（二）擅自打井、挖泉、截流、引水；
（三）排放、倾倒工业废渣、城镇垃圾和其他废弃物；
（四）排放、倾倒工业废水、生活污水；
（五）将已污染含水层与未污染含水层的地下水混合开采；
（六）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（七）法律、法规禁止从事的其他行为。
前款第六项规定的建设项目，属于国家、省大型建设项目和重点工程因地形原因无法避让，或者重要民生工程确需经过或者进入古堆泉水资源重点保护区范围的，适用《山西省泉域水资源保护条例》的相关规定。
分项禁止 · 「在古堆泉水资源重点保护区范围内，禁止从事下列行为：」
-/
def check_a5a2842ebe55_9 := review .prohibition 7
theorem rule_a5a2842ebe55_9 (xs : List Item) :
    check_a5a2842ebe55_9 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_a5a2842ebe55_9 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_a5a2842ebe55_9 (List.replicate 7 .no) = .clear := by decide
example : check_a5a2842ebe55_9 (List.replicate 7 .unknown) = .pending := by decide
example : check_a5a2842ebe55_9 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《运城市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83ba682172a1
原文
第二条　本市行政区域内国家湿地公园的保护、管理、修复、利用等相关活动，适用本条例。
本条例所称国家湿地公园，是指经国务院林业草原主管部门批准设立的山西古城国家湿地公园、山西稷山汾河国家湿地公园和其他国家湿地公园。
地域和事项 · 「本市行政区域内国家湿地公园的保护、管理、修复、利用等相关活动，适用本条例。」
-/
def domain_e4ea228da7ef_2 : Domain := ⟨"山西省", "运城市", "国家湿地公园的保护、管理、修复、利用等相关活动", false⟩
def check_e4ea228da7ef_2 := route domain_e4ea228da7ef_2
theorem rule_e4ea228da7ef_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e4ea228da7ef_2 p c fact other = .included ↔ territory domain_e4ea228da7ef_2 p c ∧
    fact domain_e4ea228da7ef_2.subject = .yes ∧ (domain_e4ea228da7ef_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e4ea228da7ef_2 p c fact other
example : check_e4ea228da7ef_2 "山西省" "运城市" (fun _ => .yes) .no = .included := by decide
example : check_e4ea228da7ef_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e4ea228da7ef_2 "山西省" "运城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《运城市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f62138141099e
原文
第十九条　建设工程和建（构）筑物拆除工程等产生建筑垃圾的施工现场，应当符合下列要求：
（一）配备专门管理人员；
（二）设置符合相关技术规范的围蔽设施；
（三）硬化出入口道路，配备车辆清洗设施或者采取保洁措施，确保车辆干净出场；
（四）施工期间采取措施避免扬尘，拆除工程作业采取喷淋除尘措施并设置立体式遮挡尘土防护设施；
（五）及时清运建筑垃圾并在工程项目竣工时，将剩余建筑垃圾清运干净；
（六）其他法律、法规规定的有关要求。
分项义务 · 「建设工程和建（构）筑物拆除工程等产生建筑垃圾的施工现场，应当符合下列要求：」
-/
def check_0896c1ab7523_19 := review .obligation 6
theorem rule_0896c1ab7523_19 (xs : List Item) :
    check_0896c1ab7523_19 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_0896c1ab7523_19 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_0896c1ab7523_19 (List.replicate 6 .yes) = .clear := by decide
example : check_0896c1ab7523_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_0896c1ab7523_19 (List.replicate 5 .no) = .wrongCount := by decide

/- 《运城市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f62138141099e
原文
第二十条　建筑垃圾的收集和贮存应当遵守下列规定：
（一）采用湿法作业或者其他措施，分类收集建筑垃圾，防止污染环境；
（二）建筑垃圾应当及时清运；不能及时清运的，可以临时贮存，并采取苫盖、喷淋除尘等措施，防止污染环境；
（三）在物业管理区域内，居民装饰装修房屋产生的建筑垃圾分类收集和临时贮存在物业服务企业指定的地点；
（四）在非物业管理区域内，居民装饰装修房屋产生的建筑垃圾分类收集和临时贮存在乡（镇）人民政府或者街道办事处指定的地点；
（五）其他法律、法规的有关规定。
分项义务 · 「建筑垃圾的收集和贮存应当遵守下列规定：」
-/
def check_0896c1ab7523_20 := review .obligation 5
theorem rule_0896c1ab7523_20 (xs : List Item) :
    check_0896c1ab7523_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0896c1ab7523_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0896c1ab7523_20 (List.replicate 5 .yes) = .clear := by decide
example : check_0896c1ab7523_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_0896c1ab7523_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《运城市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f62138141099e
原文
第二十一条　运输建筑垃圾应当遵守下列规定：
（一）不得超出核准范围承运建筑垃圾；
（二）按照规定的时间和路线行驶；
（三）运输至获得城市建筑垃圾处理相关核准的消纳场或者资源化利用场；
（四）采用节能环保的新能源或者清洁燃料汽车运输；
（五）保持运输车辆整洁，采取密闭措施，不得沿途泄漏、遗撒；
（六）运输车辆统一外观标识，安装并规范使用行驶记录仪、卫星定位系统等电子装置；
（七）其他法律、法规的有关规定。
建筑垃圾运输的时间和路线，由市、县（市、区）人民政府环境卫生主管部门会同同级公安机关交通管理、交通运输等部门共同确定；运输时间和路线的确定，应当不影响道路交通安全，并避开上下班、上学放学等道路交通流量高峰期。
分项义务 · 「运输建筑垃圾应当遵守下列规定：」
-/
def check_0896c1ab7523_21 := review .obligation 7
theorem rule_0896c1ab7523_21 (xs : List Item) :
    check_0896c1ab7523_21 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_0896c1ab7523_21 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_0896c1ab7523_21 (List.replicate 7 .yes) = .clear := by decide
example : check_0896c1ab7523_21 (List.replicate 7 .unknown) = .pending := by decide
example : check_0896c1ab7523_21 (List.replicate 6 .no) = .wrongCount := by decide

/- 《运城市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f62138141099e
原文
第二十三条　建筑垃圾消纳场应当遵守下列规定：
（一）不得消纳超出核准范围的建筑垃圾；
（二）不得擅自关闭；
（三）不得拒绝受纳建筑垃圾；
（四）不得受纳工业垃圾、生活垃圾和危险废物；
（五）配备摊铺、碾压、照明、排水、消防等设施；
（六）分区作业，采取围挡、覆盖、喷淋、硬化出入口道路、清洗设备等降尘措施；
（七）对受纳建筑垃圾的种类、数量和运输单位等数据进行记录，并上传至全市建筑垃圾管理综合信息平台；
（八）其他法律、法规的有关规定。
分项义务 · 「建筑垃圾消纳场应当遵守下列规定：」
-/
def check_0896c1ab7523_23 := review .obligation 8
theorem rule_0896c1ab7523_23 (xs : List Item) :
    check_0896c1ab7523_23 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_0896c1ab7523_23 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_0896c1ab7523_23 (List.replicate 8 .yes) = .clear := by decide
example : check_0896c1ab7523_23 (List.replicate 8 .unknown) = .pending := by decide
example : check_0896c1ab7523_23 (List.replicate 7 .no) = .wrongCount := by decide

/- 《运城市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f62138141099e
原文
第二十六条　建筑垃圾资源化利用企业应当遵守下列规定：
（一）不得接收未依法取得城市建筑垃圾处理相关核准的建筑垃圾运输企业运送的建筑垃圾；
（二）专区存放建筑垃圾并采取必要措施，防止污染环境；
（三）不得将接收的建筑垃圾直接转让或者随意倾倒；
（四）采用封闭式车间进行生产；
（五）控制生产过程中产生的废气、废水、粉尘、噪音等污染，达到环境保护要求；
（六）对受纳建筑垃圾的种类、数量和运输单位等数据进行记录，并上传至全市建筑垃圾管理综合信息平台；
（七）其他法律、法规的有关规定。
分项义务 · 「建筑垃圾资源化利用企业应当遵守下列规定：」
-/
def check_0896c1ab7523_26 := review .obligation 7
theorem rule_0896c1ab7523_26 (xs : List Item) :
    check_0896c1ab7523_26 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_0896c1ab7523_26 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_0896c1ab7523_26 (List.replicate 7 .yes) = .clear := by decide
example : check_0896c1ab7523_26 (List.replicate 7 .unknown) = .pending := by decide
example : check_0896c1ab7523_26 (List.replicate 6 .no) = .wrongCount := by decide

/- 《运城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2
原文
第二条　本市行政区域内大气污染防治及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内大气污染防治及其监督管理活动，适用本条例。」
-/
def domain_d04c33921bfa_2 : Domain := ⟨"山西省", "运城市", "大气污染防治及其监督管理活动", false⟩
def check_d04c33921bfa_2 := route domain_d04c33921bfa_2
theorem rule_d04c33921bfa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d04c33921bfa_2 p c fact other = .included ↔ territory domain_d04c33921bfa_2 p c ∧
    fact domain_d04c33921bfa_2.subject = .yes ∧ (domain_d04c33921bfa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d04c33921bfa_2 p c fact other
example : check_d04c33921bfa_2 "山西省" "运城市" (fun _ => .yes) .no = .included := by decide
example : check_d04c33921bfa_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d04c33921bfa_2 "山西省" "运城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《运城市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f89cfc6a25d5
原文
第二条　本市行政区域内的居民住宅区消防安全管理，适用本条例。
本条例所称居民住宅区，是指供居民居住使用的建筑及配套的设施、设备所在的区域和相关场地，包括城镇居民住宅区、农村村民住宅相对集中的区域等。
地域和事项 · 「本市行政区域内的居民住宅区消防安全管理，适用本条例。」
-/
def domain_f236c8fc8fb0_2 : Domain := ⟨"山西省", "运城市", "的居民住宅区消防安全管理", false⟩
def check_f236c8fc8fb0_2 := route domain_f236c8fc8fb0_2
theorem rule_f236c8fc8fb0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f236c8fc8fb0_2 p c fact other = .included ↔ territory domain_f236c8fc8fb0_2 p c ∧
    fact domain_f236c8fc8fb0_2.subject = .yes ∧ (domain_f236c8fc8fb0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f236c8fc8fb0_2 p c fact other
example : check_f236c8fc8fb0_2 "山西省" "运城市" (fun _ => .yes) .no = .included := by decide
example : check_f236c8fc8fb0_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f236c8fc8fb0_2 "山西省" "运城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《运城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178018ca9271e31
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_731e89f3927c_2 : Domain := ⟨"山西省", "运城市", "的文明行为促进工作", false⟩
def check_731e89f3927c_2 := route domain_731e89f3927c_2
theorem rule_731e89f3927c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_731e89f3927c_2 p c fact other = .included ↔ territory domain_731e89f3927c_2 p c ∧
    fact domain_731e89f3927c_2.subject = .yes ∧ (domain_731e89f3927c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_731e89f3927c_2 p c fact other
example : check_731e89f3927c_2 "山西省" "运城市" (fun _ => .yes) .no = .included := by decide
example : check_731e89f3927c_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_731e89f3927c_2 "山西省" "运城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《运城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f621893413e22
原文
第二条　本市行政区域内城市建成区和县人民政府所在地镇建成区范围内机动车停车场的规划、建设、使用和管理活动，适用本条例。
地域和事项 · 「本市行政区域内城市建成区和县人民政府所在地镇建成区范围内机动车停车场的规划、建设、使用和管理活动，适用本条例。」
-/
def domain_91f42dcfaf89_2 : Domain := ⟨"山西省", "运城市", "城市建成区和县人民政府所在地镇建成区范围内机动车停车场的规划、建设、使用和管理活动", false⟩
def check_91f42dcfaf89_2 := route domain_91f42dcfaf89_2
theorem rule_91f42dcfaf89_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_91f42dcfaf89_2 p c fact other = .included ↔ territory domain_91f42dcfaf89_2 p c ∧
    fact domain_91f42dcfaf89_2.subject = .yes ∧ (domain_91f42dcfaf89_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_91f42dcfaf89_2 p c fact other
example : check_91f42dcfaf89_2 "山西省" "运城市" (fun _ => .yes) .no = .included := by decide
example : check_91f42dcfaf89_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_91f42dcfaf89_2 "山西省" "运城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《运城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f621893413e22
原文
第十六条　公共停车场的经营管理应当遵守下列规定：
（一）按照规定划设标志标线，进出口闸机与道路保持安全距离；
（二）在显著位置公示停车场名称、营业执照、收费标准、计费方式和免费时间等信息；
（三）接入机动车停车管理信息平台，采集并实时传输停车数据；
（四）保持停车环境整洁，配备通风、照明、排水、消防、监控等设施，并确保其正常运行；
（五）在出入方便的位置施划残疾人停车泊位和明显标志，配备必要的无障碍设施；
（六）按照标准收费，并出具合规票据；
（七）工作人员佩戴标志上岗；
（八）其他法律、法规的有关规定。
分项义务 · 「公共停车场的经营管理应当遵守下列规定：」
-/
def check_91f42dcfaf89_16 := review .obligation 8
theorem rule_91f42dcfaf89_16 (xs : List Item) :
    check_91f42dcfaf89_16 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_91f42dcfaf89_16 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_91f42dcfaf89_16 (List.replicate 8 .yes) = .clear := by decide
example : check_91f42dcfaf89_16 (List.replicate 8 .unknown) = .pending := by decide
example : check_91f42dcfaf89_16 (List.replicate 7 .no) = .wrongCount := by decide

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
原文
第二条　本市行政区域内电动自行车的生产、销售、回收、登记、通行、停放、充电、消防安全、租赁经营及其相关管理活动，适用本条例。
本条例所称电动自行车是指以车载蓄电池作为辅助能源，具有脚踏骑行能力，能实现电助动、电驱动功能，符合强制性国家标准的两轮自行车。
地域和事项 · 「本市行政区域内电动自行车的生产、销售、回收、登记、通行、停放、充电、消防安全、租赁经营及其相关管理活动，适用本条例。」
-/
def domain_d2a646298fb4_2 : Domain := ⟨"山西省", "运城市", "电动自行车的生产、销售、回收、登记、通行、停放、充电、消防安全、租赁经营及其相关管理活动", false⟩
def check_d2a646298fb4_2 := route domain_d2a646298fb4_2
theorem rule_d2a646298fb4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d2a646298fb4_2 p c fact other = .included ↔ territory domain_d2a646298fb4_2 p c ∧
    fact domain_d2a646298fb4_2.subject = .yes ∧ (domain_d2a646298fb4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d2a646298fb4_2 p c fact other
example : check_d2a646298fb4_2 "山西省" "运城市" (fun _ => .yes) .no = .included := by decide
example : check_d2a646298fb4_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d2a646298fb4_2 "山西省" "运城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
原文
第十九条　驾驶电动自行车上道路行驶，除应当遵守道路交通安全法律、法规的道路通行规定外，还应当遵守下列规定：
（一）驾驶人以及乘坐人员规范佩戴符合国家强制性标准，并取得强制性产品认证的安全头盔；
（二）按要求悬挂号牌并保持号牌清晰、完整，不得故意遮挡、污损、伪造、变造；
（三）在夜间或者遇有雨、雪、雾、霾、沙尘、冰雹等低能见度情况行驶时，开启照明装置，减速慢行；
（四）不得逆向行驶；
（五）不得在机动车之间穿行；
（六）不得饮酒或者醉酒驾驶；
（七）不得实施以手持方式拨打接听电话、浏览电子设备等妨碍安全驾驶的行为；
（八）不得载客营运；
（九）不得有牵引动物或者其他影响安全驾驶的行为。
分项义务 · 「驾驶电动自行车上道路行驶，除应当遵守道路交通安全法律、法规的道路通行规定外，还应当遵守下列规定：」
-/
def check_d2a646298fb4_19 := review .obligation 9
theorem rule_d2a646298fb4_19 (xs : List Item) :
    check_d2a646298fb4_19 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_d2a646298fb4_19 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_d2a646298fb4_19 (List.replicate 9 .yes) = .clear := by decide
example : check_d2a646298fb4_19 (List.replicate 9 .unknown) = .pending := by decide
example : check_d2a646298fb4_19 (List.replicate 8 .no) = .wrongCount := by decide

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文
第二十二条　有下列情形之一，可能影响电梯使用安全的，电梯使用单位应当委托具有资质的电梯安全评估机构进行安全评估：
（一）故障频率较高，影响正常使用的；
（二）遭受严重水浸或者火灾、雷击、地震等灾害影响的；
（三）其他需要进行安全评估的情形。
电梯使用单位应当在电梯显著位置公布安全评估结论。
电梯安全评估结论应当作为是否继续使用电梯或者对电梯进行改造、修理、更新的参考。
列举情形之一 · 「有下列情形之一，可能影响电梯使用安全的，电梯使用单位应当委托具有资质的电梯安全评估机构进行安全评估：」
-/
def check_06d3b005f081_22 := review .alternative 3
theorem rule_06d3b005f081_22 (xs : List Item) :
    check_06d3b005f081_22 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_06d3b005f081_22 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_06d3b005f081_22 (List.replicate 3 .no) = .clear := by decide
example : check_06d3b005f081_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_06d3b005f081_22 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文
第三十条　电梯维护保养单位不得实施下列行为：
（一）未经电梯使用单位同意，转包、分包维护保养业务，或者以授权、委托、挂靠等方式变相转包、分包；
（二）以恶意低价、商业贿赂等不正当竞争手段获取维护保养业务，降低维护保养质量，影响电梯安全；
（三）采用更改软件程序、变动硬件设施等方式设置技术障碍，影响电梯正常运行；
（四）出租、出借相关资质证书。
分项禁止 · 「电梯维护保养单位不得实施下列行为：」
-/
def check_06d3b005f081_30 := review .prohibition 4
theorem rule_06d3b005f081_30 (xs : List Item) :
    check_06d3b005f081_30 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_06d3b005f081_30 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_06d3b005f081_30 (List.replicate 4 .no) = .clear := by decide
example : check_06d3b005f081_30 (List.replicate 4 .unknown) = .pending := by decide
example : check_06d3b005f081_30 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《运城市盐湖保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780182dce11e26
原文
第二条　本条例适用于本市行政区域内盐湖的保护管理和开发利用等活动。
地域和事项 · 「本条例适用于本市行政区域内盐湖的保护管理和开发利用等活动。」
-/
def domain_4e761cd0c6ec_2 : Domain := ⟨"山西省", "运城市", "盐湖的保护管理和开发利用等活动", false⟩
def check_4e761cd0c6ec_2 := route domain_4e761cd0c6ec_2
theorem rule_4e761cd0c6ec_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4e761cd0c6ec_2 p c fact other = .included ↔ territory domain_4e761cd0c6ec_2 p c ∧
    fact domain_4e761cd0c6ec_2.subject = .yes ∧ (domain_4e761cd0c6ec_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4e761cd0c6ec_2 p c fact other
example : check_4e761cd0c6ec_2 "山西省" "运城市" (fun _ => .yes) .no = .included := by decide
example : check_4e761cd0c6ec_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4e761cd0c6ec_2 "山西省" "运城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《运城市蒲津渡与蒲州故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8756000e47ba
原文
第八条　永济市人民政府设立的遗址保护管理机构负责遗址保护管理的具体工作，履行下列职责：
（一）承担遗址保护规划编制的相关具体工作并实施；
（二）建立健全保护管理的规章制度；
（三）负责日常保护管理，进行巡查、监测、保养和维护；
（四）配备文物安全设施设备，定期开展安全检查，及时消除安全隐患；
（五）制定自然灾害、突发事件等遗址安全保护应急预案并组织实施；
（六）建立健全遗址记录档案；
（七）开展文物征集、收藏、保护等工作；
（八）开展文物展示利用、学术研究、宣传教育等工作；
（九）协助开展考古调查、勘探、发掘等工作；
（十）配合有关部门依法查处破坏遗址及其保护设施的违法行为；
（十一）其他保护管理相关职责。
分项义务 · 「永济市人民政府设立的遗址保护管理机构负责遗址保护管理的具体工作，履行下列职责：」
-/
def check_66cb47dcb11d_8 := review .obligation 11
theorem rule_66cb47dcb11d_8 (xs : List Item) :
    check_66cb47dcb11d_8 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_66cb47dcb11d_8 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_66cb47dcb11d_8 (List.replicate 11 .yes) = .clear := by decide
example : check_66cb47dcb11d_8 (List.replicate 11 .unknown) = .pending := by decide
example : check_66cb47dcb11d_8 (List.replicate 10 .no) = .wrongCount := by decide

end LocalLaw.Supplement
