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

/- 《汕尾市乡村振兴示范带条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e60b0a00e28
原文
第二条　本市行政区域内乡村振兴示范带规划、建设、经营、治理等活动，适用本条例。
本条例所称乡村振兴示范带，是指以中心村为节点、圩镇为枢纽，串珠成链、连线成面，统筹推进产业、人才、文化、生态、组织五大振兴的乡村振兴综合体。
地域和事项 · 「本市行政区域内乡村振兴示范带规划、建设、经营、治理等活动，适用本条例。」
-/
def domain_39234059e347_2 : Domain := ⟨"广东省", "汕尾市", "乡村振兴示范带规划、建设、经营、治理等活动", false⟩
def check_39234059e347_2 := route domain_39234059e347_2
theorem rule_39234059e347_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_39234059e347_2 p c fact other = .included ↔ territory domain_39234059e347_2 p c ∧
    fact domain_39234059e347_2.subject = .yes ∧ (domain_39234059e347_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_39234059e347_2 p c fact other
example : check_39234059e347_2 "广东省" "汕尾市" (fun _ => .yes) .no = .included := by decide
example : check_39234059e347_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_39234059e347_2 "广东省" "汕尾市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《汕尾市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1b6454427a6
原文
第二条　本市行政区域内企业信用促进及相关工作，适用本条例。
地域和事项 · 「本市行政区域内企业信用促进及相关工作，适用本条例。」
-/
def domain_80f3ed62bca2_2 : Domain := ⟨"广东省", "汕尾市", "企业信用促进及相关工作", false⟩
def check_80f3ed62bca2_2 := route domain_80f3ed62bca2_2
theorem rule_80f3ed62bca2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_80f3ed62bca2_2 p c fact other = .included ↔ territory domain_80f3ed62bca2_2 p c ∧
    fact domain_80f3ed62bca2_2.subject = .yes ∧ (domain_80f3ed62bca2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_80f3ed62bca2_2 p c fact other
example : check_80f3ed62bca2_2 "广东省" "汕尾市" (fun _ => .yes) .no = .included := by decide
example : check_80f3ed62bca2_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_80f3ed62bca2_2 "广东省" "汕尾市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《汕尾市城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be
原文
第二条　本条例适用于本市行政区域内城乡生活垃圾的分类投放、收集、运输、处理及监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内城乡生活垃圾的分类投放、收集、运输、处理及监督管理等活动。」
-/
def domain_6bcbf1f710e4_2 : Domain := ⟨"广东省", "汕尾市", "城乡生活垃圾的分类投放、收集、运输、处理及监督管理等活动", false⟩
def check_6bcbf1f710e4_2 := route domain_6bcbf1f710e4_2
theorem rule_6bcbf1f710e4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6bcbf1f710e4_2 p c fact other = .included ↔ territory domain_6bcbf1f710e4_2 p c ∧
    fact domain_6bcbf1f710e4_2.subject = .yes ∧ (domain_6bcbf1f710e4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6bcbf1f710e4_2 p c fact other
example : check_6bcbf1f710e4_2 "广东省" "汕尾市" (fun _ => .yes) .no = .included := by decide
example : check_6bcbf1f710e4_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6bcbf1f710e4_2 "广东省" "汕尾市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《汕尾市城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be
原文
第十五条　生活垃圾分类投放管理责任人应当履行下列管理职责：
（一）建立生活垃圾分类投放日常管理制度，记录责任区域内产生的生活垃圾类别、数量、去向等情况，并接受相关行政管理部门的监督检查；
（二）开展生活垃圾分类知识宣传，在责任区域内派发或者张贴生活垃圾分类标准、指引、方法等图文资料，指导并督促检查单位和个人生活垃圾分类行为；
（三）根据本责任区域生活垃圾的产生量、种类等实际情况，按照环境卫生设施设置标准，规范设置生活垃圾分类收集点和收集容器，及时维护更新，保持正常使用和整洁卫生；
（四）明确责任区域内生活垃圾的分类投放时间、地点、方式等，并组织责任区域内的分类收集工作；
（五）劝阻不按照分类规定投放生活垃圾，或者混合收集、运输已分类生活垃圾的行为，对不听劝阻的，立即报告市容和环境卫生主管部门或者镇人民政府、街道办事处；
（六）除可回收物可以直接交售外，将达到分类标准的厨余垃圾、有害垃圾和其他垃圾交由符合规定的单位收集、运输、处理；
（七）法律法规规定的其他职责。
管理责任人可以采取购买服务等方式做好前款规定的相关工作，但不免除其管理责任。
管理责任人按照规定履行职责的，有关单位和个人应当予以配合。
分项义务 · 「生活垃圾分类投放管理责任人应当履行下列管理职责：」
-/
def check_6bcbf1f710e4_15 := review .obligation 7
theorem rule_6bcbf1f710e4_15 (xs : List Item) :
    check_6bcbf1f710e4_15 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_6bcbf1f710e4_15 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_6bcbf1f710e4_15 (List.replicate 7 .yes) = .clear := by decide
example : check_6bcbf1f710e4_15 (List.replicate 7 .unknown) = .pending := by decide
example : check_6bcbf1f710e4_15 (List.replicate 6 .no) = .wrongCount := by decide

/- 《汕尾市城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be
原文
第二十条　生活垃圾分类收集、运输作业单位除遵守《广东省城乡生活垃圾管理条例》第二十八条的规定以外，应当符合下列要求：
（一）根据生活垃圾的种类、数量、作业时间等，配备相应的作业车辆、设备和人员；
（二）作业车辆标示明显的分类收集、运输标识，并保持功能完好、外观整洁；
（三）及时清扫作业场地，保持垃圾收集容器、投放点、转运站及周边环境干净整洁；
（四）建立生活垃圾分类收集、运输管理台账，记录生活垃圾来源、种类、数量、去向等信息；
（五）法律法规规定的其他要求。
分项义务 · 「生活垃圾分类收集、运输作业单位除遵守《广东省城乡生活垃圾管理条例》第二十八条的规定以外，应当符合下列要求：」
-/
def check_6bcbf1f710e4_20 := review .obligation 5
theorem rule_6bcbf1f710e4_20 (xs : List Item) :
    check_6bcbf1f710e4_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6bcbf1f710e4_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6bcbf1f710e4_20 (List.replicate 5 .yes) = .clear := by decide
example : check_6bcbf1f710e4_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_6bcbf1f710e4_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《汕尾市城乡电力线通信线广播电视线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd22526855b75
原文
第二条　本条例适用于本市行政区域内三线的规划、建设、运行、维护、治理和保障监督活动。
地域和事项 · 「本条例适用于本市行政区域内三线的规划、建设、运行、维护、治理和保障监督活动。」
-/
def domain_7ff37d4643af_2 : Domain := ⟨"广东省", "汕尾市", "三线的规划、建设、运行、维护、治理和保障监督活动", false⟩
def check_7ff37d4643af_2 := route domain_7ff37d4643af_2
theorem rule_7ff37d4643af_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7ff37d4643af_2 p c fact other = .included ↔ territory domain_7ff37d4643af_2 p c ∧
    fact domain_7ff37d4643af_2.subject = .yes ∧ (domain_7ff37d4643af_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7ff37d4643af_2 p c fact other
example : check_7ff37d4643af_2 "广东省" "汕尾市" (fun _ => .yes) .no = .included := by decide
example : check_7ff37d4643af_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7ff37d4643af_2 "广东省" "汕尾市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《汕尾市城乡电力线通信线广播电视线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd22526855b75
原文
第十四条　城市建成区内，鼓励采用地下方式敷设新建三线。由于技术、安全等原因需要采用架空线的，应当符合下列要求：
（一）符合国土空间规划要求和相关技术标准、规范；
（二）不得影响道路交通、村（居）民安全以及其他建（构）筑物和设施安全，减少对城乡景观的影响；
（三）不得占用消防车道和消防车登高操作场地；
（四）与既有同一性质的架空线合并架设。
既有架空线应当按照统筹规划、严格控制、节约用地的原则，结合城市建设逐步转入地下敷设；因技术、安全等原因无法入地的，应当符合前款要求。
分项义务 · 「由于技术、安全等原因需要采用架空线的，应当符合下列要求：」
-/
def check_7ff37d4643af_14 := review .obligation 4
theorem rule_7ff37d4643af_14 (xs : List Item) :
    check_7ff37d4643af_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7ff37d4643af_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7ff37d4643af_14 (List.replicate 4 .yes) = .clear := by decide
example : check_7ff37d4643af_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_7ff37d4643af_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文
第二十五条　建设工程施工单位应当遵守下列规定：
（一）在施工工地设置硬质围挡；
（二）施工现场进出路口实行硬底化，并在进出路口设置车辆冲洗槽、冲洗池等冲洗车辆设施，防止出场车辆带泥上路；
（三）在施工现场采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面等有效防尘降尘措施；
（四）建筑土方、工程渣土、建筑垃圾应当及时清运，在场地内堆存的，应当采取密闭式防尘网遮盖；
（五）建设工程竣工后，应当及时平整场地，清除、拆除建筑废弃物和临时建筑设施。
暂时不能开工的建设用地，建设单位应当对裸露地面进行覆盖；超过三个月的，应当进行绿化、铺装或者遮盖。
分项义务 · 「建设工程施工单位应当遵守下列规定：」
-/
def check_54e14f82404f_25 := review .obligation 5
theorem rule_54e14f82404f_25 (xs : List Item) :
    check_54e14f82404f_25 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_54e14f82404f_25 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_54e14f82404f_25 (List.replicate 5 .yes) = .clear := by decide
example : check_54e14f82404f_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_54e14f82404f_25 (List.replicate 4 .no) = .wrongCount := by decide

/- 《汕尾市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5
原文
第二十条　公共场所车辆停放应当遵守下列规范：
（一）按照交通标志、标线的指示或者道路顺行方向有序停放车辆，车身不得超出停车位线；
（二）不得违反规定占用专用泊位或者不按规定类型停放车辆；
（三）不得超过规定时间占用路内停车位及在禁停区域停放车辆；
（四）不得擅自改变建筑物配建停车设施和依规划独立建设的公共停车设施的用途；
（五）不得擅自在城市道路两侧（含人行道）和其他公共区域设置地桩、地锁等障碍物阻碍车辆停放和通行；
（六）不得擅自占用、设置、撤除道路公共停车位；
（七）不得故意损坏、移动、涂改停车标志、标识、设备和设施；
（八）法律、法规、规章规定的车辆停放其他要求。
分项义务 · 「公共场所车辆停放应当遵守下列规范：」
-/
def check_a24f30ef88c4_20 := review .obligation 8
theorem rule_a24f30ef88c4_20 (xs : List Item) :
    check_a24f30ef88c4_20 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_a24f30ef88c4_20 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_a24f30ef88c4_20 (List.replicate 8 .yes) = .clear := by decide
example : check_a24f30ef88c4_20 (List.replicate 8 .unknown) = .pending := by decide
example : check_a24f30ef88c4_20 (List.replicate 7 .no) = .wrongCount := by decide

/- 《汕尾市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5
原文
第二十九条　社会生活噪声污染防治应当遵守下列规范：
（一）文化娱乐场所、体育场馆、餐饮门店、集贸市场的经营管理者应当采取有效措施，使其经营场所的边界噪声不超过规定的环境噪声排放标准；
（二）街道、广场、公园等公共场所管理者应当合理规定娱乐、健身等活动的区域、时段、噪声值，并予以公告，防止噪声污染干扰他人正常生活、工作和学习；
（三）医院、学校、科研机构、机关、居民住宅等区域内，应当按照规定限定施工、装修和加工活动时间，并采取有效措施，防止、减轻噪声污染；
（四）家庭室内娱乐活动应当控制音量或者采取其他有效措施，避免对周围居民造成环境噪声污染；
（五）在中考、高考或者其他重大社会活动期间，建筑施工、商业经营、交通运输等活动应当遵守市、县级人民政府或者其确定的管理部门提前发布的环境噪声污染临时管制措施；
（六）禁止从事法律、法规规定的其他产生噪声污染的活动。
分项义务 · 「社会生活噪声污染防治应当遵守下列规范：」
-/
def check_a24f30ef88c4_29 := review .obligation 6
theorem rule_a24f30ef88c4_29 (xs : List Item) :
    check_a24f30ef88c4_29 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a24f30ef88c4_29 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a24f30ef88c4_29 (List.replicate 6 .yes) = .clear := by decide
example : check_a24f30ef88c4_29 (List.replicate 6 .unknown) = .pending := by decide
example : check_a24f30ef88c4_29 (List.replicate 5 .no) = .wrongCount := by decide

/- 《汕尾市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ca11b425050
原文
第二条　本市行政区域内基层公共卫生服务及其保障、监督管理等活动，适用本条例。
本条例所称基层公共卫生服务，是指政府主导、社会力量参与的，主要由县级医院、专业公共卫生机构、基层医疗卫生机构面向城乡居民提供的基本公共卫生服务以及疾病防治、应急处置等相关工作。
本条例所称基层医疗卫生机构，是指镇卫生院、社区卫生服务中心、社区卫生服务站、村卫生站（室）等。
地域和事项 · 「本市行政区域内基层公共卫生服务及其保障、监督管理等活动，适用本条例。」
-/
def domain_e4d13a3da7b5_2 : Domain := ⟨"广东省", "汕尾市", "基层公共卫生服务及其保障、监督管理等活动", false⟩
def check_e4d13a3da7b5_2 := route domain_e4d13a3da7b5_2
theorem rule_e4d13a3da7b5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e4d13a3da7b5_2 p c fact other = .included ↔ territory domain_e4d13a3da7b5_2 p c ∧
    fact domain_e4d13a3da7b5_2.subject = .yes ∧ (domain_e4d13a3da7b5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e4d13a3da7b5_2 p c fact other
example : check_e4d13a3da7b5_2 "广东省" "汕尾市" (fun _ => .yes) .no = .included := by decide
example : check_e4d13a3da7b5_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e4d13a3da7b5_2 "广东省" "汕尾市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《汕尾市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3cb8dc6237
原文
第二条　本条例适用于本市行政区域内山体及山体资源的保护、利用和管理。
地域和事项 · 「本条例适用于本市行政区域内山体及山体资源的保护、利用和管理。」
-/
def domain_d1635d5953e7_2 : Domain := ⟨"广东省", "汕尾市", "山体及山体资源的保护、利用和管理", false⟩
def check_d1635d5953e7_2 := route domain_d1635d5953e7_2
theorem rule_d1635d5953e7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d1635d5953e7_2 p c fact other = .included ↔ territory domain_d1635d5953e7_2 p c ∧
    fact domain_d1635d5953e7_2.subject = .yes ∧ (domain_d1635d5953e7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d1635d5953e7_2 p c fact other
example : check_d1635d5953e7_2 "广东省" "汕尾市" (fun _ => .yes) .no = .included := by decide
example : check_d1635d5953e7_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d1635d5953e7_2 "广东省" "汕尾市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文
第二条　本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。」
-/
def domain_6f3808e8ec6e_2 : Domain := ⟨"广东省", "汕尾市", "扬尘污染防治及其监督管理活动", false⟩
def check_6f3808e8ec6e_2 := route domain_6f3808e8ec6e_2
theorem rule_6f3808e8ec6e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6f3808e8ec6e_2 p c fact other = .included ↔ territory domain_6f3808e8ec6e_2 p c ∧
    fact domain_6f3808e8ec6e_2.subject = .yes ∧ (domain_6f3808e8ec6e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6f3808e8ec6e_2 p c fact other
example : check_6f3808e8ec6e_2 "广东省" "汕尾市" (fun _ => .yes) .no = .included := by decide
example : check_6f3808e8ec6e_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6f3808e8ec6e_2 "广东省" "汕尾市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文
第二条　本条例适用于本市行政区域内有关文化旅游发展的规划建设、开发培育、服务保障、监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内有关文化旅游发展的规划建设、开发培育、服务保障、监督管理等活动。」
-/
def domain_fb670b6773b9_2 : Domain := ⟨"广东省", "汕尾市", "有关文化旅游发展的规划建设、开发培育、服务保障、监督管理等活动", false⟩
def check_fb670b6773b9_2 := route domain_fb670b6773b9_2
theorem rule_fb670b6773b9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fb670b6773b9_2 p c fact other = .included ↔ territory domain_fb670b6773b9_2 p c ∧
    fact domain_fb670b6773b9_2.subject = .yes ∧ (domain_fb670b6773b9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fb670b6773b9_2 p c fact other
example : check_fb670b6773b9_2 "广东省" "汕尾市" (fun _ => .yes) .no = .included := by decide
example : check_fb670b6773b9_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fb670b6773b9_2 "广东省" "汕尾市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《汕尾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5
原文
第二条　本市行政区域内的文明行为促进工作及相关活动，适用本条例。
本条例所称文明行为，是指遵守宪法和法律法规，符合社会主义道德要求，维护公序良俗，弘扬时代新风，体现社会文明进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进工作及相关活动，适用本条例。」
-/
def domain_91b5f1221b2f_2 : Domain := ⟨"广东省", "汕尾市", "的文明行为促进工作及相关活动", false⟩
def check_91b5f1221b2f_2 := route domain_91b5f1221b2f_2
theorem rule_91b5f1221b2f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_91b5f1221b2f_2 p c fact other = .included ↔ territory domain_91b5f1221b2f_2 p c ∧
    fact domain_91b5f1221b2f_2.subject = .yes ∧ (domain_91b5f1221b2f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_91b5f1221b2f_2 p c fact other
example : check_91b5f1221b2f_2 "广东省" "汕尾市" (fun _ => .yes) .no = .included := by decide
example : check_91b5f1221b2f_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_91b5f1221b2f_2 "广东省" "汕尾市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《汕尾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5
原文
第十一条　在维护公共场所秩序方面，应当遵守下列规定：
（一）着装整洁得体，言行举止文明，不在公共场所赤膊、躺卧，不得随意喧哗、嬉闹或使用低俗语言，成年人教育、引导随行未成年人遵守公共场所秩序；
（二）等候服务时自觉依次排队，有序礼让，遵守公共场所经营管理单位设置的文明引导标识；
（三）上下楼梯靠右侧通行，乘坐厢式电梯先出后进；
（四）携带宠物出户应当依法采取束牵引带等安全措施，并注意避让他人，即时清理宠物排泄物；
（五）不在公共场所擅自堆放物料、搭建建（构）筑物和吊挂、设置、晾晒衣物等有碍市容的物品，不得堵塞占用消防车通道、安全出口，不得擅自拆除、挪用、停用消防设施；
（六）开展娱乐、健身、宣传、庆典、营销等活动，合理使用场地、音响器材或其他电子设备，避免干扰他人的正常生活；
（七）观看电影、演出、展览、比赛时，服从现场管理，爱护场馆设施，遵守相关礼仪，不得向场内抛掷物品或影响其他观众；
（八）遇到突发事件时，服从指挥，配合应急处置，有序疏散；
（九）其他公共场所文明行为规范。
分项义务 · 「在维护公共场所秩序方面，应当遵守下列规定：」
-/
def check_91b5f1221b2f_11 := review .obligation 9
theorem rule_91b5f1221b2f_11 (xs : List Item) :
    check_91b5f1221b2f_11 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_91b5f1221b2f_11 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_91b5f1221b2f_11 (List.replicate 9 .yes) = .clear := by decide
example : check_91b5f1221b2f_11 (List.replicate 9 .unknown) = .pending := by decide
example : check_91b5f1221b2f_11 (List.replicate 8 .no) = .wrongCount := by decide

/- 《汕尾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5
原文
第十二条　在公共卫生方面，应当遵守下列规定：
（一）维护公共场所、公共设施干净、整洁、卫生，不随地吐痰、便溺，不乱丢纸屑、果皮等废弃物；
（二）保持公共厕所卫生，文明如厕；
（三）遵守控制吸烟有关规定；
（四）咳嗽、打喷嚏遮住口鼻，患有感冒等呼吸系统疾病时正确佩戴口罩；
（五）其他公共卫生文明行为规范。
分项义务 · 「在公共卫生方面，应当遵守下列规定：」
-/
def check_91b5f1221b2f_12 := review .obligation 5
theorem rule_91b5f1221b2f_12 (xs : List Item) :
    check_91b5f1221b2f_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_91b5f1221b2f_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_91b5f1221b2f_12 (List.replicate 5 .yes) = .clear := by decide
example : check_91b5f1221b2f_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_91b5f1221b2f_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《汕尾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5
原文
第十三条　在维护交通秩序方面，应当遵守下列规定：
（一）驾驶车辆按照交通信号指示通行，经人行横道时减速慢行、停车让行，低速通过积水路段，主动避让执行紧急任务的车辆，不得随意停车、变道、穿插、加塞，不得飙车，不得以手持方式使用电话，不得在禁止鸣喇叭的区域或者路段鸣喇叭；
（二）行人通过人行横道时，遵守交通信号的规定，不得低头浏览电子设备、嬉闹；
（三）机动车应当停放在停车场和规定的停车泊位内，按照标识方向停放车辆；
（四）互联网租赁自行车等非机动车应当有序停放在划定的停放区内，未设定停放区域的，停放不得妨碍其他车辆和行人通行；
（五）车辆上下乘客时规范停靠，机动车驾驶人及乘车人下车时，避免妨碍他人通行；
（六）乘坐公共交通工具，主动礼让老、弱、病、残、孕及携带婴幼儿的乘客，不抢座、占座，不在封闭车厢内违规饮食，上下车时有序排队；
（七）摩托车、电动自行车骑乘人员要佩戴安全头盔并系扣牢固，汽车驾乘人员要正确使用安全带，不得超速、超载；
（八）不得以摆放物品、安装地锁、设置路障等方式妨碍道路公共停车泊位的使用，不得擅自在道路路肩设置、修筑斜坡；
（九）其他交通出行文明行为规范。
分项义务 · 「在维护交通秩序方面，应当遵守下列规定：」
-/
def check_91b5f1221b2f_13 := review .obligation 9
theorem rule_91b5f1221b2f_13 (xs : List Item) :
    check_91b5f1221b2f_13 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_91b5f1221b2f_13 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_91b5f1221b2f_13 (List.replicate 9 .yes) = .clear := by decide
example : check_91b5f1221b2f_13 (List.replicate 9 .unknown) = .pending := by decide
example : check_91b5f1221b2f_13 (List.replicate 8 .no) = .wrongCount := by decide

/- 《汕尾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5
原文
第十四条　在保护生态环境方面，应当遵守下列规定：
（一）低碳生活，节约水、电、燃油、燃气等资源，尽量使用环保产品、清洁能源，减少和避免使用一次性用品；
（二）分类投放生活垃圾，参与垃圾减量，减少垃圾生成；
（三）不得向海洋、河流、河涌、湖泊、水库等水域和农地、林地、草地、湿地等区域排放排泄物、废弃物以及未达排放标准的污染物；
（四）保护水环境，不得在禁止区域内进行游泳、垂钓、野炊、清洗衣物等污染水环境的活动；
（五）保护大气环境，不得在禁止区域内露天烧烤，不得在露天场所和垃圾收集容器内焚烧秸秆、树叶、垃圾或者其他废弃物；
（六）自觉参加植树造林、护林防火、养绿护绿等活动，不随意采摘花果、攀折树木、踩踏绿地；
（七）保护珍稀野生动植物，不得非法猎捕、交易和食用陆生野生动物；
（八）其他生态环境文明行为规范。
分项义务 · 「在保护生态环境方面，应当遵守下列规定：」
-/
def check_91b5f1221b2f_14 := review .obligation 8
theorem rule_91b5f1221b2f_14 (xs : List Item) :
    check_91b5f1221b2f_14 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_91b5f1221b2f_14 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_91b5f1221b2f_14 (List.replicate 8 .yes) = .clear := by decide
example : check_91b5f1221b2f_14 (List.replicate 8 .unknown) = .pending := by decide
example : check_91b5f1221b2f_14 (List.replicate 7 .no) = .wrongCount := by decide

/- 《汕尾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5
原文
第十五条　在维护社区和谐方面，应当遵守下列规定：
（一）邻里之间和睦相处，友爱互助，构建和谐人际关系；
（二）遵守社区居民公约、管理规约，配合社区工作者、物业服务企业按照有关规定开展服务和管理工作；
（三）爱护社区公共物业和其他公用设施设备，不得损坏公共设施设备，不得占用、损坏公共绿地，不乱搭乱拉电线、网线；
（四）建造、装修房屋应当合理安排施工，控制噪声、粉尘和污水，妥善处理建筑垃圾，不妨碍他人正常生活；
（五）不得从建筑物、构筑物内向外抛洒物品；
（六）电动车辆应当在指定位置充电，不得在建筑物内的共用通道、楼梯间、安全出口处等公共区域停放电动车；
（七）其他社区文明行为规范。
分项义务 · 「在维护社区和谐方面，应当遵守下列规定：」
-/
def check_91b5f1221b2f_15 := review .obligation 7
theorem rule_91b5f1221b2f_15 (xs : List Item) :
    check_91b5f1221b2f_15 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_91b5f1221b2f_15 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_91b5f1221b2f_15 (List.replicate 7 .yes) = .clear := by decide
example : check_91b5f1221b2f_15 (List.replicate 7 .unknown) = .pending := by decide
example : check_91b5f1221b2f_15 (List.replicate 6 .no) = .wrongCount := by decide

/- 《汕尾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5
原文
第十六条　在乡村文明方面，应当遵守下列规定：
（一）遵守村规民约，培育文明乡风、淳朴民风；
（二）保持房前屋后整洁卫生，按规定圈养家禽家畜，及时清理畜禽粪便；
（三）不得在道路上堆放物品以及晾晒稻谷、鱼虾等农产品；
（四）自觉保护古树、古民居、古村落、古驿道等乡村人文和自然资源；
（五）不得违规建造、改建房屋；
（六）其他乡村文明行为规范。
分项义务 · 「在乡村文明方面，应当遵守下列规定：」
-/
def check_91b5f1221b2f_16 := review .obligation 6
theorem rule_91b5f1221b2f_16 (xs : List Item) :
    check_91b5f1221b2f_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_91b5f1221b2f_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_91b5f1221b2f_16 (List.replicate 6 .yes) = .clear := by decide
example : check_91b5f1221b2f_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_91b5f1221b2f_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《汕尾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5
原文
第十七条　在校园文明方面，应当遵守下列规定：
（一）坚持立德树人，培养德智体美劳全面发展的社会主义建设者和接班人；
（二）加强师德师风建设，规范教育教学行为，不得侮辱、谩骂、体罚、变相体罚学生；
（三）加强法治宣传教育，防止校园欺凌现象，保障学生身心健康；
（四）尊师重教，遵守学校规章制度，不得实施扰乱教学秩序和危害师生人身安全的行为；
（五）其他校园文明行为规范。
分项义务 · 「在校园文明方面，应当遵守下列规定：」
-/
def check_91b5f1221b2f_17 := review .obligation 5
theorem rule_91b5f1221b2f_17 (xs : List Item) :
    check_91b5f1221b2f_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_91b5f1221b2f_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_91b5f1221b2f_17 (List.replicate 5 .yes) = .clear := by decide
example : check_91b5f1221b2f_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_91b5f1221b2f_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《汕尾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5
原文
第十八条　在家庭文明方面，应当遵守下列规定：
（一）尊敬长辈，时常关心、看望、照料老年人；
（二）家庭和睦、互敬互爱、勤俭持家，反对家庭暴力，培育和传承良好家风；
（三）关心爱护未成年人健康成长，教育其养成文明行为习惯；
（四）其他家庭文明行为规范。
分项义务 · 「在家庭文明方面，应当遵守下列规定：」
-/
def check_91b5f1221b2f_18 := review .obligation 4
theorem rule_91b5f1221b2f_18 (xs : List Item) :
    check_91b5f1221b2f_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_91b5f1221b2f_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_91b5f1221b2f_18 (List.replicate 4 .yes) = .clear := by decide
example : check_91b5f1221b2f_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_91b5f1221b2f_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《汕尾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5
原文
第十九条　在旅游观光方面，应当遵守下列规定：
（一）尊重当地历史文化传统、民族习俗、宗教信仰和礼仪禁忌，赴境外旅游的还应当遵守旅游目的地国家和地区的法律和文明规范；
（二）服从景区引导和管理，爱护景区公共设施和公共环境；
（三）爱护文物古迹以及其他重要历史文化遗产、风景名胜等文化旅游资源，不得在文物古迹上刻划、涂画、张贴，不得攀爬、损坏文物，不得违反规定拍照、录像；
（四）旅行社和导游应当向旅游者告知旅游文明规范，讲解旅游目的地风俗习惯、宗教禁忌等注意事项，引导文明旅游；
（五）其他旅游文明行为规范。
分项义务 · 「在旅游观光方面，应当遵守下列规定：」
-/
def check_91b5f1221b2f_19 := review .obligation 5
theorem rule_91b5f1221b2f_19 (xs : List Item) :
    check_91b5f1221b2f_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_91b5f1221b2f_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_91b5f1221b2f_19 (List.replicate 5 .yes) = .clear := by decide
example : check_91b5f1221b2f_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_91b5f1221b2f_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《汕尾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5
原文
第二十条　在文明经营方面，应当遵守下列规定：
（一）语言文明、热情服务、礼貌待客；
（二）诚信经营，提供商品和服务应当明码标价，不得欺诈、诱骗、误导或者强迫消费；
（三）不得违反规定摆摊设点，不占道经营，不出店经营，自觉遵守“门前三包”责任制；
（四）不使用高音广播喇叭或者其他发出高噪声的方法招揽顾客；
（五）依法保护顾客个人信息和商业秘密；
（六）其他经营文明行为规范。
分项义务 · 「在文明经营方面，应当遵守下列规定：」
-/
def check_91b5f1221b2f_20 := review .obligation 6
theorem rule_91b5f1221b2f_20 (xs : List Item) :
    check_91b5f1221b2f_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_91b5f1221b2f_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_91b5f1221b2f_20 (List.replicate 6 .yes) = .clear := by decide
example : check_91b5f1221b2f_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_91b5f1221b2f_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《汕尾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5
原文
第二十一条　在维护医疗秩序方面，应当遵守下列规定：
（一）尊重医务人员和医学规律，遵守医疗秩序，听从工作人员指引，配合开展诊疗活动；
（二）维护良好医疗环境，保持诊疗场所的整洁和安静，不得随意丢弃医疗废弃物；
（三）患有传染病或者与传染病患者密切接触的，依法配合相关检验检疫、隔离治疗、健康管理等措施，如实提供有关情况；
（四）医务人员应当尊重患者，恪守医德，尊重患者的知情权、同意权和隐私权，为患者保守医疗秘密和健康隐私，维护患者合法权益；
（五）医务人员不得过度诊疗，不得索取和非法收受患者财物，不得利用执业之便谋取不正当利益；
（六）通过合法途径处理医疗纠纷，不得侮辱、谩骂、威胁、殴打、挟持医务人员，不得聚众闹事；
（七）其他医疗文明行为规范。
分项义务 · 「在维护医疗秩序方面，应当遵守下列规定：」
-/
def check_91b5f1221b2f_21 := review .obligation 7
theorem rule_91b5f1221b2f_21 (xs : List Item) :
    check_91b5f1221b2f_21 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_91b5f1221b2f_21 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_91b5f1221b2f_21 (List.replicate 7 .yes) = .clear := by decide
example : check_91b5f1221b2f_21 (List.replicate 7 .unknown) = .pending := by decide
example : check_91b5f1221b2f_21 (List.replicate 6 .no) = .wrongCount := by decide

/- 《汕尾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5
原文
第二十二条　在维护网络秩序方面，应当遵守下列规定：
（一）积极参与净化网络环境，自觉维护网络安全和网络秩序；
（二）使用文明语言，不得侮辱、诽谤他人，不得编造、散布虚假信息；
（三）保守国家秘密、商业秘密，尊重他人隐私，未经授权不得公开他人肖像、身份、家庭住址等个人信息；
（四）传播先进文化，自觉抵制有害身心健康的网络作品和产品，摒弃具有迷信、色情、暴力、赌博等内容的信息；
（五）其他网络文明行为规范。
分项义务 · 「在维护网络秩序方面，应当遵守下列规定：」
-/
def check_91b5f1221b2f_22 := review .obligation 5
theorem rule_91b5f1221b2f_22 (xs : List Item) :
    check_91b5f1221b2f_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_91b5f1221b2f_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_91b5f1221b2f_22 (List.replicate 5 .yes) = .clear := by decide
example : check_91b5f1221b2f_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_91b5f1221b2f_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《汕尾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5
原文
第二十三条　在移风易俗方面，应当遵守下列规定：
（一）喜事新办，提倡不收受彩礼、礼金，不大操大办、铺张浪费、相互攀比，杜绝低俗闹婚；
（二）丧事简办，实施绿色生态殡葬，环保祭祀，提倡采用鲜花祭扫、网络祭奠、家庭追思等文明环保的吊唁和祭奠形式，不得在住宅区、殡仪馆、道路等公共区域随意摆放、抛撒、焚烧祭祀物品；
（三）文明节俭举办节庆，提倡以家宴庆贺为主，鼓励送鲜花、发短信等祝贺方式，自觉抵制不良风气；
（四）遵守村规民约、居民公约，自觉抵制超额份子钱，反对乱摊派；
（五）不搞封建迷信活动，不在公共区域设置神座、神柱、神龛；
（六）文明用餐，使用公筷公勺，践行光盘行动，合理点餐，避免餐饮浪费，养成节俭健康文明的餐饮消费习惯；
（七）不违反规定燃放烟花爆竹。
分项义务 · 「在移风易俗方面，应当遵守下列规定：」
-/
def check_91b5f1221b2f_23 := review .obligation 7
theorem rule_91b5f1221b2f_23 (xs : List Item) :
    check_91b5f1221b2f_23 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_91b5f1221b2f_23 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_91b5f1221b2f_23 (List.replicate 7 .yes) = .clear := by decide
example : check_91b5f1221b2f_23 (List.replicate 7 .unknown) = .pending := by decide
example : check_91b5f1221b2f_23 (List.replicate 6 .no) = .wrongCount := by decide

/- 《汕尾市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b
原文
第二条　本条例适用于本市行政区域内江河、水库、水塘、湖泊、渠道等地表水体和地下水体的水生态环境保护。
地域和事项 · 「本条例适用于本市行政区域内江河、水库、水塘、湖泊、渠道等地表水体和地下水体的水生态环境保护。」
-/
def domain_bf13a5c89a4c_2 : Domain := ⟨"广东省", "汕尾市", "江河、水库、水塘、湖泊、渠道等地表水体和地下水体的水生态环境保护", false⟩
def check_bf13a5c89a4c_2 := route domain_bf13a5c89a4c_2
theorem rule_bf13a5c89a4c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bf13a5c89a4c_2 p c fact other = .included ↔ territory domain_bf13a5c89a4c_2 p c ∧
    fact domain_bf13a5c89a4c_2.subject = .yes ∧ (domain_bf13a5c89a4c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bf13a5c89a4c_2 p c fact other
example : check_bf13a5c89a4c_2 "广东省" "汕尾市" (fun _ => .yes) .no = .included := by decide
example : check_bf13a5c89a4c_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bf13a5c89a4c_2 "广东省" "汕尾市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《汕尾市海砂资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
原文
第二条　本条例适用于本市行政区域内海域以及海岸带的海砂资源规划保护、开发利用及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内海域以及海岸带的海砂资源规划保护、开发利用及其监督管理活动。」
-/
def domain_6e496d53be81_2 : Domain := ⟨"广东省", "汕尾市", "海域以及海岸带的海砂资源规划保护、开发利用及其监督管理活动", false⟩
def check_6e496d53be81_2 := route domain_6e496d53be81_2
theorem rule_6e496d53be81_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6e496d53be81_2 p c fact other = .included ↔ territory domain_6e496d53be81_2 p c ∧
    fact domain_6e496d53be81_2.subject = .yes ∧ (domain_6e496d53be81_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6e496d53be81_2 p c fact other
example : check_6e496d53be81_2 "广东省" "汕尾市" (fun _ => .yes) .no = .included := by decide
example : check_6e496d53be81_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6e496d53be81_2 "广东省" "汕尾市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《汕尾市海砂资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
原文
第二十一条　海砂开采人除应当遵守第十六条至第二十条的规定外，还应当遵守下列规定：
（一）不得伪造、涂改、出借海域使用权证和海砂采矿权证；
（二）确保从事采砂作业的船舶适航、船员适任；
（三）定期向市、县级自然资源主管部门提交开采情况报告；
（四）法律、法规规定的其他事项。
分项义务 · 「海砂开采人除应当遵守第十六条至第二十条的规定外，还应当遵守下列规定：」
-/
def check_6e496d53be81_21 := review .obligation 4
theorem rule_6e496d53be81_21 (xs : List Item) :
    check_6e496d53be81_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_6e496d53be81_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_6e496d53be81_21 (List.replicate 4 .yes) = .clear := by decide
example : check_6e496d53be81_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_6e496d53be81_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《汕尾市现代化海洋牧场发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b42a05a676e
原文
第二条　本条例适用于本市行政区域内现代化海洋牧场的规划建设、开发运营、生态保护和监督管理等相关活动。
本条例所称现代化海洋牧场，是指在适宜海域内，运用现代科学技术、设施装备和管理理念，通过海洋渔业生境营造和渔业资源人工增养殖，融合水产种业振兴、海洋装备研发应用、产业发展、生态保护等，实现渔业资源可持续利用的海洋渔业高质量发展方式。
地域和事项 · 「本条例适用于本市行政区域内现代化海洋牧场的规划建设、开发运营、生态保护和监督管理等相关活动。」
-/
def domain_b1902ca1f376_2 : Domain := ⟨"广东省", "汕尾市", "现代化海洋牧场的规划建设、开发运营、生态保护和监督管理等相关活动", false⟩
def check_b1902ca1f376_2 := route domain_b1902ca1f376_2
theorem rule_b1902ca1f376_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b1902ca1f376_2 p c fact other = .included ↔ territory domain_b1902ca1f376_2 p c ∧
    fact domain_b1902ca1f376_2.subject = .yes ∧ (domain_b1902ca1f376_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b1902ca1f376_2 p c fact other
example : check_b1902ca1f376_2 "广东省" "汕尾市" (fun _ => .yes) .no = .included := by decide
example : check_b1902ca1f376_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b1902ca1f376_2 "广东省" "汕尾市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《汕尾市电力设施保护和供用电秩序保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
原文
第二条　本市行政区域内电力设施的规划、建设与保护，供用电秩序维护以及相关监督管理活动，适用本条例。
本条例所称电力设施，是指对社会提供公共服务的已建或者在建的发电设施、变电设施、电力线路设施、电力通信设施及其有关辅助设施，包括水力、风力、光伏、太阳能等新能源发电设施、市政公共充电站、换电站、充电桩及其辅助设施。
地域和事项 · 「本市行政区域内电力设施的规划、建设与保护，供用电秩序维护以及相关监督管理活动，适用本条例。」
-/
def domain_0a0db946e73b_2 : Domain := ⟨"广东省", "汕尾市", "电力设施的规划、建设与保护，供用电秩序维护以及相关监督管理活动", false⟩
def check_0a0db946e73b_2 := route domain_0a0db946e73b_2
theorem rule_0a0db946e73b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0a0db946e73b_2 p c fact other = .included ↔ territory domain_0a0db946e73b_2 p c ∧
    fact domain_0a0db946e73b_2.subject = .yes ∧ (domain_0a0db946e73b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0a0db946e73b_2 p c fact other
example : check_0a0db946e73b_2 "广东省" "汕尾市" (fun _ => .yes) .no = .included := by decide
example : check_0a0db946e73b_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0a0db946e73b_2 "广东省" "汕尾市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《汕尾市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed372498f72c7
原文
第二条　本市行政区域内的矛盾纠纷预防化解工作和有关活动，适用本条例。
地域和事项 · 「本市行政区域内的矛盾纠纷预防化解工作和有关活动，适用本条例。」
-/
def domain_9cb46f0e8a75_2 : Domain := ⟨"广东省", "汕尾市", "的矛盾纠纷预防化解工作和有关活动", false⟩
def check_9cb46f0e8a75_2 := route domain_9cb46f0e8a75_2
theorem rule_9cb46f0e8a75_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9cb46f0e8a75_2 p c fact other = .included ↔ territory domain_9cb46f0e8a75_2 p c ∧
    fact domain_9cb46f0e8a75_2.subject = .yes ∧ (domain_9cb46f0e8a75_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9cb46f0e8a75_2 p c fact other
example : check_9cb46f0e8a75_2 "广东省" "汕尾市" (fun _ => .yes) .no = .included := by decide
example : check_9cb46f0e8a75_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9cb46f0e8a75_2 "广东省" "汕尾市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《汕尾市革命老区红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e
原文
第二十一条　保护责任人应当履行下列责任：
（一）进行日常保养、修缮；
（二）落实防火、防盗、防坍塌等安全措施，发现重大安全隐患时，立即向有关部门报告并采取相应的保护措施；
（三）配合有关部门进行日常检查和宣传教育；
（四）法律法规规定的其他保护责任。
分项义务 · 「保护责任人应当履行下列责任：」
-/
def check_af3e5da15d36_21 := review .obligation 4
theorem rule_af3e5da15d36_21 (xs : List Item) :
    check_af3e5da15d36_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_af3e5da15d36_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_af3e5da15d36_21 (List.replicate 4 .yes) = .clear := by decide
example : check_af3e5da15d36_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_af3e5da15d36_21 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement
