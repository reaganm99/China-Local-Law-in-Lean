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

/- 《新乡市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77
原文
第二条　本市行政区域内中小学校、幼儿园的规划和建设，适用本条例。
地域和事项 · 「本市行政区域内中小学校、幼儿园的规划和建设，适用本条例。」
-/
def domain_bc5d833a08e2_2 : Domain := ⟨"河南省", "新乡市", "中小学校、幼儿园的规划和建设", false⟩
def check_bc5d833a08e2_2 := route domain_bc5d833a08e2_2
theorem rule_bc5d833a08e2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bc5d833a08e2_2 p c fact other = .included ↔ territory domain_bc5d833a08e2_2 p c ∧
    fact domain_bc5d833a08e2_2.subject = .yes ∧ (domain_bc5d833a08e2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bc5d833a08e2_2 p c fact other
example : check_bc5d833a08e2_2 "河南省" "新乡市" (fun _ => .yes) .no = .included := by decide
example : check_bc5d833a08e2_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bc5d833a08e2_2 "河南省" "新乡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《新乡市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77
原文
第十四条　修改中小学校、幼儿园专项规划，应当履行下列程序：
（一）组织专家对修改的必要性和可行性进行论证；
（二）在本地主要媒体上公示或者采用其他方式征求公众意见，并组织听证；
（三）征求同级人民代表大会常务委员会的意见；
（四）依法提出修改建议并附论证、公示、听证等相关材料，报原审批机关审查同意；
（五）经原审批机关审查同意后，编制修改方案。
中小学校、幼儿园专项规划修改后，应当按照本条例规定的程序审批、备案和公布。
分项义务 · 「修改中小学校、幼儿园专项规划，应当履行下列程序：」
-/
def check_bc5d833a08e2_14 := review .obligation 5
theorem rule_bc5d833a08e2_14 (xs : List Item) :
    check_bc5d833a08e2_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_bc5d833a08e2_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_bc5d833a08e2_14 (List.replicate 5 .yes) = .clear := by decide
example : check_bc5d833a08e2_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_bc5d833a08e2_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《新乡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd1534938a4
原文
第二条　本市行政区域内传统村落的申报、认定、规划、保护和利用，适用本条例。
本条例所称传统村落，是指拥有物质形态和非物质形态文化遗产，具有较高的历史、文化、科学、艺术、社会、经济价值，列入国家级、省级、市级传统村落名录的村落。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本市行政区域内传统村落的申报、认定、规划、保护和利用，适用本条例。」
-/
def domain_1cb0576e86c9_2 : Domain := ⟨"河南省", "新乡市", "传统村落的申报、认定、规划、保护和利用", false⟩
def check_1cb0576e86c9_2 := route domain_1cb0576e86c9_2
theorem rule_1cb0576e86c9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1cb0576e86c9_2 p c fact other = .included ↔ territory domain_1cb0576e86c9_2 p c ∧
    fact domain_1cb0576e86c9_2.subject = .yes ∧ (domain_1cb0576e86c9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1cb0576e86c9_2 p c fact other
example : check_1cb0576e86c9_2 "河南省" "新乡市" (fun _ => .yes) .no = .included := by decide
example : check_1cb0576e86c9_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1cb0576e86c9_2 "河南省" "新乡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《新乡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd1534938a4
原文
第六条　传统村落所在地乡镇人民政府、街道办事处应当履行下列职责：
（一）编制、实施传统村落保护发展规划；
（二）制定传统村落保护实施方案，组织实施传统村落保护项目；
（三）负责传统村落的管理、维护、风貌整治；
（四）完善传统村落基础设施、公共服务设施，改善人居环境；
（五）依法做好古建筑等文物的保护工作；
（六）落实消防安全责任；
（七）指导、督促村民委员会做好传统村落保护工作；
（八）法律、法规规定的其他职责。
分项义务 · 「传统村落所在地乡镇人民政府、街道办事处应当履行下列职责：」
-/
def check_1cb0576e86c9_6 := review .obligation 8
theorem rule_1cb0576e86c9_6 (xs : List Item) :
    check_1cb0576e86c9_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_1cb0576e86c9_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_1cb0576e86c9_6 (List.replicate 8 .yes) = .clear := by decide
example : check_1cb0576e86c9_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_1cb0576e86c9_6 (List.replicate 7 .no) = .wrongCount := by decide

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文
第十二条　城市市容和环境卫生责任区的责任人应当履行下列责任：
（一）保持市容整洁，无乱设摊、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放、乱圈占、乱停放等行为；
（二）保持环境卫生，按照规定维护环境卫生设施，无暴露垃圾、粪便、污水和引发病媒生物孳生的其他污染源，及时清除影响通行的积雪残冰；
（三）对责任区内发生损害城市市容和环境卫生的行为予以劝阻，被劝阻人拒不改正的，及时报告城市市容和环境卫生行政主管部门处理；
（四）法律、法规规定的其他城市市容和环境卫生管理责任。
分项义务 · 「城市市容和环境卫生责任区的责任人应当履行下列责任：」
-/
def check_c7acdcf67786_12 := review .obligation 4
theorem rule_c7acdcf67786_12 (xs : List Item) :
    check_c7acdcf67786_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c7acdcf67786_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c7acdcf67786_12 (List.replicate 4 .yes) = .clear := by decide
example : check_c7acdcf67786_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_c7acdcf67786_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文
第十四条　城市建（构）筑物应当符合下列规定：
（一）建（构）筑物外立面应当保持完好、整洁、美观，出现残破等情况应当及时修复；
（二）主要街道两侧和重点区域的建筑物顶部、阳（平）台外和窗外，不得堆放、吊挂或者晾晒有碍城市容貌的物品；
（三）禁止依附于建（构）筑物违法搭建附属设施。
主要街道和重点区域由市、县（市）人民政府确定并公布。
分项义务 · 「城市建（构）筑物应当符合下列规定：」
-/
def check_c7acdcf67786_14 := review .obligation 3
theorem rule_c7acdcf67786_14 (xs : List Item) :
    check_c7acdcf67786_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_c7acdcf67786_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_c7acdcf67786_14 (List.replicate 3 .yes) = .clear := by decide
example : check_c7acdcf67786_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_c7acdcf67786_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《新乡市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f4e586046b4
原文
第十条　产生建筑垃圾的工程施工现场应当符合下列规定：
（一）配备管理人员；
（二）设置符合相关技术规范的围蔽设施；
（三）分类收集、贮存建筑垃圾；
（四）采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施；
（五）在核准时间内清运完毕建筑垃圾，因特殊原因未清运完毕的，采取防尘网遮盖、防滑坡等措施；
（六）法律、法规的其他规定。
分项义务 · 「产生建筑垃圾的工程施工现场应当符合下列规定：」
-/
def check_fc7c392e9bd1_10 := review .obligation 6
theorem rule_fc7c392e9bd1_10 (xs : List Item) :
    check_fc7c392e9bd1_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_fc7c392e9bd1_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_fc7c392e9bd1_10 (List.replicate 6 .yes) = .clear := by decide
example : check_fc7c392e9bd1_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_fc7c392e9bd1_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《新乡市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f4e586046b4
原文
第十二条　建筑垃圾运输单位应当遵守下列规定：
（一）不得超出核准范围承运建筑垃圾；
（二）保持运输车辆整洁，统一外观标识，安装并规范使用行驶记录仪、卫星定位系统等装置；
（三）运输车辆随车携带建筑垃圾处置核准文件；
（四）按照规定的路线、时间行驶；
（五）将建筑垃圾运输至经核准的建筑垃圾处置场所、综合利用场所或者中转场所；
（六）法律、法规的其他规定。
分项义务 · 「建筑垃圾运输单位应当遵守下列规定：」
-/
def check_fc7c392e9bd1_12 := review .obligation 6
theorem rule_fc7c392e9bd1_12 (xs : List Item) :
    check_fc7c392e9bd1_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_fc7c392e9bd1_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_fc7c392e9bd1_12 (List.replicate 6 .yes) = .clear := by decide
example : check_fc7c392e9bd1_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_fc7c392e9bd1_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《新乡市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f4e586046b4
原文
第十四条　建筑垃圾处置场所、综合利用场所和中转场所应当符合下列规定：
（一）具备符合作业需要的机械设备、场地和摊铺、碾压、照明、排水、消防、消毒等设施；
（二）分区作业，采取围蔽、覆盖、洒水抑尘、冲洗地面和车辆等防尘降尘措施；
（三）制定、实施环境卫生和安全管理制度，安排专人现场管理；
（四）对进入场所的运输车辆、处理建筑垃圾的种类及数量等情况进行记录，并及时上传至建筑垃圾管理综合信息平台；
（五）法律、法规的其他规定。
分项义务 · 「建筑垃圾处置场所、综合利用场所和中转场所应当符合下列规定：」
-/
def check_fc7c392e9bd1_14 := review .obligation 5
theorem rule_fc7c392e9bd1_14 (xs : List Item) :
    check_fc7c392e9bd1_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_fc7c392e9bd1_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_fc7c392e9bd1_14 (List.replicate 5 .yes) = .clear := by decide
example : check_fc7c392e9bd1_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_fc7c392e9bd1_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文
第二十四条　房屋建筑、拆迁改造、市政基础设施施工、城市规划区内水利工程施工和道路建设工程施工及园林绿化施工等可能产生扬尘污染活动的施工现场，应当采取下列措施：
（一）建设项目开工前，在施工现场周边设置硬质围挡并进行维护；暂未开工的建设用地，对裸露地面进行覆盖；超过三个月未开工的，应当采取绿化、铺装或者遮盖等防尘措施；
（二）在施工现场出入口公示施工现场负责人、扬尘污染控制措施、举报电话、举报微信公众号等信息；
（三）在施工现场出口处设置车辆冲洗设施并配套设置排水、泥浆沉淀设施，施工车辆不得带泥上路行驶，施工现场道路及进出口周边道路不得有泥土和建筑垃圾；
（四）施工现场出入口、主要道路、加工区等采取硬化处理措施，确因生态和耕种等原因不能硬化的，应当采取其他有效抑尘措施；
（五）施工场地堆放水泥、灰土、砂石、建筑垃圾、工程渣土、建筑土方等易产生扬尘污染物料的，应当采取遮盖、密闭或者其他抑尘措施；建筑垃圾应当及时清运，不得无许可证清运和随意倾倒；
（六）禁止在施工工地现场搅拌混凝土和砂浆；
（七）施工现场铺贴各类瓷砖、石板材等装饰块件的，禁止采用干式方法切割；
（八）规模以上施工工地应当安装在线监测和视频监控，并与当地行业主管部门联网；
（九）气象预报风速达到四级以上时，应当停止土石方作业、拆除工程以及其他可能产生扬尘污染的施工；
（十）其他应当采取的防尘措施。
分项义务 · 「房屋建筑、拆迁改造、市政基础设施施工、城市规划区内水利工程施工和道路建设工程施工及园林绿化施工等可能产生扬尘污染活动的施工现场，应当采取下列措施：」
-/
def check_91996095d3f3_24 := review .obligation 10
theorem rule_91996095d3f3_24 (xs : List Item) :
    check_91996095d3f3_24 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_91996095d3f3_24 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_91996095d3f3_24 (List.replicate 10 .yes) = .clear := by decide
example : check_91996095d3f3_24 (List.replicate 10 .unknown) = .pending := by decide
example : check_91996095d3f3_24 (List.replicate 9 .no) = .wrongCount := by decide

/- 《新乡市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f45f753bf080b
原文
第二条　本市行政区域内居民住宅区消防安全管理，适用本条例。
本条例所称居民住宅区是指供家庭居住使用的建筑及配套的设施、设备和相关场地，包括城镇居民住宅区、农村居民集中居住区域等。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本市行政区域内居民住宅区消防安全管理，适用本条例。」
-/
def domain_589576e42ca4_2 : Domain := ⟨"河南省", "新乡市", "居民住宅区消防安全管理", false⟩
def check_589576e42ca4_2 := route domain_589576e42ca4_2
theorem rule_589576e42ca4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_589576e42ca4_2 p c fact other = .included ↔ territory domain_589576e42ca4_2 p c ∧
    fact domain_589576e42ca4_2.subject = .yes ∧ (domain_589576e42ca4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_589576e42ca4_2 p c fact other
example : check_589576e42ca4_2 "河南省" "新乡市" (fun _ => .yes) .no = .included := by decide
example : check_589576e42ca4_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_589576e42ca4_2 "河南省" "新乡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《新乡市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a5d7acd0851
原文
第二条　本市行政区域内的政务服务工作，适用本条例。
本条例所称政务服务，是指行政机关、法律法规授权的组织和公用企事业单位（以下称政务服务部门）为单位和个人（以下称申请人）依法办理政务服务事项的活动。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本市行政区域内的政务服务工作，适用本条例。」
-/
def domain_2ddb49be5c22_2 : Domain := ⟨"河南省", "新乡市", "的政务服务工作", false⟩
def check_2ddb49be5c22_2 := route domain_2ddb49be5c22_2
theorem rule_2ddb49be5c22_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2ddb49be5c22_2 p c fact other = .included ↔ territory domain_2ddb49be5c22_2 p c ∧
    fact domain_2ddb49be5c22_2.subject = .yes ∧ (domain_2ddb49be5c22_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2ddb49be5c22_2 p c fact other
example : check_2ddb49be5c22_2 "河南省" "新乡市" (fun _ => .yes) .no = .included := by decide
example : check_2ddb49be5c22_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2ddb49be5c22_2 "河南省" "新乡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《新乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213e87ca22778
原文
第二条　本市行政区域内的文明行为促进及其相关工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进及其相关工作，适用本条例。」
-/
def domain_7455332e5ef5_2 : Domain := ⟨"河南省", "新乡市", "的文明行为促进及其相关工作", false⟩
def check_7455332e5ef5_2 := route domain_7455332e5ef5_2
theorem rule_7455332e5ef5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7455332e5ef5_2 p c fact other = .included ↔ territory domain_7455332e5ef5_2 p c ∧
    fact domain_7455332e5ef5_2.subject = .yes ∧ (domain_7455332e5ef5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7455332e5ef5_2 p c fact other
example : check_7455332e5ef5_2 "河南省" "新乡市" (fun _ => .yes) .no = .included := by decide
example : check_7455332e5ef5_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7455332e5ef5_2 "河南省" "新乡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文
第十八条　在河道管理范围内，禁止下列行为：
（一）建设妨碍行洪的建筑物、构筑物；
（二）种植阻碍行洪的树木、高秆作物（堤防防护林除外）；
（三）弃置、倾倒或者填埋矿渣、石渣、煤灰、渣土、秸秆、垃圾等妨碍行洪的废弃物；
（四）其他危害河道保护与管理的行为。
分项禁止 · 「在河道管理范围内，禁止下列行为：」
-/
def check_1804721f0bae_18 := review .prohibition 4
theorem rule_1804721f0bae_18 (xs : List Item) :
    check_1804721f0bae_18 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_1804721f0bae_18 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_1804721f0bae_18 (List.replicate 4 .no) = .clear := by decide
example : check_1804721f0bae_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_1804721f0bae_18 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文
第二十一条　任何单位和个人未经许可不得从事河道采砂活动。从事河道采砂活动应当遵守下列规定：
（一）按照河道采砂许可的开采地点、期限、范围、深度、作业方式等进行采砂；
（二）不得将河道采砂业务转包给其他单位和个人；
（三）及时将砂石清运出河道、平整弃料堆体、修复河道生态；
（四）严格按照夜间停歇制度采砂；
（五）法律、法规的其他规定。
分项义务 · 「从事河道采砂活动应当遵守下列规定：」
-/
def check_1804721f0bae_21 := review .obligation 5
theorem rule_1804721f0bae_21 (xs : List Item) :
    check_1804721f0bae_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1804721f0bae_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1804721f0bae_21 (List.replicate 5 .yes) = .clear := by decide
example : check_1804721f0bae_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_1804721f0bae_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《新乡市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
原文
第二条　本市行政区域内集中供热的规划、建设、经营、使用及其监督管理活动，适用本条例。
本条例所称集中供热，是指利用热源产生的蒸汽、热水通过管网向热用户有偿提供生活用热的行为。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本市行政区域内集中供热的规划、建设、经营、使用及其监督管理活动，适用本条例。」
-/
def domain_31d9dd2d0ee7_2 : Domain := ⟨"河南省", "新乡市", "集中供热的规划、建设、经营、使用及其监督管理活动", false⟩
def check_31d9dd2d0ee7_2 := route domain_31d9dd2d0ee7_2
theorem rule_31d9dd2d0ee7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_31d9dd2d0ee7_2 p c fact other = .included ↔ territory domain_31d9dd2d0ee7_2 p c ∧
    fact domain_31d9dd2d0ee7_2.subject = .yes ∧ (domain_31d9dd2d0ee7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_31d9dd2d0ee7_2 p c fact other
example : check_31d9dd2d0ee7_2 "河南省" "新乡市" (fun _ => .yes) .no = .included := by decide
example : check_31d9dd2d0ee7_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_31d9dd2d0ee7_2 "河南省" "新乡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《新乡市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
原文
第二十三条　热经营企业应当履行下列义务：
（一）供热期前注水、试压，供热开始之日十五日前具备供热条件，五日前开始热态运行；
（二）按照国家标准建立科学规范的供热指标体系，保证供热期间安全、稳定、连续供热；
（三）合理布局、规范建设供热服务中心，配备与供热规模相适应的专业技术人员；
（四）建立供热服务承诺制度，向社会公示服务内容、服务标准、办事程序、收费标准、服务电话和投诉电话，在供热期间实行二十四小时服务，及时处理用户合理诉求；
（五）建立供热设施巡检制度，对管理范围内的供热设施进行定期检查，及时消除安全隐患；
（六）建立热用户室温抽测制度，实行定期检测；
（七）接受集中供热主管部门的监督检查；
（八）法律、法规规定的其他义务。
分项义务 · 「热经营企业应当履行下列义务：」
-/
def check_31d9dd2d0ee7_23 := review .obligation 8
theorem rule_31d9dd2d0ee7_23 (xs : List Item) :
    check_31d9dd2d0ee7_23 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_31d9dd2d0ee7_23 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_31d9dd2d0ee7_23 (List.replicate 8 .yes) = .clear := by decide
example : check_31d9dd2d0ee7_23 (List.replicate 8 .unknown) = .pending := by decide
example : check_31d9dd2d0ee7_23 (List.replicate 7 .no) = .wrongCount := by decide

end LocalLaw.Supplement
