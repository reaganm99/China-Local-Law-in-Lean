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

/- 《山南市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788402ec7041a
原文
第二条　本条例适用于本市行政区域内城乡社区治理活动。
本条例所称城乡社区治理，是指以城乡社区为基本单元，政府、村（居）民委员会、社会组织、驻社区单位、居民小区、村（居）民等主体共同参与、共同推进城乡社区治理，建设人人有责、人人尽责、人人享有的社会治理共同体的活动。
地域和事项 · 「本条例适用于本市行政区域内城乡社区治理活动。」
-/
def domain_22bdd2e2cd33_2 : Domain := ⟨"西藏自治区", "山南市", "城乡社区治理活动", false⟩
def check_22bdd2e2cd33_2 := route domain_22bdd2e2cd33_2
theorem rule_22bdd2e2cd33_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_22bdd2e2cd33_2 p c fact other = .included ↔ territory domain_22bdd2e2cd33_2 p c ∧
    fact domain_22bdd2e2cd33_2.subject = .yes ∧ (domain_22bdd2e2cd33_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_22bdd2e2cd33_2 p c fact other
example : check_22bdd2e2cd33_2 "西藏自治区" "山南市" (fun _ => .yes) .no = .included := by decide
example : check_22bdd2e2cd33_2 "西藏自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_22bdd2e2cd33_2 "西藏自治区" "山南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文
第二条　在本市行政区域内的绿化规划、建设、保护与监督管理，适用本条例。
地域和事项 · 「在本市行政区域内的绿化规划、建设、保护与监督管理，适用本条例。」
-/
def domain_97f37fe3d4c7_2 : Domain := ⟨"西藏自治区", "山南市", "的绿化规划、建设、保护与监督管理", false⟩
def check_97f37fe3d4c7_2 := route domain_97f37fe3d4c7_2
theorem rule_97f37fe3d4c7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_97f37fe3d4c7_2 p c fact other = .included ↔ territory domain_97f37fe3d4c7_2 p c ∧
    fact domain_97f37fe3d4c7_2.subject = .yes ∧ (domain_97f37fe3d4c7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_97f37fe3d4c7_2 p c fact other
example : check_97f37fe3d4c7_2 "西藏自治区" "山南市" (fun _ => .yes) .no = .included := by decide
example : check_97f37fe3d4c7_2 "西藏自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_97f37fe3d4c7_2 "西藏自治区" "山南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文
第十五条　建设工程施工现场管理应当符合下列规定：
（一）实行围挡封闭，围挡设置应当符合相关规定；
（二）在出入口、主次干道、材料加工区等区域采取硬化处理措施；
（三）在出入口位置配备车辆冲洗设施；
（四）在出入口应当设置醒目的安全警示标志、安装视频监控等设施；
（五）施工现场采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施；
（六）施工现场环境噪声应当控制在相关规定标准以内；
（七）法律法规规定的其他规定。
分项义务 · 「建设工程施工现场管理应当符合下列规定：」
-/
def check_45e070625b82_15 := review .obligation 7
theorem rule_45e070625b82_15 (xs : List Item) :
    check_45e070625b82_15 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_45e070625b82_15 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_45e070625b82_15 (List.replicate 7 .yes) = .clear := by decide
example : check_45e070625b82_15 (List.replicate 7 .unknown) = .pending := by decide
example : check_45e070625b82_15 (List.replicate 6 .no) = .wrongCount := by decide

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文
第二十六条　生活垃圾分类投放管理责任人应当履行下列职责：
（一）建立生活垃圾分类日常管理制度；
（二）根据生活垃圾产生量和分类方法，按照分类标准和分类标志设置责任区内生活垃圾分类收集站点和收集容器，并保持生活垃圾分类收集容器正常使用，劝阻不按照分类规定投放生活垃圾或者混合收集、运输已分类生活垃圾的行为；
（三）在责任区内开展生活垃圾分类知识宣传，指导、监督生活垃圾分类行为；
（四）将分类投放的生活垃圾交由符合规定的单位分类收集、运输、处理；
（五）其他依法应当履行的职责。
分项义务 · 「生活垃圾分类投放管理责任人应当履行下列职责：」
-/
def check_45e070625b82_26 := review .obligation 5
theorem rule_45e070625b82_26 (xs : List Item) :
    check_45e070625b82_26 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_45e070625b82_26 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_45e070625b82_26 (List.replicate 5 .yes) = .clear := by decide
example : check_45e070625b82_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_45e070625b82_26 (List.replicate 4 .no) = .wrongCount := by decide

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文
第三十九条　从城市地下管线接引支管，拆迁、改装原有管线，或者穿越道路、明渠、堤坝修建地下管线，应当依法经有关部门的批准，同时城市管线应当符合下列规定：
（一）设置规范，标识清晰、不妨碍城市道路交通安全、不影响城市道路整体景观等；
（二）出现老化、脱落、断裂、损坏等情况及时修复；
（三）建设单位在工程验收备案前将工程资料移交城建档案管理机构；
（四）法律法规规定的其他规定。
分项义务 · 「从城市地下管线接引支管，拆迁、改装原有管线，或者穿越道路、明渠、堤坝修建地下管线，应当依法经有关部门的批准，同时城市管线应当符合下列规定：」
-/
def check_45e070625b82_39 := review .obligation 4
theorem rule_45e070625b82_39 (xs : List Item) :
    check_45e070625b82_39 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_45e070625b82_39 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_45e070625b82_39 (List.replicate 4 .yes) = .clear := by decide
example : check_45e070625b82_39 (List.replicate 4 .unknown) = .pending := by decide
example : check_45e070625b82_39 (List.replicate 3 .no) = .wrongCount := by decide

/- 《山南市实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb8573baf4339
原文
第六条　市、县级总河（湖）长负责本行政区域内河长制湖长制工作的总督导、总调度，履行下列职责：
（一）研究决定本行政区域内河长制湖长制的重大决策部署、重要规划和重要制度；
（二）组织协调解决河湖管理保护的重大问题，统筹推进河湖流域生态综合治理；
（三）督促河（湖）长、政府有关部门履行河湖管理和保护职责；
（四）其他需要督导调度的重大事项。
乡级总河（湖）长履行本行政区域内河长制湖长制工作的督导、调度职责，督促实施河湖管理和保护工作任务，协调解决河湖管理和保护相关问题。
市、县、乡级总河（湖）长兼任责任水域河（湖）长的，还应当履行河（湖）长的相关职责。
分项义务 · 「市、县级总河（湖）长负责本行政区域内河长制湖长制工作的总督导、总调度，履行下列职责：」
-/
def check_cff69a0b8181_6 := review .obligation 4
theorem rule_cff69a0b8181_6 (xs : List Item) :
    check_cff69a0b8181_6 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_cff69a0b8181_6 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_cff69a0b8181_6 (List.replicate 4 .yes) = .clear := by decide
example : check_cff69a0b8181_6 (List.replicate 4 .unknown) = .pending := by decide
example : check_cff69a0b8181_6 (List.replicate 3 .no) = .wrongCount := by decide

/- 《山南市实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb8573baf4339
原文
第十四条　县级以上人民政府河长制湖长制工作机构负责河长制湖长制工作的组织协调、督导调度、检查考核等具体工作，履行下列职责：
（一）协助本级河（湖）长开展河长制湖长制工作，定期向河（湖）长报告有关情况；
（二）建立部门联动机制，加强协调调度，组织开展河湖治理专项行动，督促相关部门落实工作任务；
（三）会同有关责任单位按照流域、区域梳理问题清单，督促相关责任主体落实整改，实行问题清单销号管理；
（四）负责拟定河长制湖长制相关制度，组织编制“一河（湖）一策”“一河（湖）一档”；
（五）开展河长制湖长制相关培训和年度考核、评选表彰等工作；
（六）完成总河（湖）长或河（湖）长交办的其他任务。
县级以上人民政府应当为履行河长制湖长制工作提供必要
的人员保障，相关工作经费列入本级财政预算。
分项义务 · 「县级以上人民政府河长制湖长制工作机构负责河长制湖长制工作的组织协调、督导调度、检查考核等具体工作，履行下列职责：」
-/
def check_cff69a0b8181_14 := review .obligation 6
theorem rule_cff69a0b8181_14 (xs : List Item) :
    check_cff69a0b8181_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_cff69a0b8181_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_cff69a0b8181_14 (List.replicate 6 .yes) = .clear := by decide
example : check_cff69a0b8181_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_cff69a0b8181_14 (List.replicate 5 .no) = .wrongCount := by decide

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文
第二条　本市行政区域内有关文化旅游融合发展的规划建设、开发培育、服务管理等活动，适用本条例。
地域和事项 · 「本市行政区域内有关文化旅游融合发展的规划建设、开发培育、服务管理等活动，适用本条例。」
-/
def domain_1e7beb315855_2 : Domain := ⟨"西藏自治区", "山南市", "有关文化旅游融合发展的规划建设、开发培育、服务管理等活动", false⟩
def check_1e7beb315855_2 := route domain_1e7beb315855_2
theorem rule_1e7beb315855_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1e7beb315855_2 p c fact other = .included ↔ territory domain_1e7beb315855_2 p c ∧
    fact domain_1e7beb315855_2.subject = .yes ∧ (domain_1e7beb315855_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1e7beb315855_2 p c fact other
example : check_1e7beb315855_2 "西藏自治区" "山南市" (fun _ => .yes) .no = .included := by decide
example : check_1e7beb315855_2 "西藏自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1e7beb315855_2 "西藏自治区" "山南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_7e072be06668_2 : Domain := ⟨"西藏自治区", "山南市", "的文明行为促进工作", false⟩
def check_7e072be06668_2 := route domain_7e072be06668_2
theorem rule_7e072be06668_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7e072be06668_2 p c fact other = .included ↔ territory domain_7e072be06668_2 p c ∧
    fact domain_7e072be06668_2.subject = .yes ∧ (domain_7e072be06668_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7e072be06668_2 p c fact other
example : check_7e072be06668_2 "西藏自治区" "山南市" (fun _ => .yes) .no = .included := by decide
example : check_7e072be06668_2 "西藏自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7e072be06668_2 "西藏自治区" "山南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山南市沙棘林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f7500187884414935ba5
原文
第八条　林业草原主管部门应当履行下列职责：
（一）研究制定沙棘林保护年度实施计划；
（二）监督、检查、考核沙棘林保护和管理工作；
（三）根据沙棘林资源本底调查，建立资源档案，并及时更新；
（四）对沙棘林的生长环境进行监测，开展抚育管理；对天然沙棘林进行封育管理，对古沙棘树进行专业鉴定、挂牌保护；
（五）建立健全防火制度，设置防火隔离带，配备防火力量，完善防火设施，定期开展防火检查；
（六）加强沙棘林保护和管理信息化建设；
（七）加强管护人员教育管理和服务保障；
（八）公开举报方式，受理投诉举报。
分项义务 · 「林业草原主管部门应当履行下列职责：」
-/
def check_3a5d26d120e7_8 := review .obligation 8
theorem rule_3a5d26d120e7_8 (xs : List Item) :
    check_3a5d26d120e7_8 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_3a5d26d120e7_8 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_3a5d26d120e7_8 (List.replicate 8 .yes) = .clear := by decide
example : check_3a5d26d120e7_8 (List.replicate 8 .unknown) = .pending := by decide
example : check_3a5d26d120e7_8 (List.replicate 7 .no) = .wrongCount := by decide

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文
第二十二条　砂石料采矿权人应当履行下列义务：
（一）遵守国家和自治区有关劳动安全、水土保持、土地复垦和环境保护的法律、法规；
（二）在批准的范围和期限内进行砂石料矿山建设或者开采；
（三）有效保护、合理开采、综合利用砂石料矿产资源；
（四）依法缴纳资源税；
（五）接受市、县（区）自然资源主管部门和有关主管部门的监督管理；
（六）法律、法规规定的其他义务。
分项义务 · 「砂石料采矿权人应当履行下列义务：」
-/
def check_ad216f7c397d_22 := review .obligation 6
theorem rule_ad216f7c397d_22 (xs : List Item) :
    check_ad216f7c397d_22 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ad216f7c397d_22 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ad216f7c397d_22 (List.replicate 6 .yes) = .clear := by decide
example : check_ad216f7c397d_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_ad216f7c397d_22 (List.replicate 5 .no) = .wrongCount := by decide

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文
第二十五条　出租砂石料采矿权，应当具备下列条件：
（一）在砂石料采矿许可证有效期内；
（二）砂石料采矿权属无争议；
（三）砂石料采矿权人完成预算投入的百分之四十五以上；
（四）承租人具有与所开采的砂石料矿种和砂石料矿产储量规模相适应的资金、设备和技术条件；
（五）国务院和自治区自然资源主管部门规定的其他条件。
国有砂石料矿山企业出租采矿权时，应当提交主管部门同意采矿权出租的批准文件。
分项义务 · 「出租砂石料采矿权，应当具备下列条件：」
-/
def check_ad216f7c397d_25 := review .obligation 5
theorem rule_ad216f7c397d_25 (xs : List Item) :
    check_ad216f7c397d_25 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ad216f7c397d_25 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ad216f7c397d_25 (List.replicate 5 .yes) = .clear := by decide
example : check_ad216f7c397d_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_ad216f7c397d_25 (List.replicate 4 .no) = .wrongCount := by decide

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文
第二条　本市行政区域内红色文化资源的调查认定、保护管理、传承弘扬、开发利用等，适用本条例。
地域和事项 · 「本市行政区域内红色文化资源的调查认定、保护管理、传承弘扬、开发利用等，适用本条例。」
-/
def domain_5b6f965d9a34_2 : Domain := ⟨"西藏自治区", "山南市", "红色文化资源的调查认定、保护管理、传承弘扬、开发利用等", false⟩
def check_5b6f965d9a34_2 := route domain_5b6f965d9a34_2
theorem rule_5b6f965d9a34_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5b6f965d9a34_2 p c fact other = .included ↔ territory domain_5b6f965d9a34_2 p c ∧
    fact domain_5b6f965d9a34_2.subject = .yes ∧ (domain_5b6f965d9a34_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5b6f965d9a34_2 p c fact other
example : check_5b6f965d9a34_2 "西藏自治区" "山南市" (fun _ => .yes) .no = .included := by decide
example : check_5b6f965d9a34_2 "西藏自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5b6f965d9a34_2 "西藏自治区" "山南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文
第二十二条　不可移动红色文化资源保护责任人应当履行下列责任：
（一）对不可移动红色文化资源进行保养、修缮，环境整治，保持整洁；
（二）落实防火、防盗、防自然损害等安全措施；
（三）配合有关部门进行日常巡逻检查、宣传教育、保护利用；
（四）法律、法规规定的其他保护责任。
保护责任人应当依法履行保护职责发现危害红色文化资源安全险情时，立即采取抢救措施并向当地人民政府及有关部门报告。
分项义务 · 「不可移动红色文化资源保护责任人应当履行下列责任：」
-/
def check_5b6f965d9a34_22 := review .obligation 4
theorem rule_5b6f965d9a34_22 (xs : List Item) :
    check_5b6f965d9a34_22 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_5b6f965d9a34_22 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_5b6f965d9a34_22 (List.replicate 4 .yes) = .clear := by decide
example : check_5b6f965d9a34_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_5b6f965d9a34_22 (List.replicate 3 .no) = .wrongCount := by decide

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文
第二十三条　在不可移动红色文化资源的保护范围内，不得实施下列行为：
（一）刻划、涂污、损毁不可移动红色文化资源及其保护标志；
（二）存放易燃、易爆、易腐蚀等危及不可移动红色文化资源安全的物品；
（三）毁林开荒、乱采乱挖；
（四）建设污染红色文化资源及环境的设施；
（五）擅自改建、扩建、拆除红色文化资源及其所依存的建（构）筑物及其他设施；
（六）违法排放污染物，倾倒、焚烧垃圾和其他废弃物；
（七）擅自移动、拆除红色文化资源保护标志；
（八）法律、法规规定的其他行为。
分项禁止 · 「在不可移动红色文化资源的保护范围内，不得实施下列行为：」
-/
def check_5b6f965d9a34_23 := review .prohibition 8
theorem rule_5b6f965d9a34_23 (xs : List Item) :
    check_5b6f965d9a34_23 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_5b6f965d9a34_23 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_5b6f965d9a34_23 (List.replicate 8 .no) = .clear := by decide
example : check_5b6f965d9a34_23 (List.replicate 8 .unknown) = .pending := by decide
example : check_5b6f965d9a34_23 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《山南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8c5b2c31ddb
原文
第二条　本市行政区域内饮用水水源地的划定、保护及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内饮用水水源地的划定、保护及其监督管理活动，适用本条例。」
-/
def domain_aa2f5b14d9e3_2 : Domain := ⟨"西藏自治区", "山南市", "饮用水水源地的划定、保护及其监督管理活动", false⟩
def check_aa2f5b14d9e3_2 := route domain_aa2f5b14d9e3_2
theorem rule_aa2f5b14d9e3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_aa2f5b14d9e3_2 p c fact other = .included ↔ territory domain_aa2f5b14d9e3_2 p c ∧
    fact domain_aa2f5b14d9e3_2.subject = .yes ∧ (domain_aa2f5b14d9e3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_aa2f5b14d9e3_2 p c fact other
example : check_aa2f5b14d9e3_2 "西藏自治区" "山南市" (fun _ => .yes) .no = .included := by decide
example : check_aa2f5b14d9e3_2 "西藏自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_aa2f5b14d9e3_2 "西藏自治区" "山南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8c5b2c31ddb
原文
第十五条　在饮用水水源二级保护区内，禁止下列行为：
（一）饮用水水源准保护区内禁止的行为；
（二）设置排污口；
（三）新建、改建、扩建排放污染物的建设项目；
（四）使用农药，丢弃农药、农药包装物或者清洗施药器械；
（五）建设畜禽养殖场；
（六）建设工业固体废物、危险废物集中贮存、利用、处置的设施、场所和生活垃圾填埋场；
（七）围垦河道、滩地或者在河道、水库等采石、采砂、取土、弃置砂石；
（八）法律法规禁止的其他行为。
在饮用水水源二级保护区内，已建成的排放污染物的建设项目，由县级以上人民政府责令拆除或者关闭；已建成的排污口，由县级以上人民政府责令限期拆除、恢复原状。
分项禁止 · 「在饮用水水源二级保护区内，禁止下列行为：」
-/
def check_aa2f5b14d9e3_15 := review .prohibition 8
theorem rule_aa2f5b14d9e3_15 (xs : List Item) :
    check_aa2f5b14d9e3_15 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_aa2f5b14d9e3_15 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_aa2f5b14d9e3_15 (List.replicate 8 .no) = .clear := by decide
example : check_aa2f5b14d9e3_15 (List.replicate 8 .unknown) = .pending := by decide
example : check_aa2f5b14d9e3_15 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《山南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8c5b2c31ddb
原文
第十六条　在饮用水水源一级保护区内，禁止下列行为：
（一）饮用水水源二级保护区内禁止的行为；
（二）新建、改建、扩建与供水设施、保护水源无关的建设项目；
（三）从事网箱养殖、旅游、游泳、垂钓、餐饮或者其他可能污染饮用水水体的活动；
（四）法律法规禁止的其他行为。
在饮用水水源一级保护区内，已建成的与供水设施和保护水源无关的建设项目，由县级以上人民政府责令拆除或者关闭。
分项禁止 · 「在饮用水水源一级保护区内，禁止下列行为：」
-/
def check_aa2f5b14d9e3_16 := review .prohibition 4
theorem rule_aa2f5b14d9e3_16 (xs : List Item) :
    check_aa2f5b14d9e3_16 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_aa2f5b14d9e3_16 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_aa2f5b14d9e3_16 (List.replicate 4 .no) = .clear := by decide
example : check_aa2f5b14d9e3_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_aa2f5b14d9e3_16 (List.replicate 3 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
