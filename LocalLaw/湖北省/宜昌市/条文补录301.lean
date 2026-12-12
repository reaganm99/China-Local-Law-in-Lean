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

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文
第四条　县级以上人民政府住房和城乡建设主管部门负责本行政区域内住宅小区物业管理的监督管理工作，按照职责分工，履行下列职责：
（一）制定本行政区域物业管理相关政策并组织实施；
（二）指导、监督街道办事处、乡镇人民政府开展物业管理相关工作；
（三）建立、维护物业服务和管理电子信息平台，并监督其合法有效运行，为业主电子投票提供支持；
（四）对物业服务人服务质量进行监督管理，组织开展相关考核考评；
（五）管理物业服务人及其从业人员信用信息，对物业服务人组织开展信用评价，并向社会公开，提供查询便利；
（六）对物业服务人及其从业人员、业主委员会进行业务指导、培训和监督管理；
（七）对物业的使用与维护进行监督管理；
（八）对物业承接查验、物业服务人退出交接活动进行指导和监督；
（九）对住宅专项维修资金的交存、使用进行监督管理；
（十）处理物业管理活动中的投诉；
（十一）法律、法规规定的其他职责。
县级以上人民政府发展和改革、城市管理、公安、民政、自然资源和规划、生态环境、市场监督管理、应急管理等行政主管部门，按照各自职责，做好相关监督管理工作。
分项义务 · 「县级以上人民政府住房和城乡建设主管部门负责本行政区域内住宅小区物业管理的监督管理工作，按照职责分工，履行下列职责：」
-/
def check_e2d60c21cc54_4 := review .obligation 11
theorem rule_e2d60c21cc54_4 (xs : List Item) :
    check_e2d60c21cc54_4 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_e2d60c21cc54_4 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_e2d60c21cc54_4 (List.replicate 11 .yes) = .clear := by decide
example : check_e2d60c21cc54_4 (List.replicate 11 .unknown) = .pending := by decide
example : check_e2d60c21cc54_4 (List.replicate 10 .no) = .wrongCount := by decide

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文
第五条　街道办事处、乡镇人民政府监督管理辖区内的住宅小区物业管理活动，履行下列职责：
（一）组织、指导业主成立业主大会、选举业主委员会；
（二）监督业主大会、业主委员会依法履行职责，组织开展业主委员会考核；
（三）召开联席会议，及时协调解决物业管理相关问题；
（四）按照赋予的综合行政执法权限，依法处理住宅小区内的违法行为；
（五）调处物业管理纠纷；
（六）法律、法规规定的其他职责。
分项义务 · 「街道办事处、乡镇人民政府监督管理辖区内的住宅小区物业管理活动，履行下列职责：」
-/
def check_e2d60c21cc54_5 := review .obligation 6
theorem rule_e2d60c21cc54_5 (xs : List Item) :
    check_e2d60c21cc54_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e2d60c21cc54_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e2d60c21cc54_5 (List.replicate 6 .yes) = .clear := by decide
example : check_e2d60c21cc54_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_e2d60c21cc54_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文
第二十条　业主委员会委员、候补委员不得有下列行为：
（一）拒绝、放弃履行委员职责或者阻挠业主委员会履行职责；
（二）挪用、侵占业主共有财产或者侵害其他业主、物业使用人的合法权益；
（三）利用职务之便接受减免物业费、停车费，以及索取、非法收受建设单位、物业服务人或者有利害关系业主提供的利益、报酬；
（四）打击、报复、诽谤、陷害有关投诉、举报人；
（五）泄露业主信息或者将业主信息用于与物业管理无关的活动；
（六）转移、隐匿、篡改、毁弃物业管理有关文件、资料；
（七）擅自使用业主大会、业主委员会印章或者以业主大会、业主委员会名义对外活动；
（八）法律、法规和管理规约禁止的其他行为。
业主委员会委员、候补委员违反前款规定的，业主委员会应当提请业主大会终止其委员、候补委员资格；业主委员会未提请的，由街道办事处、乡镇人民政府调查核实后，责令其暂停履行职责，由业主大会终止其委员、候补委员资格。
分项禁止 · 「业主委员会委员、候补委员不得有下列行为：」
-/
def check_e2d60c21cc54_20 := review .prohibition 8
theorem rule_e2d60c21cc54_20 (xs : List Item) :
    check_e2d60c21cc54_20 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_e2d60c21cc54_20 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_e2d60c21cc54_20 (List.replicate 8 .no) = .clear := by decide
example : check_e2d60c21cc54_20 (List.replicate 8 .unknown) = .pending := by decide
example : check_e2d60c21cc54_20 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文
第四十四条　住宅小区内不得有下列行为：
（一）擅自挖掘地下空间；
（二）擅自改变建筑物防火分隔设施；
（三）擅自架设电线、电缆为车辆充电或者建设车辆充电设施；
（四）在窗户、窗台户外部分和空调室外机上摆放、悬挂可能造成他人人身或者财产损害的物品；
（五）在门厅、楼梯间、走廊、楼道等房屋内的业主共有部分停放电动车辆；
（六）从建筑物中抛掷物品；
（七）法律、法规和管理规约禁止的其他行为。
经业主大会同意，物业服务人可以采取安装监控等适当的技术措施和智能化手段，就前款第六项禁止行为采集相应证据，但不得侵犯他人隐私。
分项禁止 · 「住宅小区内不得有下列行为：」
-/
def check_e2d60c21cc54_44 := review .prohibition 7
theorem rule_e2d60c21cc54_44 (xs : List Item) :
    check_e2d60c21cc54_44 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_e2d60c21cc54_44 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_e2d60c21cc54_44 (List.replicate 7 .no) = .clear := by decide
example : check_e2d60c21cc54_44 (List.replicate 7 .unknown) = .pending := by decide
example : check_e2d60c21cc54_44 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《宜昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e
原文
第十九条　重点管理区内，养犬人应当遵守下列规定：
（一）采取有效措施防止犬只自行出户；
（二）犬吠影响他人时，应当即时采取有效措施予以制止；
（三）不得在小区楼道、楼顶、绿化带、城市绿地等公共区域饲养犬只。
分项义务 · 「重点管理区内，养犬人应当遵守下列规定：」
-/
def check_6274aa828133_19 := review .obligation 3
theorem rule_6274aa828133_19 (xs : List Item) :
    check_6274aa828133_19 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_6274aa828133_19 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_6274aa828133_19 (List.replicate 3 .yes) = .clear := by decide
example : check_6274aa828133_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_6274aa828133_19 (List.replicate 2 .no) = .wrongCount := by decide

/- 《宜昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e
原文
第二十条　重点管理区内，携犬只外出应当遵守下列规定：
（一）为犬只挂犬牌，束犬链（绳），其长度不超过一百五十厘米，由完全民事行为能力人牵引；
（二）不得携犬只进入单位办公场所、政务便民服务场所、医疗机构诊疗场所、教育机构办学场所、公共文化体育场所、餐饮场所和候车（机、船）室、商场、超市等公共场所；
（三）不得携犬只乘坐公共汽车等公共交通工具，携犬只乘坐出租车时，应当征得驾驶员同意；
（四）进入电梯等密闭空间或者在人员密集场所，为犬只戴嘴套，或者将犬只装入犬袋（笼）；
（五）即时清除犬只排泄物；
（六）避开市民出行高峰时段，并主动避让他人尤其是老年人、残疾人、孕妇和儿童；
（七）法律、法规的其他规定。
盲人携带导盲犬外出不受前款规定限制。
本条第一款第二项规定以外的其他公共场所，其经营管理单位可以决定是否允许携犬只进入。禁止犬只进入的，应当设置明显的禁入标识。
分项义务 · 「重点管理区内，携犬只外出应当遵守下列规定：」
-/
def check_6274aa828133_20 := review .obligation 7
theorem rule_6274aa828133_20 (xs : List Item) :
    check_6274aa828133_20 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_6274aa828133_20 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_6274aa828133_20 (List.replicate 7 .yes) = .clear := by decide
example : check_6274aa828133_20 (List.replicate 7 .unknown) = .pending := by decide
example : check_6274aa828133_20 (List.replicate 6 .no) = .wrongCount := by decide

/- 《宜昌市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca9af52a54
原文
第二条　本条例适用于本市行政区域内扬尘污染防治及其监督管理。
地域和事项 · 「本条例适用于本市行政区域内扬尘污染防治及其监督管理。」
-/
def domain_31de57e66cc9_2 : Domain := ⟨"湖北省", "宜昌市", "扬尘污染防治及其监督管理", false⟩
def check_31de57e66cc9_2 := route domain_31de57e66cc9_2
theorem rule_31de57e66cc9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_31de57e66cc9_2 p c fact other = .included ↔ territory domain_31de57e66cc9_2 p c ∧
    fact domain_31de57e66cc9_2.subject = .yes ∧ (domain_31de57e66cc9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_31de57e66cc9_2 p c fact other
example : check_31de57e66cc9_2 "湖北省" "宜昌市" (fun _ => .yes) .no = .included := by decide
example : check_31de57e66cc9_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_31de57e66cc9_2 "湖北省" "宜昌市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宜昌市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca9af52a54
原文
第十条　建设单位承担建设过程中的扬尘污染防治责任，并应当遵守下列规定：
（一）依法提交的生态环境影响评价文件中，应当包括施工扬尘对环境污染的评价内容和防治措施；
（二）招标文件中，应当要求投标人制定施工现场扬尘污染防治措施，并在建设工程合同中明确约定；
（三）将扬尘污染防治费用作为不可竞争费用列入工程造价，专项用于扬尘污染防治，与施工单位签订施工合同时，应当明确施工单位扬尘污染防治责任；
（四）监督施工单位落实扬尘污染防治措施，明确监理单位扬尘污染防治监理责任；
（五）负责停工或者暂时不能开工的建设用地的扬尘污染防治；
（六）法律、法规的其他规定。
分项义务 · 「建设单位承担建设过程中的扬尘污染防治责任，并应当遵守下列规定：」
-/
def check_31de57e66cc9_10 := review .obligation 6
theorem rule_31de57e66cc9_10 (xs : List Item) :
    check_31de57e66cc9_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_31de57e66cc9_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_31de57e66cc9_10 (List.replicate 6 .yes) = .clear := by decide
example : check_31de57e66cc9_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_31de57e66cc9_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《宜昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
原文
第二条　本条例适用于本市行政区域内的文明行为促进以及相关工作。
本条例所称文明行为，是指遵守宪法和法律、法规，践行社会主义核心价值观，遵守社会主义道德，尊重他人合法权益，体现社会进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进以及相关工作。」
-/
def domain_ac409b269bea_2 : Domain := ⟨"湖北省", "宜昌市", "的文明行为促进以及相关工作", false⟩
def check_ac409b269bea_2 := route domain_ac409b269bea_2
theorem rule_ac409b269bea_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ac409b269bea_2 p c fact other = .included ↔ territory domain_ac409b269bea_2 p c ∧
    fact domain_ac409b269bea_2.subject = .yes ∧ (domain_ac409b269bea_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ac409b269bea_2 p c fact other
example : check_ac409b269bea_2 "湖北省" "宜昌市" (fun _ => .yes) .no = .included := by decide
example : check_ac409b269bea_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ac409b269bea_2 "湖北省" "宜昌市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宜昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
原文
第四条　县级以上精神文明建设指导委员会统筹指导本行政区域内文明行为促进工作。
县级以上精神文明建设指导委员会工作机构负责落实本行政区域内文明行为促进工作，履行下列职责：
（一）拟订文明行为促进工作规划以及年度工作计划；
（二）指导、协调相关部门开展文明行为促进工作；
（三）督促、检查文明行为促进工作落实情况；
（四）定期评估和通报文明行为促进工作情况；
（五）受理文明行为促进工作的建议、投诉；
（六）负责其他文明行为促进工作。
分项义务 · 「县级以上精神文明建设指导委员会工作机构负责落实本行政区域内文明行为促进工作，履行下列职责：」
-/
def check_ac409b269bea_4 := review .obligation 6
theorem rule_ac409b269bea_4 (xs : List Item) :
    check_ac409b269bea_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ac409b269bea_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ac409b269bea_4 (List.replicate 6 .yes) = .clear := by decide
example : check_ac409b269bea_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_ac409b269bea_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《宜昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
原文
第八条　在维护公共场所秩序文明方面，应当遵守下列行为规范：
（一）着装得体，礼貌待人，文明用语；
（二）等候服务依次排队、有序礼让；
（三）乘坐电梯有序站立、先下后上，上下楼梯靠右通行；
（四）乘坐公共交通工具自觉排队等候，先下后上或者先出后进，主动给老、弱、病、残、孕和抱小孩的乘客让座；
（五）在文化体育等公共场馆遵守观赏礼仪；
（六）在公共场所文明开展庆典、营销、娱乐、健身等活动，合理选择场地、时间、方式，控制音量；
（七）依法文明饲养犬类等宠物，按照规定办证、检疫，采取必要的安全、卫生措施；
（八）其他公共场所秩序文明行为规范。
分项义务 · 「在维护公共场所秩序文明方面，应当遵守下列行为规范：」
-/
def check_ac409b269bea_8 := review .obligation 8
theorem rule_ac409b269bea_8 (xs : List Item) :
    check_ac409b269bea_8 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_ac409b269bea_8 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_ac409b269bea_8 (List.replicate 8 .yes) = .clear := by decide
example : check_ac409b269bea_8 (List.replicate 8 .unknown) = .pending := by decide
example : check_ac409b269bea_8 (List.replicate 7 .no) = .wrongCount := by decide

/- 《宜昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
原文
第九条　在维护公共卫生文明方面，应当遵守下列行为规范：
（一）维护公共场所干净、整洁；
（二）遵守控制吸烟有关规定，不在禁止吸烟场所吸烟，在非禁止吸烟场所吸烟时合理避开他人；
（三）保持公共厕所卫生，文明如厕，不占用残疾人等群体的专用卫生设施；
（四）在公共场所科学佩戴口罩，咳嗽、打喷嚏时遮掩口鼻；
（五）履行传染病防治相关义务，如实提供有关情况，依法配合相关检验、隔离、治疗等措施；
（六）其他公共卫生文明行为规范。
分项义务 · 「在维护公共卫生文明方面，应当遵守下列行为规范：」
-/
def check_ac409b269bea_9 := review .obligation 6
theorem rule_ac409b269bea_9 (xs : List Item) :
    check_ac409b269bea_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ac409b269bea_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ac409b269bea_9 (List.replicate 6 .yes) = .clear := by decide
example : check_ac409b269bea_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_ac409b269bea_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《宜昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
原文
第十条　在维护生态环境文明方面，应当遵守下列行为规范：
（一）积极参与长江大保护等行动；
（二）积极参加植树造林、爱护环境卫生等文明实践活动，争做生态公民；
（三）减少垃圾生成，遵守生活垃圾分类投放和处置的相关规定；
（四）其他生态环境文明行为规范。
分项义务 · 「在维护生态环境文明方面，应当遵守下列行为规范：」
-/
def check_ac409b269bea_10 := review .obligation 4
theorem rule_ac409b269bea_10 (xs : List Item) :
    check_ac409b269bea_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ac409b269bea_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ac409b269bea_10 (List.replicate 4 .yes) = .clear := by decide
example : check_ac409b269bea_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_ac409b269bea_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《宜昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
原文
第十一条　在维护交通安全秩序文明方面，应当遵守下列行为规范：
（一）按照交通信号通行；
（二）驾驶机动车在出入口和拥堵缓行路段互相礼让、有序通行；
（三）驾驶机动车行经人行横道、通过积水路段时应当减速慢行，遇行人正在通过时应当停车让行；
（四）主动避让执行紧急任务的警车、消防车、救护车、工程救险车和其他有紧急情况的车辆；
（五）驾驶摩托车、电动自行车应当佩戴安全头盔；驾驶电动自行车在非机动车道内行驶，没有非机动车道的靠车行道右侧行驶；
（六）爱护互联网租赁车辆，规范使用并有序停放；
（七）其他交通安全秩序文明行为规范。
分项义务 · 「在维护交通安全秩序文明方面，应当遵守下列行为规范：」
-/
def check_ac409b269bea_11 := review .obligation 7
theorem rule_ac409b269bea_11 (xs : List Item) :
    check_ac409b269bea_11 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_ac409b269bea_11 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_ac409b269bea_11 (List.replicate 7 .yes) = .clear := by decide
example : check_ac409b269bea_11 (List.replicate 7 .unknown) = .pending := by decide
example : check_ac409b269bea_11 (List.replicate 6 .no) = .wrongCount := by decide

/- 《宜昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
原文
第十二条　在维护旅游文明方面，应当遵守下列行为规范：
（一）尊重当地风俗习惯、文化传统和宗教信仰；
（二）爱护烈士以及历史文化人物纪念设施，爱护文物古迹、自然景观和旅游设施；
（三）遵守公园、景区景点秩序，服从引导管理；
（四）旅游经营者和从业人员遵守职业道德，尊重旅游者的风俗习惯和宗教信仰，向旅游者告知旅游文明行为规范，劝阻其不文明行为；
（五）其他旅游文明行为规范。
分项义务 · 「在维护旅游文明方面，应当遵守下列行为规范：」
-/
def check_ac409b269bea_12 := review .obligation 5
theorem rule_ac409b269bea_12 (xs : List Item) :
    check_ac409b269bea_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ac409b269bea_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ac409b269bea_12 (List.replicate 5 .yes) = .clear := by decide
example : check_ac409b269bea_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_ac409b269bea_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《宜昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
原文
第十三条　在维护网络文明方面，应当遵守下列行为规范：
（一）文明互动，理性表达；
（二）尊重他人权利，拒绝网络暴力；
（三）保守国家秘密、工作秘密、商业秘密，尊重他人隐私；
（四）传播健康信息，维护网络环境，遵守网络秩序；
（五）其他网络文明行为规范。
分项义务 · 「在维护网络文明方面，应当遵守下列行为规范：」
-/
def check_ac409b269bea_13 := review .obligation 5
theorem rule_ac409b269bea_13 (xs : List Item) :
    check_ac409b269bea_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ac409b269bea_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ac409b269bea_13 (List.replicate 5 .yes) = .clear := by decide
example : check_ac409b269bea_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_ac409b269bea_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《宜昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
原文
第十四条　在维护医疗秩序文明方面，应当遵守下列行为规范：
（一）医务人员恪守职业道德，履行医师职责，尊重患者的人格尊严，保护患者的知情权、选择权和隐私权；
（二）患者及其家属尊重医务人员，遵守医疗秩序，保持诊疗场所的整洁和安静，配合开展诊疗活动；
（三）患者及其家属依法、合理处理医疗纠纷；
（四）其他医疗秩序文明行为规范。
分项义务 · 「在维护医疗秩序文明方面，应当遵守下列行为规范：」
-/
def check_ac409b269bea_14 := review .obligation 4
theorem rule_ac409b269bea_14 (xs : List Item) :
    check_ac409b269bea_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ac409b269bea_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ac409b269bea_14 (List.replicate 4 .yes) = .clear := by decide
example : check_ac409b269bea_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_ac409b269bea_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《宜昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
原文
第十五条　在维护经商文明方面，应当遵守下列行为规范：
（一）明码标价、诚信经营，文明礼貌、热情服务；
（二）严格落实包卫生、包绿化、包秩序门前“三包”责任，保持生产经营场所整洁卫生；
（三）保护消费者个人信息；
（四）其他经商文明行为规范。
分项义务 · 「在维护经商文明方面，应当遵守下列行为规范：」
-/
def check_ac409b269bea_15 := review .obligation 4
theorem rule_ac409b269bea_15 (xs : List Item) :
    check_ac409b269bea_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ac409b269bea_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ac409b269bea_15 (List.replicate 4 .yes) = .clear := by decide
example : check_ac409b269bea_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_ac409b269bea_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《宜昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
原文
第十六条　在维护社区文明方面，应当遵守下列行为规范：
（一）邻里互相谦让，和谐友善相处；
（二）爱护公共物业和其他公共设施设备；
（三）开展装修装饰、聚会聚餐、文体娱乐等活动时，应当控制噪声、合理安排时间，避免干扰他人；
（四）规范有序停放车辆，电动车辆在指定位置充电；
（五）其他社区文明行为规范。
分项义务 · 「在维护社区文明方面，应当遵守下列行为规范：」
-/
def check_ac409b269bea_16 := review .obligation 5
theorem rule_ac409b269bea_16 (xs : List Item) :
    check_ac409b269bea_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ac409b269bea_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ac409b269bea_16 (List.replicate 5 .yes) = .clear := by decide
example : check_ac409b269bea_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_ac409b269bea_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《宜昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
原文
第十七条　在维护乡风文明方面，应当遵守下列行为规范：
（一）摈弃陈规陋习，抵制封建迷信活动；
（二）遵守村规民约，养成文明健康生活方式；
（三）爱护村容村貌，保持房前屋后干净、整洁，及时清理和妥善处理生活污水、生活垃圾，不随意堆放垃圾、粪便、土石、柴草等杂物，使用卫生厕所；
（四）开展健康有益的文体娱乐活动，弘扬和传承中华优秀传统文化；
（五）其他乡风文明行为规范。
分项义务 · 「在维护乡风文明方面，应当遵守下列行为规范：」
-/
def check_ac409b269bea_17 := review .obligation 5
theorem rule_ac409b269bea_17 (xs : List Item) :
    check_ac409b269bea_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ac409b269bea_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ac409b269bea_17 (List.replicate 5 .yes) = .clear := by decide
example : check_ac409b269bea_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_ac409b269bea_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《宜昌市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93e217e10e76
原文
第二条　本条例适用于本市行政区域内海绵城市的规划建设、运行维护及其监督管理活动。
本条例所称海绵城市，是指通过加强城市规划建设管理，保护和利用城市山体、水体等自然生态空间，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
地域和事项 · 「本条例适用于本市行政区域内海绵城市的规划建设、运行维护及其监督管理活动。」
-/
def domain_1c53010df2f2_2 : Domain := ⟨"湖北省", "宜昌市", "海绵城市的规划建设、运行维护及其监督管理活动", false⟩
def check_1c53010df2f2_2 := route domain_1c53010df2f2_2
theorem rule_1c53010df2f2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1c53010df2f2_2 p c fact other = .included ↔ territory domain_1c53010df2f2_2 p c ∧
    fact domain_1c53010df2f2_2.subject = .yes ∧ (domain_1c53010df2f2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1c53010df2f2_2 p c fact other
example : check_1c53010df2f2_2 "湖北省" "宜昌市" (fun _ => .yes) .no = .included := by decide
example : check_1c53010df2f2_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1c53010df2f2_2 "湖北省" "宜昌市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宜昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb0818016812f239660173
原文
第二条　本市行政区域内电动自行车的生产、销售、道路通行及其相关管理活动，适用本条例。
本条例所称电动自行车，是指以车载蓄电池作为辅助能源，具有脚踏骑行能力，能实现电助动或者电驱动功能的两轮自行车。
地域和事项 · 「本市行政区域内电动自行车的生产、销售、道路通行及其相关管理活动，适用本条例。」
-/
def domain_86e94c4effaf_2 : Domain := ⟨"湖北省", "宜昌市", "电动自行车的生产、销售、道路通行及其相关管理活动", false⟩
def check_86e94c4effaf_2 := route domain_86e94c4effaf_2
theorem rule_86e94c4effaf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_86e94c4effaf_2 p c fact other = .included ↔ territory domain_86e94c4effaf_2 p c ∧
    fact domain_86e94c4effaf_2.subject = .yes ∧ (domain_86e94c4effaf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_86e94c4effaf_2 p c fact other
example : check_86e94c4effaf_2 "湖北省" "宜昌市" (fun _ => .yes) .no = .included := by decide
example : check_86e94c4effaf_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_86e94c4effaf_2 "湖北省" "宜昌市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宜昌市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016909c0687c00c8
原文
第二条　本条例适用于本市行政区域内非物质文化遗产的保护活动以及相关管理工作。
本条例所称非物质文化遗产，是指各族人民世代相传并视为其文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所。包括：
（一）传统口头文学以及作为其载体的语言；
（二）传统美术、书法、音乐、舞蹈、戏剧、曲艺和杂技；
（三）传统技艺、医药和历法；
（四）传统礼仪、节庆等民俗；
（五）传统体育和游艺；
（六）其他非物质文化遗产。
地域和事项 · 「本条例适用于本市行政区域内非物质文化遗产的保护活动以及相关管理工作。」
-/
def domain_66c0ca4d7260_2 : Domain := ⟨"湖北省", "宜昌市", "非物质文化遗产的保护活动以及相关管理工作", false⟩
def check_66c0ca4d7260_2 := route domain_66c0ca4d7260_2
theorem rule_66c0ca4d7260_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_66c0ca4d7260_2 p c fact other = .included ↔ territory domain_66c0ca4d7260_2 p c ∧
    fact domain_66c0ca4d7260_2.subject = .yes ∧ (domain_66c0ca4d7260_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_66c0ca4d7260_2 p c fact other
example : check_66c0ca4d7260_2 "湖北省" "宜昌市" (fun _ => .yes) .no = .included := by decide
example : check_66c0ca4d7260_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_66c0ca4d7260_2 "湖北省" "宜昌市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
