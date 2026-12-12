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

/- 《铜陵市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449
原文
第二条　本条例适用于本市行政区域内住宅电梯的选型配置、安装、改造、修理、使用、维护保养、应急救援及相关安全监督管理活动。
本条例所称住宅电梯，是指住宅楼、商住楼内安装使用的电梯。
地域和事项 · 「本条例适用于本市行政区域内住宅电梯的选型配置、安装、改造、修理、使用、维护保养、应急救援及相关安全监督管理活动。」
-/
def domain_4863eca0bb04_2 : Domain := ⟨"安徽省", "铜陵市", "住宅电梯的选型配置、安装、改造、修理、使用、维护保养、应急救援及相关安全监督管理活动", false⟩
def check_4863eca0bb04_2 := route domain_4863eca0bb04_2
theorem rule_4863eca0bb04_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4863eca0bb04_2 p c fact other = .included ↔ territory domain_4863eca0bb04_2 p c ∧
    fact domain_4863eca0bb04_2.subject = .yes ∧ (domain_4863eca0bb04_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4863eca0bb04_2 p c fact other
example : check_4863eca0bb04_2 "安徽省" "铜陵市" (fun _ => .yes) .no = .included := by decide
example : check_4863eca0bb04_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4863eca0bb04_2 "安徽省" "铜陵市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《铜陵市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449
原文
第二十二条　有下列情形之一的，住宅电梯使用单位可以委托具有相应资格的电梯制造单位或者检验、检测机构进行安全评估：
（一）住宅电梯故障频率较高、影响正常使用的；
（二）受水灾、火灾、地震等灾害影响的；
（三）其他需要进行安全评估的。
住宅电梯使用单位应当根据评估结论确定住宅电梯继续使用或者进行修理、改造、更新。
住宅电梯经安全评估后，使用单位应当公示评估结论。
列举情形之一 · 「有下列情形之一的，住宅电梯使用单位可以委托具有相应资格的电梯制造单位或者检验、检测机构进行安全评估：」
-/
def check_4863eca0bb04_22 := review .alternative 3
theorem rule_4863eca0bb04_22 (xs : List Item) :
    check_4863eca0bb04_22 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_4863eca0bb04_22 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_4863eca0bb04_22 (List.replicate 3 .no) = .clear := by decide
example : check_4863eca0bb04_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_4863eca0bb04_22 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
原文
第十九条　携带犬只外出，应当遵守下列规定：
（一）为犬只佩戴犬牌并系犬绳，犬绳长度不得超过1.5米；
（二）由养犬人全程牵引；
（三）主动避让他人；
（四）在楼道、电梯以及人员密集场所，应当采取收紧犬绳、怀抱犬只、装入犬笼或者为犬只佩戴嘴套等措施防止犬只伤人；
（五）携带清洁用具，即时清除犬只粪便；
（六）法律、法规的其他规定。
分项义务 · 「携带犬只外出，应当遵守下列规定：」
-/
def check_50f446337642_19 := review .obligation 6
theorem rule_50f446337642_19 (xs : List Item) :
    check_50f446337642_19 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_50f446337642_19 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_50f446337642_19 (List.replicate 6 .yes) = .clear := by decide
example : check_50f446337642_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_50f446337642_19 (List.replicate 5 .no) = .wrongCount := by decide

/- 《铜陵市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19e4b4160f3
原文
第三条　市和县级人民政府交通运输主管部门具体承担本行政区域内城市公共汽车客运发展和监督管理工作，并履行下列职责：
（一）组织编制公共交通专项规划、公共汽车客运服务设施建设年度计划；
（二）依法将城市公共汽车客运经营权授予符合法定条件的企业；
（三）制定城市公共汽车客运应急预案；
（四）建立健全城市公共汽车客运经营企业服务质量评价制度，定期进行评价并向社会公布；
（五）根据社会公众出行需要，优化公交线网，指导城市公共汽车客运经营企业提供定制公交等服务；
（六）法律、法规、规章规定的其他职责。
发展改革、自然资源和规划、住建、财政、公安、应急管理、国有资产管理、城管等有关部门应当按照各自职责，共同做好城市公共汽车客运管理相关工作。
分项义务 · 「市和县级人民政府交通运输主管部门具体承担本行政区域内城市公共汽车客运发展和监督管理工作，并履行下列职责：」
-/
def check_aac4e6e41bc1_3 := review .obligation 6
theorem rule_aac4e6e41bc1_3 (xs : List Item) :
    check_aac4e6e41bc1_3 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_aac4e6e41bc1_3 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_aac4e6e41bc1_3 (List.replicate 6 .yes) = .clear := by decide
example : check_aac4e6e41bc1_3 (List.replicate 6 .unknown) = .pending := by decide
example : check_aac4e6e41bc1_3 (List.replicate 5 .no) = .wrongCount := by decide

/- 《铜陵市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19e4b4160f3
原文
第十五条　司乘人员从事营运服务时，应当遵守下列规定：
（一）遵纪守法，听从指挥调度；
（二）按规定佩戴相关工作标识；
（三）安全文明驾驶，热情暖心服务；
（四）按照核定的运营线路、车次、时间运行，依次进站停靠，不得到站不停、拒载乘客、滞站揽客、中途甩客，不得在站点外随意停车上下乘客；
（五）准确播报线路起始站名称、车辆行驶方向和途中本次停靠站（点）和下一次停靠站（点）名称；
（六）为老、幼、病、残、孕和怀抱婴幼儿的乘客提供必要的帮助；
（七）遇到突发事件，应当及时疏散、抢救乘客；
（八）国家和省制定的城市公共汽车客运其他服务规范。
城市公共汽车客运经营企业应当将上述规范作为内部规章制度纳入企业的考核评价体系，制定相应的奖惩标准，并作为对司乘人员绩效奖惩的依据之一。
分项义务 · 「司乘人员从事营运服务时，应当遵守下列规定：」
-/
def check_aac4e6e41bc1_15 := review .obligation 8
theorem rule_aac4e6e41bc1_15 (xs : List Item) :
    check_aac4e6e41bc1_15 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_aac4e6e41bc1_15 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_aac4e6e41bc1_15 (List.replicate 8 .yes) = .clear := by decide
example : check_aac4e6e41bc1_15 (List.replicate 8 .unknown) = .pending := by decide
example : check_aac4e6e41bc1_15 (List.replicate 7 .no) = .wrongCount := by decide

/- 《铜陵市扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d940d255e6b
原文
第二条　本办法适用于本市行政区域内扬尘污染防治及其监督管理活动。
地域和事项 · 「本办法适用于本市行政区域内扬尘污染防治及其监督管理活动。」
-/
def domain_94eb813a40e6_2 : Domain := ⟨"安徽省", "铜陵市", "扬尘污染防治及其监督管理活动", false⟩
def check_94eb813a40e6_2 := route domain_94eb813a40e6_2
theorem rule_94eb813a40e6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_94eb813a40e6_2 p c fact other = .included ↔ territory domain_94eb813a40e6_2 p c ∧
    fact domain_94eb813a40e6_2.subject = .yes ∧ (domain_94eb813a40e6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_94eb813a40e6_2 p c fact other
example : check_94eb813a40e6_2 "安徽省" "铜陵市" (fun _ => .yes) .no = .included := by decide
example : check_94eb813a40e6_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_94eb813a40e6_2 "安徽省" "铜陵市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《铜陵市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
本条例所称文明行为，是指遵守宪法和法律、法规，遵循社会主义道德，践行社会主义核心价值观，维护公序良俗、有益于社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_96e99a09e514_2 : Domain := ⟨"安徽省", "铜陵市", "的文明行为促进工作", false⟩
def check_96e99a09e514_2 := route domain_96e99a09e514_2
theorem rule_96e99a09e514_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_96e99a09e514_2 p c fact other = .included ↔ territory domain_96e99a09e514_2 p c ∧
    fact domain_96e99a09e514_2.subject = .yes ∧ (domain_96e99a09e514_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_96e99a09e514_2 p c fact other
example : check_96e99a09e514_2 "安徽省" "铜陵市" (fun _ => .yes) .no = .included := by decide
example : check_96e99a09e514_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_96e99a09e514_2 "安徽省" "铜陵市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《铜陵市既有多层住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966174160b1ad3
原文
第二条　本条例适用于本市行政区域内既有多层住宅加装电梯的建设和管理工作。
本条例所称既有多层住宅，是指依法建成并投入使用、未列入征收范围或计划、非单一产权的无电梯多层住宅。
地域和事项 · 「本条例适用于本市行政区域内既有多层住宅加装电梯的建设和管理工作。」
-/
def domain_39a349172ede_2 : Domain := ⟨"安徽省", "铜陵市", "既有多层住宅加装电梯的建设和管理工作", false⟩
def check_39a349172ede_2 := route domain_39a349172ede_2
theorem rule_39a349172ede_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_39a349172ede_2 p c fact other = .included ↔ territory domain_39a349172ede_2 p c ∧
    fact domain_39a349172ede_2.subject = .yes ∧ (domain_39a349172ede_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_39a349172ede_2 p c fact other
example : check_39a349172ede_2 "安徽省" "铜陵市" (fun _ => .yes) .no = .included := by decide
example : check_39a349172ede_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_39a349172ede_2 "安徽省" "铜陵市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《铜陵市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd827f0055315
原文
第二条　本条例适用于本市行政区域内机动车和非道路移动机械排气污染的防治。
地域和事项 · 「本条例适用于本市行政区域内机动车和非道路移动机械排气污染的防治。」
-/
def domain_d9ed3b481b33_2 : Domain := ⟨"安徽省", "铜陵市", "机动车和非道路移动机械排气污染的防治", false⟩
def check_d9ed3b481b33_2 := route domain_d9ed3b481b33_2
theorem rule_d9ed3b481b33_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d9ed3b481b33_2 p c fact other = .included ↔ territory domain_d9ed3b481b33_2 p c ∧
    fact domain_d9ed3b481b33_2.subject = .yes ∧ (domain_d9ed3b481b33_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d9ed3b481b33_2 p c fact other
example : check_d9ed3b481b33_2 "安徽省" "铜陵市" (fun _ => .yes) .no = .included := by decide
example : check_d9ed3b481b33_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d9ed3b481b33_2 "安徽省" "铜陵市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《铜陵市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd827f0055315
原文
第十九条　机动车、非道路移动机械排放检验机构应当遵守下列规定：
（一）使用经依法检定合格的机动车排放检验设备；
（二）按照规定的检测方法、技术规范和排放标准进行检验；
（三）与生态环境主管部门联网，实现检验数据实时共享；
（四）法律、法规规定的其他事项。
分项义务 · 「机动车、非道路移动机械排放检验机构应当遵守下列规定：」
-/
def check_d9ed3b481b33_19 := review .obligation 4
theorem rule_d9ed3b481b33_19 (xs : List Item) :
    check_d9ed3b481b33_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d9ed3b481b33_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d9ed3b481b33_19 (List.replicate 4 .yes) = .clear := by decide
example : check_d9ed3b481b33_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_d9ed3b481b33_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文
第二十四条　生活垃圾分类投放管理责任人履行下列职责：
（一）落实责任区生活垃圾分类日常管理制度；
（二）设置、更换、清洁收集容器，维护生活垃圾分类设施；
（三）开展生活垃圾分类宣传和指导，公布生活垃圾分类指南、投放时段、投放地点和投放方式；
（四）劝阻不分类投放的行为，指导投放人按规定分类投放；对不听劝阻的，立即报告所在地市容环境卫生主管部门处理；
（五）分类驳运生活垃圾至中转站点。
有关单位和个人应当配合管理责任人履行职责。
分项义务 · 「生活垃圾分类投放管理责任人履行下列职责：」
-/
def check_31ab88d00845_24 := review .obligation 5
theorem rule_31ab88d00845_24 (xs : List Item) :
    check_31ab88d00845_24 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_31ab88d00845_24 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_31ab88d00845_24 (List.replicate 5 .yes) = .clear := by decide
example : check_31ab88d00845_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_31ab88d00845_24 (List.replicate 4 .no) = .wrongCount := by decide

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文
第二十六条　从事生活垃圾分类收集、运输的单位，应当遵守下列规定：
（一）按规定配备作业人员和生活垃圾分类收集、运输设备，设置分类收运标志，并安装行驶及装卸记录仪；
（二）按照环境卫生作业标准和作业规范，在规定的时间内及时分类收运生活垃圾；
（三）收集、运输车辆应当实行密闭化运输，不得沿途丢弃、遗撒生活垃圾或者滴漏污水；
（四）及时复位收集设施，清理作业场地，保持收集设施、运输车辆和周边环境干净整洁；
（五）生活垃圾经过转运站转运的，应当密闭存放、及时转运，做到日产日清；
（六）建立生活垃圾收集、运输管理台账，记录生活垃圾来源、种类、数量、流向等；
（七）不得擅自停业、歇业。
分项义务 · 「从事生活垃圾分类收集、运输的单位，应当遵守下列规定：」
-/
def check_31ab88d00845_26 := review .obligation 7
theorem rule_31ab88d00845_26 (xs : List Item) :
    check_31ab88d00845_26 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_31ab88d00845_26 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_31ab88d00845_26 (List.replicate 7 .yes) = .clear := by decide
example : check_31ab88d00845_26 (List.replicate 7 .unknown) = .pending := by decide
example : check_31ab88d00845_26 (List.replicate 6 .no) = .wrongCount := by decide

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文
第三十二条　从事生活垃圾分类处置的单位应当遵守下列规定：
（一）按照国家有关规定和标准接收和分类处置生活垃圾；
（二）按照要求配备城市生活垃圾处置设施，保证设施、设备运行良好；
（三）按照规定处理处置过程中产生的污水、废气、残渣、粉尘等，防止二次污染；
（四）建立生活垃圾处置台帐，真实、完整记录所处置生活垃圾的时间、来源、数量及加工产品的种类、数量、流向等情况；
（五）建立环境信息公开制度，定期向社会公开年度环境报告书、生活垃圾处置设施主要污染物排放数据等；
（六）不得擅自停业、歇业；
（七）法律、法规规定处置企业应当履行的其他义务。
分项义务 · 「从事生活垃圾分类处置的单位应当遵守下列规定：」
-/
def check_31ab88d00845_32 := review .obligation 7
theorem rule_31ab88d00845_32 (xs : List Item) :
    check_31ab88d00845_32 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_31ab88d00845_32 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_31ab88d00845_32 (List.replicate 7 .yes) = .clear := by decide
example : check_31ab88d00845_32 (List.replicate 7 .unknown) = .pending := by decide
example : check_31ab88d00845_32 (List.replicate 6 .no) = .wrongCount := by decide

/- 《铜陵市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f355e027a5
原文
第二条　本条例适用于本市行政区域内非物质文化遗产的保护、保存、传承和利用等活动以及相关管理工作。
本条例所称的非物质文化遗产，是指各族人民世代相传并视为其文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所。包括：
（一）传统口头文学以及作为其载体的语言；
（二）传统美术、书法、音乐、舞蹈、戏剧、曲艺和杂技；
（三）传统技艺、医药；
（四）传统礼仪、节庆等民俗；
（五）传统体育和游艺；
（六）其他非物质文化遗产。
属于非物质文化遗产组成部分的实物和场所，凡属文物的，适用《中华人民共和国文物保护法》的有关规定。
地域和事项 · 「本条例适用于本市行政区域内非物质文化遗产的保护、保存、传承和利用等活动以及相关管理工作。」
-/
def domain_474061609a1e_2 : Domain := ⟨"安徽省", "铜陵市", "非物质文化遗产的保护、保存、传承和利用等活动以及相关管理工作", false⟩
def check_474061609a1e_2 := route domain_474061609a1e_2
theorem rule_474061609a1e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_474061609a1e_2 p c fact other = .included ↔ territory domain_474061609a1e_2 p c ∧
    fact domain_474061609a1e_2.subject = .yes ∧ (domain_474061609a1e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_474061609a1e_2 p c fact other
example : check_474061609a1e_2 "安徽省" "铜陵市" (fun _ => .yes) .no = .included := by decide
example : check_474061609a1e_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_474061609a1e_2 "安徽省" "铜陵市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《铜陵市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f355e027a5
原文
第五条　文化和旅游主管部门负责非物质文化遗产保护、保存、传承和利用的组织指导、管理协调和监督检查，履行下列职责：
（一）宣传实施非物质文化遗产法律、法规、政策；
（二）组织编制和实施本级非物质文化遗产保护规划；
（三）组织非物质文化遗产的普查，建立档案和数据库；
（四）组织申报、评审非物质文化遗产代表性项目，认定保护单位和代表性传承人，管理代表性传承人工作室；
（五）负责非物质文化遗产展示、展演项目的开发；
（六）推动非物质文化遗产数字化保护技术的研究与应用，指导保护单位、代表性传承人开展数字化传承活动；
（七）监督非物质文化遗产工作经费的使用；
（八）依法查处违反非物质文化遗产保护规定的行为；
（九）开展与非物质文化遗产保护有关的其他工作。
发展和改革、教育和体育、工业和信息化、财政、人力资源和社会保障、自然资源和规划、住房和城乡建设、农业农村、民族宗教、卫生健康等部门应当按照各自职责做好非物质文化遗产保护工作。
工会、共青团、妇联、科协、工商联、文联等相关群团组织应当根据各自职责，并结合各自工作对象的特点，开展非物质文化遗产保护有关工作。
分项义务 · 「文化和旅游主管部门负责非物质文化遗产保护、保存、传承和利用的组织指导、管理协调和监督检查，履行下列职责：」
-/
def check_474061609a1e_5 := review .obligation 9
theorem rule_474061609a1e_5 (xs : List Item) :
    check_474061609a1e_5 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_474061609a1e_5 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_474061609a1e_5 (List.replicate 9 .yes) = .clear := by decide
example : check_474061609a1e_5 (List.replicate 9 .unknown) = .pending := by decide
example : check_474061609a1e_5 (List.replicate 8 .no) = .wrongCount := by decide

/- 《铜陵市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d6ff3095b3b
原文
第八条　餐厨垃圾产生者应当遵守下列规定：
（一）将餐厨垃圾放入餐厨垃圾专用收集容器，保持收集容器的整洁、完好、密闭和周边环境卫生；
（二）将餐厨垃圾交由具备相应条件的收运企业；
（三）禁止随意倾倒、抛洒、堆放、焚烧餐厨垃圾，或者将餐厨垃圾投放到其他生活垃圾收集设施、市政排水设施及河道、湖泊等公共区域；
（四）法律、法规的其他规定。
分项义务 · 「餐厨垃圾产生者应当遵守下列规定：」
-/
def check_0a50ec50996c_8 := review .obligation 4
theorem rule_0a50ec50996c_8 (xs : List Item) :
    check_0a50ec50996c_8 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0a50ec50996c_8 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0a50ec50996c_8 (List.replicate 4 .yes) = .clear := by decide
example : check_0a50ec50996c_8 (List.replicate 4 .unknown) = .pending := by decide
example : check_0a50ec50996c_8 (List.replicate 3 .no) = .wrongCount := by decide

/- 《铜陵市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d6ff3095b3b
原文
第九条　餐厨垃圾收集、运输企业应当遵守下列规定：
（一）按照环境卫生作业标准和作业规范，在规定的时间内收集、运输餐厨垃圾，做到日产日清；
（二）将废弃食用油脂与其他餐厨垃圾分类收集、运输；
（三）在收集过程中文明作业，及时复位收集容器，清理作业场地；
（四）运输设备和容器应当具有餐厨垃圾统一标识，并保持整洁完好；
（五）餐厨垃圾运输过程中应当密闭化运输，不得抛洒滴漏；
（六）将餐厨垃圾运送至指定转运或者处置场所，不得随意倾倒和处置；
（七）发现交付的餐厨垃圾种类、数量、去向等出现异常情况，应当及时向城市管理部门报告；
（八）法律、法规的其他规定。
分项义务 · 「餐厨垃圾收集、运输企业应当遵守下列规定：」
-/
def check_0a50ec50996c_9 := review .obligation 8
theorem rule_0a50ec50996c_9 (xs : List Item) :
    check_0a50ec50996c_9 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_0a50ec50996c_9 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_0a50ec50996c_9 (List.replicate 8 .yes) = .clear := by decide
example : check_0a50ec50996c_9 (List.replicate 8 .unknown) = .pending := by decide
example : check_0a50ec50996c_9 (List.replicate 7 .no) = .wrongCount := by decide

/- 《铜陵市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d6ff3095b3b
原文
第十条　餐厨垃圾处置企业应当遵守下列规定：
（一）按照国家有关规定和标准接收餐厨垃圾；
（二）按照相关规定和技术标准对餐厨垃圾进行资源化和无害化处理；
（三）利用餐厨垃圾生产、加工的产品应当符合国家相关标准；
（四）法律、法规的其他规定。
分项义务 · 「餐厨垃圾处置企业应当遵守下列规定：」
-/
def check_0a50ec50996c_10 := review .obligation 4
theorem rule_0a50ec50996c_10 (xs : List Item) :
    check_0a50ec50996c_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0a50ec50996c_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0a50ec50996c_10 (List.replicate 4 .yes) = .clear := by decide
example : check_0a50ec50996c_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_0a50ec50996c_10 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement
