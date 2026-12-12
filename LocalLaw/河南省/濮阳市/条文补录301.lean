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

/- 《濮阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
原文
第二条　本市行政区域内中小学校、幼儿园的规划建设，适用本条例。
本条例所称中小学校，包括全日制小学、初级中学（含九年一贯制）、普通高中（含完全中学）。
本条例未作规定的，适用有关法律、法规规定。
地域和事项 · 「本市行政区域内中小学校、幼儿园的规划建设，适用本条例。」
-/
def domain_27540e950a77_2 : Domain := ⟨"河南省", "濮阳市", "中小学校、幼儿园的规划建设", false⟩
def check_27540e950a77_2 := route domain_27540e950a77_2
theorem rule_27540e950a77_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_27540e950a77_2 p c fact other = .included ↔ territory domain_27540e950a77_2 p c ∧
    fact domain_27540e950a77_2.subject = .yes ∧ (domain_27540e950a77_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_27540e950a77_2 p c fact other
example : check_27540e950a77_2 "河南省" "濮阳市" (fun _ => .yes) .no = .included := by decide
example : check_27540e950a77_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_27540e950a77_2 "河南省" "濮阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《濮阳市停车管理服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc76b5dd5b4b
原文
第二十八条　停车设施管理服务应当遵守下列规定：
（一）配备相应的管理人员，负责维护停车秩序，提供停车服务，协助疏导停车场出入口的交通；
（二）保持停车场标志、标线等交通安全设施正常使用；
（三）实行收费管理的，在出入口的显著位置设置信息公示牌，标明经营者信息、备案证明、开放时间、服务内容、泊位数量，以及收费依据、收费标准、免费时长、停车场管理责任和监督电话等信息；
（四）经营性停车设施实行智能化管理，将相关信息实时接入全市智慧停车管理服务系统；
（五）维护并保障新能源停车设施、无障碍停车设施的正常使用；
（六）实行收费管理的，满足多元化支付需求，出具合法收费票据；
（七）做好防火、防盗、防汛等安全防范工作，发生火灾、盗窃、汛情、场内交通事故等情况时，应当依法采取紧急措施并及时向有关部门报告；
（八）法律、法规的其他规定。
分项义务 · 「停车设施管理服务应当遵守下列规定：」
-/
def check_7ae6a03363fe_28 := review .obligation 8
theorem rule_7ae6a03363fe_28 (xs : List Item) :
    check_7ae6a03363fe_28 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_7ae6a03363fe_28 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_7ae6a03363fe_28 (List.replicate 8 .yes) = .clear := by decide
example : check_7ae6a03363fe_28 (List.replicate 8 .unknown) = .pending := by decide
example : check_7ae6a03363fe_28 (List.replicate 7 .no) = .wrongCount := by decide

/- 《濮阳市停车管理服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc76b5dd5b4b
原文
第二十九条　机动车停放者应当遵守下列规定：
（一）在允许停放的区域、时段停放车辆；
（二）遵守管理规定，服从管理人员指挥，按照交通标志和标线的指示行驶或者停放；
（三）正确使用和爱护停车设备、设施；
（四）按照规定缴纳停车服务费用；
（五）法律、法规的其他规定。
分项义务 · 「机动车停放者应当遵守下列规定：」
-/
def check_7ae6a03363fe_29 := review .obligation 5
theorem rule_7ae6a03363fe_29 (xs : List Item) :
    check_7ae6a03363fe_29 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7ae6a03363fe_29 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7ae6a03363fe_29 (List.replicate 5 .yes) = .clear := by decide
example : check_7ae6a03363fe_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_7ae6a03363fe_29 (List.replicate 4 .no) = .wrongCount := by decide

/- 《濮阳市停车管理服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc76b5dd5b4b
原文
第三十条　任何单位和个人不得实施下列行为：
（一）擅自设置、毁损、撤除道路停车泊位标志、标线；
（二）擅自采取接坡，设置地桩、地锁等障碍物以及其他方式圈占公共停车泊位；
（三）占用道路停车泊位从事车辆销售、维修、清洗等经营性活动；
（四）擅自利用公共场地收取停车费用；
（五）违规占用无障碍停车泊位、新能源专用停车泊位；
（六）在道路停车设施、设备上涂抹刻划或者张贴悬挂广告、招牌、标语等；
（七）将废弃的机动车在道路、广场等公共区域停放；
（八）违反法律、法规规定的其他行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_7ae6a03363fe_30 := review .prohibition 8
theorem rule_7ae6a03363fe_30 (xs : List Item) :
    check_7ae6a03363fe_30 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_7ae6a03363fe_30 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_7ae6a03363fe_30 (List.replicate 8 .no) = .clear := by decide
example : check_7ae6a03363fe_30 (List.replicate 8 .unknown) = .pending := by decide
example : check_7ae6a03363fe_30 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《濮阳市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017bf6d591f903d0
原文
第五条　市人民政府政务服务和大数据管理部门负责履行市公共资源交易管理委员会的日常工作，对本行政区域内的公共资源交易实行综合监督管理，主要履行下列职责：
（一）整合全市统一规范的公共资源交易平台，推进公共资源交易平台电子信息化建设；
（二）会同有关行政监督部门拟订公共资源交易管理相关制度；
（三）协调有关行政监督部门加强公共资源交易事中事后监管；
（四）组织、协调、督促有关部门对公共资源交易中出现的纠纷、投诉和违法行为的调查处理；
（五）对公共资源交易平台运行服务机构进行指导和监督；
（六）承担市公共资源交易管理委员会的其他日常工作。
分项义务 · 「市人民政府政务服务和大数据管理部门负责履行市公共资源交易管理委员会的日常工作，对本行政区域内的公共资源交易实行综合监督管理，主要履行下列职责：」
-/
def check_93f837e9c1b0_5 := review .obligation 6
theorem rule_93f837e9c1b0_5 (xs : List Item) :
    check_93f837e9c1b0_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_93f837e9c1b0_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_93f837e9c1b0_5 (List.replicate 6 .yes) = .clear := by decide
example : check_93f837e9c1b0_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_93f837e9c1b0_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《濮阳市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017bf6d591f903d0
原文
第七条　市人民政府设立全市统一的公共资源交易平台，市公共资源交易中心为公共资源交易平台运行服务机构，主要履行下列职责：
（一）为公共资源交易活动提供场所；
（二）为公共资源交易活动提供信息发布、专家抽取、交易现场资料归档和见证等服务，法律、法规另有规定的除外；
（三）管理和维护公共资源交易平台运行，负责平台信息化建设；
（四）向有关行政监督部门及时报告交易中发现的违法违规行为，并协助调查处理；
（五）法律、法规规定的其他职责。
分项义务 · 「市人民政府设立全市统一的公共资源交易平台，市公共资源交易中心为公共资源交易平台运行服务机构，主要履行下列职责：」
-/
def check_93f837e9c1b0_7 := review .obligation 5
theorem rule_93f837e9c1b0_7 (xs : List Item) :
    check_93f837e9c1b0_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_93f837e9c1b0_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_93f837e9c1b0_7 (List.replicate 5 .yes) = .clear := by decide
example : check_93f837e9c1b0_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_93f837e9c1b0_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《濮阳市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017bf6d591f903d0
原文
第二十一条　公共资源交易活动有下列情形之一的，应当中止交易：
（一）因电子交易系统故障致使交易不能进行的；
（二）交易期间发现公共资源权属存在争议、未依法确定权属的；
（三）因不可抗力致使交易不能进行的；
（四）其他依法应当中止交易的情形。
中止原因排除后，应当及时恢复交易。法律、法规对中止期限另有规定的从其规定。
列举情形之一 · 「公共资源交易活动有下列情形之一的，应当中止交易：」
-/
def check_93f837e9c1b0_21 := review .alternative 4
theorem rule_93f837e9c1b0_21 (xs : List Item) :
    check_93f837e9c1b0_21 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_93f837e9c1b0_21 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_93f837e9c1b0_21 (List.replicate 4 .no) = .clear := by decide
example : check_93f837e9c1b0_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_93f837e9c1b0_21 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《濮阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35e2da65b2
原文
第十二条　农村生活垃圾转运站选址应当符合下列要求：
（一）符合国土空间规划、城乡规划、环境卫生专项规划以及国家有关标准；
（二）交通便利，满足垃圾收运车辆通行要求；
（三）满足供水、供电、污水排放、通信等方面的要求；
（四）避免邻近学校、医院等群众日常生活聚集场所和其他人流密集区域。
分项义务 · 「农村生活垃圾转运站选址应当符合下列要求：」
-/
def check_409e03e541f8_12 := review .obligation 4
theorem rule_409e03e541f8_12 (xs : List Item) :
    check_409e03e541f8_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_409e03e541f8_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_409e03e541f8_12 (List.replicate 4 .yes) = .clear := by decide
example : check_409e03e541f8_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_409e03e541f8_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《濮阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35e2da65b2
原文
第二十条　农村生活垃圾收集、运输活动应当遵守下列规定：
（一）分类收集的农村生活垃圾应当分类运输，禁止将已分类收集的农村生活垃圾混合运输；
（二）垃圾运输车辆应当密闭、完好、整洁，运输过程中不得丢弃、遗撒；
（三）及时清理作业场地，保持垃圾收集点、转运站和周边环境干净整洁。
分项义务 · 「农村生活垃圾收集、运输活动应当遵守下列规定：」
-/
def check_409e03e541f8_20 := review .obligation 3
theorem rule_409e03e541f8_20 (xs : List Item) :
    check_409e03e541f8_20 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_409e03e541f8_20 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_409e03e541f8_20 (List.replicate 3 .yes) = .clear := by decide
example : check_409e03e541f8_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_409e03e541f8_20 (List.replicate 2 .no) = .wrongCount := by decide

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文
第二条　本条例适用于本市行政区域内历史建筑的认定、保护、利用和管理活动。
本条例所称历史建筑，是指经市、县人民政府确定公布的具有一定保护价值，能够反映历史风貌和地方特色，未公布为文物保护单位，也未登记公布为未定级不可移动文物的建筑物、构筑物。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本条例适用于本市行政区域内历史建筑的认定、保护、利用和管理活动。」
-/
def domain_453af2a7422d_2 : Domain := ⟨"河南省", "濮阳市", "历史建筑的认定、保护、利用和管理活动", false⟩
def check_453af2a7422d_2 := route domain_453af2a7422d_2
theorem rule_453af2a7422d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_453af2a7422d_2 p c fact other = .included ↔ territory domain_453af2a7422d_2 p c ∧
    fact domain_453af2a7422d_2.subject = .yes ∧ (domain_453af2a7422d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_453af2a7422d_2 p c fact other
example : check_453af2a7422d_2 "河南省" "濮阳市" (fun _ => .yes) .no = .included := by decide
example : check_453af2a7422d_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_453af2a7422d_2 "河南省" "濮阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文
第二十五条　市、县、区人民政府住房城乡建设主管部门负责历史建筑的测绘、图片、影像等资料保存工作，建立历史建筑档案。
历史建筑档案应当包括下列内容：
（一）历史建筑的艺术特征、历史特征、建设年代及稀有程度；
（二）历史建筑的有关技术资料；
（三）历史建筑的使用现状和权属变化情况；
（四）历史建筑的修缮、装饰装修过程中形成的文字、图纸、图片、影像等资料；
（五）历史建筑的测绘信息记录和相关资料；
（六）历史建筑档案要求的其他内容。
分项义务 · 「历史建筑档案应当包括下列内容：」
-/
def check_453af2a7422d_25 := review .obligation 6
theorem rule_453af2a7422d_25 (xs : List Item) :
    check_453af2a7422d_25 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_453af2a7422d_25 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_453af2a7422d_25 (List.replicate 6 .yes) = .clear := by decide
example : check_453af2a7422d_25 (List.replicate 6 .unknown) = .pending := by decide
example : check_453af2a7422d_25 (List.replicate 5 .no) = .wrongCount := by decide

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文
第二十五条　供水企业有下列行为之一的，市、县、区人民政府城乡供水主管部门应当依法终止供水经营协议：
（一）擅自处分供水经营协议权利义务的；
（二）擅自将所经营的财产进行处置或者抵押的；
（三）因管理不善发生重大质量、生产安全事故的；
（四）擅自停业、歇业，严重影响社会公共利益和安全的；
（五）法律、法规禁止的其他行为。
城乡供水主管部门依法终止供水经营协议的，应当立即启动城乡供水应急预案，保障城乡供水正常运行。
列举情形之一 · 「供水企业有下列行为之一的，市、县、区人民政府城乡供水主管部门应当依法终止供水经营协议：」
-/
def check_076c07539ec0_25 := review .alternative 5
theorem rule_076c07539ec0_25 (xs : List Item) :
    check_076c07539ec0_25 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_076c07539ec0_25 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_076c07539ec0_25 (List.replicate 5 .no) = .clear := by decide
example : check_076c07539ec0_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_076c07539ec0_25 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文
第二十九条　用水户应当履行下列义务：
（一）按时缴纳水费；
（二）不得擅自改变用水性质；
（三）不得盗用或者擅自向其他单位和个人转供用水；
（四）不得在公共供水管道上直接装泵抽水；
（五）变更或者终止用水，应当到供水企业办理相关手续；
（六）法律、法规规定的其他义务。
分项义务 · 「用水户应当履行下列义务：」
-/
def check_076c07539ec0_29 := review .obligation 6
theorem rule_076c07539ec0_29 (xs : List Item) :
    check_076c07539ec0_29 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_076c07539ec0_29 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_076c07539ec0_29 (List.replicate 6 .yes) = .clear := by decide
example : check_076c07539ec0_29 (List.replicate 6 .unknown) = .pending := by decide
example : check_076c07539ec0_29 (List.replicate 5 .no) = .wrongCount := by decide

/- 《濮阳市基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba3ae05312a
原文
第二条　本市行政区域内基层网格化服务管理及其相关活动，适用本条例。
本条例所称网格，是指在城乡社区、行政村以及其他特定空间区划之内划分的基层综合服务管理单元。
本条例所称基层网格化服务管理，是指以网格为载体，配备服务管理人员，综合运用人力资源、信息技术等手段，开展的综合治理、政策法律宣传、社会保障、应急管理、民生事项服务、合法权益维护等服务管理活动。
地域和事项 · 「本市行政区域内基层网格化服务管理及其相关活动，适用本条例。」
-/
def domain_049aef27d1f1_2 : Domain := ⟨"河南省", "濮阳市", "基层网格化服务管理及其相关活动", false⟩
def check_049aef27d1f1_2 := route domain_049aef27d1f1_2
theorem rule_049aef27d1f1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_049aef27d1f1_2 p c fact other = .included ↔ territory domain_049aef27d1f1_2 p c ∧
    fact domain_049aef27d1f1_2.subject = .yes ∧ (domain_049aef27d1f1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_049aef27d1f1_2 p c fact other
example : check_049aef27d1f1_2 "河南省" "濮阳市" (fun _ => .yes) .no = .included := by decide
example : check_049aef27d1f1_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_049aef27d1f1_2 "河南省" "濮阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文
第三十四条　房屋建筑、拆迁改造、市政基础设施施工、城市规划区内水利工程施工和道路建设工程施工及园林绿化施工等可能产生扬尘污染活动的施工现场，应当采取下列措施：
（一）建设项目开工前，在施工现场周边设置硬质围挡并进行维护；暂未开工的建设用地，对裸露地面进行覆盖；超过三个月未开工的，应当采取绿化、铺装或者遮盖等防尘措施；
（二）在施工现场出入口公示施工现场负责人、环保监督员、扬尘污染控制措施、举报电话等信息；
（三）在施工现场出口处设置车辆冲洗设施并配套设置排水、泥浆沉淀设施，施工车辆不得带泥上路行驶，施工现场道路以及出口周边的道路不得存留建筑垃圾和泥土；
（四）施工现场出入口、主要道路、加工区等采取硬化处理措施，确因生态和耕种等原因不能硬化的，应当采取其他有效措施进行抑尘；
（五）对在施工工地内堆放的水泥、灰土、砂石等易产生扬尘污染的物料，以及工地堆存的建筑垃圾、工程渣土、建筑土方应当采取遮盖、密闭或者其他抑尘措施；建筑垃圾应当及时清运，不得无许可证清运和随意倾倒；
（六）规模以上施工工地应当安装在线监测和视频监控，并与当地行业主管部门联网；
（七）其他应当采取的防尘措施。
分项义务 · 「房屋建筑、拆迁改造、市政基础设施施工、城市规划区内水利工程施工和道路建设工程施工及园林绿化施工等可能产生扬尘污染活动的施工现场，应当采取下列措施：」
-/
def check_2a5cc839d0b2_34 := review .obligation 7
theorem rule_2a5cc839d0b2_34 (xs : List Item) :
    check_2a5cc839d0b2_34 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_2a5cc839d0b2_34 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_2a5cc839d0b2_34 (List.replicate 7 .yes) = .clear := by decide
example : check_2a5cc839d0b2_34 (List.replicate 7 .unknown) = .pending := by decide
example : check_2a5cc839d0b2_34 (List.replicate 6 .no) = .wrongCount := by decide

/- 《濮阳市戚城遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a74c46d5f
原文
第五条　市人民政府设立的戚城遗址保护管理机构具体负责戚城遗址的日常保护和管理工作，并履行下列职责：
（一）具体实施戚城遗址保护规划；
（二）对涉及戚城遗址的建设项目提出意见和建议；
（三）参与戚城遗址考古工作；
（四）征集、收藏与戚城遗址有关的文物，开展相关学术研究和交流；
（五）做好戚城遗址历史文化展示与宣传工作；
（六）按照市文物行政部门的委托依照本条例实施处罚；
（七）其他与戚城遗址保护、管理和利用有关的工作。
分项义务 · 「市人民政府设立的戚城遗址保护管理机构具体负责戚城遗址的日常保护和管理工作，并履行下列职责：」
-/
def check_282153c93621_5 := review .obligation 7
theorem rule_282153c93621_5 (xs : List Item) :
    check_282153c93621_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_282153c93621_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_282153c93621_5 (List.replicate 7 .yes) = .clear := by decide
example : check_282153c93621_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_282153c93621_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《濮阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e33a7f4710d
原文
第二条　本条例适用于本市行政区域内的扬尘污染防治及其监督管理。
本条例所称扬尘污染，包括建设工程施工、建（构）筑物拆除、物料运输堆存和加工、公共场所和道路保洁、绿化作业、预拌混凝土和预拌砂浆生产等活动以及因裸露地面在自然或者人力作用下产生的颗粒物对大气环境造成的污染。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本条例适用于本市行政区域内的扬尘污染防治及其监督管理。」
-/
def domain_3577e14b683f_2 : Domain := ⟨"河南省", "濮阳市", "的扬尘污染防治及其监督管理", false⟩
def check_3577e14b683f_2 := route domain_3577e14b683f_2
theorem rule_3577e14b683f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3577e14b683f_2 p c fact other = .included ↔ territory domain_3577e14b683f_2 p c ∧
    fact domain_3577e14b683f_2.subject = .yes ∧ (domain_3577e14b683f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3577e14b683f_2 p c fact other
example : check_3577e14b683f_2 "河南省" "濮阳市" (fun _ => .yes) .no = .included := by decide
example : check_3577e14b683f_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3577e14b683f_2 "河南省" "濮阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《濮阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e33a7f4710d
原文
第七条　建设单位应当遵守下列规定：
（一）依法进行生态环境影响评价的，在提交的建设项目生态环境影响报告书、生态环境影响报告表中，应当包括扬尘污染的评价内容和防治措施；
（二）将扬尘污染防治内容纳入工程监理合同，明确监理单位扬尘污染防治责任；
（三）监督施工单位建立扬尘污染防治制度，按照合同落实各项扬尘污染防治措施。
分项义务 · 「建设单位应当遵守下列规定：」
-/
def check_3577e14b683f_7 := review .obligation 3
theorem rule_3577e14b683f_7 (xs : List Item) :
    check_3577e14b683f_7 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_3577e14b683f_7 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_3577e14b683f_7 (List.replicate 3 .yes) = .clear := by decide
example : check_3577e14b683f_7 (List.replicate 3 .unknown) = .pending := by decide
example : check_3577e14b683f_7 (List.replicate 2 .no) = .wrongCount := by decide

/- 《濮阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e33a7f4710d
原文
第九条　房屋建筑工程施工和拆除，应当遵守下列规定：
（一）建筑施工脚手架外侧应当设置符合标准的密目防尘安全网，防止产生高空飘尘；
（二）对建（构）筑物、脚手架、高处平台等进行建筑垃圾清理时，应当采取洒水等措施；楼层内清扫出的建筑垃圾，应当密封清运，禁止高空抛掷、扬撒；
（三）拆除作业应当采取持续洒水、喷淋等措施；
（四）建（构）筑物拆除后，建筑垃圾应当及时清运并采取覆盖等抑尘措施。
分项义务 · 「房屋建筑工程施工和拆除，应当遵守下列规定：」
-/
def check_3577e14b683f_9 := review .obligation 4
theorem rule_3577e14b683f_9 (xs : List Item) :
    check_3577e14b683f_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_3577e14b683f_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_3577e14b683f_9 (List.replicate 4 .yes) = .clear := by decide
example : check_3577e14b683f_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_3577e14b683f_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《濮阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e33a7f4710d
原文
第十条　贮存煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土、铁矿石等易产生扬尘的物料堆场应当遵守下列规定：
（一）物料堆放区域应当与道路隔离，及时清除散落的物料，保持物料堆放区域和道路整洁；
（二）堆场的场坪、路面应当进行硬化处理；
（三）堆场物料应当采取密闭方式贮存，不能密闭的，堆场周边应当配备高于堆存物料的围挡、防风抑尘网等设施，料堆采取相应的覆盖、喷淋等防风抑尘措施；
（四）堆场场区出入口应当配置车辆清洗设施，车辆冲洗干净方可驶出。
分项义务 · 「贮存煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土、铁矿石等易产生扬尘的物料堆场应当遵守下列规定：」
-/
def check_3577e14b683f_10 := review .obligation 4
theorem rule_3577e14b683f_10 (xs : List Item) :
    check_3577e14b683f_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_3577e14b683f_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_3577e14b683f_10 (List.replicate 4 .yes) = .clear := by decide
example : check_3577e14b683f_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_3577e14b683f_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《濮阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e33a7f4710d
原文
第十二条　道路、桥梁、管网等市政基础设施工程施工，水利工程施工和城市规划区内河、湖、渠整治，应当遵守下列规定：
（一）采取分段开挖、分段回填方式施工，已回填的沟槽，采取覆盖、洒水等防尘措施；
（二）路面切割、路面铣刨、石材切割、清扫施工等作业采取喷淋、洒水等防尘措施；
（三）道路基层养护期间及时采取洒水或者覆盖等防尘措施，确保表面无浮土；
（四）路面基础清扫采用人工洒水清扫或者使用高压清扫车冲刷清扫，不得采取鼓风机作业；
（五）城市主要道路、桥梁等工程施工时，施工单位对同步通行机动车辆的临时道路实施硬化，采取清扫、洒水等防尘措施；
（六）道路或者绿地内各类管线敷设完成后，及时恢复路面或者绿化。
分项义务 · 「道路、桥梁、管网等市政基础设施工程施工，水利工程施工和城市规划区内河、湖、渠整治，应当遵守下列规定：」
-/
def check_3577e14b683f_12 := review .obligation 6
theorem rule_3577e14b683f_12 (xs : List Item) :
    check_3577e14b683f_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_3577e14b683f_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_3577e14b683f_12 (List.replicate 6 .yes) = .clear := by decide
example : check_3577e14b683f_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_3577e14b683f_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《濮阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e33a7f4710d
原文
第十三条　绿化作业应当遵守下列规定：
（一）种植土、弃土不得在道路路面直接堆放，产生的弃土和垃圾及时清运，不能及时清运的，采取覆盖、洒水等防尘措施；
（二）栽植行道树，所挖树穴在四十八小时内不能栽植的，树穴和种植土采取覆盖、洒水等防尘措施；
（三）道路中心隔离带、分车带及路边绿化时，回填土边缘低于路缘石；
（四）绿化带、行道树下的裸露土地进行绿化或者铺装透水材料。
分项义务 · 「绿化作业应当遵守下列规定：」
-/
def check_3577e14b683f_13 := review .obligation 4
theorem rule_3577e14b683f_13 (xs : List Item) :
    check_3577e14b683f_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_3577e14b683f_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_3577e14b683f_13 (List.replicate 4 .yes) = .clear := by decide
example : check_3577e14b683f_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_3577e14b683f_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《濮阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e33a7f4710d
原文
第十四条　城市道路保洁作业应当遵守下列规定：
（一）主次道路应当采用高压冲洗、湿扫、吸扫、洒水、喷雾等措施，并根据气象条件和扬尘污染防治需要，增加道路清扫保洁频次；
（二）定期冲洗绿化带、行道树以及其他植物上附着的积尘，及时清理道路两侧的泥土、泥浆、垃圾；
（三）采用人工方式清扫道路的，应当符合市容环境卫生作业规范，并采取有效抑尘措施。
广场、公园、停车场、车站、市场等露天公共场所，应当硬化、绿化或者透水铺装，经营管理单位应参照前款规定进行清扫保洁，防治扬尘污染。
分项义务 · 「城市道路保洁作业应当遵守下列规定：」
-/
def check_3577e14b683f_14 := review .obligation 3
theorem rule_3577e14b683f_14 (xs : List Item) :
    check_3577e14b683f_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_3577e14b683f_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_3577e14b683f_14 (List.replicate 3 .yes) = .clear := by decide
example : check_3577e14b683f_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_3577e14b683f_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《濮阳市散煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e33369a4e41
原文
第二条　本条例适用于本市行政区域内散煤的污染防治与监督管理。
本条例所称散煤，是在商业服务业、农业生产、城乡居民生活等领域燃用的煤炭及其制品。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本条例适用于本市行政区域内散煤的污染防治与监督管理。」
-/
def domain_e4025a4eb01d_2 : Domain := ⟨"河南省", "濮阳市", "散煤的污染防治与监督管理", false⟩
def check_e4025a4eb01d_2 := route domain_e4025a4eb01d_2
theorem rule_e4025a4eb01d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e4025a4eb01d_2 p c fact other = .included ↔ territory domain_e4025a4eb01d_2 p c ∧
    fact domain_e4025a4eb01d_2.subject = .yes ∧ (domain_e4025a4eb01d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e4025a4eb01d_2 p c fact other
example : check_e4025a4eb01d_2 "河南省" "濮阳市" (fun _ => .yes) .no = .included := by decide
example : check_e4025a4eb01d_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e4025a4eb01d_2 "河南省" "濮阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
