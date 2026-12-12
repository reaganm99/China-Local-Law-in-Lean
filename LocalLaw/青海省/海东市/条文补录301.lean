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

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文
第四十三条　县（区）人民政府根据城市管理工作需要，可以划定临时设摊经营的区域，由城市管理主管部门负责监督管理。在临时设摊经营区域内摆摊设点的经营者应当符合下列要求：
（一）按照规定的地点、时段、范围经营；
（二）按照规定配备经营设施和卫生设施，保持整洁完好、摆放有序；
（三）按照规定处理废弃物和污水，保持经营区域清洁。
分项义务 · 「在临时设摊经营区域内摆摊设点的经营者应当符合下列要求：」
-/
def check_acc75c4018f7_43 := review .obligation 3
theorem rule_acc75c4018f7_43 (xs : List Item) :
    check_acc75c4018f7_43 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_acc75c4018f7_43 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_acc75c4018f7_43 (List.replicate 3 .yes) = .clear := by decide
example : check_acc75c4018f7_43 (List.replicate 3 .unknown) = .pending := by decide
example : check_acc75c4018f7_43 (List.replicate 2 .no) = .wrongCount := by decide

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文
第二条　本市行政区域内基层社会治理的基层建设、治理措施、基层服务、保障机制等相关活动，适用本条例。
本条例所称基层社会治理，是指在党委领导下，乡镇人民政府、街道办事处和村（居）民委员会、社区等自治组织为主体，其他各类社会组织、居民共同参与的基层社会建设、管理、服务等活动。
地域和事项 · 「本市行政区域内基层社会治理的基层建设、治理措施、基层服务、保障机制等相关活动，适用本条例。」
-/
def domain_f0e6ee2ddbb1_2 : Domain := ⟨"青海省", "海东市", "基层社会治理的基层建设、治理措施、基层服务、保障机制等相关活动", false⟩
def check_f0e6ee2ddbb1_2 := route domain_f0e6ee2ddbb1_2
theorem rule_f0e6ee2ddbb1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f0e6ee2ddbb1_2 p c fact other = .included ↔ territory domain_f0e6ee2ddbb1_2 p c ∧
    fact domain_f0e6ee2ddbb1_2.subject = .yes ∧ (domain_f0e6ee2ddbb1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f0e6ee2ddbb1_2 p c fact other
example : check_f0e6ee2ddbb1_2 "青海省" "海东市" (fun _ => .yes) .no = .included := by decide
example : check_f0e6ee2ddbb1_2 "青海省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f0e6ee2ddbb1_2 "青海省" "海东市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文
第二条　本市行政区域内平安建设及其相关监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内平安建设及其相关监督管理活动，适用本条例。」
-/
def domain_f044ec505346_2 : Domain := ⟨"青海省", "海东市", "平安建设及其相关监督管理活动", false⟩
def check_f044ec505346_2 := route domain_f044ec505346_2
theorem rule_f044ec505346_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f044ec505346_2 p c fact other = .included ↔ territory domain_f044ec505346_2 p c ∧
    fact domain_f044ec505346_2.subject = .yes ∧ (domain_f044ec505346_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f044ec505346_2 p c fact other
example : check_f044ec505346_2 "青海省" "海东市" (fun _ => .yes) .no = .included := by decide
example : check_f044ec505346_2 "青海省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f044ec505346_2 "青海省" "海东市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文
第六条　市、县（区）设立平安建设组织协调机构，统筹推进本行政区域内的平安建设工作，履行下列职责：
（一）宣传和组织实施平安建设相关法律法规和决议、决定；
（二）实施平安建设规划，制定平安建设年度工作计划，研究解决平安建设重大问题；
（三）指导、督促成员单位落实平安建设领导责任制和目标管理责任制；
（四）开展创建平安示范县（区）等活动；
（五）建立和实施平安建设考核奖惩制度；
（六）定期向同级党委和上级平安建设组织协调机构报告工作；
（七）协调平安建设工作其他事项。
分项义务 · 「市、县（区）设立平安建设组织协调机构，统筹推进本行政区域内的平安建设工作，履行下列职责：」
-/
def check_f044ec505346_6 := review .obligation 7
theorem rule_f044ec505346_6 (xs : List Item) :
    check_f044ec505346_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_f044ec505346_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_f044ec505346_6 (List.replicate 7 .yes) = .clear := by decide
example : check_f044ec505346_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_f044ec505346_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文
第二条　本市行政区域内河湟文化保护及其相关活动，适用本条例。
地域和事项 · 「本市行政区域内河湟文化保护及其相关活动，适用本条例。」
-/
def domain_1d37096abfea_2 : Domain := ⟨"青海省", "海东市", "河湟文化保护及其相关活动", false⟩
def check_1d37096abfea_2 := route domain_1d37096abfea_2
theorem rule_1d37096abfea_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1d37096abfea_2 p c fact other = .included ↔ territory domain_1d37096abfea_2 p c ∧
    fact domain_1d37096abfea_2.subject = .yes ∧ (domain_1d37096abfea_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1d37096abfea_2 p c fact other
example : check_1d37096abfea_2 "青海省" "海东市" (fun _ => .yes) .no = .included := by decide
example : check_1d37096abfea_2 "青海省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1d37096abfea_2 "青海省" "海东市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海东市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
原文
第二条　本市行政区域内爱国卫生工作及其监督检查等相关活动，适用本条例。
本条例所称爱国卫生工作，是指强化公共卫生意识，倡导文明健康、绿色环保生活方式，改善城乡环境卫生，控制和消除危害健康因素，预防疾病，保障公民身体健康的社会性、群众性公共卫生活动。
地域和事项 · 「本市行政区域内爱国卫生工作及其监督检查等相关活动，适用本条例。」
-/
def domain_872408d1a3ee_2 : Domain := ⟨"青海省", "海东市", "爱国卫生工作及其监督检查等相关活动", false⟩
def check_872408d1a3ee_2 := route domain_872408d1a3ee_2
theorem rule_872408d1a3ee_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_872408d1a3ee_2 p c fact other = .included ↔ territory domain_872408d1a3ee_2 p c ∧
    fact domain_872408d1a3ee_2.subject = .yes ∧ (domain_872408d1a3ee_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_872408d1a3ee_2 p c fact other
example : check_872408d1a3ee_2 "青海省" "海东市" (fun _ => .yes) .no = .included := by decide
example : check_872408d1a3ee_2 "青海省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_872408d1a3ee_2 "青海省" "海东市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海东市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
原文
第五条　市、县（区）爱国卫生运动委员会（以下简称爱卫会）是本级人民政府议事协调机构，由同级人民政府有关部门和单位组成，负责组织、协调本行政区域内的爱国卫生工作。
爱卫会履行下列职责：
（一）宣传、贯彻落实爱国卫生工作的法律、法规、规章和政策；
（二）制定爱国卫生工作规划、计划，协调和指导开展爱国卫生工作；
（三）组织开展卫生城市、卫生乡镇（街道）、卫生村（社区）、卫生家庭创建工作；
（四）监督、检查和考核爱国卫生工作；
（五）指导爱国卫生志愿者活动；
（六）开展爱国卫生的其他工作。
爱卫会下设办公室（以下简称爱卫办），具体负责爱国卫生日常工作。
市、县（区）人民政府应当为爱卫办配备与其工作任务相适应的人员，并提供必要的工作条件。
分项义务 · 「爱卫会履行下列职责：」
-/
def check_872408d1a3ee_5 := review .obligation 6
theorem rule_872408d1a3ee_5 (xs : List Item) :
    check_872408d1a3ee_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_872408d1a3ee_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_872408d1a3ee_5 (List.replicate 6 .yes) = .clear := by decide
example : check_872408d1a3ee_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_872408d1a3ee_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《海东市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
原文
第十一条　市、县（区）城市环境卫生治理应当符合下列要求：
（一）城市住宅小区、城中村、城乡结合部、背街小巷和商铺、食品生产经营场所、建筑工地、废品收购站等环境卫生干净整洁，无乱搭乱建乱堆乱放；
（二）鼓励减少使用一次性塑料制品，推广应用可循环、易回收、可降解的替代产品，逐步实行一次性塑料制品回收；
（三）建设完善生活垃圾收集、运输、处理等设施，逐步实行生活垃圾分类投放、收集、运输、处理，实现生活垃圾减量化、资源化和无害化处理；
（四）集贸市场应当设置符合卫生要求的公共厕所、垃圾站、供排水等公共卫生设施，配备卫生管理和保洁人员，建立健全消毒、检验检疫、无害化处理等卫生制度，保持良好的环境卫生；临时性集贸市场也应当符合卫生工作相关要求；
（五）街道、广场、公园、体育场、车站、机场、商场等公共场所以及其他文化娱乐场所保持干净整洁，公共厕所、环卫设施满足需要，布局合理，管理规范；
（六）学校、医院等单位和托幼、养老等机构提供的膳食、饮用水、餐饮用具以及卫生设施应当符合国家卫生标准；
（七）城市建筑外立面整洁，商铺等悬挂牌匾规范，敷设线网整齐有序；
（八）居民区庭院、楼道干净整洁，无违规饲养畜禽；
（九）加强和规范养犬管理，建立健全犬只登记、检疫、免疫、收容、处理制度，严格限制饲养大型犬、烈性犬；
（十）法律、法规规定的城市环境卫生治理的其他要求。
分项义务 · 「市、县（区）城市环境卫生治理应当符合下列要求：」
-/
def check_872408d1a3ee_11 := review .obligation 10
theorem rule_872408d1a3ee_11 (xs : List Item) :
    check_872408d1a3ee_11 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_872408d1a3ee_11 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_872408d1a3ee_11 (List.replicate 10 .yes) = .clear := by decide
example : check_872408d1a3ee_11 (List.replicate 10 .unknown) = .pending := by decide
example : check_872408d1a3ee_11 (List.replicate 9 .no) = .wrongCount := by decide

/- 《海东市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
原文
第十二条　农村环境卫生治理应当符合下列要求：
（一）垃圾定点收集、统一运输、集中处理，收集点保持清洁；道路、广场、河滩、田间等区域无暴露的生活垃圾和建筑废弃物；河道、池塘、沟渠等区域无倾倒、堆放或者掩埋垃圾，水体无漂浮垃圾；
（二）房前屋后干净整洁，无乱放乱建，建筑垃圾及时清理；
（三）生活饮用水水质符合国家卫生标准；
（四）家畜家禽圈舍干净卫生，按照相关要求实施消毒防疫，家畜家禽无随意散养；
（五）加快推进户用卫生厕所建设和改造，厕所粪污、畜禽养殖废弃物能够无害化处理、资源化利用；
（六）村内道路无土堆、粪堆、柴草堆及污水坑，过村公路无打场晒粮、堆放物品，鼓励建设或安排安全卫生的公共晒粮场地；
（七）落实废旧农膜、农药包装废弃物等及时回收机制，合理设置县、乡、村废旧农膜、农药包装废弃物回收站（点），提高回收率，无乱扔乱放；
（八）法律、法规规定的农村环境卫生治理的其他要求。
村民委员会可以通过完善村规民约，组织动员村民开展庭院卫生整治和公益卫生活动，推进村庄清洁行动。
分项义务 · 「农村环境卫生治理应当符合下列要求：」
-/
def check_872408d1a3ee_12 := review .obligation 8
theorem rule_872408d1a3ee_12 (xs : List Item) :
    check_872408d1a3ee_12 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_872408d1a3ee_12 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_872408d1a3ee_12 (List.replicate 8 .yes) = .clear := by decide
example : check_872408d1a3ee_12 (List.replicate 8 .unknown) = .pending := by decide
example : check_872408d1a3ee_12 (List.replicate 7 .no) = .wrongCount := by decide

/- 《海东市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
原文
第十三条　旅游景区环境卫生治理应当符合下列要求：
（一）保持景区景点环境整洁、干净卫生；
（二）游览娱乐、休憩的设施设备整洁，建筑物墙壁无乱刻乱画；
（三）乡村旅游接待点、民宿、露营基地等环境、食宿符合国家卫生标准；
（四）河湖、水塘等水域水面清洁；
（五）垃圾箱、果皮箱等设置规范，标识明显，及时清理垃圾及其他废弃物；
（六）公共厕所布局合理，标识标准规范，功能齐备，干净卫生；
（七）法律、法规规定的旅游景区环境卫生治理的其他要求。
分项义务 · 「旅游景区环境卫生治理应当符合下列要求：」
-/
def check_872408d1a3ee_13 := review .obligation 7
theorem rule_872408d1a3ee_13 (xs : List Item) :
    check_872408d1a3ee_13 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_872408d1a3ee_13 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_872408d1a3ee_13 (List.replicate 7 .yes) = .clear := by decide
example : check_872408d1a3ee_13 (List.replicate 7 .unknown) = .pending := by decide
example : check_872408d1a3ee_13 (List.replicate 6 .no) = .wrongCount := by decide

/- 《海东市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
原文
第二条　本市行政区域内移风易俗促进工作及其相关活动，适用本条例。
地域和事项 · 「本市行政区域内移风易俗促进工作及其相关活动，适用本条例。」
-/
def domain_80f7b6d93112_2 : Domain := ⟨"青海省", "海东市", "移风易俗促进工作及其相关活动", false⟩
def check_80f7b6d93112_2 := route domain_80f7b6d93112_2
theorem rule_80f7b6d93112_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_80f7b6d93112_2 p c fact other = .included ↔ territory domain_80f7b6d93112_2 p c ∧
    fact domain_80f7b6d93112_2.subject = .yes ∧ (domain_80f7b6d93112_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_80f7b6d93112_2 p c fact other
example : check_80f7b6d93112_2 "青海省" "海东市" (fun _ => .yes) .no = .included := by decide
example : check_80f7b6d93112_2 "青海省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_80f7b6d93112_2 "青海省" "海东市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文
第二条　本市行政区域内的美丽乡村建设及其相关活动，适用本条例。
地域和事项 · 「本市行政区域内的美丽乡村建设及其相关活动，适用本条例。」
-/
def domain_8935f8495fab_2 : Domain := ⟨"青海省", "海东市", "的美丽乡村建设及其相关活动", false⟩
def check_8935f8495fab_2 := route domain_8935f8495fab_2
theorem rule_8935f8495fab_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8935f8495fab_2 p c fact other = .included ↔ territory domain_8935f8495fab_2 p c ∧
    fact domain_8935f8495fab_2.subject = .yes ∧ (domain_8935f8495fab_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8935f8495fab_2 p c fact other
example : check_8935f8495fab_2 "青海省" "海东市" (fun _ => .yes) .no = .included := by decide
example : check_8935f8495fab_2 "青海省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8935f8495fab_2 "青海省" "海东市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
