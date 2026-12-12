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

/- 《菏泽市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc77d2465502
原文
第二十二条　承办单位有下列情形之一的，市、县（区）热线工作机构应当开展热线督办工作：
（一）对法定职责内的热线事项拒不接收的；
（二）超出办理时限未办结的；
（三）诉求人多次反映或者多个诉求人集中反映的依法应当解决未解决的；
（四）热线知识库更新不及时或者更新内容不符合要求的；
（五）诉求事项办理不力造成负面影响的；
（六）其他需要督办的事项。
市、县（区）热线工作机构可以通过电话、书面、现场、专题协调等方式进行督办，推动诉求事项解决。
列举情形之一 · 「承办单位有下列情形之一的，市、县（区）热线工作机构应当开展热线督办工作：」
-/
def check_53de64e33115_22 := review .alternative 6
theorem rule_53de64e33115_22 (xs : List Item) :
    check_53de64e33115_22 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_53de64e33115_22 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_53de64e33115_22 (List.replicate 6 .no) = .clear := by decide
example : check_53de64e33115_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_53de64e33115_22 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文
第二条　本市行政区域内与优化营商环境相关的工作，适用本条例。
地域和事项 · 「本市行政区域内与优化营商环境相关的工作，适用本条例。」
-/
def domain_0a599f01b7f1_2 : Domain := ⟨"山东省", "菏泽市", "与优化营商环境相关的工作", false⟩
def check_0a599f01b7f1_2 := route domain_0a599f01b7f1_2
theorem rule_0a599f01b7f1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0a599f01b7f1_2 p c fact other = .included ↔ territory domain_0a599f01b7f1_2 p c ∧
    fact domain_0a599f01b7f1_2.subject = .yes ∧ (domain_0a599f01b7f1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0a599f01b7f1_2 p c fact other
example : check_0a599f01b7f1_2 "山东省" "菏泽市" (fun _ => .yes) .no = .included := by decide
example : check_0a599f01b7f1_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0a599f01b7f1_2 "山东省" "菏泽市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文
第二条　在本市行政区域内从事供热规划、建设、经营、使用及相关管理活动，适用本条例。
地域和事项 · 「在本市行政区域内从事供热规划、建设、经营、使用及相关管理活动，适用本条例。」
-/
def domain_bc7809cddabc_2 : Domain := ⟨"山东省", "菏泽市", "从事供热规划、建设、经营、使用及相关管理活动", false⟩
def check_bc7809cddabc_2 := route domain_bc7809cddabc_2
theorem rule_bc7809cddabc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bc7809cddabc_2 p c fact other = .included ↔ territory domain_bc7809cddabc_2 p c ∧
    fact domain_bc7809cddabc_2.subject = .yes ∧ (domain_bc7809cddabc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bc7809cddabc_2 p c fact other
example : check_bc7809cddabc_2 "山东省" "菏泽市" (fun _ => .yes) .no = .included := by decide
example : check_bc7809cddabc_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bc7809cddabc_2 "山东省" "菏泽市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《菏泽市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8
原文
第二条　本市行政区域内儿童友好城市建设促进工作，适用本条例。
本条例所称儿童友好城市建设是指遵循儿童优先理念，推进社会政策友好、公共服务友好、权利保障友好、成长空间友好、发展环境友好，为儿童成长发展提供适宜的条件、环境和服务，切实保障儿童的合法权益的城市建设相关活动。
地域和事项 · 「本市行政区域内儿童友好城市建设促进工作，适用本条例。」
-/
def domain_6fca230784dc_2 : Domain := ⟨"山东省", "菏泽市", "儿童友好城市建设促进工作", false⟩
def check_6fca230784dc_2 := route domain_6fca230784dc_2
theorem rule_6fca230784dc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6fca230784dc_2 p c fact other = .included ↔ territory domain_6fca230784dc_2 p c ∧
    fact domain_6fca230784dc_2.subject = .yes ∧ (domain_6fca230784dc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6fca230784dc_2 p c fact other
example : check_6fca230784dc_2 "山东省" "菏泽市" (fun _ => .yes) .no = .included := by decide
example : check_6fca230784dc_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6fca230784dc_2 "山东省" "菏泽市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《菏泽市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1816904fa3
原文
第十九条　养犬人携带犬只出户应当遵守下列规定：
（一）在犬只颈部佩戴犬只标识牌；
（二）为犬只束牵引带，由完全民事行为能力人牵领，牵引带长度不得超过一点五米，主动避让他人；
（三）随身携带犬只粪便清理器具，即时清除犬只粪便；
（四）在楼道、电梯及其他拥挤场所采取怀抱犬只、装入犬袋犬笼或者为犬只佩戴嘴罩并收紧牵引带等措施；
（五）法律、法规及其他有关规定。
分项义务 · 「养犬人携带犬只出户应当遵守下列规定：」
-/
def check_617c9c77aa82_19 := review .obligation 5
theorem rule_617c9c77aa82_19 (xs : List Item) :
    check_617c9c77aa82_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_617c9c77aa82_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_617c9c77aa82_19 (List.replicate 5 .yes) = .clear := by decide
example : check_617c9c77aa82_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_617c9c77aa82_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《菏泽市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1816904fa3
原文
第二十二条　从事犬只经营、诊疗活动的，应当遵守下列规定：
（一）除免疫、诊疗、配种和交易外，不得携带犬只外出；
（二）因犬吠、气味等干扰他人正常生活、污染环境的，应当及时采取有效措施予以处理；
（三）建立病死犬只处理台账和记录，并至少保存两年；
（四）法律、法规及其他有关规定。
分项义务 · 「从事犬只经营、诊疗活动的，应当遵守下列规定：」
-/
def check_617c9c77aa82_22 := review .obligation 4
theorem rule_617c9c77aa82_22 (xs : List Item) :
    check_617c9c77aa82_22 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_617c9c77aa82_22 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_617c9c77aa82_22 (List.replicate 4 .yes) = .clear := by decide
example : check_617c9c77aa82_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_617c9c77aa82_22 (List.replicate 3 .no) = .wrongCount := by decide

/- 《菏泽市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246cb9ee6b6a
原文
第二条　本条例适用于本市行政区域内的土壤污染防治以及相关活动。
地域和事项 · 「本条例适用于本市行政区域内的土壤污染防治以及相关活动。」
-/
def domain_b2a94ee0afa3_2 : Domain := ⟨"山东省", "菏泽市", "的土壤污染防治以及相关活动", false⟩
def check_b2a94ee0afa3_2 := route domain_b2a94ee0afa3_2
theorem rule_b2a94ee0afa3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b2a94ee0afa3_2 p c fact other = .included ↔ territory domain_b2a94ee0afa3_2 p c ∧
    fact domain_b2a94ee0afa3_2.subject = .yes ∧ (domain_b2a94ee0afa3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b2a94ee0afa3_2 p c fact other
example : check_b2a94ee0afa3_2 "山东省" "菏泽市" (fun _ => .yes) .no = .included := by decide
example : check_b2a94ee0afa3_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b2a94ee0afa3_2 "山东省" "菏泽市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《菏泽市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c
原文
第十一条　地下管线规划、设计，应当遵循下列规定：
（一）地下管线的走向宜平行于规划道路中心线，并与地下隐蔽性工程相协调，避免交叉和互相干扰；
（二）新建、改建、扩建城市道路、桥梁、隧道配套管线以及原有架空线路（110KV以下电力线）应当按照规划要求随城市道路建设同步敷设入地，推行同类管线合并建设机制；
（三）新建管线避让已建管线，临时管线避让永久管线，非主要管线避让主要管线，小口径管线避让大口径管线，压力管线避让重力自流管线，可弯曲的管线避让不宜弯曲的管线；
（四）地下管线埋设的深度和各类管线的水平、垂直净距以及与建筑物、构筑物、树木等的净距，按照国家有关技术标准执行。
分项义务 · 「地下管线规划、设计，应当遵循下列规定：」
-/
def check_8097b877f607_11 := review .obligation 4
theorem rule_8097b877f607_11 (xs : List Item) :
    check_8097b877f607_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8097b877f607_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8097b877f607_11 (List.replicate 4 .yes) = .clear := by decide
example : check_8097b877f607_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_8097b877f607_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《菏泽市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c
原文
第二十六条　地下管线权属单位对地下管线安全运行负责，接受本行业主管部门监督检查。地下管线权属单位应当建立地下管线巡查、维护和更新等管理制度，加强地下管线维护管理，并履行下列职责：
（一）按照有关规定和标准设置安全技术防范设施，定期进行运行状态评估，严格执行安全技术规程；
（二）开展日常巡查和定期维护，发现地下管线老化、破损、缺失的，应当及时维护、更新，消除安全隐患；
（三）对生产和输送危险化学品的地下管线所涉及区段和场所进行重点监测监控；
（四）制定安全应急处置预案，定期开展应急演练；
（五）宣传地下管线安全与保护知识；
（六）法律、法规规定的其他职责。
分项义务 · 「地下管线权属单位应当建立地下管线巡查、维护和更新等管理制度，加强地下管线维护管理，并履行下列职责：」
-/
def check_8097b877f607_26 := review .obligation 6
theorem rule_8097b877f607_26 (xs : List Item) :
    check_8097b877f607_26 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8097b877f607_26 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8097b877f607_26 (List.replicate 6 .yes) = .clear := by decide
example : check_8097b877f607_26 (List.replicate 6 .unknown) = .pending := by decide
example : check_8097b877f607_26 (List.replicate 5 .no) = .wrongCount := by decide

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文
第二条　本市行政区域内城乡规划的制定、修改、实施、监督管理，以及规划区内各项建设活动，适用本条例。
地域和事项 · 「本市行政区域内城乡规划的制定、修改、实施、监督管理，以及规划区内各项建设活动，适用本条例。」
-/
def domain_9565b474d907_2 : Domain := ⟨"山东省", "菏泽市", "城乡规划的制定、修改、实施、监督管理，以及规划区内各项建设活动", false⟩
def check_9565b474d907_2 := route domain_9565b474d907_2
theorem rule_9565b474d907_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9565b474d907_2 p c fact other = .included ↔ territory domain_9565b474d907_2 p c ∧
    fact domain_9565b474d907_2.subject = .yes ∧ (domain_9565b474d907_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9565b474d907_2 p c fact other
example : check_9565b474d907_2 "山东省" "菏泽市" (fun _ => .yes) .no = .included := by decide
example : check_9565b474d907_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9565b474d907_2 "山东省" "菏泽市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文
第十八条　实施露天餐饮活动，应当遵守下列规定：
（一）实施露天餐饮活动，应当在城市管理行政主管部门划定的区域内进行，城市建成区主要道路两侧禁止实施露天餐饮活动，城市建成区范围内禁止实施露天烧烤活动；
（二）禁止使用燃煤、重油等高污染燃料，推广使用天然气、液化石油气、电等清洁能源；
（三）配备垃圾收集容器，在地面上铺设防油、防污设施；
（四）及时更新陈旧、破损的棚架、桌凳、炉具、操作台等设施，保持规范、整洁、美观；
（五）露天餐饮摊点聚集区域应当设置厕所，引导顾客文明如厕；
（六）引导顾客规范停车，文明就餐，不得猜拳行令、高声喧哗等。
分项义务 · 「实施露天餐饮活动，应当遵守下列规定：」
-/
def check_8a8b041c14cb_18 := review .obligation 6
theorem rule_8a8b041c14cb_18 (xs : List Item) :
    check_8a8b041c14cb_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8a8b041c14cb_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8a8b041c14cb_18 (List.replicate 6 .yes) = .clear := by decide
example : check_8a8b041c14cb_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_8a8b041c14cb_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文
第二十一条　施工单位从事现场作业的，应当遵守下列规定：
（一）施工现场按照规定标准设置围墙、硬质密闭围挡；
（二）对车辆进出道路进行硬化；
（三）施工时采取覆盖、洒水抑尘、冲洗地面等措施；
（四）工程渣土等建筑垃圾、建筑土方应当及时清运，在场地内堆存的，应当采用密闭式防尘网遮盖；
（五）在施工现场进出口安装车辆冲洗设施，保持驶离施工现场车辆清洁；
（六）按规定排水，不得污染路面；
（七）工程停工、竣工后，及时清理和平整场地；
（八）在城镇道路上施工作业，应当设置明显标志和安全防围设施。
经批准临时占用城镇道路施工作业的，施工单位应当在批准的路段和期限内实施。
分项义务 · 「施工单位从事现场作业的，应当遵守下列规定：」
-/
def check_8a8b041c14cb_21 := review .obligation 8
theorem rule_8a8b041c14cb_21 (xs : List Item) :
    check_8a8b041c14cb_21 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_8a8b041c14cb_21 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_8a8b041c14cb_21 (List.replicate 8 .yes) = .clear := by decide
example : check_8a8b041c14cb_21 (List.replicate 8 .unknown) = .pending := by decide
example : check_8a8b041c14cb_21 (List.replicate 7 .no) = .wrongCount := by decide

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文
第三十条　设置户外广告，应当符合下列要求：
（一）符合城镇容貌标准，符合户外广告专项规划、设置导则和技术规范，内容健康、文字规范、外形美观、安全牢固；
（二）建筑物外立面上的广告的高度、大小应当协调有序，不得超过屋顶，不得遮盖建筑物的玻璃幕墙和窗户；
（三）招牌广告应当在一层门檐以上、二层窗檐以下设置，同一建筑以及同一路段风格相近的建筑招牌广告上下边缘高度和外伸距离应当一致；
（四）设置路名牌、候车亭、垃圾箱等公用设施附带设置户外广告的，规格、色彩应当分类统一，形式、图案应当与街景相协调，并保持整洁、完好；
（五）车载广告色彩、画面应当简洁明快、整洁美观，不得设置于前后风挡和车窗玻璃上，不得影响识别车辆标识。
分项义务 · 「设置户外广告，应当符合下列要求：」
-/
def check_8a8b041c14cb_30 := review .obligation 5
theorem rule_8a8b041c14cb_30 (xs : List Item) :
    check_8a8b041c14cb_30 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_8a8b041c14cb_30 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_8a8b041c14cb_30 (List.replicate 5 .yes) = .clear := by decide
example : check_8a8b041c14cb_30 (List.replicate 5 .unknown) = .pending := by decide
example : check_8a8b041c14cb_30 (List.replicate 4 .no) = .wrongCount := by decide

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文
第二条　本条例适用于本市行政区域内大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内大气污染防治及其监督管理活动。」
-/
def domain_27cc98f88101_2 : Domain := ⟨"山东省", "菏泽市", "大气污染防治及其监督管理活动", false⟩
def check_27cc98f88101_2 := route domain_27cc98f88101_2
theorem rule_27cc98f88101_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_27cc98f88101_2 p c fact other = .included ↔ territory domain_27cc98f88101_2 p c ∧
    fact domain_27cc98f88101_2.subject = .yes ∧ (domain_27cc98f88101_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_27cc98f88101_2 p c fact other
example : check_27cc98f88101_2 "山东省" "菏泽市" (fun _ => .yes) .no = .included := by decide
example : check_27cc98f88101_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_27cc98f88101_2 "山东省" "菏泽市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《菏泽市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702df653e54a12
原文
第二条　本市行政区域内文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内文明行为促进工作，适用本条例。」
-/
def domain_a34fb5399ec2_2 : Domain := ⟨"山东省", "菏泽市", "文明行为促进工作", false⟩
def check_a34fb5399ec2_2 := route domain_a34fb5399ec2_2
theorem rule_a34fb5399ec2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a34fb5399ec2_2 p c fact other = .included ↔ territory domain_a34fb5399ec2_2 p c ∧
    fact domain_a34fb5399ec2_2.subject = .yes ∧ (domain_a34fb5399ec2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a34fb5399ec2_2 p c fact other
example : check_a34fb5399ec2_2 "山东省" "菏泽市" (fun _ => .yes) .no = .included := by decide
example : check_a34fb5399ec2_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a34fb5399ec2_2 "山东省" "菏泽市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《菏泽市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186e408179764ae
原文
第二条　本市行政区域内有关旅游的政策扶持、产业发展、宣传推广、服务保障等活动，适用本条例。
地域和事项 · 「本市行政区域内有关旅游的政策扶持、产业发展、宣传推广、服务保障等活动，适用本条例。」
-/
def domain_309a301c4f9c_2 : Domain := ⟨"山东省", "菏泽市", "有关旅游的政策扶持、产业发展、宣传推广、服务保障等活动", false⟩
def check_309a301c4f9c_2 := route domain_309a301c4f9c_2
theorem rule_309a301c4f9c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_309a301c4f9c_2 p c fact other = .included ↔ territory domain_309a301c4f9c_2 p c ∧
    fact domain_309a301c4f9c_2.subject = .yes ∧ (domain_309a301c4f9c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_309a301c4f9c_2 p c fact other
example : check_309a301c4f9c_2 "山东省" "菏泽市" (fun _ => .yes) .no = .included := by decide
example : check_309a301c4f9c_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_309a301c4f9c_2 "山东省" "菏泽市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《菏泽市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
原文
第二条　本条例适用于本市行政区域内的河流、湖泊、湿地、水库、渠道、坑塘等地表水体以及地下水体的污染防治。
地域和事项 · 「本条例适用于本市行政区域内的河流、湖泊、湿地、水库、渠道、坑塘等地表水体以及地下水体的污染防治。」
-/
def domain_0556c9396557_2 : Domain := ⟨"山东省", "菏泽市", "的河流、湖泊、湿地、水库、渠道、坑塘等地表水体以及地下水体的污染防治", false⟩
def check_0556c9396557_2 := route domain_0556c9396557_2
theorem rule_0556c9396557_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0556c9396557_2 p c fact other = .included ↔ territory domain_0556c9396557_2 p c ∧
    fact domain_0556c9396557_2.subject = .yes ∧ (domain_0556c9396557_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0556c9396557_2 p c fact other
example : check_0556c9396557_2 "山东省" "菏泽市" (fun _ => .yes) .no = .included := by decide
example : check_0556c9396557_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0556c9396557_2 "山东省" "菏泽市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《菏泽市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e103cfd22079d
原文
第二条　本市行政区域内烟花爆竹的燃放及其监督管理活动，适用本条例。
本条例所称烟花爆竹，是指烟花爆竹制品和用于生产烟花爆竹的民用黑火药、烟火药、引火线等物品。
地域和事项 · 「本市行政区域内烟花爆竹的燃放及其监督管理活动，适用本条例。」
-/
def domain_2939248d8d4e_2 : Domain := ⟨"山东省", "菏泽市", "烟花爆竹的燃放及其监督管理活动", false⟩
def check_2939248d8d4e_2 := route domain_2939248d8d4e_2
theorem rule_2939248d8d4e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2939248d8d4e_2 p c fact other = .included ↔ territory domain_2939248d8d4e_2 p c ∧
    fact domain_2939248d8d4e_2.subject = .yes ∧ (domain_2939248d8d4e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2939248d8d4e_2 p c fact other
example : check_2939248d8d4e_2 "山东省" "菏泽市" (fun _ => .yes) .no = .included := by decide
example : check_2939248d8d4e_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2939248d8d4e_2 "山东省" "菏泽市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《菏泽市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e103cfd22079d
原文
第十条　在本条例第六条、第七条、第八条、第九条规定的区域、场所和时间之外，燃放烟花爆竹应当确保安全，不得有下列行为：
（一）向人群、车辆、建筑物、构筑物、航空器、公共绿地、树木、人防工程、地下管网等抛掷燃放；
（二）从建筑物内、构筑物内、屋顶、阳台等向外抛掷、悬挂燃放；
（三）妨碍行人、车辆安全通行；
（四）其他危害公共安全和公民人身、财产安全的方式。
无民事行为能力人或者限制民事行为能力人燃放烟花爆竹的，应当由监护人或者其他完全民事行为能力人陪同。
分项禁止 · 「在本条例第六条、第七条、第八条、第九条规定的区域、场所和时间之外，燃放烟花爆竹应当确保安全，不得有下列行为：」
-/
def check_2939248d8d4e_10 := review .prohibition 4
theorem rule_2939248d8d4e_10 (xs : List Item) :
    check_2939248d8d4e_10 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_2939248d8d4e_10 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_2939248d8d4e_10 (List.replicate 4 .no) = .clear := by decide
example : check_2939248d8d4e_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_2939248d8d4e_10 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《菏泽市牡丹产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c
原文
第二条　本条例适用于本市行政区域内的牡丹种植、产品开发、品牌培育、文化传承、产业扶持等活动。
地域和事项 · 「本条例适用于本市行政区域内的牡丹种植、产品开发、品牌培育、文化传承、产业扶持等活动。」
-/
def domain_9b63ffe859fa_2 : Domain := ⟨"山东省", "菏泽市", "的牡丹种植、产品开发、品牌培育、文化传承、产业扶持等活动", false⟩
def check_9b63ffe859fa_2 := route domain_9b63ffe859fa_2
theorem rule_9b63ffe859fa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9b63ffe859fa_2 p c fact other = .included ↔ territory domain_9b63ffe859fa_2 p c ∧
    fact domain_9b63ffe859fa_2.subject = .yes ∧ (domain_9b63ffe859fa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9b63ffe859fa_2 p c fact other
example : check_9b63ffe859fa_2 "山东省" "菏泽市" (fun _ => .yes) .no = .included := by decide
example : check_9b63ffe859fa_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9b63ffe859fa_2 "山东省" "菏泽市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文
第二条　本条例适用于本市行政区域内物业的管理、使用、维护、服务及监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内物业的管理、使用、维护、服务及监督管理活动。」
-/
def domain_1eda1e2d04f7_2 : Domain := ⟨"山东省", "菏泽市", "物业的管理、使用、维护、服务及监督管理活动", false⟩
def check_1eda1e2d04f7_2 := route domain_1eda1e2d04f7_2
theorem rule_1eda1e2d04f7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1eda1e2d04f7_2 p c fact other = .included ↔ territory domain_1eda1e2d04f7_2 p c ∧
    fact domain_1eda1e2d04f7_2.subject = .yes ∧ (domain_1eda1e2d04f7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1eda1e2d04f7_2 p c fact other
example : check_1eda1e2d04f7_2 "山东省" "菏泽市" (fun _ => .yes) .no = .included := by decide
example : check_1eda1e2d04f7_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1eda1e2d04f7_2 "山东省" "菏泽市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《菏泽市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757887f5734a6f
原文
第二条　本市行政区域内餐厨废弃物的产生、收集运输、处置及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内餐厨废弃物的产生、收集运输、处置及其监督管理活动，适用本条例。」
-/
def domain_e7f621587c86_2 : Domain := ⟨"山东省", "菏泽市", "餐厨废弃物的产生、收集运输、处置及其监督管理活动", false⟩
def check_e7f621587c86_2 := route domain_e7f621587c86_2
theorem rule_e7f621587c86_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e7f621587c86_2 p c fact other = .included ↔ territory domain_e7f621587c86_2 p c ∧
    fact domain_e7f621587c86_2.subject = .yes ∧ (domain_e7f621587c86_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e7f621587c86_2 p c fact other
example : check_e7f621587c86_2 "山东省" "菏泽市" (fun _ => .yes) .no = .included := by decide
example : check_e7f621587c86_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e7f621587c86_2 "山东省" "菏泽市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《菏泽市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757887f5734a6f
原文
第十四条　餐厨废弃物产生单位应当遵守下列规定：
（一）不得将餐厨废弃物交由个人和未签订经营协议的单位收集运输、处置；
（二）将餐厨废弃物与非餐厨废弃物分类收集、放入专用收集容器，不得将其他垃圾混入餐厨废弃物，不得将餐厨废弃物与其他垃圾混倒或者倾倒至排水管道、河道、公共厕所、公共场所等处；
（三）设置符合规定要求的隔油池或者安装油水分离器等设施。
分项义务 · 「餐厨废弃物产生单位应当遵守下列规定：」
-/
def check_e7f621587c86_14 := review .obligation 3
theorem rule_e7f621587c86_14 (xs : List Item) :
    check_e7f621587c86_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_e7f621587c86_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_e7f621587c86_14 (List.replicate 3 .yes) = .clear := by decide
example : check_e7f621587c86_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_e7f621587c86_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《菏泽市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757887f5734a6f
原文
第十五条　餐厨废弃物收集运输单位应当遵守下列规定：
（一）按照环境卫生作业标准和规范，使用喷涂企业名称和监督电话的密闭式专用车辆，在收集运输协议约定的时间内收集运输餐厨废弃物；
（二）收集后及时将专用收集容器复位，收集运输过程中不得滴漏、抛洒和丢弃餐厨废弃物；
（三）将餐厨废弃物运输到指定的处置场所。
分项义务 · 「餐厨废弃物收集运输单位应当遵守下列规定：」
-/
def check_e7f621587c86_15 := review .obligation 3
theorem rule_e7f621587c86_15 (xs : List Item) :
    check_e7f621587c86_15 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_e7f621587c86_15 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_e7f621587c86_15 (List.replicate 3 .yes) = .clear := by decide
example : check_e7f621587c86_15 (List.replicate 3 .unknown) = .pending := by decide
example : check_e7f621587c86_15 (List.replicate 2 .no) = .wrongCount := by decide

/- 《菏泽市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757887f5734a6f
原文
第十六条　餐厨废弃物处置单位应当遵守下列规定：
（一）按照规定配备餐厨废弃物处置设施、设备；
（二）按照经营协议接收餐厨废弃物；
（三）对接收的餐厨废弃物按照经营协议及技术标准规范处置，处置过程中产生的废水、废气、废渣、粉尘等，符合国家和省相关标准和规定。
分项义务 · 「餐厨废弃物处置单位应当遵守下列规定：」
-/
def check_e7f621587c86_16 := review .obligation 3
theorem rule_e7f621587c86_16 (xs : List Item) :
    check_e7f621587c86_16 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_e7f621587c86_16 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_e7f621587c86_16 (List.replicate 3 .yes) = .clear := by decide
example : check_e7f621587c86_16 (List.replicate 3 .unknown) = .pending := by decide
example : check_e7f621587c86_16 (List.replicate 2 .no) = .wrongCount := by decide

/- 《菏泽市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757887f5734a6f
原文
第十七条　任何单位和个人不得实施下列行为：
（一）以餐厨废弃物为原料生产加工食品或者作为食物对外销售；
（二）使用未经无害化处置的餐厨废弃物作为畜禽饲料；
（三）利用废弃食用油脂生产食用油；
（四）其他利用餐厨废弃物危害食品安全的行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_e7f621587c86_17 := review .prohibition 4
theorem rule_e7f621587c86_17 (xs : List Item) :
    check_e7f621587c86_17 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_e7f621587c86_17 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_e7f621587c86_17 (List.replicate 4 .no) = .clear := by decide
example : check_e7f621587c86_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_e7f621587c86_17 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《菏泽市黄河水资源节约集约利用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11904934fd5
原文
第二条　本市行政区域内黄河水资源节约集约利用及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内黄河水资源节约集约利用及其监督管理活动，适用本条例。」
-/
def domain_dcde4a77fc55_2 : Domain := ⟨"山东省", "菏泽市", "黄河水资源节约集约利用及其监督管理活动", false⟩
def check_dcde4a77fc55_2 := route domain_dcde4a77fc55_2
theorem rule_dcde4a77fc55_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dcde4a77fc55_2 p c fact other = .included ↔ territory domain_dcde4a77fc55_2 p c ∧
    fact domain_dcde4a77fc55_2.subject = .yes ∧ (domain_dcde4a77fc55_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dcde4a77fc55_2 p c fact other
example : check_dcde4a77fc55_2 "山东省" "菏泽市" (fun _ => .yes) .no = .included := by decide
example : check_dcde4a77fc55_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dcde4a77fc55_2 "山东省" "菏泽市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
