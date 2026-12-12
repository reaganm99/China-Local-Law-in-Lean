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

/- 《安庆市乡村民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f67e0ee1e36
原文
第二条　本条例适用于本市行政区域内乡村民宿发展、经营及监督管理。
地域和事项 · 「本条例适用于本市行政区域内乡村民宿发展、经营及监督管理。」
-/
def domain_f379102c28b8_2 : Domain := ⟨"安徽省", "安庆市", "乡村民宿发展、经营及监督管理", false⟩
def check_f379102c28b8_2 := route domain_f379102c28b8_2
theorem rule_f379102c28b8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f379102c28b8_2 p c fact other = .included ↔ territory domain_f379102c28b8_2 p c ∧
    fact domain_f379102c28b8_2.subject = .yes ∧ (domain_f379102c28b8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f379102c28b8_2 p c fact other
example : check_f379102c28b8_2 "安徽省" "安庆市" (fun _ => .yes) .no = .included := by decide
example : check_f379102c28b8_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f379102c28b8_2 "安徽省" "安庆市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安庆市乡村民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f67e0ee1e36
原文
第五条　市、县（市）、区人民政府应当结合工作实际建立乡村民宿工作联席会议机制，履行下列职责：
（一）拟订乡村民宿发展工作规划、计划；
（二）研究制定乡村民宿发展的相关政策措施；
（三）协调解决乡村民宿发展中的重大问题；
（四）研究部署乡村民宿发展的其他重要工作。
乡村民宿工作联席会议日常工作由同级文化和旅游部门负责。
分项义务 · 「市、县（市）、区人民政府应当结合工作实际建立乡村民宿工作联席会议机制，履行下列职责：」
-/
def check_f379102c28b8_5 := review .obligation 4
theorem rule_f379102c28b8_5 (xs : List Item) :
    check_f379102c28b8_5 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_f379102c28b8_5 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_f379102c28b8_5 (List.replicate 4 .yes) = .clear := by decide
example : check_f379102c28b8_5 (List.replicate 4 .unknown) = .pending := by decide
example : check_f379102c28b8_5 (List.replicate 3 .no) = .wrongCount := by decide

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文
第二条　本条例适用于本市行政区域内优化营商环境工作。
地域和事项 · 「本条例适用于本市行政区域内优化营商环境工作。」
-/
def domain_7cdc6358b6c6_2 : Domain := ⟨"安徽省", "安庆市", "优化营商环境工作", false⟩
def check_7cdc6358b6c6_2 := route domain_7cdc6358b6c6_2
theorem rule_7cdc6358b6c6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7cdc6358b6c6_2 p c fact other = .included ↔ territory domain_7cdc6358b6c6_2 p c ∧
    fact domain_7cdc6358b6c6_2.subject = .yes ∧ (domain_7cdc6358b6c6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7cdc6358b6c6_2 p c fact other
example : check_7cdc6358b6c6_2 "安徽省" "安庆市" (fun _ => .yes) .no = .included := by decide
example : check_7cdc6358b6c6_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7cdc6358b6c6_2 "安徽省" "安庆市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安庆市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da30b39748f0
原文
第二条　本条例适用于本市行政区域内传统村落及其传统建筑的保护、发展和监督管理活动。
本条例所称传统村落，是指村落形成较早，拥有物质形态和非物质形态文化遗产，空间格局和整体风貌保存较好，具有较高历史、文化、科学、艺术、社会、经济价值，并列入传统村落名录的村落。
本条例所称传统建筑，是指传统村落内遵守传统形制、运用传统工艺、使用传统材料、具有传统风貌的民宅、祠堂、庙宇、牌坊、书院、名人故居等建筑。
地域和事项 · 「本条例适用于本市行政区域内传统村落及其传统建筑的保护、发展和监督管理活动。」
-/
def domain_1e79e6de61e2_2 : Domain := ⟨"安徽省", "安庆市", "传统村落及其传统建筑的保护、发展和监督管理活动", false⟩
def check_1e79e6de61e2_2 := route domain_1e79e6de61e2_2
theorem rule_1e79e6de61e2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1e79e6de61e2_2 p c fact other = .included ↔ territory domain_1e79e6de61e2_2 p c ∧
    fact domain_1e79e6de61e2_2.subject = .yes ∧ (domain_1e79e6de61e2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1e79e6de61e2_2 p c fact other
example : check_1e79e6de61e2_2 "安徽省" "安庆市" (fun _ => .yes) .no = .included := by decide
example : check_1e79e6de61e2_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1e79e6de61e2_2 "安徽省" "安庆市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文
第二条　本条例适用于本市行政区域内的住宅小区物业管理活动及其监督管理。
地域和事项 · 「本条例适用于本市行政区域内的住宅小区物业管理活动及其监督管理。」
-/
def domain_469875f9e9c1_2 : Domain := ⟨"安徽省", "安庆市", "的住宅小区物业管理活动及其监督管理", false⟩
def check_469875f9e9c1_2 := route domain_469875f9e9c1_2
theorem rule_469875f9e9c1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_469875f9e9c1_2 p c fact other = .included ↔ territory domain_469875f9e9c1_2 p c ∧
    fact domain_469875f9e9c1_2.subject = .yes ∧ (domain_469875f9e9c1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_469875f9e9c1_2 p c fact other
example : check_469875f9e9c1_2 "安徽省" "安庆市" (fun _ => .yes) .no = .included := by decide
example : check_469875f9e9c1_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_469875f9e9c1_2 "安徽省" "安庆市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文
第十三条　业主委员会委员不得有下列行为：
（一）阻挠、妨碍业主大会行使职权，拒绝执行业主大会决定；
（二）打击、报复、诽谤、陷害有关投诉人、举报人；
（三）虚构、篡改、隐匿、毁弃或者拒绝、拖延提供物业管理有关文件、资料；
（四）损毁共用设施设备，违法搭建，破坏房屋外观和承重结构，擅自改变物业使用性质；
（五）向业主、物业服务企业销售商品、承揽业务，谋取不当利益；
（六）骗取、挪用、侵占专项维修资金或者公共收益；
（七）索取或者收受建设单位、物业服务企业、维修保养等单位或者有利害关系的业主提供的财物或者其他利益；
（八）泄露业主信息或者将业主信息用于与物业管理无关的活动；
（九）违反法律、法规或者侵害业主合法权益的其他行为。
业主委员会委员有前款规定行为之一的，可以由业主大会或者业主大会授权的业主委员会决定终止委员资格。
分项禁止 · 「业主委员会委员不得有下列行为：」
-/
def check_469875f9e9c1_13 := review .prohibition 9
theorem rule_469875f9e9c1_13 (xs : List Item) :
    check_469875f9e9c1_13 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_469875f9e9c1_13 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_469875f9e9c1_13 (List.replicate 9 .no) = .clear := by decide
example : check_469875f9e9c1_13 (List.replicate 9 .unknown) = .pending := by decide
example : check_469875f9e9c1_13 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文
第二十二条　物业服务企业应当遵守法律、法规和物业服务合同的约定并提供相应的服务，不得有下列行为：
（一）违反物业服务合同约定擅自提高物业服务收费标准、降低物业服务标准或者增加收费项目；
（二）未经业主大会同意或者违反物业服务合同约定，擅自处分属于业主共有的财产；
（三）采取停止供电、供水、供热、供燃气，改换门禁、设置道闸限制业主进入小区等方式催缴物业服务费；
（四）违反规定对建筑物及其附属设施进行改造；
（五）干扰业主大会成立和业主委员会选举；
（六）损坏、擅自停用公共安全防护设施设备；
（七）擅自撤离物业管理区域，停止物业服务；
（八）违反法律、法规规定或者物业服务合同约定的其他行为。
有前款规定情形之一，业主向县（市）、区物业管理行政主管部门和乡镇人民政府、街道办事处投诉的，业主委员会应当及时协助。县（市）、区物业管理行政主管部门和乡镇人民政府、街道办事处依法进行核查、作出处理并告知业主。
分项禁止 · 「物业服务企业应当遵守法律、法规和物业服务合同的约定并提供相应的服务，不得有下列行为：」
-/
def check_469875f9e9c1_22 := review .prohibition 8
theorem rule_469875f9e9c1_22 (xs : List Item) :
    check_469875f9e9c1_22 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_469875f9e9c1_22 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_469875f9e9c1_22 (List.replicate 8 .no) = .clear := by decide
example : check_469875f9e9c1_22 (List.replicate 8 .unknown) = .pending := by decide
example : check_469875f9e9c1_22 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文
第十三条　占用、挖掘市政设施的，应当遵守下列规定：
（一）影响道路交通通行的，应当报经建设主管部门和公安机关交通管理部门批准，并予以公告；
（二）按照批准的位置、面积、期限占用或者挖掘；
（三）施工现场设置明显的安全标志和有效防护设施；
（四）占用或者挖掘城市道路期满后，应当及时清理现场，恢复原状。
分项义务 · 「占用、挖掘市政设施的，应当遵守下列规定：」
-/
def check_574d7433afa3_13 := review .obligation 4
theorem rule_574d7433afa3_13 (xs : List Item) :
    check_574d7433afa3_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_574d7433afa3_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_574d7433afa3_13 (List.replicate 4 .yes) = .clear := by decide
example : check_574d7433afa3_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_574d7433afa3_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文
第十四条　建设工程施工现场管理应当符合下列规定：
（一）施工现场实行围挡封闭，出入口、主要道路、加工区等采取硬化处理措施，出入口位置配备车辆冲洗设施；
（二）施工现场采取洒水、覆盖、铺装、绿化等降尘措施；
（三）产生扬尘的建筑材料采取封闭运输，建筑垃圾采取封闭清运，严禁抛洒；
（四）驶离工地的车辆进行冲洗，保持车体清洁；
（五）工程竣工后，及时清理和平整场地；
（六）施工现场出入口应当设置视频监控设施；
（七）施工现场围挡墙体应当与美化城市街景相结合，并按要求设置公益广告。
分项义务 · 「建设工程施工现场管理应当符合下列规定：」
-/
def check_574d7433afa3_14 := review .obligation 7
theorem rule_574d7433afa3_14 (xs : List Item) :
    check_574d7433afa3_14 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_574d7433afa3_14 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_574d7433afa3_14 (List.replicate 7 .yes) = .clear := by decide
example : check_574d7433afa3_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_574d7433afa3_14 (List.replicate 6 .no) = .wrongCount := by decide

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文
第十六条　乡（镇）人民政府、街道办事处应当在公众集中区域或者居民居住区域设置统一的信息公开张贴栏，并负责日常维护和保洁。
在公共场所张贴、悬挂宣传品的，应当符合下列要求：
（一）零星宣传品张贴在信息公开张贴栏；
（二）未经批准不得在建（构）筑物和其他设施上张贴和悬挂商业宣传品；
（三）不得影响城市交通、环境卫生和市容市貌。
禁止在建（构）筑物和其他设施上涂写、刻画。
分项义务 · 「在公共场所张贴、悬挂宣传品的，应当符合下列要求：」
-/
def check_574d7433afa3_16 := review .obligation 3
theorem rule_574d7433afa3_16 (xs : List Item) :
    check_574d7433afa3_16 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_574d7433afa3_16 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_574d7433afa3_16 (List.replicate 3 .yes) = .clear := by decide
example : check_574d7433afa3_16 (List.replicate 3 .unknown) = .pending := by decide
example : check_574d7433afa3_16 (List.replicate 2 .no) = .wrongCount := by decide

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文
第十八条　城市商业户外广告、橱窗广告和招牌的设置应当符合下列要求：
（一）符合城市容貌标准和相关技术、安全规范；
（二）不得妨碍城市公共设施功能，不得影响交通、消防安全以及公众工作和生活；
（三）广告内容文明健康，设施外型美观、安全牢固和亮化功能完好。
新建、改建、扩建建（构）筑外立面设置商业广告的，应当符合户外广告设置规划。设置大型商业户外广告的，经商业广告主管部门同意后，按照有关规定办理批准手续。
分项义务 · 「城市商业户外广告、橱窗广告和招牌的设置应当符合下列要求：」
-/
def check_574d7433afa3_18 := review .obligation 3
theorem rule_574d7433afa3_18 (xs : List Item) :
    check_574d7433afa3_18 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_574d7433afa3_18 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_574d7433afa3_18 (List.replicate 3 .yes) = .clear := by decide
example : check_574d7433afa3_18 (List.replicate 3 .unknown) = .pending := by decide
example : check_574d7433afa3_18 (List.replicate 2 .no) = .wrongCount := by decide

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文
第十九条　交通管理应当符合下列规定：
（一）交通运输主管部门应当科学、合理设计公交运营线路，方便市民出行；公共客运经营者应当在重大活动期间、高峰时段和人流量大的地段及时合理调度车辆；公安机关交通管理部门根据道路和交通流量情况，可以采取限制交通的措施；
（二）任何单位和个人不得擅自封堵、占用道路、桥梁、安全出口和消防通道；
（三）禁止翻越道路分隔栏杆、向车外抛撒物品以及在机动车道内兜售物品、散发宣传品等影响道路交通安全的行为。
分项义务 · 「交通管理应当符合下列规定：」
-/
def check_574d7433afa3_19 := review .obligation 3
theorem rule_574d7433afa3_19 (xs : List Item) :
    check_574d7433afa3_19 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_574d7433afa3_19 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_574d7433afa3_19 (List.replicate 3 .yes) = .clear := by decide
example : check_574d7433afa3_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_574d7433afa3_19 (List.replicate 2 .no) = .wrongCount := by decide

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文
第二十二条　市容环境卫生实行责任区制度，环境卫生责任区主体应当履行清扫保洁义务。
市容环境卫生责任区管理应当符合下列要求：
（一）明确责任区域、责任单位、责任人并公布；
（二）责任区内环境卫生保持整洁，环境卫生设施保持完好，无乱搭乱建、乱牵乱挂、乱摆乱卖、乱涂乱画等行为；
（三）责任区内无暴露垃圾、粪便、污水、污迹、杂物；
（四）责任区内的车辆停放有序。
分项义务 · 「市容环境卫生责任区管理应当符合下列要求：」
-/
def check_574d7433afa3_22 := review .obligation 4
theorem rule_574d7433afa3_22 (xs : List Item) :
    check_574d7433afa3_22 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_574d7433afa3_22 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_574d7433afa3_22 (List.replicate 4 .yes) = .clear := by decide
example : check_574d7433afa3_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_574d7433afa3_22 (List.replicate 3 .no) = .wrongCount := by decide

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文
第二十三条　在不影响城市交通和环境卫生的情形下，县级以上人民政府可以划定临时设摊经营区域并公布。
在临时设摊经营区域内的经营活动，应当符合下列规定：
（一）按照规定的时间、地点、范围经营；
（二）按照规定配备经营和卫生设施，保持整洁完好、摆放有序；
（三）按照规定处理废弃物和污水，保持地面清洁；
（四）使用电、燃气等清洁能源。
分项义务 · 「在临时设摊经营区域内的经营活动，应当符合下列规定：」
-/
def check_574d7433afa3_23 := review .obligation 4
theorem rule_574d7433afa3_23 (xs : List Item) :
    check_574d7433afa3_23 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_574d7433afa3_23 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_574d7433afa3_23 (List.replicate 4 .yes) = .clear := by decide
example : check_574d7433afa3_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_574d7433afa3_23 (List.replicate 3 .no) = .wrongCount := by decide

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文
第二十四条　城市化管理区域环境噪声污染防治应当符合下列规定：
（一）经营中的文化娱乐场所，其边界噪声不得超过国家规定的环境噪声排放标准；
（二）禁止使用高音喇叭或者采用其他超出规定标准噪声的方法招揽顾客、宣传商品或者进行流动性商业宣传；
（三）禁止任何单位、个人在医院、住宅等噪声敏感建筑物集中区域内使用高音广播喇叭；
（四）在商业经营活动中使用空调器、排风扇、冷却塔等可能产生环境噪声污染的设备、设施的，其边界噪声不得超过国家规定的环境噪声排放标准；
（五）在公园、广场、街道等公共场所组织娱乐等活动，使用音响器材产生的音量，应当符合相关规定；
（六）使用家用电器、乐器或者进行其他家庭室内娱乐活动时，不得影响周围居民生活；
（七）十二时至十四时、十九时至次日七时禁止在已交付使用的住宅楼内使用电钻、电锯、电刨、冲击钻等产生环境噪声污染的工具进行装饰作业；
（八）十二时至十四时、二十二时至次日六时除抢修、抢险作业外，禁止在噪声敏感建筑物集中区域内从事产生环境噪声污染的建筑施工作业；因为特殊施工需要必须连续作业的应当报经城市管理主管部门批准并公布。
高考、中考等重大社会活动期间，市、县人民政府可以对噪声控制采取临时性管理措施。
分项义务 · 「城市化管理区域环境噪声污染防治应当符合下列规定：」
-/
def check_574d7433afa3_24 := review .obligation 8
theorem rule_574d7433afa3_24 (xs : List Item) :
    check_574d7433afa3_24 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_574d7433afa3_24 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_574d7433afa3_24 (List.replicate 8 .yes) = .clear := by decide
example : check_574d7433afa3_24 (List.replicate 8 .unknown) = .pending := by decide
example : check_574d7433afa3_24 (List.replicate 7 .no) = .wrongCount := by decide

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文
第二十五条　餐饮油烟污染防治应当符合下列规定：
（一）禁止在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目；
（二）排放油烟的餐饮服务业经营者应当安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，防止对附近居民的生活环境造成污染；
（三）任何单位和个人不得在当地人民政府禁止的区域内露天烧烤食品或者为露天烧烤食品提供场地。
分项义务 · 「餐饮油烟污染防治应当符合下列规定：」
-/
def check_574d7433afa3_25 := review .obligation 3
theorem rule_574d7433afa3_25 (xs : List Item) :
    check_574d7433afa3_25 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_574d7433afa3_25 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_574d7433afa3_25 (List.replicate 3 .yes) = .clear := by decide
example : check_574d7433afa3_25 (List.replicate 3 .unknown) = .pending := by decide
example : check_574d7433afa3_25 (List.replicate 2 .no) = .wrongCount := by decide

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文
第二十七条　饲养犬类等宠物应当遵守有关法律、法规和规章的规定，不得干扰他人生活，不得破坏环境卫生和公共设施。
携带犬只外出应当遵守下列规定：
（一）必须束牵引带；
（二）不得驱使或者放任犬只恐吓、伤害他人；
（三）即时清除犬只排泄物；
（四）乘坐电梯、上下楼梯的，主动避让他人；
（五）不得携带犬只乘坐公共交通工具或者进入办公楼、学校、医院、图书馆、商场、候车室等公共场所。携带导盲犬的除外。
分项义务 · 「携带犬只外出应当遵守下列规定：」
-/
def check_574d7433afa3_27 := review .obligation 5
theorem rule_574d7433afa3_27 (xs : List Item) :
    check_574d7433afa3_27 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_574d7433afa3_27 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_574d7433afa3_27 (List.replicate 5 .yes) = .clear := by decide
example : check_574d7433afa3_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_574d7433afa3_27 (List.replicate 4 .no) = .wrongCount := by decide

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文
第二十八条　在住宅小区内不得有下列行为：
（一）擅自变动建（构）筑物主体和承重结构；
（二）侵占、损坏物业的共用部位、共用设施设备；
（三）擅自搭建建（构）筑物；
（四）擅自改变建（构）筑物及其附属设施的用途；
（五）擅自改变建（构）筑物外观；
（六）占用公用绿地种植蔬菜，饲养家禽家畜；
（七）违反规定摆摊设点、占道经营；
（八）违反规定倾倒垃圾、污水和杂物，焚烧垃圾，烧香祭祀；
（九）在建（构）筑物上涂写、刻画或者违反规定悬挂、张贴商业宣传品；
（十）堵塞公共通道、消防通道和安全出口；
（十一）堆放易燃、易爆、剧毒或者含有放射性物质的物品；
（十二）高空抛物等危害人身及公共安全的行为；
（十三）法律、法规和规章禁止的其他行为。
违反前款规定的，物业服务企业、业主委员会和业主有权制止。制止无效的，应当及时报告有关行政主管部门。
分项禁止 · 「在住宅小区内不得有下列行为：」
-/
def check_574d7433afa3_28 := review .prohibition 13
theorem rule_574d7433afa3_28 (xs : List Item) :
    check_574d7433afa3_28 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_574d7433afa3_28 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_574d7433afa3_28 (List.replicate 13 .no) = .clear := by decide
example : check_574d7433afa3_28 (List.replicate 13 .unknown) = .pending := by decide
example : check_574d7433afa3_28 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《安庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294
原文
第二条　本条例适用于本市行政区域内的文明行为促进及其相关工作。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进及其相关工作。」
-/
def domain_85609d084b91_2 : Domain := ⟨"安徽省", "安庆市", "的文明行为促进及其相关工作", false⟩
def check_85609d084b91_2 := route domain_85609d084b91_2
theorem rule_85609d084b91_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_85609d084b91_2 p c fact other = .included ↔ territory domain_85609d084b91_2 p c ∧
    fact domain_85609d084b91_2.subject = .yes ∧ (domain_85609d084b91_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_85609d084b91_2 p c fact other
example : check_85609d084b91_2 "安徽省" "安庆市" (fun _ => .yes) .no = .included := by decide
example : check_85609d084b91_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_85609d084b91_2 "安徽省" "安庆市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安庆市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321
原文
第二条　本条例适用于本市行政区域内的无废城市建设活动，旨在推动一般工业固体废物、危险废物、医疗废物、生活垃圾、建筑垃圾、农业固体废物以及其他固体废物源头减量化、资源化利用和无害化处置。
地域和事项 · 「本条例适用于本市行政区域内的无废城市建设活动，旨在推动一般工业固体废物、危险废物、医疗废物、生活垃圾、建筑垃圾、农业固体废物以及其他固体废物源头减量化、资源化利用和无害化处置。」
-/
def domain_2460bbe74fb5_2 : Domain := ⟨"安徽省", "安庆市", "的无废城市建设活动，旨在推动一般工业固体废物、危险废物、医疗废物、生活垃圾、建筑垃圾、农业固体废物以及其他固体废物源头减量化、资源化利用和无害化处置", false⟩
def check_2460bbe74fb5_2 := route domain_2460bbe74fb5_2
theorem rule_2460bbe74fb5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2460bbe74fb5_2 p c fact other = .included ↔ territory domain_2460bbe74fb5_2 p c ∧
    fact domain_2460bbe74fb5_2.subject = .yes ∧ (domain_2460bbe74fb5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2460bbe74fb5_2 p c fact other
example : check_2460bbe74fb5_2 "安徽省" "安庆市" (fun _ => .yes) .no = .included := by decide
example : check_2460bbe74fb5_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2460bbe74fb5_2 "安徽省" "安庆市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安庆市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba086d20a4f05
原文
第二条　本条例适用于本市行政区域内机动车船和非道路移动机械的排气污染防治和监督管理。
地域和事项 · 「本条例适用于本市行政区域内机动车船和非道路移动机械的排气污染防治和监督管理。」
-/
def domain_610e69c3c7a6_2 : Domain := ⟨"安徽省", "安庆市", "机动车船和非道路移动机械的排气污染防治和监督管理", false⟩
def check_610e69c3c7a6_2 := route domain_610e69c3c7a6_2
theorem rule_610e69c3c7a6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_610e69c3c7a6_2 p c fact other = .included ↔ territory domain_610e69c3c7a6_2 p c ∧
    fact domain_610e69c3c7a6_2.subject = .yes ∧ (domain_610e69c3c7a6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_610e69c3c7a6_2 p c fact other
example : check_610e69c3c7a6_2 "安徽省" "安庆市" (fun _ => .yes) .no = .included := by decide
example : check_610e69c3c7a6_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_610e69c3c7a6_2 "安徽省" "安庆市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安庆市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba086d20a4f05
原文
第十四条　机动车排放检验机构应当遵守下列规定：
（一）向生态环境部门实时上传真实准确的排放检验数据、视频监控数据及其他相关管理数据和资料；
（二）建立机动车排放检验档案，保存纸质档案、电子档案和检验视频等资料；
（三）在机动车排放检验过程中，不得擅自终止检验活动。
分项义务 · 「机动车排放检验机构应当遵守下列规定：」
-/
def check_610e69c3c7a6_14 := review .obligation 3
theorem rule_610e69c3c7a6_14 (xs : List Item) :
    check_610e69c3c7a6_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_610e69c3c7a6_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_610e69c3c7a6_14 (List.replicate 3 .yes) = .clear := by decide
example : check_610e69c3c7a6_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_610e69c3c7a6_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《安庆市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce1e0d147df
原文
第二条　本条例适用于本市行政区域内燃放烟花爆竹和焚烧香纸冥币活动。
地域和事项 · 「本条例适用于本市行政区域内燃放烟花爆竹和焚烧香纸冥币活动。」
-/
def domain_07686a825c98_2 : Domain := ⟨"安徽省", "安庆市", "燃放烟花爆竹和焚烧香纸冥币活动", false⟩
def check_07686a825c98_2 := route domain_07686a825c98_2
theorem rule_07686a825c98_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_07686a825c98_2 p c fact other = .included ↔ territory domain_07686a825c98_2 p c ∧
    fact domain_07686a825c98_2.subject = .yes ∧ (domain_07686a825c98_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_07686a825c98_2 p c fact other
example : check_07686a825c98_2 "安徽省" "安庆市" (fun _ => .yes) .no = .included := by decide
example : check_07686a825c98_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_07686a825c98_2 "安徽省" "安庆市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安庆市长江江豚保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc65f77e5394
原文
第二条　本条例适用于本市行政区域内长江江豚保护以及相关监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内长江江豚保护以及相关监督管理活动。」
-/
def domain_e3b24f71ce2e_2 : Domain := ⟨"安徽省", "安庆市", "长江江豚保护以及相关监督管理活动", false⟩
def check_e3b24f71ce2e_2 := route domain_e3b24f71ce2e_2
theorem rule_e3b24f71ce2e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e3b24f71ce2e_2 p c fact other = .included ↔ territory domain_e3b24f71ce2e_2 p c ∧
    fact domain_e3b24f71ce2e_2.subject = .yes ∧ (domain_e3b24f71ce2e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e3b24f71ce2e_2 p c fact other
example : check_e3b24f71ce2e_2 "安徽省" "安庆市" (fun _ => .yes) .no = .included := by decide
example : check_e3b24f71ce2e_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e3b24f71ce2e_2 "安徽省" "安庆市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安庆市黄梅戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7012ebc90bda
原文
第二条　本条例适用于本市行政区域内黄梅戏艺术的保护传承。
地域和事项 · 「本条例适用于本市行政区域内黄梅戏艺术的保护传承。」
-/
def domain_73100aae5da5_2 : Domain := ⟨"安徽省", "安庆市", "黄梅戏艺术的保护传承", false⟩
def check_73100aae5da5_2 := route domain_73100aae5da5_2
theorem rule_73100aae5da5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_73100aae5da5_2 p c fact other = .included ↔ territory domain_73100aae5da5_2 p c ∧
    fact domain_73100aae5da5_2.subject = .yes ∧ (domain_73100aae5da5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_73100aae5da5_2 p c fact other
example : check_73100aae5da5_2 "安徽省" "安庆市" (fun _ => .yes) .no = .included := by decide
example : check_73100aae5da5_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_73100aae5da5_2 "安徽省" "安庆市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
