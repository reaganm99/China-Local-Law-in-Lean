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

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文
第二条　本市行政区域内赣南客家围屋的保护与利用，适用本条例。
本条例所称赣南客家围屋，是指历史上赣南居民为聚族而居建设的四面围合、有防御性设施的民居。
地域和事项 · 「本市行政区域内赣南客家围屋的保护与利用，适用本条例。」
-/
def domain_c6344acd3aa4_2 : Domain := ⟨"江西省", "赣州市", "赣南客家围屋的保护与利用", false⟩
def check_c6344acd3aa4_2 := route domain_c6344acd3aa4_2
theorem rule_c6344acd3aa4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c6344acd3aa4_2 p c fact other = .included ↔ territory domain_c6344acd3aa4_2 p c ∧
    fact domain_c6344acd3aa4_2.subject = .yes ∧ (domain_c6344acd3aa4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c6344acd3aa4_2 p c fact other
example : check_c6344acd3aa4_2 "江西省" "赣州市" (fun _ => .yes) .no = .included := by decide
example : check_c6344acd3aa4_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c6344acd3aa4_2 "江西省" "赣州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文
第十二条　申报第二类、第三类赣南客家围屋保护名录，应当提交下列材料：
（一）赣南客家围屋的历史沿革和历史文化艺术等价值的说明；
（二）赣南客家围屋建筑格局和历史风貌的现状；
（三）赣南客家围屋的权属状况；
（四）赣南客家围屋的构成清单、照片、图纸；
（五）县级人民政府文物主管部门的意见。
分项义务 · 「申报第二类、第三类赣南客家围屋保护名录，应当提交下列材料：」
-/
def check_c6344acd3aa4_12 := review .obligation 5
theorem rule_c6344acd3aa4_12 (xs : List Item) :
    check_c6344acd3aa4_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c6344acd3aa4_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c6344acd3aa4_12 (List.replicate 5 .yes) = .clear := by decide
example : check_c6344acd3aa4_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_c6344acd3aa4_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文
第八条　市人民代表大会会议举行前，代表以县（市、区）为单位组成代表团，驻本市的中国人民解放军和武装警察部队的代表共同组成代表团。
代表团全体会议推选代表团团长、副团长。
代表团团长履行下列职责：
（一）召集并主持代表团全体会议；
（二）组织代表团审议议案和有关报告；
（三）反映代表团对议案和有关报告的审议意见；
（四）贯彻主席团会议的决定，传达有关事项；
（五）处理代表团的其他事项。
副团长协助团长工作。
代表团可以分设若干代表小组。代表小组会议推选小组召集人。
分项义务 · 「代表团团长履行下列职责：」
-/
def check_f0f6c9e5c15a_8 := review .obligation 5
theorem rule_f0f6c9e5c15a_8 (xs : List Item) :
    check_f0f6c9e5c15a_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f0f6c9e5c15a_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f0f6c9e5c15a_8 (List.replicate 5 .yes) = .clear := by decide
example : check_f0f6c9e5c15a_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_f0f6c9e5c15a_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文
第十三条　主席团常务主席召集并主持主席团会议。主席团第一次会议由市人民代表大会常务委员会主任或者副主任主持推选主席团常务主席后，由主席团常务主席主持。
主席团常务主席履行下列职责：
（一）对主席团职权范围内的事项向主席团提出建议；
（二）根据会议进展情况，对会议日程安排作出调整；
（三）必要时，召开代表团团长会议，就议案和有关报告的重大问题听取代表团的审议意见，进行讨论，并将讨论的情况和意见建议向主席团报告；就重大的专门性问题，召集代表团推选的代表进行讨论，并将讨论的情况和意见建议向主席团报告；
（四）根据主席团的授权，处理主席团职责范围内的其他事项。
主席团会议讨论重大的专门性问题时，主席团常务主席可以召集有关机关负责人参加会议，汇报情况，回答问题。
分项义务 · 「主席团常务主席履行下列职责：」
-/
def check_f0f6c9e5c15a_13 := review .obligation 4
theorem rule_f0f6c9e5c15a_13 (xs : List Item) :
    check_f0f6c9e5c15a_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_f0f6c9e5c15a_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_f0f6c9e5c15a_13 (List.replicate 4 .yes) = .clear := by decide
example : check_f0f6c9e5c15a_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_f0f6c9e5c15a_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《赣州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1b00d41c57791
原文
第二十四条　重点管理区内的养犬人携带犬只外出时，应当遵守下列规定：
（一）为犬只佩戴犬牌，使用长度1.5米以内的束犬绳（链）牵引，不得解开束犬绳（链），并主动避让行人和车辆；
（二）不得携带犬只乘坐公交车，乘坐出租汽车、网约车时，应当经驾驶人员和同乘人员同意；
（三）乘坐电梯或者进入其他狭小封闭空间时，应当采取为犬只佩戴嘴套、怀抱或者放入犬笼等有效安全措施，约束犬只行为，防止伤害他人；
（四）及时清除犬只排泄的粪便；
（五）法律、法规的其他规定。
分项义务 · 「重点管理区内的养犬人携带犬只外出时，应当遵守下列规定：」
-/
def check_49e04f2055dd_24 := review .obligation 5
theorem rule_49e04f2055dd_24 (xs : List Item) :
    check_49e04f2055dd_24 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_49e04f2055dd_24 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_49e04f2055dd_24 (List.replicate 5 .yes) = .clear := by decide
example : check_49e04f2055dd_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_49e04f2055dd_24 (List.replicate 4 .no) = .wrongCount := by decide

/- 《赣州市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192e16bd4024271
原文
第十三条　向社会提供有偿服务的经营性停车场，经营主体应当遵守下列规定：
（一）在停车场出入口显著位置设置公示牌，公示停车场名称、泊位数量、开放时间、定价方式、收费单位、收费依据、收费范围、收费标准、责任人和联系电话以及监督投诉电话等信息；
（二）加强停车场环境卫生、地面维护保养等管理；
（三）设置明显的车位标志、停泊方向标志、车辆进出引导标志，维护车辆停放和行驶秩序；
（四）加强停车场安全管理，制定并落实突发事件应急预案，做好火警预警处置、防涝等安全防范工作；
（五）按照公示的服务收费标准收费；
（六）法律、法规规定的其他事项。
分项义务 · 「向社会提供有偿服务的经营性停车场，经营主体应当遵守下列规定：」
-/
def check_c3134cfab60c_13 := review .obligation 6
theorem rule_c3134cfab60c_13 (xs : List Item) :
    check_c3134cfab60c_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c3134cfab60c_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c3134cfab60c_13 (List.replicate 6 .yes) = .clear := by decide
example : check_c3134cfab60c_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_c3134cfab60c_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《赣州市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192e16bd4024271
原文
第十六条　机动车停放应当遵守下列规定：
（一）在规定的停车泊位或者区域内，按照规定的停车方向、时段、准停车型停放车辆；
（二）遵守停车场管理制度，服从管理人员指挥；
（三）不得无故占用无障碍停车泊位和新能源汽车充电专用停车位；
（四）因交通管制、突发事件处置、应急抢险等特殊情况需要即时驶离的，应当立即驶离；
（五）按照规定缴纳停车服务费用；
（六）不得占用消防通道、安全出口停车，妨碍其他车辆、行人正常通行；
（七）法律、法规规定的其他情形。
违反前款规定的，由停车场管理者予以劝导；对不听劝导的，可以要求立即驶离或者拒绝提供停车服务。无正当理由拒不缴纳或者逃避缴纳停车费的，停车场经营者可以依法向其催缴。违反道路交通、消防等法律、法规规定的，由相关部门依法处理。
分项义务 · 「机动车停放应当遵守下列规定：」
-/
def check_c3134cfab60c_16 := review .obligation 7
theorem rule_c3134cfab60c_16 (xs : List Item) :
    check_c3134cfab60c_16 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_c3134cfab60c_16 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_c3134cfab60c_16 (List.replicate 7 .yes) = .clear := by decide
example : check_c3134cfab60c_16 (List.replicate 7 .unknown) = .pending := by decide
example : check_c3134cfab60c_16 (List.replicate 6 .no) = .wrongCount := by decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文
第十八条　城市道路、桥梁应当符合下列要求：
（一）路面平整，附属设施完好、整洁；
（二）交通信号灯、标志、标线、护栏、隔离墩、技术监控设备等的设置，符合国家标准和道路交通安全的相关规定。
分项义务 · 「城市道路、桥梁应当符合下列要求：」
-/
def check_cbe634df6daf_18 := review .obligation 2
theorem rule_cbe634df6daf_18 (xs : List Item) :
    check_cbe634df6daf_18 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_cbe634df6daf_18 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_cbe634df6daf_18 (List.replicate 2 .yes) = .clear := by decide
example : check_cbe634df6daf_18 (List.replicate 2 .unknown) = .pending := by decide
example : check_cbe634df6daf_18 (List.replicate 1 .no) = .wrongCount := by decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文
第二十条　经批准占用、挖掘城市道路的，应当遵守下列规定：
（一）按照批准的位置、面积、期限占用或者挖掘；
（二）施工现场设置明显的安全警示标志和防护设施；
（三）占用城市道路期满或者挖掘城市道路后，及时清理现场或者恢复原状。
分项义务 · 「经批准占用、挖掘城市道路的，应当遵守下列规定：」
-/
def check_cbe634df6daf_20 := review .obligation 3
theorem rule_cbe634df6daf_20 (xs : List Item) :
    check_cbe634df6daf_20 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_cbe634df6daf_20 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_cbe634df6daf_20 (List.replicate 3 .yes) = .clear := by decide
example : check_cbe634df6daf_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_cbe634df6daf_20 (List.replicate 2 .no) = .wrongCount := by decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文
第四十四条　在河道、渠道和湖泊管理范围内，不得有下列行为：
（一）违规取土，搭建妨碍行洪的建筑物、构筑物，倾倒垃圾、渣土；
（二）丢弃动物尸体；
（三）种养蔬菜等植物；
（四）从事烧烤、水上餐饮等未经批准的经营活动。
城市江河饮用水取水口上游一千米至下游一百米的水域及其两侧纵深各一百米的陆域范围内，不得从事畜禽养殖、网箱养殖、放牧、旅游、游泳、垂钓、排放污水、停靠机动船舶以及其他可能污染饮用水水体的活动。
分项禁止 · 「在河道、渠道和湖泊管理范围内，不得有下列行为：」
-/
def check_cbe634df6daf_44 := review .prohibition 4
theorem rule_cbe634df6daf_44 (xs : List Item) :
    check_cbe634df6daf_44 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_cbe634df6daf_44 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_cbe634df6daf_44 (List.replicate 4 .no) = .clear := by decide
example : check_cbe634df6daf_44 (List.replicate 4 .unknown) = .pending := by decide
example : check_cbe634df6daf_44 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文
第十九条　运输渣土（含建筑垃圾、余土、流散物体和其他废弃物）、预拌混凝土、预拌砂浆等物体的车辆上道路行驶时，应当遵守下列规定：
（一）按照规定悬挂号牌、保持号牌清晰；
（二）符合限高、限宽、限长和限载的要求；
（三）行驶速度不得超过每小时40公里，路段限速低于每小时40公里的，按照道路实际限速规定行驶；
（四）按照指定的路线和时间通行。
分项义务 · 「运输渣土（含建筑垃圾、余土、流散物体和其他废弃物）、预拌混凝土、预拌砂浆等物体的车辆上道路行驶时，应当遵守下列规定：」
-/
def check_ea365291c51e_19 := review .obligation 4
theorem rule_ea365291c51e_19 (xs : List Item) :
    check_ea365291c51e_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ea365291c51e_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ea365291c51e_19 (List.replicate 4 .yes) = .clear := by decide
example : check_ea365291c51e_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_ea365291c51e_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《赣州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
原文
第二条　本市行政区域内扬尘污染的防治及其监督管理活动，适用本条例。
本条例所称扬尘污染，是指建设工程施工、建（构）筑物拆除、装饰装修、预拌混凝土和预拌砂浆生产、物料装卸运输和堆放、园林绿化、道路和露天公共场所保洁、矿山开采、易产生扬尘的工业企业生产加工等活动以及土地裸露产生的粉尘颗粒物对大气环境造成的污染。
地域和事项 · 「本市行政区域内扬尘污染的防治及其监督管理活动，适用本条例。」
-/
def domain_7c48223a669e_2 : Domain := ⟨"江西省", "赣州市", "扬尘污染的防治及其监督管理活动", false⟩
def check_7c48223a669e_2 := route domain_7c48223a669e_2
theorem rule_7c48223a669e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7c48223a669e_2 p c fact other = .included ↔ territory domain_7c48223a669e_2 p c ∧
    fact domain_7c48223a669e_2.subject = .yes ∧ (domain_7c48223a669e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7c48223a669e_2 p c fact other
example : check_7c48223a669e_2 "江西省" "赣州市" (fun _ => .yes) .no = .included := by decide
example : check_7c48223a669e_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7c48223a669e_2 "江西省" "赣州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文
第二条　本市行政区域内的文明行为促进活动，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规的规定，体现社会主义核心价值观，符合新时代道德建设要求，传承红色基因，弘扬优秀客家文化，维护公序良俗，引领社会风尚，推动社会文明进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进活动，适用本条例。」
-/
def domain_f0eecf66679a_2 : Domain := ⟨"江西省", "赣州市", "的文明行为促进活动", false⟩
def check_f0eecf66679a_2 := route domain_f0eecf66679a_2
theorem rule_f0eecf66679a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f0eecf66679a_2 p c fact other = .included ↔ territory domain_f0eecf66679a_2 p c ∧
    fact domain_f0eecf66679a_2.subject = .yes ∧ (domain_f0eecf66679a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f0eecf66679a_2 p c fact other
example : check_f0eecf66679a_2 "江西省" "赣州市" (fun _ => .yes) .no = .included := by decide
example : check_f0eecf66679a_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f0eecf66679a_2 "江西省" "赣州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文
第二十四条　在城区饲养犬只的，不得有下列行为：
（一）不对犬只进行兽用狂犬病疫苗的免疫接种，未取得动物狂犬病免疫证明；
（二）随意抛弃犬只或者犬只尸体；
（三）携带犬只出户时不束犬绳（链）；
（四）未采取有效措施制止犬吠，影响他人正常生产、生活；
（五）不即时清除犬只在公共场所产生的粪便；
（六）驱使、放任犬只恐吓、伤害他人；
（七）其他法律、法规禁止的行为。
饲养其他宠物，应当遵守相关法律、法规的规定，管理好所养宠物，保持环境卫生，避免干扰他人生活。
分项禁止 · 「在城区饲养犬只的，不得有下列行为：」
-/
def check_f0eecf66679a_24 := review .prohibition 7
theorem rule_f0eecf66679a_24 (xs : List Item) :
    check_f0eecf66679a_24 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_f0eecf66679a_24 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_f0eecf66679a_24 (List.replicate 7 .no) = .clear := by decide
example : check_f0eecf66679a_24 (List.replicate 7 .unknown) = .pending := by decide
example : check_f0eecf66679a_24 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
原文
第二条　在本市行政区域内开展水土保持工作，或者从事可能造成水土流失的自然资源开发利用、生产建设及其他活动，适用本条例。
地域和事项 · 「在本市行政区域内开展水土保持工作，或者从事可能造成水土流失的自然资源开发利用、生产建设及其他活动，适用本条例。」
-/
def domain_184970c0b804_2 : Domain := ⟨"江西省", "赣州市", "开展水土保持工作，或者从事可能造成水土流失的自然资源开发利用、生产建设及其他活动", false⟩
def check_184970c0b804_2 := route domain_184970c0b804_2
theorem rule_184970c0b804_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_184970c0b804_2 p c fact other = .included ↔ territory domain_184970c0b804_2 p c ∧
    fact domain_184970c0b804_2.subject = .yes ∧ (domain_184970c0b804_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_184970c0b804_2 p c fact other
example : check_184970c0b804_2 "江西省" "赣州市" (fun _ => .yes) .no = .included := by decide
example : check_184970c0b804_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_184970c0b804_2 "江西省" "赣州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文
第十六条　燃气经营者应当遵守下列规定：
（一）向燃气用户持续、稳定、安全供应符合国家质量标准的燃气；
（二）建立健全安全生产规章制度，落实安全生产主体责任，对燃气设施定期进行安全检查、运行维护、抢修和更新改造，确保燃气设施安全、正常、稳定运行；
（三）建立健全燃气用户服务档案，公示业务流程、服务承诺、服务项目、收费标准和服务热线等信息，并按照国家燃气服务标准提供服务；
（四）不得限定燃气用户购买其指定单位生产、销售的燃气燃烧器具和相关产品以及服务；
（五）不得倒卖、抵押、出租、出借、转让、涂改燃气经营许可证；
（六）不得向未取得燃气经营许可证的单位或者个人提供用于经营的燃气；
（七）不得超越燃气经营许可证规定的经营区域从事燃气经营；
（八）不得冒用其他经营者名称或者标识从事燃气经营、服务活动；
（九）法律、法规的其他规定。
分项义务 · 「燃气经营者应当遵守下列规定：」
-/
def check_0193af348d4b_16 := review .obligation 9
theorem rule_0193af348d4b_16 (xs : List Item) :
    check_0193af348d4b_16 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_0193af348d4b_16 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_0193af348d4b_16 (List.replicate 9 .yes) = .clear := by decide
example : check_0193af348d4b_16 (List.replicate 9 .unknown) = .pending := by decide
example : check_0193af348d4b_16 (List.replicate 8 .no) = .wrongCount := by decide

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文
第十八条　瓶装燃气经营者除遵守本条例第十六条规定外，还应当遵守下列规定：
（一）向燃气用户供应燃气应当使用自有气瓶，自有气瓶应当有清晰的燃气经营者名称标识和警示标签；
（二）存放气瓶的场所应当符合安全要求；
（三）充装前按规定抽取残液，对充装后的气瓶进行角阀密封，并粘贴合格标签；
（四）充装燃气重量不得超出国家规定的允许误差范围；
（五）配备或者委托取得危险货物运输许可并符合安全运输要求的车辆运输装有燃气的气瓶；
（六）为送气服务人员统一配备标有燃气经营者标识的服装；
（七）在充装前应当对气瓶进行检查，不得为报废、非法制造、改装、超过使用期限的气瓶，未按照规定期限检验的气瓶，或者有其他不合格情况的气瓶充装燃气；
（八）不得用槽车等移动式压力容器直接向气瓶充装燃气或者用气瓶相互倒灌燃气；
（九）不得销售未经许可的充装单位充装的瓶装燃气或者销售充装单位擅自为非自有气瓶充装的瓶装燃气；
（十）法律、法规的其他规定。
分项义务 · 「瓶装燃气经营者除遵守本条例第十六条规定外，还应当遵守下列规定：」
-/
def check_0193af348d4b_18 := review .obligation 10
theorem rule_0193af348d4b_18 (xs : List Item) :
    check_0193af348d4b_18 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_0193af348d4b_18 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_0193af348d4b_18 (List.replicate 10 .yes) = .clear := by decide
example : check_0193af348d4b_18 (List.replicate 10 .unknown) = .pending := by decide
example : check_0193af348d4b_18 (List.replicate 9 .no) = .wrongCount := by decide

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文
第二十二条　燃气用户应当遵守下列规定：
（一）配合燃气经营者进行安全检查、抢修、维修、抄表与更换计量装置等业务活动；
（二）使用符合国家标准并与当地燃气种类相适应的燃气燃烧器具，及时更换使用年限已届满的燃气燃烧器具、连接管等；
（三）不得盗用燃气；
（四）不得自行安装、改装、拆除、迁移户内管道燃气设施和燃气计量装置；
（五）不得将管道燃气设施砌入墙体或者采取其他可能影响管道燃气设施安全的方式遮盖、隐蔽管道燃气设施；
（六）初装管道燃气用户未经燃气经营者验收合格不得自行开通点火；
（七）不得在有管道燃气设施的房间内存放易燃、易爆物品；
（八）不得加热、摔砸、倒卧、曝晒气瓶；
（九）不得倾倒燃气残液；
（十）不得使用明火检查泄漏；
（十一）法律、法规的其他规定。
鼓励燃气用户使用金属波纹管等防损、抗老化输气软管连接燃气燃烧器具。
非居民用户应当落实燃气安全管理制度，并设置专门安全管理人员、操作人员负责燃气设施日常安全管理；安全管理人员、操作人员应当接受安全生产教育和培训。
分项义务 · 「燃气用户应当遵守下列规定：」
-/
def check_0193af348d4b_22 := review .obligation 11
theorem rule_0193af348d4b_22 (xs : List Item) :
    check_0193af348d4b_22 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_0193af348d4b_22 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_0193af348d4b_22 (List.replicate 11 .yes) = .clear := by decide
example : check_0193af348d4b_22 (List.replicate 11 .unknown) = .pending := by decide
example : check_0193af348d4b_22 (List.replicate 10 .no) = .wrongCount := by decide

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文
第二十三条　宾馆、餐饮等服务行业用户使用燃气的，除遵守本条例第二十二条的规定之外，还应当遵守下列规定：
（一）定期进行燃气安全检查，做好检查记录，并制定燃气安全应急处置方案；
（二）安装燃气泄漏报警装置，配合燃气经营者定期检查，确保燃气泄漏报警装置有效；
（三）按国家法律、法规和消防技术标准配备消防器材并做好维护；
（四）不得在地下室、人员密集场所的用餐区、市政燃气管网覆盖范围内营业面积三百平方米以上餐饮场所的厨房以及其他不具备安全条件的场所使用瓶装燃气。
分项义务 · 「宾馆、餐饮等服务行业用户使用燃气的，除遵守本条例第二十二条的规定之外，还应当遵守下列规定：」
-/
def check_0193af348d4b_23 := review .obligation 4
theorem rule_0193af348d4b_23 (xs : List Item) :
    check_0193af348d4b_23 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0193af348d4b_23 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0193af348d4b_23 (List.replicate 4 .yes) = .clear := by decide
example : check_0193af348d4b_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_0193af348d4b_23 (List.replicate 3 .no) = .wrongCount := by decide

/- 《赣州市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a38315d914e2f
原文
第四条　市、县（市、区）人民政府应当加强对献血工作的领导，统一规划、组织、协调有关单位共同做好献血工作，推动献血事业健康发展，并履行下列职责：
（一）完善采供血服务体系；
（二）组织开展献血宣传教育；
（三）将献血工作经费纳入本级财政预算；
（四）按照国家和省有关规定，将献血工作开展情况纳入精神文明建设、卫生（健康）城镇创建等的内容；
（五）对参加献血的个人以及在献血工作中做出显著成绩的单位和个人，按照国家和省有关规定，给予表彰奖励；
（六）法律、法规规定的其他职责。
市、县（市、区）人民政府应当建立健全献血工作协调机制，定期召集由卫生健康、自然资源、发展改革、财政、公安、城市管理、市场监督管理、教育、文化广电旅游、交通运输、医疗保障等部门参加的联席会议，协调解决献血工作中的重大问题。
赣州经济技术开发区管理委员会、赣州蓉江新区管理委员会按照市人民政府赋予的管理权限，负责本辖区内献血管理工作。
乡镇人民政府、街道办事处应当做好本辖区内献血宣传、动员、组织、协调等相关工作，指导村（居）民委员会协助做好献血工作。
分项义务 · 「市、县（市、区）人民政府应当加强对献血工作的领导，统一规划、组织、协调有关单位共同做好献血工作，推动献血事业健康发展，并履行下列职责：」
-/
def check_393ad164f86e_4 := review .obligation 6
theorem rule_393ad164f86e_4 (xs : List Item) :
    check_393ad164f86e_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_393ad164f86e_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_393ad164f86e_4 (List.replicate 6 .yes) = .clear := by decide
example : check_393ad164f86e_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_393ad164f86e_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《赣州市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a38315d914e2f
原文
第七条　赣州市中心血站（以下简称血站）是本市行政区域内依法设立、不以营利为目的的公益性卫生机构，负责献血者招募以及血液采集、检测、制备、储存、调剂、供应和血液安全等工作，并履行下列职责：
（一）按照国家规定的技术规范和标准，对献血者进行健康检查和血液采集，为献血者提供安全、卫生、便利的条件和良好的服务；
（二）建立采供血信息公开制度，向社会公布执业许可、献血点设置、服务热线、献血流程、用血费用减免办理指南、献血奖励和优待政策等信息，为公众提供献血预约、信息查询、服务咨询、临床用血费用减免等服务；
（三）建立献血者信息反馈、回访制度，对献血后经检测血液不合格的，及时向献血者告知检测情况；
（四）建立稀有血型和常规血型献血者信息数据库；
（五）对献血者个人信息予以保护；
（六）法律、法规规定的其他职责。
分项义务 · 「赣州市中心血站（以下简称血站）是本市行政区域内依法设立、不以营利为目的的公益性卫生机构，负责献血者招募以及血液采集、检测、制备、储存、调剂、供应和血液安全等工作，并履行下列职责：」
-/
def check_393ad164f86e_7 := review .obligation 6
theorem rule_393ad164f86e_7 (xs : List Item) :
    check_393ad164f86e_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_393ad164f86e_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_393ad164f86e_7 (List.replicate 6 .yes) = .clear := by decide
example : check_393ad164f86e_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_393ad164f86e_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文
第二条　本市行政区域内开展矛盾纠纷化解工作和有关活动，适用本条例。
地域和事项 · 「本市行政区域内开展矛盾纠纷化解工作和有关活动，适用本条例。」
-/
def domain_12aaa2da370d_2 : Domain := ⟨"江西省", "赣州市", "开展矛盾纠纷化解工作和有关活动", false⟩
def check_12aaa2da370d_2 := route domain_12aaa2da370d_2
theorem rule_12aaa2da370d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_12aaa2da370d_2 p c fact other = .included ↔ territory domain_12aaa2da370d_2 p c ∧
    fact domain_12aaa2da370d_2.subject = .yes ∧ (domain_12aaa2da370d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_12aaa2da370d_2 p c fact other
example : check_12aaa2da370d_2 "江西省" "赣州市" (fun _ => .yes) .no = .included := by decide
example : check_12aaa2da370d_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_12aaa2da370d_2 "江西省" "赣州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《赣州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2e3e016e3b20
原文
第二条　本市行政区域内的科学研究、技术创新、科学技术成果转化推广应用以及相关服务保障等活动，适用本条例。
地域和事项 · 「本市行政区域内的科学研究、技术创新、科学技术成果转化推广应用以及相关服务保障等活动，适用本条例。」
-/
def domain_ebc53005dcdc_2 : Domain := ⟨"江西省", "赣州市", "的科学研究、技术创新、科学技术成果转化推广应用以及相关服务保障等活动", false⟩
def check_ebc53005dcdc_2 := route domain_ebc53005dcdc_2
theorem rule_ebc53005dcdc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ebc53005dcdc_2 p c fact other = .included ↔ territory domain_ebc53005dcdc_2 p c ∧
    fact domain_ebc53005dcdc_2.subject = .yes ∧ (domain_ebc53005dcdc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ebc53005dcdc_2 p c fact other
example : check_ebc53005dcdc_2 "江西省" "赣州市" (fun _ => .yes) .no = .included := by decide
example : check_ebc53005dcdc_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ebc53005dcdc_2 "江西省" "赣州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文
第二条　本条例适用于本市行政区域内饮用水水源保护和监督管理活动。
本条例所称饮用水水源，是指通过输水管网送到用户，供水人口大于一千人的地表水取水水源，包括在用、备用、应急、规划饮用水水源。
地域和事项 · 「本条例适用于本市行政区域内饮用水水源保护和监督管理活动。」
-/
def domain_a65a7667c67c_2 : Domain := ⟨"江西省", "赣州市", "饮用水水源保护和监督管理活动", false⟩
def check_a65a7667c67c_2 := route domain_a65a7667c67c_2
theorem rule_a65a7667c67c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a65a7667c67c_2 p c fact other = .included ↔ territory domain_a65a7667c67c_2 p c ∧
    fact domain_a65a7667c67c_2.subject = .yes ∧ (domain_a65a7667c67c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a65a7667c67c_2 p c fact other
example : check_a65a7667c67c_2 "江西省" "赣州市" (fun _ => .yes) .no = .included := by decide
example : check_a65a7667c67c_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a65a7667c67c_2 "江西省" "赣州市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
