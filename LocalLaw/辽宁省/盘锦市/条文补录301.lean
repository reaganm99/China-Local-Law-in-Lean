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

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文
第二条　本条例适用于本市行政区域内的城乡容貌和环境卫生管理活动。
地域和事项 · 「本条例适用于本市行政区域内的城乡容貌和环境卫生管理活动。」
-/
def domain_7431e7d7edf4_2 : Domain := ⟨"辽宁省", "盘锦市", "的城乡容貌和环境卫生管理活动", false⟩
def check_7431e7d7edf4_2 := route domain_7431e7d7edf4_2
theorem rule_7431e7d7edf4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7431e7d7edf4_2 p c fact other = .included ↔ territory domain_7431e7d7edf4_2 p c ∧
    fact domain_7431e7d7edf4_2.subject = .yes ∧ (domain_7431e7d7edf4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7431e7d7edf4_2 p c fact other
example : check_7431e7d7edf4_2 "辽宁省" "盘锦市" (fun _ => .yes) .no = .included := by decide
example : check_7431e7d7edf4_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7431e7d7edf4_2 "辽宁省" "盘锦市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文
第十二条　城乡容貌和环境卫生责任区的责任人，应当履行下列职责：
（一）保持城乡容貌整洁，无乱设摊、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放等行为；
（二）保持环境卫生整洁，无暴露垃圾、粪便和污水，无污迹，无渣土，无蚊蝇孳生地；
（三）按照规定设置环境卫生设施，并保持其整洁、完好；
（四）按照规定扫雪除冰；
（五）法律、法规和规章规定的其他要求。
城乡容貌和环境卫生责任人对责任区内违反本条例规定的行为，有权予以制止，可以要求市、县（区）城乡容貌和环境卫生管理部门处理，有关部门应当及时到场处理。
分项义务 · 「城乡容貌和环境卫生责任区的责任人，应当履行下列职责：」
-/
def check_7431e7d7edf4_12 := review .obligation 5
theorem rule_7431e7d7edf4_12 (xs : List Item) :
    check_7431e7d7edf4_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7431e7d7edf4_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7431e7d7edf4_12 (List.replicate 5 .yes) = .clear := by decide
example : check_7431e7d7edf4_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_7431e7d7edf4_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文
第二条　本条例适用于本市行政区域内大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内大气污染防治及其监督管理活动。」
-/
def domain_cd7a6bbd4b11_2 : Domain := ⟨"辽宁省", "盘锦市", "大气污染防治及其监督管理活动", false⟩
def check_cd7a6bbd4b11_2 := route domain_cd7a6bbd4b11_2
theorem rule_cd7a6bbd4b11_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cd7a6bbd4b11_2 p c fact other = .included ↔ territory domain_cd7a6bbd4b11_2 p c ∧
    fact domain_cd7a6bbd4b11_2.subject = .yes ∧ (domain_cd7a6bbd4b11_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cd7a6bbd4b11_2 p c fact other
example : check_cd7a6bbd4b11_2 "辽宁省" "盘锦市" (fun _ => .yes) .no = .included := by decide
example : check_cd7a6bbd4b11_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cd7a6bbd4b11_2 "辽宁省" "盘锦市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《盘锦市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9d4923f0efa
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_94ed7415319b_2 : Domain := ⟨"辽宁省", "盘锦市", "的文明行为促进工作", false⟩
def check_94ed7415319b_2 := route domain_94ed7415319b_2
theorem rule_94ed7415319b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_94ed7415319b_2 p c fact other = .included ↔ territory domain_94ed7415319b_2 p c ∧
    fact domain_94ed7415319b_2.subject = .yes ∧ (domain_94ed7415319b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_94ed7415319b_2 p c fact other
example : check_94ed7415319b_2 "辽宁省" "盘锦市" (fun _ => .yes) .no = .included := by decide
example : check_94ed7415319b_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_94ed7415319b_2 "辽宁省" "盘锦市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《盘锦市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193519d64605d85
原文
第十五条　经营性停车场应当遵守下列规定：
（一）在显著位置设置告示装置，明示停车场名称、定价方式、收费单位、收费依据、收费标准、车位数量、商业保险的投保情况以及监督电话等必要信息；
（二）制定机动车停放、看护等安全管理制度，并且在场所显著位置明示；
（三）按照规范配置监控、照明、消防等必要的设施，并且保证正常使用；
（四）按照公示的收费标准收费，并且出具专用票据；
（五）配有相应的工作人员，维护停放秩序；
（六）法律、法规的其他规定。
军车（含武警部队车辆）和执行公务时的警车、消防车、救护车、工程抢险车等车辆，免收停车费。
停车场所有权人或者管理人应当保证肢体残疾人驾驶或者乘坐机动车使用无障碍停车位，并免收停车费。
分项义务 · 「经营性停车场应当遵守下列规定：」
-/
def check_0fe9c2265cb7_15 := review .obligation 6
theorem rule_0fe9c2265cb7_15 (xs : List Item) :
    check_0fe9c2265cb7_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_0fe9c2265cb7_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_0fe9c2265cb7_15 (List.replicate 6 .yes) = .clear := by decide
example : check_0fe9c2265cb7_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_0fe9c2265cb7_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《盘锦市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd
原文
第十条　市、县（区）人民政府应当按照气象灾害防御重点单位界定标准和规范，组织气象主管机构和有关部门确定气象灾害防御重点单位，并向社会公布。
气象灾害防御重点单位应当履行下列职责：
（一）制定、完善本单位气象灾害应急制度，组织开展气象灾害防御培训，并定期组织应急演练；
（二）明确气象灾害应急管理责任人，负责本单位气象灾害防御工作；
（三）确定气象灾害防御重点部位，设置安全警示标志，配备气象灾害防御设施、设备；
（四）建立气象灾害防御设施设备和重点部位定期巡查制度，做好巡查记录，及时整改发现的问题和隐患；
（五）根据气象灾害情况和气象灾害应急预案，启动本单位相应的应急处置措施；
（六）配备必要的救援装备、抢险物资，定期查验和更换，并根据需要组建救援、抢险队伍；
（七）法律、法规规定的其他气象灾害防御职责。
市、县（区）气象主管机构应当会同有关部门对气象灾害防御重点单位的防御准备工作进行指导和监督检查。
分项义务 · 「气象灾害防御重点单位应当履行下列职责：」
-/
def check_5f91d40d7d95_10 := review .obligation 7
theorem rule_5f91d40d7d95_10 (xs : List Item) :
    check_5f91d40d7d95_10 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_5f91d40d7d95_10 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_5f91d40d7d95_10 (List.replicate 7 .yes) = .clear := by decide
example : check_5f91d40d7d95_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_5f91d40d7d95_10 (List.replicate 6 .no) = .wrongCount := by decide

/- 《盘锦市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41
原文
第七条　市、县（区）林业行政主管部门负责组织、协调本行政区域内的湿地保护工作，其所属的湿地保护管理机构具体负责湿地保护的日常工作。
水利、海洋与渔业、环境保护、国土资源、公安等行政管理部门按照各自职责，依法做好湿地保护相关工作。
市湿地保护管理机构履行下列职责：
（一）宣传和贯彻执行有关自然资源管理和生态环境保护方面的法律、法规和规章；
（二）组织实施湿地保护规划；
（三）制定并组织实施湿地的各项管理制度和突发事件应急预案；
（四）保护和管理湿地内野生生物等自然资源；
（五）组织开展自然资源和生态环境等方面的调查、监测、评估；
（六）负责湿地内巡护检查、日常管理；
（七）对引进湿地区域的外来物种进行动态监测；
（八）开展国际、国内湿地保护和管理工作的交流与合作；（九）法律、法规规定的其他湿地保护和管理职责。
分项义务 · 「市湿地保护管理机构履行下列职责：」
-/
def check_5cacc39e9402_7 := review .obligation 9
theorem rule_5cacc39e9402_7 (xs : List Item) :
    check_5cacc39e9402_7 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_5cacc39e9402_7 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_5cacc39e9402_7 (List.replicate 9 .yes) = .clear := by decide
example : check_5cacc39e9402_7 (List.replicate 9 .unknown) = .pending := by decide
example : check_5cacc39e9402_7 (List.replicate 8 .no) = .wrongCount := by decide

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
原文
第二条　本条例适用于本市行政区域内的物业管理及其监督管理活动。
本条例所称物业管理，是指业主通过选聘物业服务企业、其他管理人按照合同约定或者业主通过自行管理等方式，对房屋及配套的设施设备和相关场地进行维修、养护、管理，维护物业管理区域内的环境卫生和秩序的活动。
地域和事项 · 「本条例适用于本市行政区域内的物业管理及其监督管理活动。」
-/
def domain_7ec2117abf3f_2 : Domain := ⟨"辽宁省", "盘锦市", "的物业管理及其监督管理活动", false⟩
def check_7ec2117abf3f_2 := route domain_7ec2117abf3f_2
theorem rule_7ec2117abf3f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7ec2117abf3f_2 p c fact other = .included ↔ territory domain_7ec2117abf3f_2 p c ∧
    fact domain_7ec2117abf3f_2.subject = .yes ∧ (domain_7ec2117abf3f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7ec2117abf3f_2 p c fact other
example : check_7ec2117abf3f_2 "辽宁省" "盘锦市" (fun _ => .yes) .no = .included := by decide
example : check_7ec2117abf3f_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7ec2117abf3f_2 "辽宁省" "盘锦市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
原文
第十条　业主委员会是业主大会选举产生的自治组织，履行法定职责和业主大会赋予的其他职责。
业主委员会主要履行下列职责：
（一）执行业主大会的决定和决议，维护业主合法权益；
（二）召集业主大会会议，报告物业管理实施情况；
（三）代表业主与业主大会选聘的物业服务企业签订物业服务合同；
（四）及时了解业主、物业使用人的意见和建议，监督和支持物业服务企业履行物业服务合同；
（五）监督管理规约的实施；
（六）监督管理业主共有收益；
（七）审核需要业主分摊的费用；
（八）督促业主按时交纳物业服务费及其他相关费用；
（九）组织和监督住宅专项维修资金的筹集和使用；
（十）调解业主之间、物业服务企业与业主之间因物业使用、维护和管理产生的纠纷；
（十一）受业主大会委托代表业主提起或者参与涉及业主共同利益的仲裁或者诉讼；
（十二）业主大会赋予的其他职责。
分项义务 · 「业主委员会主要履行下列职责：」
-/
def check_7ec2117abf3f_10 := review .obligation 12
theorem rule_7ec2117abf3f_10 (xs : List Item) :
    check_7ec2117abf3f_10 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_7ec2117abf3f_10 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_7ec2117abf3f_10 (List.replicate 12 .yes) = .clear := by decide
example : check_7ec2117abf3f_10 (List.replicate 12 .unknown) = .pending := by decide
example : check_7ec2117abf3f_10 (List.replicate 11 .no) = .wrongCount := by decide

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
原文
第三十条　物业管理区域内禁止下列行为：
（一）装修过程中擅自变动房屋建筑主体和承重结构；
（二）侵占、损坏物业的共用部位、共用设施设备；
（三）违法搭建建筑物、构筑物；
（四）擅自改变建筑物及其附属设施用途；
（五）擅自改变房屋外观；
（六）违反规定在建筑物、构筑物上涂写、刻画或者悬挂、张贴宣传品；
（七）堆放易燃、易爆、剧毒或者含有放射性物质的物品，排放有毒、有害物质或者发出超过规定标准的噪音；
（八）侵占、损坏公共绿地及其附属设施；
（九）饲养烈性犬、大型犬，从事犬只养殖活动（养犬重点管理区内）；
（十）违反规定倾倒垃圾、污水和杂物，焚烧垃圾；
（十一）违反规定停放车辆；
（十二）违反规定摆摊设点、占道经营；
（十三）违反规定饲养家畜家禽；
（十四）违反规定种植果树、蔬菜；
（十五）违反规定在楼道内堆放杂物；
（十六）法律、法规及管理规约（临时管理规约）禁止的其他行为。
物业服务企业应当在物业服务区域内显著位置公示前款规定的禁止行为；有前款所列行为之一的，物业服务企业、业主委员会应当及时劝阻、督促改正；拒不改正的，应当及时向相关部门报告；相关部门接到报告后，应当及时依法处理。
分项禁止 · 「物业管理区域内禁止下列行为：」
-/
def check_7ec2117abf3f_30 := review .prohibition 16
theorem rule_7ec2117abf3f_30 (xs : List Item) :
    check_7ec2117abf3f_30 xs = .prohibited ↔ xs.length = 16 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 16 xs
example : check_7ec2117abf3f_30 (.yes :: List.replicate 15 .unknown) = .prohibited := by decide
example : check_7ec2117abf3f_30 (List.replicate 16 .no) = .clear := by decide
example : check_7ec2117abf3f_30 (List.replicate 16 .unknown) = .pending := by decide
example : check_7ec2117abf3f_30 (List.replicate 15 .yes) = .wrongCount := by decide

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
原文
第三十二条　市住房和城乡建设行政主管部门主要履行下列职责：
（一）监督、检查、指导和协调各区（县）住房和城乡建设行政主管部门开展物业管理工作；
（二）制定业主大会、业主委员会指导规则和物业服务等级标准，制定首次业主大会会议筹备经费管理、物业招标投标、住宅专项维修资金、物业服务企业及物业服务企业项目负责人信用管理等规定；
（三）建立物业管理行政监督管理综合平台和物业管理信用信息平台；
（四）负责住宅专项维修资金监督管理工作；
（五）建立分级培训体系，组织物业管理相关培训，促进业主自治和提高物业管理及服务水平；
（六）制定管理规约（临时管理规约）、业主大会议事规则、前期物业服务合同、物业服务合同等示范文本；
（七）法律、法规规定的其他职责。
分项义务 · 「市住房和城乡建设行政主管部门主要履行下列职责：」
-/
def check_7ec2117abf3f_32 := review .obligation 7
theorem rule_7ec2117abf3f_32 (xs : List Item) :
    check_7ec2117abf3f_32 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_7ec2117abf3f_32 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_7ec2117abf3f_32 (List.replicate 7 .yes) = .clear := by decide
example : check_7ec2117abf3f_32 (List.replicate 7 .unknown) = .pending := by decide
example : check_7ec2117abf3f_32 (List.replicate 6 .no) = .wrongCount := by decide

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
原文
第三十三条　区（县）住房和城乡建设行政主管部门主要履行下列职责：
（一）监督指导街道办事处（镇人民政府）履行物业管理职责；
（二）监督指导前期物业服务企业招标投标等活动；
（三）按照职权划分监督管理住宅专项维修资金；
（四）负责商品住房交付使用核验；
（五）负责物业管理区域资料、前期物业招标、前期物业服务合同、物业承接查验协议、业主大会成立决议、业主委员会选举决议和物业服务合同的备案；
（六）负责定期开展物业服务质量专项检查，物业服务企业及项目负责人信用信息征集、核查和监督管理工作，并接受查询；
（七）负责物业档案的建立及管理；
（八）组织培训街道办事处（镇人民政府）、居（村）民委员会物业管理相关工作人员和业主委员会成员；
（九）监督检查建设单位履行建筑工程质量保修责任，监督检查建筑装饰装修活动；
（十）监督检查供水、供气、供热等活动；
（十一）法律、法规规定的其他职责。
分项义务 · 「区（县）住房和城乡建设行政主管部门主要履行下列职责：」
-/
def check_7ec2117abf3f_33 := review .obligation 11
theorem rule_7ec2117abf3f_33 (xs : List Item) :
    check_7ec2117abf3f_33 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_7ec2117abf3f_33 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_7ec2117abf3f_33 (List.replicate 11 .yes) = .clear := by decide
example : check_7ec2117abf3f_33 (List.replicate 11 .unknown) = .pending := by decide
example : check_7ec2117abf3f_33 (List.replicate 10 .no) = .wrongCount := by decide

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
原文
第三十四条　街道办事处（镇人民政府）主要履行下列职责：
（一）监督指导物业承接查验工作；
（二）指导首次业主大会会议筹备组、业主大会和业主委员会的成立，监督指导业主大会、业主委员会履行职责；
（三）组织成立物业管理委员会；
（四）负责召集物业管理协调会议，调解物业管理纠纷；
（五）采集业主、业主委员会、物业服务企业及物业服务企业项目负责人信用信息，组织调查业主满意度；
（六）责令限期改正或者撤销业主大会、业主委员会的违法违规决定；
（七）负责原物业服务企业撤离后，新物业服务企业选聘前的应急管理；
（八）法律、法规规定的其他职责。
街道办事处（镇人民政府）应当配备专（兼）职人员具体负责物业管理工作。
分项义务 · 「街道办事处（镇人民政府）主要履行下列职责：」
-/
def check_7ec2117abf3f_34 := review .obligation 8
theorem rule_7ec2117abf3f_34 (xs : List Item) :
    check_7ec2117abf3f_34 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_7ec2117abf3f_34 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_7ec2117abf3f_34 (List.replicate 8 .yes) = .clear := by decide
example : check_7ec2117abf3f_34 (List.replicate 8 .unknown) = .pending := by decide
example : check_7ec2117abf3f_34 (List.replicate 7 .no) = .wrongCount := by decide

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文
第二条　本市行政区域内生活垃圾源头减量、分类投放、分类收集、分类运输、分类处置、资源化利用及其相关管理等活动，适用本条例。
地域和事项 · 「本市行政区域内生活垃圾源头减量、分类投放、分类收集、分类运输、分类处置、资源化利用及其相关管理等活动，适用本条例。」
-/
def domain_89320eefb500_2 : Domain := ⟨"辽宁省", "盘锦市", "生活垃圾源头减量、分类投放、分类收集、分类运输、分类处置、资源化利用及其相关管理等活动", false⟩
def check_89320eefb500_2 := route domain_89320eefb500_2
theorem rule_89320eefb500_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_89320eefb500_2 p c fact other = .included ↔ territory domain_89320eefb500_2 p c ∧
    fact domain_89320eefb500_2.subject = .yes ∧ (domain_89320eefb500_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_89320eefb500_2 p c fact other
example : check_89320eefb500_2 "辽宁省" "盘锦市" (fun _ => .yes) .no = .included := by decide
example : check_89320eefb500_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_89320eefb500_2 "辽宁省" "盘锦市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文
第十九条　可回收物回收经营者应当遵守下列规定：
（一）在服务范围内，公布回收种类、价格及服务电话；
（二）根据可回收物目录，扩大收集渠道，做到应收尽收；
（三）配备相应的贮存设施设备，不同种类的物品应当分类存放；
（四）建立回收管理台账，如实记录可回收物来源、种类、数量、去向等情况，报送县（区）住房和城乡建设行政主管部门；
（五）其他有关法律、法规的规定。
可回收物回收经营者可以采取固定站点、定时定点、上门回收等方式开展回收服务。
分项义务 · 「可回收物回收经营者应当遵守下列规定：」
-/
def check_89320eefb500_19 := review .obligation 5
theorem rule_89320eefb500_19 (xs : List Item) :
    check_89320eefb500_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_89320eefb500_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_89320eefb500_19 (List.replicate 5 .yes) = .clear := by decide
example : check_89320eefb500_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_89320eefb500_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文
第二十条　生活垃圾分类处置方式应当遵守下列规定：
（一）可回收物采用资源化利用等方式处置；
（二）有害垃圾采用无害化方式处置；
（三）易腐垃圾采用产沼、堆肥等生化方式进行资源化利用或者无害化处置；
（四）其他垃圾采用焚烧、填埋或者其他无害化方式处置。
农村易腐垃圾按照资源化利用要求采取堆肥、发展生物质能源等多种方式实行就近就地处置。
装修产生的建筑垃圾和绿化垃圾采用资源化利用等方式处置或者由消纳场所处置。
分项义务 · 「生活垃圾分类处置方式应当遵守下列规定：」
-/
def check_89320eefb500_20 := review .obligation 4
theorem rule_89320eefb500_20 (xs : List Item) :
    check_89320eefb500_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_89320eefb500_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_89320eefb500_20 (List.replicate 4 .yes) = .clear := by decide
example : check_89320eefb500_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_89320eefb500_20 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement
