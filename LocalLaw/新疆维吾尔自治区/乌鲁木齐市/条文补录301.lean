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

/- 《乌鲁木齐甘泉堡经济技术开发区（工业区）条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818abeb43a5d3b
原文
第五条　开发区管委会履行下列职责：
（一）贯彻执行法律、法规、规章及有关开发区的政策；
（二）依法行使国家、自治区、市人民政府赋予开发区的审批权限；
（三）制定并组织实施开发区的各项管理规定、激励措施、促进投资和生产经营的政策；
（四）组织编制开发区总体规划和各领域专项规划，经批准后组织实施；
（五）组织实施开发区配套改革试验总体方案和工作计划；
（六）负责开发区的经贸发展和招商引资工作，依照权限审批、核准和备案入驻开发区的各类投资项目；
（七）负责开发区的财政预决算、国有资产管理、投融资和金融管理工作；
（八）负责开发区的生态环境保护、安全生产监督管理等服务工作；
（九）指导、协调开发区内的派出机构、分支机构的工作；
（十）自治区人民政府和市人民政府授予的其他职责。
分项义务 · 「开发区管委会履行下列职责：」
-/
def check_e5b16929f94c_5 := review .obligation 10
theorem rule_e5b16929f94c_5 (xs : List Item) :
    check_e5b16929f94c_5 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_e5b16929f94c_5 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_e5b16929f94c_5 (List.replicate 10 .yes) = .clear := by decide
example : check_e5b16929f94c_5 (List.replicate 10 .unknown) = .pending := by decide
example : check_e5b16929f94c_5 (List.replicate 9 .no) = .wrongCount := by decide

/- 《乌鲁木齐经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017627435d0b5665
原文
第八条　经开区管委会履行下列职责：
（一）贯彻执行法律、法规、规章，制定和实施经开区有关管理规定；
（二）组织编制经开区经济社会发展规划和各专项规划，经市人民政府批准后组织实施；
（三）负责经开区财政、国有资产和投融资管理以及税收协调工作；
（四）制定并组织实施经开区各项激励措施、促进投资和生产经营的政策；
（五）依法行使国家、自治区、市人民政府赋予经开区的审批权限；
（六）管理、指导和协调招商引资、对外经济技术合作、进出口贸易等工作；
（七）组织园区区域评估工作，进驻园区项目应当符合园区进驻要求；
（八）负责发展改革、人力资源和社会保障、应急管理、审计、统计、市场监督、生态环境、城市建设和管理、绿化、文化体育、卫生健康、教育、科技等行政管理工作；
（九）指导、协调有关部门在经开区的派出机构、分支机构的工作；
（十）行使市人民政府委托的其他职权。
分项义务 · 「经开区管委会履行下列职责：」
-/
def check_ffcc97c95ed1_8 := review .obligation 10
theorem rule_ffcc97c95ed1_8 (xs : List Item) :
    check_ffcc97c95ed1_8 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_ffcc97c95ed1_8 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_ffcc97c95ed1_8 (List.replicate 10 .yes) = .clear := by decide
example : check_ffcc97c95ed1_8 (List.replicate 10 .unknown) = .pending := by decide
example : check_ffcc97c95ed1_8 (List.replicate 9 .no) = .wrongCount := by decide

/- 《乌鲁木齐高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017627495d074a3d
原文
第八条　高新区管委会履行下列职责：
（一）贯彻执行法律、法规、规章，制定和实施高新区有关的管理规定；
（二）组织编制高新区经济社会发展规划和各专项发展规划，经批准后组织实施；
（三）负责高新区财政、国有资产和投融资管理以及税收协调工作；
（四）制定并组织实施高新区各项激励措施、促进投资和生产经营的政策；
（五）依法行使国家、自治区、市人民政府赋予高新区的审批权限；
（六）管理、指导和协调投资促进、对外经济技术合作、进出口贸易等工作；
（七）组织编制园区区域评估工作，进驻园区项目应符合区域评估要求；
（八）负责发展改革、人力资源和社会保障、应急管理、审计、统计、市场监督、生态环境、城市建设和管理、绿化、文化体育、卫生健康、教育、科技等行政管理工作；
（九）指导、协调有关部门在高新区的派出机构、分支机构的工作；
（十）行使市人民政府委托的其他职权。
分项义务 · 「高新区管委会履行下列职责：」
-/
def check_b3838dfe8653_8 := review .obligation 10
theorem rule_b3838dfe8653_8 (xs : List Item) :
    check_b3838dfe8653_8 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_b3838dfe8653_8 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_b3838dfe8653_8 (List.replicate 10 .yes) = .clear := by decide
example : check_b3838dfe8653_8 (List.replicate 10 .unknown) = .pending := by decide
example : check_b3838dfe8653_8 (List.replicate 9 .no) = .wrongCount := by decide

/- 《乌鲁木齐市公共场所禁止吸烟规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856d4091622
原文
第五条　禁止吸烟公共场所的经营、管理单位应当履行下列职责：
（一）制定禁止吸烟的公共场所的管理制度；
（二）做好公共场所禁止吸烟的宣传教育工作；
（三）在禁止吸烟的公共场所设置醒目的禁止吸烟标志，不设置吸烟器具；
（四）制止在禁止吸烟的公共场所的吸烟行为。
分项义务 · 「禁止吸烟公共场所的经营、管理单位应当履行下列职责：」
-/
def check_217877640919_5 := review .obligation 4
theorem rule_217877640919_5 (xs : List Item) :
    check_217877640919_5 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_217877640919_5 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_217877640919_5 (List.replicate 4 .yes) = .clear := by decide
example : check_217877640919_5 (List.replicate 4 .unknown) = .pending := by decide
example : check_217877640919_5 (List.replicate 3 .no) = .wrongCount := by decide

/- 《乌鲁木齐市公共场所禁止穿戴蒙面罩袍的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2bd86095
原文
第八条　公共场所的经营、管理单位应当履行下列职责：
（一）建立健全管理责任制，设置专门岗位负责制度的落实；
（二）做好公共场所的宣传教育工作，对违反本规定的人员进行引导说服，劝其主动终止行为；拒不改正的，应当及时向公安机关报告。
分项义务 · 「公共场所的经营、管理单位应当履行下列职责：」
-/
def check_cb2b2b2597cb_8 := review .obligation 2
theorem rule_cb2b2b2597cb_8 (xs : List Item) :
    check_cb2b2b2597cb_8 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_cb2b2b2597cb_8 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_cb2b2b2597cb_8 (List.replicate 2 .yes) = .clear := by decide
example : check_cb2b2b2597cb_8 (List.replicate 2 .unknown) = .pending := by decide
example : check_cb2b2b2597cb_8 (List.replicate 1 .no) = .wrongCount := by decide

/- 《乌鲁木齐市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0cd8d35a63ab
原文
第二条　本条例适用于本市行政区域内公共文明行为工作的规范与管理。
地域和事项 · 「本条例适用于本市行政区域内公共文明行为工作的规范与管理。」
-/
def domain_e38a1a1b5c30_2 : Domain := ⟨"新疆维吾尔自治区", "乌鲁木齐市", "公共文明行为工作的规范与管理", false⟩
def check_e38a1a1b5c30_2 := route domain_e38a1a1b5c30_2
theorem rule_e38a1a1b5c30_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e38a1a1b5c30_2 p c fact other = .included ↔ territory domain_e38a1a1b5c30_2 p c ∧
    fact domain_e38a1a1b5c30_2.subject = .yes ∧ (domain_e38a1a1b5c30_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e38a1a1b5c30_2 p c fact other
example : check_e38a1a1b5c30_2 "新疆维吾尔自治区" "乌鲁木齐市" (fun _ => .yes) .no = .included := by decide
example : check_e38a1a1b5c30_2 "新疆维吾尔自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e38a1a1b5c30_2 "新疆维吾尔自治区" "乌鲁木齐市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文
第二条　本市行政区域内犬只的饲养、经营以及相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内犬只的饲养、经营以及相关管理活动，适用本条例。」
-/
def domain_9526c430861e_2 : Domain := ⟨"新疆维吾尔自治区", "乌鲁木齐市", "犬只的饲养、经营以及相关管理活动", false⟩
def check_9526c430861e_2 := route domain_9526c430861e_2
theorem rule_9526c430861e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9526c430861e_2 p c fact other = .included ↔ territory domain_9526c430861e_2 p c ∧
    fact domain_9526c430861e_2.subject = .yes ∧ (domain_9526c430861e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9526c430861e_2 p c fact other
example : check_9526c430861e_2 "新疆维吾尔自治区" "乌鲁木齐市" (fun _ => .yes) .no = .included := by decide
example : check_9526c430861e_2 "新疆维吾尔自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9526c430861e_2 "新疆维吾尔自治区" "乌鲁木齐市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《乌鲁木齐市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a3346613fdc
原文
第二条　本市行政区域内地下综合管廊的规划、建设、运营和管理等活动，适用本条例。
地域和事项 · 「本市行政区域内地下综合管廊的规划、建设、运营和管理等活动，适用本条例。」
-/
def domain_34e5a026d9a4_2 : Domain := ⟨"新疆维吾尔自治区", "乌鲁木齐市", "地下综合管廊的规划、建设、运营和管理等活动", false⟩
def check_34e5a026d9a4_2 := route domain_34e5a026d9a4_2
theorem rule_34e5a026d9a4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_34e5a026d9a4_2 p c fact other = .included ↔ territory domain_34e5a026d9a4_2 p c ∧
    fact domain_34e5a026d9a4_2.subject = .yes ∧ (domain_34e5a026d9a4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_34e5a026d9a4_2 p c fact other
example : check_34e5a026d9a4_2 "新疆维吾尔自治区" "乌鲁木齐市" (fun _ => .yes) .no = .included := by decide
example : check_34e5a026d9a4_2 "新疆维吾尔自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_34e5a026d9a4_2 "新疆维吾尔自治区" "乌鲁木齐市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《乌鲁木齐市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a3346613fdc
原文
第十九条　管廊运营单位应当履行下列义务：
（一）实行管廊安全管理责任制，配备相应的专业技术人员和专职安全管理人员，对管廊的运行状况进行实时监控、定期巡查、检测评定和安全评估；
（二）负责管廊内共用设施设备养护和维修，建立日常养护维修档案，保证设施设备的正常运转；
（三）统筹安排管线单位日常维护管理，配合和协助管线单位的施工、巡查、养护和维修；
（四）制定管廊安全管理应急预案，管廊内发生险情时，应当采取紧急措施并及时通知管线单位进行抢修；
（五）对管廊内及其周边区域的施工作业进行安全监督，及时制止影响管廊安全的施工行为，并报告市城市管理主管部门；
（六）保障管廊安全运行应当履行的其他义务。
分项义务 · 「管廊运营单位应当履行下列义务：」
-/
def check_34e5a026d9a4_19 := review .obligation 6
theorem rule_34e5a026d9a4_19 (xs : List Item) :
    check_34e5a026d9a4_19 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_34e5a026d9a4_19 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_34e5a026d9a4_19 (List.replicate 6 .yes) = .clear := by decide
example : check_34e5a026d9a4_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_34e5a026d9a4_19 (List.replicate 5 .no) = .wrongCount := by decide

/- 《乌鲁木齐市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a3346613fdc
原文
第二十条　管线单位应当履行下列义务：
（一）建立管线安全管理责任制，配备专业技术人员和专职安全管理人员，制定管线安全应急预案；
（二）按照国家有关标准敷设管线，对管线进行日常巡检、维护和管理；
（三）施工时对管廊及管线采取有效保护措施；
（四）建立管线定期巡查制度，编制实施管廊内管线维护和巡检计划；
（五）及时处置管线安全隐患或险情；
（六）及时清理废弃管线及生产作业产生的垃圾、废水；
（七）在管廊内实施明火作业的，应当取得管廊运营单位的同意，施工方案应当符合消防要求；
（八）配合管廊运营单位做好管廊的安全运行；
（九）保障入廊管线安全运行应当履行的其他义务。
分项义务 · 「管线单位应当履行下列义务：」
-/
def check_34e5a026d9a4_20 := review .obligation 9
theorem rule_34e5a026d9a4_20 (xs : List Item) :
    check_34e5a026d9a4_20 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_34e5a026d9a4_20 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_34e5a026d9a4_20 (List.replicate 9 .yes) = .clear := by decide
example : check_34e5a026d9a4_20 (List.replicate 9 .unknown) = .pending := by decide
example : check_34e5a026d9a4_20 (List.replicate 8 .no) = .wrongCount := by decide

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文
第二条　在本市行政区域内制定和实施城乡规划，在规划区内进行建设活动，适用本条例。
本条例所称规划区，是指城市、镇和村庄的建成区以及因城乡建设和发展需要，必须实行规划控制的区域。规划区的具体范围由有关人民政府在组织编制的城市总体规划、镇总体规划、乡规划和村庄规划中，根据城乡经济社会发展水平和统筹城乡发展的需要划定。
地域和事项 · 「在本市行政区域内制定和实施城乡规划，在规划区内进行建设活动，适用本条例。」
-/
def domain_4c38efe96492_2 : Domain := ⟨"新疆维吾尔自治区", "乌鲁木齐市", "制定和实施城乡规划，在规划区内进行建设活动", false⟩
def check_4c38efe96492_2 := route domain_4c38efe96492_2
theorem rule_4c38efe96492_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4c38efe96492_2 p c fact other = .included ↔ territory domain_4c38efe96492_2 p c ∧
    fact domain_4c38efe96492_2.subject = .yes ∧ (domain_4c38efe96492_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4c38efe96492_2 p c fact other
example : check_4c38efe96492_2 "新疆维吾尔自治区" "乌鲁木齐市" (fun _ => .yes) .no = .included := by decide
example : check_4c38efe96492_2 "新疆维吾尔自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4c38efe96492_2 "新疆维吾尔自治区" "乌鲁木齐市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文
第三条　制定和实施城乡规划，应当遵循下列原则：
（一）坚持城乡统筹、合理布局、节约土地、集约发展，正确处理近期建设与远景发展的关系；
（二）注重改善城乡生态环境，促进资源、能源节约和综合利用，保护耕地等自然资源；
（三）妥善保护历史文化遗产，保持地方特色、民族特色和传统风貌；
（四）坚持先规划后建设，合理确定建设规模和时序，优先发展基础设施和公共服务设施，科学开发和利用空间；
（五）符合区域人口发展、国防建设、防灾减灾和公共卫生、公共安全的需要；
（六）符合土地利用总体规划确定的用地范围及用地指标。
分项义务 · 「制定和实施城乡规划，应当遵循下列原则：」
-/
def check_4c38efe96492_3 := review .obligation 6
theorem rule_4c38efe96492_3 (xs : List Item) :
    check_4c38efe96492_3 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_4c38efe96492_3 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_4c38efe96492_3 (List.replicate 6 .yes) = .clear := by decide
example : check_4c38efe96492_3 (List.replicate 6 .unknown) = .pending := by decide
example : check_4c38efe96492_3 (List.replicate 5 .no) = .wrongCount := by decide

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文
第十八条　有下列情形之一的，组织编制机关可以修改控制性详细规划：
（一）城市总体规划的修改，对城镇布局和功能产生重大影响的；
（二）市政基础设施或者公共服务设施难以满足城镇发展需要，且不具备更新条件的；
（三）因实施重点工程需要修改的；
（四）法律、法规规定的其他情形。
修改控制性详细规划的，组织编制机关应当对修改的必要性进行论证，征求规划地段内利害关系人的意见，并向原审批机关提出专题报告，经原审批机关同意后，方可编制修改方案。修改后的控制性详细规划，应当按照原程序报批、备案。控制性详细规划修改涉及城市总体规划、镇总体规划的强制性内容的，应当先修改总体规划。
列举情形之一 · 「有下列情形之一的，组织编制机关可以修改控制性详细规划：」
-/
def check_4c38efe96492_18 := review .alternative 4
theorem rule_4c38efe96492_18 (xs : List Item) :
    check_4c38efe96492_18 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_4c38efe96492_18 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_4c38efe96492_18 (List.replicate 4 .no) = .clear := by decide
example : check_4c38efe96492_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_4c38efe96492_18 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文
第二十八条　在乡、村规划区内进行乡镇企业、乡村公共设施和公益事业建设，以及农村村民使用原有宅基地进行住宅建设的，建设单位或者个人应当向乡、镇人民政府提出申请，由乡、镇人民政府报具有管辖权的城乡规划主管部门核发乡村建设规划许可证，未取得乡村建设规划许可证的，不得擅自开工建设。
申请办理乡村建设规划许可证应当具备下列条件：
（一）在乡规划、村规划确定的建设用地范围以内，符合乡规划、村规划的要求；
（二）确需占用农用地的，应当依法取得农用地转用审批手续；
（三）法律、法规、规章规定的其他条件。
建设单位或者个人应当在乡村建设规划许可证核发后一年内取得建设工程施工许可证；期满需要延续的，应当在期限界满三十日前向城乡规划主管部门提出申请，经批准可以延续六个月。未获得延续批准或者在规定的期限内未取得建设工程施工许可证的，乡村建设规划许可证自行失效。
分项义务 · 「申请办理乡村建设规划许可证应当具备下列条件：」
-/
def check_4c38efe96492_28 := review .obligation 3
theorem rule_4c38efe96492_28 (xs : List Item) :
    check_4c38efe96492_28 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_4c38efe96492_28 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_4c38efe96492_28 (List.replicate 3 .yes) = .clear := by decide
example : check_4c38efe96492_28 (List.replicate 3 .unknown) = .pending := by decide
example : check_4c38efe96492_28 (List.replicate 2 .no) = .wrongCount := by decide

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文
第二条　本条例适用于本市行政区域内城市供水、用水及相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内城市供水、用水及相关管理活动。」
-/
def domain_59caad0b5898_2 : Domain := ⟨"新疆维吾尔自治区", "乌鲁木齐市", "城市供水、用水及相关管理活动", false⟩
def check_59caad0b5898_2 := route domain_59caad0b5898_2
theorem rule_59caad0b5898_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_59caad0b5898_2 p c fact other = .included ↔ territory domain_59caad0b5898_2 p c ∧
    fact domain_59caad0b5898_2.subject = .yes ∧ (domain_59caad0b5898_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_59caad0b5898_2 p c fact other
example : check_59caad0b5898_2 "新疆维吾尔自治区" "乌鲁木齐市" (fun _ => .yes) .no = .included := by decide
example : check_59caad0b5898_2 "新疆维吾尔自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_59caad0b5898_2 "新疆维吾尔自治区" "乌鲁木齐市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文
第十八条　城市公共供水特许经营协议应当包括下列内容：
（一）特许人、特许经营者、特许经营项目名称、方式、内容、经营区域、经营期限；
（二）产品和服务的质量、安全标准以及保证持续提供产品和服务的措施；
（三）水质检测、水量计量的具体办法；
（四）价格和收费的确定方法、标准以及调整程序；
（五）特许经营权处分与混合经营的限制；
（六）特许经营状况的评估期限、方式；
（七）设备设施的权属、处置、建设、移交、养护、维护与更新改造；
（八）安全管理；
（九）补偿约定和履约担保；
（十）特许经营协议的变更与终止；
（十一）违约责任及争议的解决方式；
（十二）双方认为应当约定的其他事项。
分项义务 · 「城市公共供水特许经营协议应当包括下列内容：」
-/
def check_59caad0b5898_18 := review .obligation 12
theorem rule_59caad0b5898_18 (xs : List Item) :
    check_59caad0b5898_18 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_59caad0b5898_18 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_59caad0b5898_18 (List.replicate 12 .yes) = .clear := by decide
example : check_59caad0b5898_18 (List.replicate 12 .unknown) = .pending := by decide
example : check_59caad0b5898_18 (List.replicate 11 .no) = .wrongCount := by decide

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文
第二条　本条例适用于本市行政区域内的城市市容环境卫生管理工作。
地域和事项 · 「本条例适用于本市行政区域内的城市市容环境卫生管理工作。」
-/
def domain_c566d4a0ec6d_2 : Domain := ⟨"新疆维吾尔自治区", "乌鲁木齐市", "的城市市容环境卫生管理工作", false⟩
def check_c566d4a0ec6d_2 := route domain_c566d4a0ec6d_2
theorem rule_c566d4a0ec6d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c566d4a0ec6d_2 p c fact other = .included ↔ territory domain_c566d4a0ec6d_2 p c ∧
    fact domain_c566d4a0ec6d_2.subject = .yes ∧ (domain_c566d4a0ec6d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c566d4a0ec6d_2 p c fact other
example : check_c566d4a0ec6d_2 "新疆维吾尔自治区" "乌鲁木齐市" (fun _ => .yes) .no = .included := by decide
example : check_c566d4a0ec6d_2 "新疆维吾尔自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c566d4a0ec6d_2 "新疆维吾尔自治区" "乌鲁木齐市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文
第二条　本条例适用于本市行政区域内城市供热的规划、建设、经营、管理和用热活动。
地域和事项 · 「本条例适用于本市行政区域内城市供热的规划、建设、经营、管理和用热活动。」
-/
def domain_b5316fb27c78_2 : Domain := ⟨"新疆维吾尔自治区", "乌鲁木齐市", "城市供热的规划、建设、经营、管理和用热活动", false⟩
def check_b5316fb27c78_2 := route domain_b5316fb27c78_2
theorem rule_b5316fb27c78_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b5316fb27c78_2 p c fact other = .included ↔ territory domain_b5316fb27c78_2 p c ∧
    fact domain_b5316fb27c78_2.subject = .yes ∧ (domain_b5316fb27c78_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b5316fb27c78_2 p c fact other
example : check_b5316fb27c78_2 "新疆维吾尔自治区" "乌鲁木齐市" (fun _ => .yes) .no = .included := by decide
example : check_b5316fb27c78_2 "新疆维吾尔自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b5316fb27c78_2 "新疆维吾尔自治区" "乌鲁木齐市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《乌鲁木齐市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a
原文
第二十二条　养护管理责任人应当按照国家、自治区和本市绿地养护技术标准实施养护管理，并履行下列职责：
（一）开展巡查，劝阻、制止损害园林绿化的行为，劝阻、制止无效的，应当及时向市城市绿化行政主管部门、区（县）园林主管部门或者乡镇人民政府、街道办事处报告；
（二）补植死亡、缺株植物和修复受损的绿地；
（三）维护更新园林绿化设施；
（四）适时开展绿地植物病虫害防治；
（五）定期修剪影响公共设施运行安全、居住安全以及居民采光、通风的树木，遇灾害性天气时，应当对树木采取安全防范措施；
（六）法律、法规、规章规定的其他养护管理职责。
养护管理责任人未按照绿化养护管理标准进行养护或者未履行养护职责，造成树木花草死亡的，应当补植。
分项义务 · 「养护管理责任人应当按照国家、自治区和本市绿地养护技术标准实施养护管理，并履行下列职责：」
-/
def check_ac4ce39fa7fc_22 := review .obligation 6
theorem rule_ac4ce39fa7fc_22 (xs : List Item) :
    check_ac4ce39fa7fc_22 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ac4ce39fa7fc_22 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ac4ce39fa7fc_22 (List.replicate 6 .yes) = .clear := by decide
example : check_ac4ce39fa7fc_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_ac4ce39fa7fc_22 (List.replicate 5 .no) = .wrongCount := by decide

/- 《乌鲁木齐市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861fc9c2110
原文
第十四条　经批准临时占用、挖掘城市道路的，应当遵守下列规定：
（一）按规定缴纳城市道路占用费或挖掘修复费；
（二）按批准的位置、面积、期限占用或挖掘，确需变更位置、面积、期限的，应当提前办理变更手续；
（三）挖掘现场应设置护栏、警示标志等安全防护设施；
（四）挖掘城市道路时，应确保地下设施完好；确需改变地下设施的，应依法办理相关手续；
（五）占用城市道路期满或挖掘城市道路竣工后，应当及时按规定清理现场，恢复原状，并通知市道路行政主管部门检查验收。
分项义务 · 「经批准临时占用、挖掘城市道路的，应当遵守下列规定：」
-/
def check_5263dfcf94ea_14 := review .obligation 5
theorem rule_5263dfcf94ea_14 (xs : List Item) :
    check_5263dfcf94ea_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5263dfcf94ea_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5263dfcf94ea_14 (List.replicate 5 .yes) = .clear := by decide
example : check_5263dfcf94ea_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_5263dfcf94ea_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《乌鲁木齐市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b539fbb966ed1
原文
第二条　本条例适用于本市行政区域内客运出租汽车的经营及其监督管理活动。
本条例所称客运出租汽车，包括巡游出租汽车（以下简称巡游车）和网络预约出租汽车（以下简称网约车）。
地域和事项 · 「本条例适用于本市行政区域内客运出租汽车的经营及其监督管理活动。」
-/
def domain_1593c14a785c_2 : Domain := ⟨"新疆维吾尔自治区", "乌鲁木齐市", "客运出租汽车的经营及其监督管理活动", false⟩
def check_1593c14a785c_2 := route domain_1593c14a785c_2
theorem rule_1593c14a785c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1593c14a785c_2 p c fact other = .included ↔ territory domain_1593c14a785c_2 p c ∧
    fact domain_1593c14a785c_2.subject = .yes ∧ (domain_1593c14a785c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1593c14a785c_2 p c fact other
example : check_1593c14a785c_2 "新疆维吾尔自治区" "乌鲁木齐市" (fun _ => .yes) .no = .included := by decide
example : check_1593c14a785c_2 "新疆维吾尔自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1593c14a785c_2 "新疆维吾尔自治区" "乌鲁木齐市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《乌鲁木齐市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b539fbb966ed1
原文
第十六条　从事客运出租汽车经营应当遵守下列规定：
（一）对驾驶员开展社会主义核心价值观、铸牢中华民族共同体意识以及职业道德、安全营运等教育活动；
（二）依法购买承运人、驾驶员人身意外伤害保险、营运车辆保险等相关保险；
（三）不得将客运出租汽车交给未取得从业资格或者未办理从业注册的人员驾驶；
（四）不得擅自停运损害社会公共利益；
（五）将运营产生的相关数据实时准确全量接入市交通运输主管部门监管平台；
（六）法律、法规、规章规定的其他要求。
分项义务 · 「从事客运出租汽车经营应当遵守下列规定：」
-/
def check_1593c14a785c_16 := review .obligation 6
theorem rule_1593c14a785c_16 (xs : List Item) :
    check_1593c14a785c_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_1593c14a785c_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_1593c14a785c_16 (List.replicate 6 .yes) = .clear := by decide
example : check_1593c14a785c_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_1593c14a785c_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《乌鲁木齐市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b539fbb966ed1
原文
第十七条　客运出租汽车驾驶员应当遵守下列规定：
（一）持有合法有效的从业资格证和机动车辆驾驶证；
（二）文明驾驶，遵守交通法规；
（三）做好车辆安全检查，保持营运设施设备及标识完好、正常使用、车辆内外整洁完好，无异味，不得在车内吸烟；
（四）按照乘客要求的路线行驶，乘客未提出要求的，应当选择合理路线行驶，确需绕道的，应当如实向乘客说明理由；
（五）按照计程计价设备显示金额或者网络订单金额收费，并出具发票；
（六）不得拒载乘客或者未经乘客同意另载他人；
（七）巡游车停止载客时，应当设置显示标志；
（八）按照有关规定参加教育培训；
（九）法律、法规、规章规定的其他要求。
分项义务 · 「客运出租汽车驾驶员应当遵守下列规定：」
-/
def check_1593c14a785c_17 := review .obligation 9
theorem rule_1593c14a785c_17 (xs : List Item) :
    check_1593c14a785c_17 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_1593c14a785c_17 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_1593c14a785c_17 (List.replicate 9 .yes) = .clear := by decide
example : check_1593c14a785c_17 (List.replicate 9 .unknown) = .pending := by decide
example : check_1593c14a785c_17 (List.replicate 8 .no) = .wrongCount := by decide

/- 《乌鲁木齐市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b539fbb966ed1
原文
第十八条　客运出租汽车乘客应当遵守下列规定：
（一）不得携带易燃、易爆、有毒等危害公共安全的物品乘车；
（二）未经驾驶员同意，不得携带宠物和影响车内卫生的物品乘车，但是法律法规另有规定的除外；
（三）不得向驾驶员提出违反道路交通安全法规的要求；
（四）不得向车外抛洒物品、破坏车内设施设备；
（五）醉酒或者精神病患者乘车的，应当有陪同（监护）人员；
（六）遵守网络预约服务和电召服务规定，按照约定的时间和地点乘车；
（七）按照规定支付车费；
（八）法律、法规、规章规定的其他要求。
分项义务 · 「客运出租汽车乘客应当遵守下列规定：」
-/
def check_1593c14a785c_18 := review .obligation 8
theorem rule_1593c14a785c_18 (xs : List Item) :
    check_1593c14a785c_18 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_1593c14a785c_18 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_1593c14a785c_18 (List.replicate 8 .yes) = .clear := by decide
example : check_1593c14a785c_18 (List.replicate 8 .unknown) = .pending := by decide
example : check_1593c14a785c_18 (List.replicate 7 .no) = .wrongCount := by decide

/- 《乌鲁木齐市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b539fbb966ed1
原文
第二十条　依托互联网技术、与网约车经营企业合作、面向乘客并匹配供需信息，共同提供网约车服务的第三方网络聚合平台，应当遵守下列规定：
（一）对接入的网约车经营企业进行核验登记，不得接入未取得网约车经营许可的企业，提供服务的车辆、驾驶员均应当办理相应许可手续；
（二）在移动互联网应用程序显著位置展示接入网约车经营企业的名称、经营许可、投诉举报方式以及服务协议、服务规则等信息；
（三）及时处置运营安全事故，保障驾驶员和乘客合法权益；
（四）未取得网约车经营许可，不得从事或者变相从事网约车经营活动；
（五）不得干预网约车经营企业的运营服务价格；
（六）不得直接参与接入的网约车经营企业的车辆调度及驾驶员管理；
（七）法律、法规、规章规定的其他要求。
分项义务 · 「依托互联网技术、与网约车经营企业合作、面向乘客并匹配供需信息，共同提供网约车服务的第三方网络聚合平台，应当遵守下列规定：」
-/
def check_1593c14a785c_20 := review .obligation 7
theorem rule_1593c14a785c_20 (xs : List Item) :
    check_1593c14a785c_20 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_1593c14a785c_20 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_1593c14a785c_20 (List.replicate 7 .yes) = .clear := by decide
example : check_1593c14a785c_20 (List.replicate 7 .unknown) = .pending := by decide
example : check_1593c14a785c_20 (List.replicate 6 .no) = .wrongCount := by decide

/- 《乌鲁木齐市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc2576142
原文
第五条　市、区（县）人民政府在居家养老服务工作中，履行下列职责：
（一）将居家养老服务事业纳入国民经济和社会发展规划及年度计划；
（二）将居家养老服务设施建设用地纳入城镇土地利用总体规划和年度用地计划，合理安排用地；
（三）将居家养老服务事业经费列入财政预算，保障居家养老服务经费；
（四）完善居家养老相关的社会保障制度；
（五）统筹规划、建立社区居家养老服务中心，按标准配置社区养老服务设施；
（六）培育养老服务产业，完善扶持政策，引导、鼓励、规范企业和社会组织开展居家养老服务；
（七）制定服务规范和标准，加强养老服务市场监管和信息网络建设；
（八）加强对居家养老服务工作的统筹协调，明确各部门的职责，完善工作机制，加强监督检查。
分项义务 · 「市、区（县）人民政府在居家养老服务工作中，履行下列职责：」
-/
def check_8bd8b17d80c3_5 := review .obligation 8
theorem rule_8bd8b17d80c3_5 (xs : List Item) :
    check_8bd8b17d80c3_5 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_8bd8b17d80c3_5 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_8bd8b17d80c3_5 (List.replicate 8 .yes) = .clear := by decide
example : check_8bd8b17d80c3_5 (List.replicate 8 .unknown) = .pending := by decide
example : check_8bd8b17d80c3_5 (List.replicate 7 .no) = .wrongCount := by decide

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文
第二条　本条例适用于本市行政区域内建筑节能管理工作。
地域和事项 · 「本条例适用于本市行政区域内建筑节能管理工作。」
-/
def domain_fcff33f0bec0_2 : Domain := ⟨"新疆维吾尔自治区", "乌鲁木齐市", "建筑节能管理工作", false⟩
def check_fcff33f0bec0_2 := route domain_fcff33f0bec0_2
theorem rule_fcff33f0bec0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fcff33f0bec0_2 p c fact other = .included ↔ territory domain_fcff33f0bec0_2 p c ∧
    fact domain_fcff33f0bec0_2.subject = .yes ∧ (domain_fcff33f0bec0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fcff33f0bec0_2 p c fact other
example : check_fcff33f0bec0_2 "新疆维吾尔自治区" "乌鲁木齐市" (fun _ => .yes) .no = .included := by decide
example : check_fcff33f0bec0_2 "新疆维吾尔自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fcff33f0bec0_2 "新疆维吾尔自治区" "乌鲁木齐市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《乌鲁木齐市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864262d231a
原文
第二条　本条例适用于本市行政区域内户外广告设施设置的管理。
地域和事项 · 「本条例适用于本市行政区域内户外广告设施设置的管理。」
-/
def domain_b8a3b682fcd5_2 : Domain := ⟨"新疆维吾尔自治区", "乌鲁木齐市", "户外广告设施设置的管理", false⟩
def check_b8a3b682fcd5_2 := route domain_b8a3b682fcd5_2
theorem rule_b8a3b682fcd5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b8a3b682fcd5_2 p c fact other = .included ↔ territory domain_b8a3b682fcd5_2 p c ∧
    fact domain_b8a3b682fcd5_2.subject = .yes ∧ (domain_b8a3b682fcd5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b8a3b682fcd5_2 p c fact other
example : check_b8a3b682fcd5_2 "新疆维吾尔自治区" "乌鲁木齐市" (fun _ => .yes) .no = .included := by decide
example : check_b8a3b682fcd5_2 "新疆维吾尔自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b8a3b682fcd5_2 "新疆维吾尔自治区" "乌鲁木齐市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《乌鲁木齐市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864262d231a
原文
第十条　申请设置户外商业、公益广告设施的，应当提供下列材料：
（一）营业执照或者其他证明主体资格合法有效的文件；
（二）户外广告设置地权属证明；
（三）户外广告正立面设计图、彩色效果图；
（四）搭建户外广告架的，应当附具有相应资质的设计单位出具的技术和安全保证资料。
分项义务 · 「申请设置户外商业、公益广告设施的，应当提供下列材料：」
-/
def check_b8a3b682fcd5_10 := review .obligation 4
theorem rule_b8a3b682fcd5_10 (xs : List Item) :
    check_b8a3b682fcd5_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b8a3b682fcd5_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b8a3b682fcd5_10 (List.replicate 4 .yes) = .clear := by decide
example : check_b8a3b682fcd5_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_b8a3b682fcd5_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《乌鲁木齐市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864262d231a
原文
第十一条　申请设置户外招牌广告设施的，应当提供下列材料：
(一)组织机构代码证或营业执照；
(二)户外招牌设计图、彩色效果图；
(三)搭建户外招牌架的，应当附具有相应资质的设计单位出具的技术和安全保证资料。
分项义务 · 「申请设置户外招牌广告设施的，应当提供下列材料：」
-/
def check_b8a3b682fcd5_11 := review .obligation 3
theorem rule_b8a3b682fcd5_11 (xs : List Item) :
    check_b8a3b682fcd5_11 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b8a3b682fcd5_11 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b8a3b682fcd5_11 (List.replicate 3 .yes) = .clear := by decide
example : check_b8a3b682fcd5_11 (List.replicate 3 .unknown) = .pending := by decide
example : check_b8a3b682fcd5_11 (List.replicate 2 .no) = .wrongCount := by decide

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
原文
第二条　本条例适用于本市行政区域内机动车停车场的规划、建设和管理。
地域和事项 · 「本条例适用于本市行政区域内机动车停车场的规划、建设和管理。」
-/
def domain_3d742c8d7643_2 : Domain := ⟨"新疆维吾尔自治区", "乌鲁木齐市", "机动车停车场的规划、建设和管理", false⟩
def check_3d742c8d7643_2 := route domain_3d742c8d7643_2
theorem rule_3d742c8d7643_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3d742c8d7643_2 p c fact other = .included ↔ territory domain_3d742c8d7643_2 p c ∧
    fact domain_3d742c8d7643_2.subject = .yes ∧ (domain_3d742c8d7643_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3d742c8d7643_2 p c fact other
example : check_3d742c8d7643_2 "新疆维吾尔自治区" "乌鲁木齐市" (fun _ => .yes) .no = .included := by decide
example : check_3d742c8d7643_2 "新疆维吾尔自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3d742c8d7643_2 "新疆维吾尔自治区" "乌鲁木齐市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
原文
第二十九条　道路临时停车泊位管理者应当遵守下列规定：
（一）设置道路临时停车泊位标志，保持停车标志、标线清晰和完整，公示停车服务内容、收费标准、收费依据以及监督电话；
（二）工作人员佩戴统一标识，指挥车辆有序停放，维护停车秩序；
（三）收取停车服务费的，应按价格行政主管部门核定的标准收费，并使用统一的税务票据；
（四）不得将道路临时停车泊位出租给单位或个人作为专用停车泊位。
分项义务 · 「道路临时停车泊位管理者应当遵守下列规定：」
-/
def check_3d742c8d7643_29 := review .obligation 4
theorem rule_3d742c8d7643_29 (xs : List Item) :
    check_3d742c8d7643_29 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_3d742c8d7643_29 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_3d742c8d7643_29 (List.replicate 4 .yes) = .clear := by decide
example : check_3d742c8d7643_29 (List.replicate 4 .unknown) = .pending := by decide
example : check_3d742c8d7643_29 (List.replicate 3 .no) = .wrongCount := by decide

/- 《乌鲁木齐市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683cd8218609b1
原文
第二十条　机动车排放检验机构应当遵守下列规定：
（一）依法通过检验检测机构资质认定；
（二）使用经依法检定合格的机动车排放检验设备；
（三）按照规定的检验方法、技术规范和排放标准进行排气污染检验；
（四）与市环境保护行政主管部门联网，并实时上传完整的检验数据、电子检验报告、视频监控数据及其他管理数据、资料；
（五）出具由环境保护行政主管部门统一编码的检验报告，检验报告和检验数据应当真实、准确；
（六）接受环境保护行政主管部门和市场监督管理部门的监督检查；
（七）法律法规规定的其他事项。
分项义务 · 「机动车排放检验机构应当遵守下列规定：」
-/
def check_bb0aee8de5a2_20 := review .obligation 7
theorem rule_bb0aee8de5a2_20 (xs : List Item) :
    check_bb0aee8de5a2_20 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_bb0aee8de5a2_20 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_bb0aee8de5a2_20 (List.replicate 7 .yes) = .clear := by decide
example : check_bb0aee8de5a2_20 (List.replicate 7 .unknown) = .pending := by decide
example : check_bb0aee8de5a2_20 (List.replicate 6 .no) = .wrongCount := by decide

/- 《乌鲁木齐市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683cd8218609b1
原文
第二十五条　非道路移动机械所有人或者使用人应当遵守下列规定：
（一）定期对作业机械进行排放检测和维修养护；
（二）对超标排放且经维修或者采用排放控制技术后仍不达标的机械，应当停止使用；
（三）按照相关规定加装、更换污染控制装置；
（四）接受相关行政主管部门的监督管理；
（五）法律法规规定的其他事项。
分项义务 · 「非道路移动机械所有人或者使用人应当遵守下列规定：」
-/
def check_bb0aee8de5a2_25 := review .obligation 5
theorem rule_bb0aee8de5a2_25 (xs : List Item) :
    check_bb0aee8de5a2_25 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_bb0aee8de5a2_25 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_bb0aee8de5a2_25 (List.replicate 5 .yes) = .clear := by decide
example : check_bb0aee8de5a2_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_bb0aee8de5a2_25 (List.replicate 4 .no) = .wrongCount := by decide

/- 《乌鲁木齐市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5cdb1360d
原文
第二条　本条例适用于本市行政区域内水资源的开发、利用和保护。
地域和事项 · 「本条例适用于本市行政区域内水资源的开发、利用和保护。」
-/
def domain_d381e2ed950a_2 : Domain := ⟨"新疆维吾尔自治区", "乌鲁木齐市", "水资源的开发、利用和保护", false⟩
def check_d381e2ed950a_2 := route domain_d381e2ed950a_2
theorem rule_d381e2ed950a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d381e2ed950a_2 p c fact other = .included ↔ territory domain_d381e2ed950a_2 p c ∧
    fact domain_d381e2ed950a_2.subject = .yes ∧ (domain_d381e2ed950a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d381e2ed950a_2 p c fact other
example : check_d381e2ed950a_2 "新疆维吾尔自治区" "乌鲁木齐市" (fun _ => .yes) .no = .included := by decide
example : check_d381e2ed950a_2 "新疆维吾尔自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d381e2ed950a_2 "新疆维吾尔自治区" "乌鲁木齐市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《乌鲁木齐市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed
原文
第二条　本市行政区域内的消防工作和相关应急救援工作，适用本条例。
地域和事项 · 「本市行政区域内的消防工作和相关应急救援工作，适用本条例。」
-/
def domain_1750f1c76530_2 : Domain := ⟨"新疆维吾尔自治区", "乌鲁木齐市", "的消防工作和相关应急救援工作", false⟩
def check_1750f1c76530_2 := route domain_1750f1c76530_2
theorem rule_1750f1c76530_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1750f1c76530_2 p c fact other = .included ↔ territory domain_1750f1c76530_2 p c ∧
    fact domain_1750f1c76530_2.subject = .yes ∧ (domain_1750f1c76530_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1750f1c76530_2 p c fact other
example : check_1750f1c76530_2 "新疆维吾尔自治区" "乌鲁木齐市" (fun _ => .yes) .no = .included := by decide
example : check_1750f1c76530_2 "新疆维吾尔自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1750f1c76530_2 "新疆维吾尔自治区" "乌鲁木齐市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《乌鲁木齐市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed
原文
第二十条　城市轨道交通运营单位除履行消防安全重点单位职责外，还应当遵守下列规定：
（一）建立消防安全管理制度，运营设施和广告设施采用难燃、不燃材料，配备与城市轨道交通消防安全相适应的专业灭火、救援设备；
（二）保持出入口、疏散通道、消防车通道畅通，在站台层不得设置商铺或者临时摊点，劝阻和制止乘客携带易燃易爆危险品进入列车、车站等轨道交通设施；
（三）通过广播、电视、宣传手册等方式，向乘客宣传消防设施、器材的使用方法和避难、逃生方式等消防安全知识；
（四）定期检查通风、排烟等消防设施，保证其完好有效。
分项义务 · 「城市轨道交通运营单位除履行消防安全重点单位职责外，还应当遵守下列规定：」
-/
def check_1750f1c76530_20 := review .obligation 4
theorem rule_1750f1c76530_20 (xs : List Item) :
    check_1750f1c76530_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1750f1c76530_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1750f1c76530_20 (List.replicate 4 .yes) = .clear := by decide
example : check_1750f1c76530_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_1750f1c76530_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文
第二条　本条例适用于本市行政区域内物业的管理、使用、维护、服务及监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内物业的管理、使用、维护、服务及监督管理活动。」
-/
def domain_5a700e25ed78_2 : Domain := ⟨"新疆维吾尔自治区", "乌鲁木齐市", "物业的管理、使用、维护、服务及监督管理活动", false⟩
def check_5a700e25ed78_2 := route domain_5a700e25ed78_2
theorem rule_5a700e25ed78_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5a700e25ed78_2 p c fact other = .included ↔ territory domain_5a700e25ed78_2 p c ∧
    fact domain_5a700e25ed78_2.subject = .yes ∧ (domain_5a700e25ed78_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5a700e25ed78_2 p c fact other
example : check_5a700e25ed78_2 "新疆维吾尔自治区" "乌鲁木齐市" (fun _ => .yes) .no = .included := by decide
example : check_5a700e25ed78_2 "新疆维吾尔自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5a700e25ed78_2 "新疆维吾尔自治区" "乌鲁木齐市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文
第十六条　业主委员会由业主大会选举产生，由五至十一人单数组成。业主委员会执行业主大会的决定事项，履行下列职责：
（一）召集业主大会会议，报告物业管理的实施情况；
（二）代表业主与业主大会选聘的物业服务企业签订物业服务合同；
（三）及时了解业主、物业使用人的意见和建议，监督和协助物业服务企业履行物业服务合同；
（四）监督管理规约的实施；
（五）定期向业主公布物业管理相关情况和资料；
（六）业主大会赋予的其他职责。
分项义务 · 「业主委员会执行业主大会的决定事项，履行下列职责：」
-/
def check_5a700e25ed78_16 := review .obligation 6
theorem rule_5a700e25ed78_16 (xs : List Item) :
    check_5a700e25ed78_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5a700e25ed78_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5a700e25ed78_16 (List.replicate 6 .yes) = .clear := by decide
example : check_5a700e25ed78_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_5a700e25ed78_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文
第二条　本市行政区域内节约用水及其相关监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内节约用水及其相关监督管理活动，适用本条例。」
-/
def domain_6ecc7719b904_2 : Domain := ⟨"新疆维吾尔自治区", "乌鲁木齐市", "节约用水及其相关监督管理活动", false⟩
def check_6ecc7719b904_2 := route domain_6ecc7719b904_2
theorem rule_6ecc7719b904_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6ecc7719b904_2 p c fact other = .included ↔ territory domain_6ecc7719b904_2 p c ∧
    fact domain_6ecc7719b904_2.subject = .yes ∧ (domain_6ecc7719b904_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6ecc7719b904_2 p c fact other
example : check_6ecc7719b904_2 "新疆维吾尔自治区" "乌鲁木齐市" (fun _ => .yes) .no = .included := by decide
example : check_6ecc7719b904_2 "新疆维吾尔自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6ecc7719b904_2 "新疆维吾尔自治区" "乌鲁木齐市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《乌鲁木齐市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196ce6ff69b6b8d
原文
第二条　本市行政区域内城市轨道交通规划、建设、运营及其相关的综合开发、设施设备保护等管理活动，适用本条例。
地域和事项 · 「本市行政区域内城市轨道交通规划、建设、运营及其相关的综合开发、设施设备保护等管理活动，适用本条例。」
-/
def domain_5c8ff840c3c6_2 : Domain := ⟨"新疆维吾尔自治区", "乌鲁木齐市", "城市轨道交通规划、建设、运营及其相关的综合开发、设施设备保护等管理活动", false⟩
def check_5c8ff840c3c6_2 := route domain_5c8ff840c3c6_2
theorem rule_5c8ff840c3c6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5c8ff840c3c6_2 p c fact other = .included ↔ territory domain_5c8ff840c3c6_2 p c ∧
    fact domain_5c8ff840c3c6_2.subject = .yes ∧ (domain_5c8ff840c3c6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5c8ff840c3c6_2 p c fact other
example : check_5c8ff840c3c6_2 "新疆维吾尔自治区" "乌鲁木齐市" (fun _ => .yes) .no = .included := by decide
example : check_5c8ff840c3c6_2 "新疆维吾尔自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5c8ff840c3c6_2 "新疆维吾尔自治区" "乌鲁木齐市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《乌鲁木齐市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196ce6ff69b6b8d
原文
第二十四条　禁止下列危害或者可能危害城市轨道交通运营安全的行为：
（一）强行上下车，阻挡车门或者站台门关闭；
（二）非法占用城市轨道交通场站或者出入口；
（三）擅自进入驾驶室、轨道、隧道、车辆基地、控制中心或者其他禁止非工作人员进入的区域；
（四）攀爬或者跨越围栏、护栏、护网、站台门等；
（五）在非紧急状态下擅自操作有安全警示标志的按钮和开关装置，动用紧急或者安全装置；
（六）干扰、阻碍城市轨道交通车辆驾驶员安全驾驶；
（七）在轨道上放置、丢弃障碍物，向列车、工程车、轨道、通风亭（井）、接触网等设施投掷物品；
（八）在城市轨道交通车站出入口五米范围内停放车辆、乱设摊点等，妨碍乘客通行和救援疏散；
（九）在通风口、车站出入口五十米范围内存放有毒、有害、易燃、易爆、放射性和腐蚀性等物品；
（十）在出入口、通风亭（井）、变电站周边躺卧、留宿、堆放和晾晒物品或者在通风亭（井）周边排放粉尘、烟尘、腐蚀性气体；
（十一）损坏隧道、轨道、路基、车站、通风亭（井）、变电站、管线、护栏、护网等设施；
（十二）损坏车辆、机电、电缆、自动售检票等设备，干扰通信信号、视频监控设备等系统；
（十三）故意损坏或者擅自移动、遮挡安全警示标志、监控设备以及安全防护设备；
（十四）其他危害或者可能危害城市轨道交通运营安全的行为。
分项禁止 · 「禁止下列危害或者可能危害城市轨道交通运营安全的行为：」
-/
def check_5c8ff840c3c6_24 := review .prohibition 14
theorem rule_5c8ff840c3c6_24 (xs : List Item) :
    check_5c8ff840c3c6_24 xs = .prohibited ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 14 xs
example : check_5c8ff840c3c6_24 (.yes :: List.replicate 13 .unknown) = .prohibited := by decide
example : check_5c8ff840c3c6_24 (List.replicate 14 .no) = .clear := by decide
example : check_5c8ff840c3c6_24 (List.replicate 14 .unknown) = .pending := by decide
example : check_5c8ff840c3c6_24 (List.replicate 13 .yes) = .wrongCount := by decide

/- 《乌鲁木齐市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5bb9d41fef
原文
第二条　本市行政区域内邮政业的规划、建设、服务、安全保障和监督管理，适用本条例。
地域和事项 · 「本市行政区域内邮政业的规划、建设、服务、安全保障和监督管理，适用本条例。」
-/
def domain_eb4dafc7cff9_2 : Domain := ⟨"新疆维吾尔自治区", "乌鲁木齐市", "邮政业的规划、建设、服务、安全保障和监督管理", false⟩
def check_eb4dafc7cff9_2 := route domain_eb4dafc7cff9_2
theorem rule_eb4dafc7cff9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eb4dafc7cff9_2 p c fact other = .included ↔ territory domain_eb4dafc7cff9_2 p c ∧
    fact domain_eb4dafc7cff9_2.subject = .yes ∧ (domain_eb4dafc7cff9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_eb4dafc7cff9_2 p c fact other
example : check_eb4dafc7cff9_2 "新疆维吾尔自治区" "乌鲁木齐市" (fun _ => .yes) .no = .included := by decide
example : check_eb4dafc7cff9_2 "新疆维吾尔自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eb4dafc7cff9_2 "新疆维吾尔自治区" "乌鲁木齐市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
