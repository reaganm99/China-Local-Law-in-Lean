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

/- 《商丘市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
原文
第二条　本市行政区域内中小学校、幼儿园的规划建设，适用本条例。
本条例所称中小学校，包括小学、初级中学、普通高中、完全中学、九年一贯制学校、十二年一贯制学校。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本市行政区域内中小学校、幼儿园的规划建设，适用本条例。」
-/
def domain_66a9bb86ca12_2 : Domain := ⟨"河南省", "商丘市", "中小学校、幼儿园的规划建设", false⟩
def check_66a9bb86ca12_2 := route domain_66a9bb86ca12_2
theorem rule_66a9bb86ca12_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_66a9bb86ca12_2 p c fact other = .included ↔ territory domain_66a9bb86ca12_2 p c ∧
    fact domain_66a9bb86ca12_2.subject = .yes ∧ (domain_66a9bb86ca12_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_66a9bb86ca12_2 p c fact other
example : check_66a9bb86ca12_2 "河南省" "商丘市" (fun _ => .yes) .no = .included := by decide
example : check_66a9bb86ca12_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_66a9bb86ca12_2 "河南省" "商丘市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《商丘市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
原文
第十三条　在中小学校、幼儿园周边进行规划建设，应当遵守下列规定：
（一）周边一百米范围内，不得规划建设废弃物分类、收集、转运场所；
（二）周边二百米范围内，不得开设互联网上网营业场所、游艺娱乐场所等影响正常教学秩序和中小学生、学龄前儿童身心健康的经营性场所；
（三）周边三百米范围内，不得规划建设客货运场站、集贸市场等嘈杂场所；
（四）周边一千米范围内，不得规划建设看守所、强制戒毒所、监狱、传染病医院、畜禽养殖场所、屠宰加工场所、高噪声企业和高排放企业等；
（五）周边二千米范围内，不得规划建设垃圾填埋场和殡仪馆等场所；
（六）不得进行其他可能影响中小学校、幼儿园教学秩序和安全的规划建设。
分项义务 · 「在中小学校、幼儿园周边进行规划建设，应当遵守下列规定：」
-/
def check_66a9bb86ca12_13 := review .obligation 6
theorem rule_66a9bb86ca12_13 (xs : List Item) :
    check_66a9bb86ca12_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_66a9bb86ca12_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_66a9bb86ca12_13 (List.replicate 6 .yes) = .clear := by decide
example : check_66a9bb86ca12_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_66a9bb86ca12_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《商丘市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623fb53f5b89
原文
第二条　本条例适用于本市行政区域内人大代表联络站的建设、活动、保障和管理等工作。
本条例所称人大代表联络站，是指乡镇人大主席团、人大街道工委根据市、县（市）、区人大常委会要求建立的人大代表联系人民群众和国家机关联系人大代表的工作平台，是支持和保障人大代表在闭会期间依法履职的活动场所。
地域和事项 · 「本条例适用于本市行政区域内人大代表联络站的建设、活动、保障和管理等工作。」
-/
def domain_b7bcab7ca50f_2 : Domain := ⟨"河南省", "商丘市", "人大代表联络站的建设、活动、保障和管理等工作", false⟩
def check_b7bcab7ca50f_2 := route domain_b7bcab7ca50f_2
theorem rule_b7bcab7ca50f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b7bcab7ca50f_2 p c fact other = .included ↔ territory domain_b7bcab7ca50f_2 p c ∧
    fact domain_b7bcab7ca50f_2.subject = .yes ∧ (domain_b7bcab7ca50f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b7bcab7ca50f_2 p c fact other
example : check_b7bcab7ca50f_2 "河南省" "商丘市" (fun _ => .yes) .no = .included := by decide
example : check_b7bcab7ca50f_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b7bcab7ca50f_2 "河南省" "商丘市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文
第二条　本市行政区域内的优化营商环境工作，适用本条例。
本条例所称营商环境，是指企业等市场主体在市场经济活动中所涉及的体制机制性因素和条件。
地域和事项 · 「本市行政区域内的优化营商环境工作，适用本条例。」
-/
def domain_fb1d9cc573bc_2 : Domain := ⟨"河南省", "商丘市", "的优化营商环境工作", false⟩
def check_fb1d9cc573bc_2 := route domain_fb1d9cc573bc_2
theorem rule_fb1d9cc573bc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fb1d9cc573bc_2 p c fact other = .included ↔ territory domain_fb1d9cc573bc_2 p c ∧
    fact domain_fb1d9cc573bc_2.subject = .yes ∧ (domain_fb1d9cc573bc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fb1d9cc573bc_2 p c fact other
example : check_fb1d9cc573bc_2 "河南省" "商丘市" (fun _ => .yes) .no = .included := by decide
example : check_fb1d9cc573bc_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fb1d9cc573bc_2 "河南省" "商丘市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《商丘市农田机井沟渠管护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76f4bf5a2049
原文
第二条　本市行政区域内农田机井沟渠的管护，适用本条例。
本条例所称农田机井沟渠，是指为发展农业生产服务，改善农业生产条件，防治农田旱、涝、渍等灾害建设的机井、沟渠以及为机井、沟渠配套的输排水管道、建筑物、构筑物、机电设备、电力设施、监测设备等相关设施。
地域和事项 · 「本市行政区域内农田机井沟渠的管护，适用本条例。」
-/
def domain_436f31576348_2 : Domain := ⟨"河南省", "商丘市", "农田机井沟渠的管护", false⟩
def check_436f31576348_2 := route domain_436f31576348_2
theorem rule_436f31576348_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_436f31576348_2 p c fact other = .included ↔ territory domain_436f31576348_2 p c ∧
    fact domain_436f31576348_2.subject = .yes ∧ (domain_436f31576348_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_436f31576348_2 p c fact other
example : check_436f31576348_2 "河南省" "商丘市" (fun _ => .yes) .no = .included := by decide
example : check_436f31576348_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_436f31576348_2 "河南省" "商丘市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文
第十四条　城市道路、桥梁及其附属设施的容貌应当符合下列规定：
（一）道路路面平坦、完好，坡道、盲道等无障碍设施畅通、完好，道缘石整齐、无缺损，无私设斜坡；
（二）交通护栏、隔离墩、交通指示牌、路名牌、信号灯、监控设备等设施整洁、完好；
（三）检查井、箱盖、雨箅等齐全、完好、正位、无缺损。
新建、扩建、改建的城市道路交付使用后五年内、大修的城市道路竣工后三年内不得挖掘；确需挖掘的，应当经县级以上人民政府批准并通过媒体予以公告后实施。
城市道路、桥梁及其附属设施污损、缺失、移位的，所有权人或者管理单位应当设立警示标志，并在二十四小时内清洗、修复、更换。
分项义务 · 「城市道路、桥梁及其附属设施的容貌应当符合下列规定：」
-/
def check_a6c9aa1e22f1_14 := review .obligation 3
theorem rule_a6c9aa1e22f1_14 (xs : List Item) :
    check_a6c9aa1e22f1_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_a6c9aa1e22f1_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_a6c9aa1e22f1_14 (List.replicate 3 .yes) = .clear := by decide
example : check_a6c9aa1e22f1_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_a6c9aa1e22f1_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文
第三十六条　城市垃圾的清运和处置应当遵守下列规定：
（一）垃圾运输时应当采取密闭、包扎或者覆盖的方式运送到指定场地，运输车辆应当保持外观整洁，不得沿途撒漏、丢弃和倾倒；
（二）生活垃圾日产日清，不得积存，保持装运现场干净；
（三）单位及其生活区的垃圾，由本单位负责清运；不能自行运送的，应当委托环境卫生专业单位或者经许可的社会性服务企业代运；
（四）从事城市生活垃圾经营性清扫、收集、运输和处置的企业，不得擅自停业、歇业；
（五）建筑垃圾的处置实行核准制度，建设、施工和运输单位运输、处置建筑垃圾，应当向市容环境卫生行政主管部门提出申请，取得建筑垃圾处置核准证件后，按照核准范围运输、处置。建设、施工单位不得将建筑垃圾交给个人或者未经核准从事建筑垃圾运输的单位运输。建筑渣土运输管理办法由市容环境卫生行政主管部门制定，报本级人民政府批准。
分项义务 · 「城市垃圾的清运和处置应当遵守下列规定：」
-/
def check_a6c9aa1e22f1_36 := review .obligation 5
theorem rule_a6c9aa1e22f1_36 (xs : List Item) :
    check_a6c9aa1e22f1_36 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a6c9aa1e22f1_36 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a6c9aa1e22f1_36 (List.replicate 5 .yes) = .clear := by decide
example : check_a6c9aa1e22f1_36 (List.replicate 5 .unknown) = .pending := by decide
example : check_a6c9aa1e22f1_36 (List.replicate 4 .no) = .wrongCount := by decide

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文
第三十七条　建设工地、垃圾消纳场所现场作业的，应当遵守下列规定：
（一）按照规定标准设置围墙、硬质密闭围挡，保持临街立面整洁；
（二）车辆进出道路实行硬化处理，进出口安装车辆清洗设施、设备，保持车辆清洁；
（三）物料堆放整齐，采取覆盖、洒水等抑尘措施，垃圾消纳场所采取密闭式防尘网遮盖、湿法作业等防尘、防污染措施；
（四）设置沉淀池，按规定排水，不得污染路面和直接排入城市排水管网；
（五）现场作业结束后，应当及时清运建筑土方和垃圾，平整场地，保持周边环境清洁；
（六）在城市道路上施工作业，应当设置明显标志和安全防护设施、制定道路临时通行方案，未经批准不准实施全封闭、断行施工。经批准临时占用城市道路施工作业的，施工单位应当在批准的路段和期限内实施。
分项义务 · 「建设工地、垃圾消纳场所现场作业的，应当遵守下列规定：」
-/
def check_a6c9aa1e22f1_37 := review .obligation 6
theorem rule_a6c9aa1e22f1_37 (xs : List Item) :
    check_a6c9aa1e22f1_37 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a6c9aa1e22f1_37 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a6c9aa1e22f1_37 (List.replicate 6 .yes) = .clear := by decide
example : check_a6c9aa1e22f1_37 (List.replicate 6 .unknown) = .pending := by decide
example : check_a6c9aa1e22f1_37 (List.replicate 5 .no) = .wrongCount := by decide

/- 《商丘市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807c52af1d28
原文
第十一条　市政公共设施、园林绿化、道路和管线铺设施工单位施工，除应当遵守本条例第九条相关规定外，还应当遵守下列规定：
（一）实施挖土、装土、堆土、路面切割、破碎等作业的，不间断在作业表面采取洒水、喷雾等抑尘措施，作业完成后，及时清理现场；
（二）采取分段开挖、分段回填方式施工的，已回填后的沟槽，采取覆盖或者洒水等抑尘措施；未及时回填的，进行覆盖；
（三）因工程技术标准要求，确需晾晒土方的，可以在一定区域内晾晒，晾晒完成后或者在晾晒期间遇到产生扬尘的天气时，及时收拢覆盖。
分项义务 · 「市政公共设施、园林绿化、道路和管线铺设施工单位施工，除应当遵守本条例第九条相关规定外，还应当遵守下列规定：」
-/
def check_331a29eef70e_11 := review .obligation 3
theorem rule_331a29eef70e_11 (xs : List Item) :
    check_331a29eef70e_11 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_331a29eef70e_11 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_331a29eef70e_11 (List.replicate 3 .yes) = .clear := by decide
example : check_331a29eef70e_11 (List.replicate 3 .unknown) = .pending := by decide
example : check_331a29eef70e_11 (List.replicate 2 .no) = .wrongCount := by decide

/- 《商丘市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807c52af1d28
原文
第十三条　公共场所和道路保洁作业应当遵守下列规定：
（一）推行机械化清扫等低尘作业方式；
（二）根据气象条件和扬尘污染防治的需要，增加洒水、喷雾、清扫等频次；
（三）采用人工方式清扫的，符合作业规范。
分项义务 · 「公共场所和道路保洁作业应当遵守下列规定：」
-/
def check_331a29eef70e_13 := review .obligation 3
theorem rule_331a29eef70e_13 (xs : List Item) :
    check_331a29eef70e_13 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_331a29eef70e_13 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_331a29eef70e_13 (List.replicate 3 .yes) = .clear := by decide
example : check_331a29eef70e_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_331a29eef70e_13 (List.replicate 2 .no) = .wrongCount := by decide

/- 《商丘市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807c52af1d28
原文
第十四条　易产生扬尘污染的物料堆放场所、生产场所以及固体废物填埋、回收、利用场所，应当遵守下列规定：
（一）场地、路面进行硬化；
（二）采取密闭方式贮存；不能密闭的，堆场周边设置高于堆存物料的围挡，料堆采取相应的覆盖、喷淋等抑尘措施；
（三）露天装卸物料采取密闭或者喷淋等抑尘措施；输送物料在装料、卸料处配备吸尘、喷淋等防尘设施；
（四）粉碎、筛分、搅拌等生产加工时，采取有效抑尘、防尘、收尘措施。
分项义务 · 「易产生扬尘污染的物料堆放场所、生产场所以及固体废物填埋、回收、利用场所，应当遵守下列规定：」
-/
def check_331a29eef70e_14 := review .obligation 4
theorem rule_331a29eef70e_14 (xs : List Item) :
    check_331a29eef70e_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_331a29eef70e_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_331a29eef70e_14 (List.replicate 4 .yes) = .clear := by decide
example : check_331a29eef70e_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_331a29eef70e_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《商丘市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183833e0faa5943
原文
第二条　本市行政区域内居民住宅区的消防安全管理，适用本条例。
本条例所称居民住宅区是指供家庭居住使用的建筑及配套的设施、设备和相关场地，包括城镇居民住宅区、农村居民集中居住区域等。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本市行政区域内居民住宅区的消防安全管理，适用本条例。」
-/
def domain_a8c97fc4fc55_2 : Domain := ⟨"河南省", "商丘市", "居民住宅区的消防安全管理", false⟩
def check_a8c97fc4fc55_2 := route domain_a8c97fc4fc55_2
theorem rule_a8c97fc4fc55_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a8c97fc4fc55_2 p c fact other = .included ↔ territory domain_a8c97fc4fc55_2 p c ∧
    fact domain_a8c97fc4fc55_2.subject = .yes ∧ (domain_a8c97fc4fc55_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a8c97fc4fc55_2 p c fact other
example : check_a8c97fc4fc55_2 "河南省" "商丘市" (fun _ => .yes) .no = .included := by decide
example : check_a8c97fc4fc55_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a8c97fc4fc55_2 "河南省" "商丘市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《商丘市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183833e0faa5943
原文
第七条　应急管理部门应当履行下列职责：
（一）加强消防法律、法规的宣传，督促、指导、协助有关单位做好消防宣传教育工作；
（二）将消防救援机构确定的本行政区域消防安全重点单位报本级人民政府备案；
（三）将消防救援机构在居民住宅区消防监督检查中发现的重大火灾隐患书面报告本级人民政府；
（四）法律、法规规定的其他职责。
分项义务 · 「应急管理部门应当履行下列职责：」
-/
def check_a8c97fc4fc55_7 := review .obligation 4
theorem rule_a8c97fc4fc55_7 (xs : List Item) :
    check_a8c97fc4fc55_7 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a8c97fc4fc55_7 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a8c97fc4fc55_7 (List.replicate 4 .yes) = .clear := by decide
example : check_a8c97fc4fc55_7 (List.replicate 4 .unknown) = .pending := by decide
example : check_a8c97fc4fc55_7 (List.replicate 3 .no) = .wrongCount := by decide

/- 《商丘市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183833e0faa5943
原文
第八条　消防救援机构应当履行下列职责：
（一）加强消防法律、法规的宣传，督促、指导、协助有关单位做好消防宣传教育工作，对专职消防队、志愿消防队进行业务指导；
（二）依法开展消防监督检查；
（三）依法查处消防安全违法行为，督促火灾隐患整改，及时通报重大火灾隐患；
（四）实施居民住宅区火灾扑救，依法调查火灾事故；
（五）指导乡镇人民政府、街道办事处和有关部门、企事业单位履行消防安全职责；
（六）法律、法规规定的其他职责。
分项义务 · 「消防救援机构应当履行下列职责：」
-/
def check_a8c97fc4fc55_8 := review .obligation 6
theorem rule_a8c97fc4fc55_8 (xs : List Item) :
    check_a8c97fc4fc55_8 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a8c97fc4fc55_8 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a8c97fc4fc55_8 (List.replicate 6 .yes) = .clear := by decide
example : check_a8c97fc4fc55_8 (List.replicate 6 .unknown) = .pending := by decide
example : check_a8c97fc4fc55_8 (List.replicate 5 .no) = .wrongCount := by decide

/- 《商丘市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183833e0faa5943
原文
第十条　住房城乡建设部门应当履行下列职责：
（一）负责居民住宅区内特殊建设工程的消防设计审查、消防验收，以及其他建设工程的消防验收备案、抽查；
（二）负责居民住宅区内建筑所用外墙保温材料的监督管理；
（三）指导、督促物业服务企业按照物业服务合同约定履行消防安全职责；
（四）指导业主依照有关规定使用专项维修资金对共用的消防设施进行维修、更新和改造；
（五）法律、法规规定的其他职责。
分项义务 · 「住房城乡建设部门应当履行下列职责：」
-/
def check_a8c97fc4fc55_10 := review .obligation 5
theorem rule_a8c97fc4fc55_10 (xs : List Item) :
    check_a8c97fc4fc55_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a8c97fc4fc55_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a8c97fc4fc55_10 (List.replicate 5 .yes) = .clear := by decide
example : check_a8c97fc4fc55_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_a8c97fc4fc55_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《商丘市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807d179f1087
原文
第十七条　生态环境主管部门应当履行下列职责：
（一）按照市区饮用水水源保护专项规划，编制市区饮用水水源保护区水污染防治方案；
（二）加强市区饮用水水源水质的安全监督和监测工作，建立动态监测机制，每月二十日前向社会公布上月水质监测信息；
（三）依法查处影响市区饮用水水源水质的违法行为；
（四）监督相关单位落实水污染事故应急准备工作；
（五）应当履行的其他职责。
分项义务 · 「生态环境主管部门应当履行下列职责：」
-/
def check_da10778a139f_17 := review .obligation 5
theorem rule_da10778a139f_17 (xs : List Item) :
    check_da10778a139f_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_da10778a139f_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_da10778a139f_17 (List.replicate 5 .yes) = .clear := by decide
example : check_da10778a139f_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_da10778a139f_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《商丘市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807d179f1087
原文
第十八条　水行政主管部门应当履行下列职责：
（一）制定市区饮用水水资源的中长期供求规划；
（二）制订水量分配方案和年度水量调度计划，合理配置水资源，优先保证饮用水的供应；
（三）实施水库水位、入库水量监测，在水库水位下降，水量影响供水安全时及时采取措施；
（四）做好市区饮用水地下水源动态监测，定期开展区域地下水评价；
（五）做好水土保持、水土流失状况监测；
（六）加强涉水工程建设项目的监督管理；
（七）应当履行的其他职责。
分项义务 · 「水行政主管部门应当履行下列职责：」
-/
def check_da10778a139f_18 := review .obligation 7
theorem rule_da10778a139f_18 (xs : List Item) :
    check_da10778a139f_18 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_da10778a139f_18 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_da10778a139f_18 (List.replicate 7 .yes) = .clear := by decide
example : check_da10778a139f_18 (List.replicate 7 .unknown) = .pending := by decide
example : check_da10778a139f_18 (List.replicate 6 .no) = .wrongCount := by decide

/- 《商丘市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807d179f1087
原文
第十九条　农业等有关部门和单位应当履行下列职责：
（一）农业主管部门负责对市区饮用水水源保护区内水产养殖和农业种植的监督管理，指导发展绿色农业和科学施用肥料，实行秸秆综合利用，控制农业面源污染；
（二）畜牧主管部门负责指导市区饮用水水源保护区内畜禽养殖废弃物的综合利用和病死畜禽无害化处理；
（三）国土资源主管部门负责市区饮用水水源保护区内土地的使用审批和监督管理；
（四）城乡规划主管部门负责指导市区饮用水水源保护区内的村镇规划；
（五）住房城乡建设主管部门负责指导市区饮用水水源保护区内的村镇建设管理、人居生态环境改善；
（六）林业主管部门负责实施市区饮用水水源保护区内生态涵养林、湿地保护区、生态隔离带建设以及保护区内退耕还林还草；
（七）卫生计生主管部门负责市区饮用水水源水质的卫生监督监测和评价；
（八）供水单位应当编制市区饮用水水源污染事故应急预案，做好取水口和出水口的水质检测工作，发现取水口水质不符合市区饮用水水源水质标准或者出水口水质不符合饮用水卫生标准的，应当立即启动水安全突发事件应急预案，依法采取有关应急措施；
（九）其他有关部门和单位，应当按照各自职责做好市区饮用水水源保护工作。
分项义务 · 「农业等有关部门和单位应当履行下列职责：」
-/
def check_da10778a139f_19 := review .obligation 9
theorem rule_da10778a139f_19 (xs : List Item) :
    check_da10778a139f_19 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_da10778a139f_19 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_da10778a139f_19 (List.replicate 9 .yes) = .clear := by decide
example : check_da10778a139f_19 (List.replicate 9 .unknown) = .pending := by decide
example : check_da10778a139f_19 (List.replicate 8 .no) = .wrongCount := by decide

/- 《商丘市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15
原文
第九条　公民在公共场所应当遵守下列规范：
（一）崇尚生态文明，爱护生态环境，减少对大气、水、土壤的污染和自然资源的浪费；
（二）爱护公共设施，保持环境卫生；
（三）着装整洁得体，言行举止文明；
（四）文明如厕，保持公厕卫生；
（五）在公共场所咳嗽、打喷嚏时应当遮掩口鼻,患有流行性感冒等呼吸道传染性疾病时,或者传染性呼吸道疾病疫情发生时,应当佩戴口罩；
（六）在购物、就医、买票、乘车、入场时，遵守秩序，不得随意插队；
（七）不得争吵谩骂、大声喧哗；
（八）不得践踏草坪、攀折花草树木；
（九）不得随意排放污水、乱扔垃圾；
（十）不得乱涂、乱画；
（十一）不得随地吐痰、便溺；
（十二）不得擅自在道路、广场、公园等从事经营活动；
（十三）不得酗酒滋事；
（十四）不得在禁止吸烟的场所和区域吸烟；
（十五）其他应当遵守的文明行为。
分项义务 · 「公民在公共场所应当遵守下列规范：」
-/
def check_441ce5c388cc_9 := review .obligation 15
theorem rule_441ce5c388cc_9 (xs : List Item) :
    check_441ce5c388cc_9 xs = .unmet ↔ xs.length = 15 ∧ Item.no ∈ xs :=
  finding_iff .obligation 15 xs
example : check_441ce5c388cc_9 (.no :: List.replicate 14 .unknown) = .unmet := by decide
example : check_441ce5c388cc_9 (List.replicate 15 .yes) = .clear := by decide
example : check_441ce5c388cc_9 (List.replicate 15 .unknown) = .pending := by decide
example : check_441ce5c388cc_9 (List.replicate 14 .no) = .wrongCount := by decide

/- 《商丘市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15
原文
第十五条　饲养犬只应当遵守下列规范：
（一）不得在居民生活区饲养列入禁养名录的犬只；
（二）办理犬只登记，注射疫苗；
（三）携带犬只出户由成年人用束犬链牵领；
（四）携带犬只乘坐电梯或者上下楼梯，主动避让他人；
（五）不得携带除导盲犬、扶助犬等特种犬之外的犬只进入学校、博物馆、商场等公共场所或者乘坐公共交通工具；
（六）避免犬只噪音扰民，及时清理犬只在公共区域排泄的粪便。
饲养其他宠物，应当遵守相关法律、法规规定，管理好所养宠物，保持环境卫生，避免干扰他人生活。
分项义务 · 「饲养犬只应当遵守下列规范：」
-/
def check_441ce5c388cc_15 := review .obligation 6
theorem rule_441ce5c388cc_15 (xs : List Item) :
    check_441ce5c388cc_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_441ce5c388cc_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_441ce5c388cc_15 (List.replicate 6 .yes) = .clear := by decide
example : check_441ce5c388cc_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_441ce5c388cc_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《商丘市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15
原文
第十六条　驾驶机动车辆应当遵守下列规范：
（一）不得强行超车，不得随意变道、掉头、乱鸣笛；
（二）通过人行横道或者路口礼让行人；
（三）拥堵、缓行路段互相礼让，按顺序通行；
（四）主动让行消防车、救护车、工程救险车、警车、校车；
（五）夜间会车时，主动关闭远光灯；
（六）不得从车窗内向外抛掷物品；
（七）通过积水路段，减速慢行，防止积水溅污他人；
（八）停车入位，有序停放。
公交汽车、出租汽车、长（短）途客运汽车驾驶员应当保持车辆干净整洁，使用文明用语，不得拒载、抢道。
分项义务 · 「驾驶机动车辆应当遵守下列规范：」
-/
def check_441ce5c388cc_16 := review .obligation 8
theorem rule_441ce5c388cc_16 (xs : List Item) :
    check_441ce5c388cc_16 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_441ce5c388cc_16 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_441ce5c388cc_16 (List.replicate 8 .yes) = .clear := by decide
example : check_441ce5c388cc_16 (List.replicate 8 .unknown) = .pending := by decide
example : check_441ce5c388cc_16 (List.replicate 7 .no) = .wrongCount := by decide

/- 《商丘市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15
原文
第十七条　驾驶非机动车辆应当遵守下列规范：
（一）按照交通信号指示通行；
（二）按照规定车道行驶，注意避让行人和其他车辆，不得在机动车道和人行道行驶；
（三）不得逆向行驶；
（四）不得在限行的区域、路段以及时间内行驶；
（五）在停止线以外等待交通信号指示；
（六）在规定地点有序停放车辆，在未设停放点的区域停放，不得妨碍其他车辆、行人通行；
（七）骑乘电动自行车应当佩戴安全头盔。
分项义务 · 「驾驶非机动车辆应当遵守下列规范：」
-/
def check_441ce5c388cc_17 := review .obligation 7
theorem rule_441ce5c388cc_17 (xs : List Item) :
    check_441ce5c388cc_17 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_441ce5c388cc_17 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_441ce5c388cc_17 (List.replicate 7 .yes) = .clear := by decide
example : check_441ce5c388cc_17 (List.replicate 7 .unknown) = .pending := by decide
example : check_441ce5c388cc_17 (List.replicate 6 .no) = .wrongCount := by decide

/- 《商丘市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0acc8926102
原文
第二条　在本市行政区域内从事气象灾害的监测、预报、预警、调查、评估和防灾、减灾等防御活动，适用本条例。
本条例所称气象灾害，是指因暴雨（雪）、干旱、大风（沙尘暴）、雷电、高温、低温、寒潮、霜冻、龙卷风、飑线、台风、冰雹、大雾、连阴雨、冰冻、干热风和霾等造成的灾害。
水旱灾害、地质灾害、森林火灾等因气象因素引发的衍生、次生灾害的防御工作，适用有关法律、法规的规定。
地域和事项 · 「在本市行政区域内从事气象灾害的监测、预报、预警、调查、评估和防灾、减灾等防御活动，适用本条例。」
-/
def domain_ee5e55183f5b_2 : Domain := ⟨"河南省", "商丘市", "从事气象灾害的监测、预报、预警、调查、评估和防灾、减灾等防御活动", false⟩
def check_ee5e55183f5b_2 := route domain_ee5e55183f5b_2
theorem rule_ee5e55183f5b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ee5e55183f5b_2 p c fact other = .included ↔ territory domain_ee5e55183f5b_2 p c ∧
    fact domain_ee5e55183f5b_2.subject = .yes ∧ (domain_ee5e55183f5b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ee5e55183f5b_2 p c fact other
example : check_ee5e55183f5b_2 "河南省" "商丘市" (fun _ => .yes) .no = .included := by decide
example : check_ee5e55183f5b_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ee5e55183f5b_2 "河南省" "商丘市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文
第二条　本市行政区域内淮海战役红色资源的保护管理、传承弘扬等活动及其保障监督，适用本条例。
地域和事项 · 「本市行政区域内淮海战役红色资源的保护管理、传承弘扬等活动及其保障监督，适用本条例。」
-/
def domain_797cf8e6ff6f_2 : Domain := ⟨"河南省", "商丘市", "淮海战役红色资源的保护管理、传承弘扬等活动及其保障监督", false⟩
def check_797cf8e6ff6f_2 := route domain_797cf8e6ff6f_2
theorem rule_797cf8e6ff6f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_797cf8e6ff6f_2 p c fact other = .included ↔ territory domain_797cf8e6ff6f_2 p c ∧
    fact domain_797cf8e6ff6f_2.subject = .yes ∧ (domain_797cf8e6ff6f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_797cf8e6ff6f_2 p c fact other
example : check_797cf8e6ff6f_2 "河南省" "商丘市" (fun _ => .yes) .no = .included := by decide
example : check_797cf8e6ff6f_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_797cf8e6ff6f_2 "河南省" "商丘市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文
第二十条　淮海战役红色资源保护责任人应当履行下列职责：
（一）开展保养、维护和修缮、修复；
（二）定期更新记录档案，实施动态管理；
（三）落实日常巡查、防火、防盗、防损坏等安全措施；
（四）发现重大险情或者隐患，立即向有关部门或者所在地乡镇人民政府、街道办事处报告并采取相应抢救保护措施；
（五）配合有关部门进行监督检查；
（六）对外开放的，组织做好参观管理；
（七）法律、法规规定的其他职责。
分项义务 · 「淮海战役红色资源保护责任人应当履行下列职责：」
-/
def check_797cf8e6ff6f_20 := review .obligation 7
theorem rule_797cf8e6ff6f_20 (xs : List Item) :
    check_797cf8e6ff6f_20 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_797cf8e6ff6f_20 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_797cf8e6ff6f_20 (List.replicate 7 .yes) = .clear := by decide
example : check_797cf8e6ff6f_20 (List.replicate 7 .unknown) = .pending := by decide
example : check_797cf8e6ff6f_20 (List.replicate 6 .no) = .wrongCount := by decide

end LocalLaw.Supplement
