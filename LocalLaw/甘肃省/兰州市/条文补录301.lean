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

/- 《兰州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4f5888614b1
原文
第九条　教育行政主管部门应当加强学校安全管理工作，履行下列职责：
（一）将学校安全工作纳入学校目标管理，建立事故预防制度和学校安全工作考核监督机制；
（二）制定事故处理应急预案，落实学校安全防范工作责任制；
（三）指导学校开展学生安全教育工作，建立教职员工安全培训制度，组织、指导教职员工进行安全知识培训；
（四）定期组织对学校的校舍、场地和其他公共设施，以及学校提供给学生使用的学具、教育教学和其他生活设施设备的安全检查；
（五）指导学校制定突发事件应急预案，指导和监督学校建立健全并落实预防事故的制度和措施，协调事故纠纷的应急处置；
（六）指导和监督学校建立健全校车安全管理制度，落实校车安全管理责任；
（七）指导和监督学校落实安全管理的机构、人员和经费等工作；
（八）协同其他相关部门共同做好学校安全管理工作；
（九）法律、法规规定的其他职责。
分项义务 · 「教育行政主管部门应当加强学校安全管理工作，履行下列职责：」
-/
def check_96a78d067c72_9 := review .obligation 9
theorem rule_96a78d067c72_9 (xs : List Item) :
    check_96a78d067c72_9 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_96a78d067c72_9 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_96a78d067c72_9 (List.replicate 9 .yes) = .clear := by decide
example : check_96a78d067c72_9 (List.replicate 9 .unknown) = .pending := by decide
example : check_96a78d067c72_9 (List.replicate 8 .no) = .wrongCount := by decide

/- 《兰州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4f5888614b1
原文
第十条　公安机关应当履行下列职责：
（一）指导和监督学校做好内部安全保卫工作，构建校园内部治安防控网络；
（二）加强学校及其周边地区的治安工作，加强对校园警务室的监督、检查、指导，及时制止和依法查处扰乱学校秩序、侵害学生人身财产安全的违法犯罪行为；
（三）加强学校及其周边道路的交通安全管理，禁止在校门前及两侧可通行距离五十米范围内设立经营性停车场（位），依法完善校园周边道路安全交通设施和标识；
（四）加强对校车运行情况的监督检查，依法查处校车道路交通安全违法行为；
（五）协助学校开展治安、禁毒、法制和交通安全知识宣传教育；
（六）法律、法规规定的其他职责。
分项义务 · 「公安机关应当履行下列职责：」
-/
def check_96a78d067c72_10 := review .obligation 6
theorem rule_96a78d067c72_10 (xs : List Item) :
    check_96a78d067c72_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_96a78d067c72_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_96a78d067c72_10 (List.replicate 6 .yes) = .clear := by decide
example : check_96a78d067c72_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_96a78d067c72_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《兰州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4f5888614b1
原文
第十八条　学校教职员工在教育教学活动中应当履行下列职责：
（一）遵守法律法规、规章和学校制度，恪守职业道德，履行岗位职责；
（二）尊重学生人格，不得对学生实施侮辱、歧视、殴打、体罚、变相体罚或者其他人身侵害；
（三）发现学生行为具有危险性或者学生遭受侵害时，应当及时进行告诫、制止、保护，并及时报告学校或者有关部门；
（四）在教育教学活动中发现学生生理、心理有异常的，应当及时处理；
（五）在工作岗位上遇到紧急情况时，应当及时采取必要措施优先保护学生人身安全，不得擅离职守。
分项义务 · 「学校教职员工在教育教学活动中应当履行下列职责：」
-/
def check_96a78d067c72_18 := review .obligation 5
theorem rule_96a78d067c72_18 (xs : List Item) :
    check_96a78d067c72_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_96a78d067c72_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_96a78d067c72_18 (List.replicate 5 .yes) = .clear := by decide
example : check_96a78d067c72_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_96a78d067c72_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《兰州市什川古梨树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a
原文
第七条　古梨树保护管理机构履行下列职责：
（一）组织实施古梨树保护、管理和利用专项规划；
（二）监督和指导养护责任主体对古梨树的养护，每个自然年度将树龄达到八十年以上的古梨树纳入保护范围，将树龄达到五十年以上的梨树予以登记和管理；
（三）负责古梨树日常巡查工作，发现问题及时妥善处理；
（四）查处破坏古梨树及其生长环境、保护设施的违法行为；
（五）负责古梨树病虫害的监测与防治；
（六）负责监督古梨树防火工作；
（七）负责古梨树资源的调查摸底、登记造册和定期监测，编制检测报告；
（八）开展“天把式”等专门技术人才培养、古法种植传承以及现代科技养护为内容的古梨树保护、管理和利用的相关技术培训；
（九）市、县人民政府规定的其他职责。
本条所称“天把式”，是指在梨园里架起云梯，登上云梯根据不同农时进行修剪、传粉、吊枝、采摘果实等的专门技术人才。
分项义务 · 「古梨树保护管理机构履行下列职责：」
-/
def check_452a65d7b3fd_7 := review .obligation 9
theorem rule_452a65d7b3fd_7 (xs : List Item) :
    check_452a65d7b3fd_7 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_452a65d7b3fd_7 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_452a65d7b3fd_7 (List.replicate 9 .yes) = .clear := by decide
example : check_452a65d7b3fd_7 (List.replicate 9 .unknown) = .pending := by decide
example : check_452a65d7b3fd_7 (List.replicate 8 .no) = .wrongCount := by decide

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文
第二条　本市行政区域内城乡供用水及其监督管理等活动，适用本条例。
地域和事项 · 「本市行政区域内城乡供用水及其监督管理等活动，适用本条例。」
-/
def domain_e6bc8387b3b0_2 : Domain := ⟨"甘肃省", "兰州市", "城乡供用水及其监督管理等活动", false⟩
def check_e6bc8387b3b0_2 := route domain_e6bc8387b3b0_2
theorem rule_e6bc8387b3b0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e6bc8387b3b0_2 p c fact other = .included ↔ territory domain_e6bc8387b3b0_2 p c ∧
    fact domain_e6bc8387b3b0_2.subject = .yes ∧ (domain_e6bc8387b3b0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e6bc8387b3b0_2 p c fact other
example : check_e6bc8387b3b0_2 "甘肃省" "兰州市" (fun _ => .yes) .no = .included := by decide
example : check_e6bc8387b3b0_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e6bc8387b3b0_2 "甘肃省" "兰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文
第二条　本市行政区域内供热规划、建设、经营、管理和用热活动，适用本条例。
地域和事项 · 「本市行政区域内供热规划、建设、经营、管理和用热活动，适用本条例。」
-/
def domain_196f303b1151_2 : Domain := ⟨"甘肃省", "兰州市", "供热规划、建设、经营、管理和用热活动", false⟩
def check_196f303b1151_2 := route domain_196f303b1151_2
theorem rule_196f303b1151_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_196f303b1151_2 p c fact other = .included ↔ territory domain_196f303b1151_2 p c ∧
    fact domain_196f303b1151_2.subject = .yes ∧ (domain_196f303b1151_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_196f303b1151_2 p c fact other
example : check_196f303b1151_2 "甘肃省" "兰州市" (fun _ => .yes) .no = .included := by decide
example : check_196f303b1151_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_196f303b1151_2 "甘肃省" "兰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《兰州市保障重点工程建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed16e62cd7
原文
第二条　本规定适用于本市行政区域内重点工程建设的保障工作。
地域和事项 · 「本规定适用于本市行政区域内重点工程建设的保障工作。」
-/
def domain_c5bd880177c3_2 : Domain := ⟨"甘肃省", "兰州市", "重点工程建设的保障工作", false⟩
def check_c5bd880177c3_2 := route domain_c5bd880177c3_2
theorem rule_c5bd880177c3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c5bd880177c3_2 p c fact other = .included ↔ territory domain_c5bd880177c3_2 p c ∧
    fact domain_c5bd880177c3_2.subject = .yes ∧ (domain_c5bd880177c3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c5bd880177c3_2 p c fact other
example : check_c5bd880177c3_2 "甘肃省" "兰州市" (fun _ => .yes) .no = .included := by decide
example : check_c5bd880177c3_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c5bd880177c3_2 "甘肃省" "兰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《兰州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4ea110935b0
原文
第十一条　限制吸烟场所设置的固定吸烟室或者划定的固定吸烟区，应当遵守下列规定：
（一）符合消防安全要求；
（二）设置有关吸烟设施和明显标识；
（三）与禁止吸烟场所有效分隔，并安装单独的通风、排风设施；
（四）远离人员密集区域和行人必经通道。
分项义务 · 「限制吸烟场所设置的固定吸烟室或者划定的固定吸烟区，应当遵守下列规定：」
-/
def check_0910a5af7287_11 := review .obligation 4
theorem rule_0910a5af7287_11 (xs : List Item) :
    check_0910a5af7287_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0910a5af7287_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0910a5af7287_11 (List.replicate 4 .yes) = .clear := by decide
example : check_0910a5af7287_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_0910a5af7287_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
原文
第十一条　公安机关履行下列职责：
（一）办理养犬登记和年审；
（二）建立养犬管理和服务的电子信息系统，做到相关部门之间信息共享，为公众提供养犬信息服务；
（三）负责禁养犬的处理、没收，巡查、处理违法养犬行为；
（四）查处犬只扰民、伤人引起的治安案件；
（五）捕杀狂犬；
（六）受理和处理违法养犬行为的举报、投诉；
（七）其他依法应当履行的职责。
分项义务 · 「公安机关履行下列职责：」
-/
def check_f2baaa8d7e87_11 := review .obligation 7
theorem rule_f2baaa8d7e87_11 (xs : List Item) :
    check_f2baaa8d7e87_11 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_f2baaa8d7e87_11 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_f2baaa8d7e87_11 (List.replicate 7 .yes) = .clear := by decide
example : check_f2baaa8d7e87_11 (List.replicate 7 .unknown) = .pending := by decide
example : check_f2baaa8d7e87_11 (List.replicate 6 .no) = .wrongCount := by decide

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
原文
第十三条　畜牧兽医部门履行下列职责：
（一）负责犬只免疫和犬只电子标识的植入，建立犬只免疫档案；
（二）建立犬只疫情监测网络，对狂犬病等人畜共患病进行预防和控制；
（三）确定禁养犬的种类；
（四）对犬只养殖、诊疗等活动监督管理；
（五）按照方便群众的原则合理设置犬只免疫点；
（六）其他依法应当履行的职责。
分项义务 · 「畜牧兽医部门履行下列职责：」
-/
def check_f2baaa8d7e87_13 := review .obligation 6
theorem rule_f2baaa8d7e87_13 (xs : List Item) :
    check_f2baaa8d7e87_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f2baaa8d7e87_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f2baaa8d7e87_13 (List.replicate 6 .yes) = .clear := by decide
example : check_f2baaa8d7e87_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_f2baaa8d7e87_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
原文
第二十一条　个人在办理犬只登记时应当提供下列材料：
（一）养犬人的身份证；
（二）房产证明或者房屋租赁证明；
（三）犬只的狂犬病等免疫和电子标识植入证明。
分项义务 · 「个人在办理犬只登记时应当提供下列材料：」
-/
def check_f2baaa8d7e87_21 := review .obligation 3
theorem rule_f2baaa8d7e87_21 (xs : List Item) :
    check_f2baaa8d7e87_21 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_f2baaa8d7e87_21 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_f2baaa8d7e87_21 (List.replicate 3 .yes) = .clear := by decide
example : check_f2baaa8d7e87_21 (List.replicate 3 .unknown) = .pending := by decide
example : check_f2baaa8d7e87_21 (List.replicate 2 .no) = .wrongCount := by decide

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
原文
第二十二条　单位确需饲养犬只的，在办理犬只登记时应当提供下列材料：
（一）单位主体资格证明，法定代表人或者负责人的身份证明；
（二）看管犬只的专门人员的身份证明；
（三）独立场所及犬笼、犬舍、围墙等封闭圈养设施等的相关证明；
（四）犬只免疫证明和电子标识植入证明；
（五）安全养犬制度。
分项义务 · 「单位确需饲养犬只的，在办理犬只登记时应当提供下列材料：」
-/
def check_f2baaa8d7e87_22 := review .obligation 5
theorem rule_f2baaa8d7e87_22 (xs : List Item) :
    check_f2baaa8d7e87_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f2baaa8d7e87_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f2baaa8d7e87_22 (List.replicate 5 .yes) = .clear := by decide
example : check_f2baaa8d7e87_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_f2baaa8d7e87_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
原文
第三十条　携犬外出时，在严格管理区应当遵守下列规定：
（一）不得由未成年人单独携带犬只；
（二）用犬绳牵领犬只，小型犬应当用长度为一点五米以下的犬绳；大中型犬应当用长度为一米以下的犬绳，并为犬只佩戴嘴套；
（三）在楼道、电梯及其他拥挤场合，应当采取怀抱犬只或者收紧犬绳、贴身携带犬只、为犬只佩戴嘴套等预防犬只伤人的措施；
（四）注意避让行人尤其是老年人、残疾人、孕妇和儿童；
（五）携带清洁用具，即时清理犬只排泄的粪便；
（六）有效制止犬只持续吠叫、追咬等攻击行人的行为；
（七）单位饲养的犬只应当拴养或圈养，因免疫、诊疗等原因需要离开饲养场所的，应当将其装入犬笼；
（八）不得乘坐除出租汽车以外的公共交通工具；乘坐出租汽车的，应当征得驾驶人员同意，可以携带体重不超过10千克、身高40厘米以下的小型犬，并为犬只佩戴嘴套，或者将犬只装入犬袋、犬笼，或者怀抱。
分项义务 · 「携犬外出时，在严格管理区应当遵守下列规定：」
-/
def check_f2baaa8d7e87_30 := review .obligation 8
theorem rule_f2baaa8d7e87_30 (xs : List Item) :
    check_f2baaa8d7e87_30 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_f2baaa8d7e87_30 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_f2baaa8d7e87_30 (List.replicate 8 .yes) = .clear := by decide
example : check_f2baaa8d7e87_30 (List.replicate 8 .unknown) = .pending := by decide
example : check_f2baaa8d7e87_30 (List.replicate 7 .no) = .wrongCount := by decide

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文
第二条　本市行政区域内养老服务及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内养老服务及其监督管理活动，适用本条例。」
-/
def domain_e0f019f0edb5_2 : Domain := ⟨"甘肃省", "兰州市", "养老服务及其监督管理活动", false⟩
def check_e0f019f0edb5_2 := route domain_e0f019f0edb5_2
theorem rule_e0f019f0edb5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e0f019f0edb5_2 p c fact other = .included ↔ territory domain_e0f019f0edb5_2 p c ∧
    fact domain_e0f019f0edb5_2.subject = .yes ∧ (domain_e0f019f0edb5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e0f019f0edb5_2 p c fact other
example : check_e0f019f0edb5_2 "甘肃省" "兰州市" (fun _ => .yes) .no = .included := by decide
example : check_e0f019f0edb5_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e0f019f0edb5_2 "甘肃省" "兰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文
第三条　市人民代表大会及其常务委员会的立法应当遵循下列原则：
（一）坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，贯彻党的路线方针政策；
（二）坚持以经济建设为中心，坚持改革开放，贯彻新发展理念；
（三）坚持符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，维护社会主义法制的统一、尊严、权威；
（四）坚持以人民为中心的发展思想，坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义；坚持体现人民意志，发扬社会主义民主，坚持立法公开，保障人民通过多种途径参与立法活动；
（五）坚持倡导和弘扬社会主义核心价值观，铸牢中华民族共同体意识，推动社会主义精神文明建设；
（六）坚持有特色、可操作，适应经济社会发展和全面深化改革的要求，结合本市实际，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任；
（七）坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在本行政区域治理体系和治理能力现代化中的重要作用。
分项义务 · 「市人民代表大会及其常务委员会的立法应当遵循下列原则：」
-/
def check_e40e3e9871ba_3 := review .obligation 7
theorem rule_e40e3e9871ba_3 (xs : List Item) :
    check_e40e3e9871ba_3 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_e40e3e9871ba_3 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_e40e3e9871ba_3 (List.replicate 7 .yes) = .clear := by decide
example : check_e40e3e9871ba_3 (List.replicate 7 .unknown) = .pending := by decide
example : check_e40e3e9871ba_3 (List.replicate 6 .no) = .wrongCount := by decide

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文
第二条　本条例适用于本市行政区域内城乡规划的制定、修改、实施、监督检查。
地域和事项 · 「本条例适用于本市行政区域内城乡规划的制定、修改、实施、监督检查。」
-/
def domain_63e4f5ba690c_2 : Domain := ⟨"甘肃省", "兰州市", "城乡规划的制定、修改、实施、监督检查", false⟩
def check_63e4f5ba690c_2 := route domain_63e4f5ba690c_2
theorem rule_63e4f5ba690c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_63e4f5ba690c_2 p c fact other = .included ↔ territory domain_63e4f5ba690c_2 p c ∧
    fact domain_63e4f5ba690c_2.subject = .yes ∧ (domain_63e4f5ba690c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_63e4f5ba690c_2 p c fact other
example : check_63e4f5ba690c_2 "甘肃省" "兰州市" (fun _ => .yes) .no = .included := by decide
example : check_63e4f5ba690c_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_63e4f5ba690c_2 "甘肃省" "兰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文
第二十五条　经批准后的控制性详细规划、基础设施或公共服务设施专项规划有下列情形之一，可以依法定程序修改：
（一）新编制的总体规划或者修改的总体规划对规划地段有新要求的；
（二）规划地段内出现新的利害关系，需要修改规划解决的；
（三）基础设施或者公共服务设施供给方式发生重大变化的；
（四）经评估确需修改规划的。
修改控制性详细规划、基础设施或者公共服务设施专项规划，组织编制机关应当征求规划地段内利害关系人的意见，并向原批准机关提出专题报告，经同意后方可编制修改方案。
列举情形之一 · 「经批准后的控制性详细规划、基础设施或公共服务设施专项规划有下列情形之一，可以依法定程序修改：」
-/
def check_63e4f5ba690c_25 := review .alternative 4
theorem rule_63e4f5ba690c_25 (xs : List Item) :
    check_63e4f5ba690c_25 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_63e4f5ba690c_25 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_63e4f5ba690c_25 (List.replicate 4 .no) = .clear := by decide
example : check_63e4f5ba690c_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_63e4f5ba690c_25 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文
第六十六条　本市建立城乡规划制定和实施诚信档案制度。
建设单位、规划编制单位、工程设计单位、施工单位、监理单位等有下列情形之一的，由有关部门纳入诚信档案不良记录：
（一）建设单位隐瞒真实情况、提供虚假材料或者以其他非法手段申请规划许可或者建设工程规划竣工验收合格书的；
（二）规划编制单位未按照法律法规有关规划规程规范的规定，编制规划的；
（三）设计单位超越资质进行设计或者未按照规划条件、建设工程规划设计要求设计的；
（四）勘测、建筑设计单位提供虚假勘测、建筑设计成果的；
（五）施工单位对未取得建设工程规划许可证的建设项目施工或者未按照建设工程规划许可证施工的；
（六）监理单位对未按照建设工程规划许可证施工或者未按照规划设计图纸施工的，没有履行或者没有完全履行监理职责的。
对违法建设形成，上述各单位应在其各自职责范围内承担相应的法律责任。
列举情形之一 · 「建设单位、规划编制单位、工程设计单位、施工单位、监理单位等有下列情形之一的，由有关部门纳入诚信档案不良记录：」
-/
def check_63e4f5ba690c_66 := review .alternative 6
theorem rule_63e4f5ba690c_66 (xs : List Item) :
    check_63e4f5ba690c_66 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_63e4f5ba690c_66 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_63e4f5ba690c_66 (List.replicate 6 .no) = .clear := by decide
example : check_63e4f5ba690c_66 (List.replicate 6 .unknown) = .pending := by decide
example : check_63e4f5ba690c_66 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文
第二条　本条例适用于本市行政区域内公共汽车客运的规划、建设、运营、服务以及监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内公共汽车客运的规划、建设、运营、服务以及监督管理等活动。」
-/
def domain_22902c37acd9_2 : Domain := ⟨"甘肃省", "兰州市", "公共汽车客运的规划、建设、运营、服务以及监督管理等活动", false⟩
def check_22902c37acd9_2 := route domain_22902c37acd9_2
theorem rule_22902c37acd9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_22902c37acd9_2 p c fact other = .included ↔ territory domain_22902c37acd9_2 p c ∧
    fact domain_22902c37acd9_2.subject = .yes ∧ (domain_22902c37acd9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_22902c37acd9_2 p c fact other
example : check_22902c37acd9_2 "甘肃省" "兰州市" (fun _ => .yes) .no = .included := by decide
example : check_22902c37acd9_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_22902c37acd9_2 "甘肃省" "兰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文
第二十九条　经营者应当遵守下列规定：
（一）执行行业标准、规范，保证服务质量；
（二）按照核定的线路、站点、车次和时间运营；
（三）按照核准的收费标准收费，提供有效的报销票证，执行乘车费用优惠的相关规定；
（四）按照国家和地方标准设置运营线路标识、标牌和中英文双语服务设施；
（五）定期对客运车辆进行维护和检测，保持车辆技术、性能符合运营安全、环保、节能标准；
（六）按照法律法规规定投保相应的险种；
（七）定期组织对从业人员进行有关法律法规、职业道德、岗位职责、操作规程、服务规范和安全应急知识的培训；
（八）遇有抢险救灾、突发性事件以及重大活动等情况时，服从当地政府的统一调度和指挥。
分项义务 · 「经营者应当遵守下列规定：」
-/
def check_22902c37acd9_29 := review .obligation 8
theorem rule_22902c37acd9_29 (xs : List Item) :
    check_22902c37acd9_29 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_22902c37acd9_29 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_22902c37acd9_29 (List.replicate 8 .yes) = .clear := by decide
example : check_22902c37acd9_29 (List.replicate 8 .unknown) = .pending := by decide
example : check_22902c37acd9_29 (List.replicate 7 .no) = .wrongCount := by decide

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文
第三十二条　公共汽车客运驾驶员应当具备下列条件：
（一）取得符合准驾车型的《机动车驾驶证》，且实习期已满；
（二）最近连续三个记分周期内没有记满12分的交通违法记录；
（三）身心健康，无职业禁忌症；
（四）无交通肇事犯罪、危险驾驶犯罪记录，无饮酒后驾驶记录；
（五）法律、法规规定的其他条件。
公共汽车客运驾驶员应当接受公共汽车客运经营者或者有资质的专业培训机构组织的培训和考试，考试合格后方可上岗。
公共汽车客运经营者应当将公共汽车客运驾驶员的培训考试情况及时报道路运输管理机构备案。
分项义务 · 「公共汽车客运驾驶员应当具备下列条件：」
-/
def check_22902c37acd9_32 := review .obligation 5
theorem rule_22902c37acd9_32 (xs : List Item) :
    check_22902c37acd9_32 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_22902c37acd9_32 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_22902c37acd9_32 (List.replicate 5 .yes) = .clear := by decide
example : check_22902c37acd9_32 (List.replicate 5 .unknown) = .pending := by decide
example : check_22902c37acd9_32 (List.replicate 4 .no) = .wrongCount := by decide

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文
第二条　本市行政区域内的城市安全发展工作及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内的城市安全发展工作及其监督管理活动，适用本条例。」
-/
def domain_8329ec8dcfcf_2 : Domain := ⟨"甘肃省", "兰州市", "的城市安全发展工作及其监督管理活动", false⟩
def check_8329ec8dcfcf_2 := route domain_8329ec8dcfcf_2
theorem rule_8329ec8dcfcf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8329ec8dcfcf_2 p c fact other = .included ↔ territory domain_8329ec8dcfcf_2 p c ∧
    fact domain_8329ec8dcfcf_2.subject = .yes ∧ (domain_8329ec8dcfcf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8329ec8dcfcf_2 p c fact other
example : check_8329ec8dcfcf_2 "甘肃省" "兰州市" (fun _ => .yes) .no = .included := by decide
example : check_8329ec8dcfcf_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8329ec8dcfcf_2 "甘肃省" "兰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文
第二条　本条例适用于本市行政区域内客运出租汽车的经营服务及其监督管理活动。
本条例所称客运出租汽车包括巡游出租汽车（以下简称巡游车）和网络预约出租汽车（以下简称网约车）。
地域和事项 · 「本条例适用于本市行政区域内客运出租汽车的经营服务及其监督管理活动。」
-/
def domain_b5f79c8eeb78_2 : Domain := ⟨"甘肃省", "兰州市", "客运出租汽车的经营服务及其监督管理活动", false⟩
def check_b5f79c8eeb78_2 := route domain_b5f79c8eeb78_2
theorem rule_b5f79c8eeb78_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b5f79c8eeb78_2 p c fact other = .included ↔ territory domain_b5f79c8eeb78_2 p c ∧
    fact domain_b5f79c8eeb78_2.subject = .yes ∧ (domain_b5f79c8eeb78_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b5f79c8eeb78_2 p c fact other
example : check_b5f79c8eeb78_2 "甘肃省" "兰州市" (fun _ => .yes) .no = .included := by decide
example : check_b5f79c8eeb78_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b5f79c8eeb78_2 "甘肃省" "兰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文
第十二条　从事巡游车经营的车辆，应当符合下列条件：
（一）在本市注册登记的七座及七座以下乘用车（微型面包车除外），车辆登记使用性质为“出租客运”；
（二）符合安全和环保等质量标准，有关参数、性能、要求符合交通运输主管部门的规定；
（三）安装符合规定的计程计价设备、配备具有行驶记录功能的车辆卫星定位装置、智能视频监控装置和应急报警装置；
（四）按照要求喷涂车身颜色和标识，设置有中英文“出租汽车”字样的顶灯和能显示空车、暂停运营、电召等运营状态的标志；
（五）按照规定在车辆醒目位置标明运价标准、乘客须知、经营者名称和服务监督电话；
（六）法律、法规和国家规定的其他条件。
被许可人应当按照道路运输经营许可证和经营协议，投入符合规定数量、座位数、技术等级等要求的车辆。市、县（区）交通运输主管部门应当为符合条件的车辆发放道路运输证。
分项义务 · 「从事巡游车经营的车辆，应当符合下列条件：」
-/
def check_b5f79c8eeb78_12 := review .obligation 6
theorem rule_b5f79c8eeb78_12 (xs : List Item) :
    check_b5f79c8eeb78_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b5f79c8eeb78_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b5f79c8eeb78_12 (List.replicate 6 .yes) = .clear := by decide
example : check_b5f79c8eeb78_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_b5f79c8eeb78_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文
第十六条　有下列情形之一的，市、县（区）交通运输主管部门应当及时办理道路运输证的注销手续：
（一）道路运输证有效期届满或者被依法吊销的；
（二）车辆已达到机动车报废标准的；
（三）车辆退出巡游车经营的；
（四）车辆所有权发生转移的；
（五）车辆对应的车辆经营权被依法收回的；
（六）法律、法规和国家规定的其他情形。
道路运输证被注销后车辆需继续使用的，车辆所有人应当按照有关规定向公安机关交通管理部门申请变更登记，并清除与巡游车相关的车身颜色和标志、标识，拆除计程计价设备、车辆卫星定位装置、应急报警装置等专用设备设施，车辆已达到机动车强制报废标准的或者距机动车强制报废标准要求使用年限一年以内的机动车除外。
列举情形之一 · 「有下列情形之一的，市、县（区）交通运输主管部门应当及时办理道路运输证的注销手续：」
-/
def check_b5f79c8eeb78_16 := review .alternative 6
theorem rule_b5f79c8eeb78_16 (xs : List Item) :
    check_b5f79c8eeb78_16 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_b5f79c8eeb78_16 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_b5f79c8eeb78_16 (List.replicate 6 .no) = .clear := by decide
example : check_b5f79c8eeb78_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_b5f79c8eeb78_16 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文
第十七条　申请从事网约车经营的，应当符合下列条件：
（一）具有企业法人资格；
（二）具备线上线下服务能力，有开展网约车经营的互联网平台和与拟开展业务相适应的信息数据交互及处理能力，具备供交通、通信、公安、网信等相关监管部门依法调取查询相关网络数据信息的条件，网络服务平台数据库接入客运出租汽车行政主管部门监管平台，服务器设置在中国内地，有符合规定的网络安全管理制度和安全保护技术措施；
（三）使用电子支付的，应当与银行、非银行支付机构签订提供支付结算服务的协议；
（四）在本市有相应的服务机构及服务能力；
（五）有与经营业务相适应的经营场所和管理人员；
（六）有健全的经营管理、车辆维护、安全生产管理和服务质量保障等制度；
（七）法律、法规和国家规定的其他条件。
外商投资网约车经营的，除符合上述条件外，还应当符合外商投资相关法律法规的规定。
分项义务 · 「申请从事网约车经营的，应当符合下列条件：」
-/
def check_b5f79c8eeb78_17 := review .obligation 7
theorem rule_b5f79c8eeb78_17 (xs : List Item) :
    check_b5f79c8eeb78_17 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_b5f79c8eeb78_17 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_b5f79c8eeb78_17 (List.replicate 7 .yes) = .clear := by decide
example : check_b5f79c8eeb78_17 (List.replicate 7 .unknown) = .pending := by decide
example : check_b5f79c8eeb78_17 (List.replicate 6 .no) = .wrongCount := by decide

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文
第十九条　从事网约车经营的车辆，应当符合下列条件：
（一）在本市注册登记的七座及七座以下乘用车（微型面包车除外），车辆登记使用性质为“预约出租客运”；
（二）符合安全和环保等质量标准，有关参数、性能、要求符合交通运输主管部门的规定；
（三）安装具有行驶记录功能的车辆卫星定位装置、智能视频监控装置和应急报警装置；
（四）车辆初次注册登记日期至申请网约车经营时未满三年，且车辆在检验有效期内。
市、县（区）交通运输主管部门应当为符合条件的车辆发放网约车运输证。
车辆的具体标准和营运要求，由交通运输主管部门按照高品质服务、差异化经营的发展原则，结合本地实际情况确定。
分项义务 · 「从事网约车经营的车辆，应当符合下列条件：」
-/
def check_b5f79c8eeb78_19 := review .obligation 4
theorem rule_b5f79c8eeb78_19 (xs : List Item) :
    check_b5f79c8eeb78_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b5f79c8eeb78_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b5f79c8eeb78_19 (List.replicate 4 .yes) = .clear := by decide
example : check_b5f79c8eeb78_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_b5f79c8eeb78_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文
第二十二条　有下列情形之一的，市、县（区）交通运输主管部门应当及时办理网约车运输证的注销手续：
（一）网约车运输证有效期届满或者被依法吊销的；
（二）车辆已达到国家规定报废标准的；
（三）车辆退出网约车经营的；
（四）车辆所有权发生转移的；
（五）法律、法规和国家规定的其他情形。
网约车因前款规定情形被注销网约车运输证后，市、县（区）交通运输主管部门应当配合公安机关交通管理部门做好车辆使用性质的变更工作。
列举情形之一 · 「有下列情形之一的，市、县（区）交通运输主管部门应当及时办理网约车运输证的注销手续：」
-/
def check_b5f79c8eeb78_22 := review .alternative 5
theorem rule_b5f79c8eeb78_22 (xs : List Item) :
    check_b5f79c8eeb78_22 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_b5f79c8eeb78_22 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_b5f79c8eeb78_22 (List.replicate 5 .no) = .clear := by decide
example : check_b5f79c8eeb78_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_b5f79c8eeb78_22 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文
第二十九条　客运出租汽车驾驶员应当遵守下列规定：
（一）在从业资格证核定范围内从事经营活动；
（二）不得转包经营，不得使用失效、伪造、变造的从业资格证从事经营活动，不得转借、出租、涂改从业资格证，不得使用他人从业资格证及其他证件；
（三）做好运营前例行检查，保持车辆设施、设备完好，备齐发票、备足零钱；
（四）在许可的经营区域内从事经营活动，超出许可经营区域的，起讫点一端应当在许可经营区域内；
（五）按照乘客意愿升降车窗玻璃及使用空调、音响、视频等服务设备；
（六）乘客携带行李时，主动帮助乘客取放行李；
（七）主动协助老、幼、病、残、孕等乘客上下车；
（八）按照规定的计程计价方式和标准收费，提供符合规定的车费票据；
（九）未经乘客同意不得搭载其他乘客；
（十）按照乘客指定或者约定的目的地选择合理路线，运营中不得拒载、议价、故意甩客或者绕道行驶，有正当理由的除外；
（十一）衣着整洁、文明礼貌、服务规范、安全行车，提醒乘客系好安全带；
（十二）保持车身内外整洁，按时更换车内座套、头枕套、脚垫，不得在车内吸烟，忌食有异味的食物；
（十三）卫星定位装置、智能视频监控装置和应急报警等设备设施齐备完好且正常使用；
（十四）不得在公交站点前后三十米的范围内停车上下乘客；
（十五）发生运输安全事故，应当及时向事故发生地公安机关交通管理部门报告；
（十六）法律、法规和国家规定的其他要求。
分项义务 · 「客运出租汽车驾驶员应当遵守下列规定：」
-/
def check_b5f79c8eeb78_29 := review .obligation 16
theorem rule_b5f79c8eeb78_29 (xs : List Item) :
    check_b5f79c8eeb78_29 xs = .unmet ↔ xs.length = 16 ∧ Item.no ∈ xs :=
  finding_iff .obligation 16 xs
example : check_b5f79c8eeb78_29 (.no :: List.replicate 15 .unknown) = .unmet := by decide
example : check_b5f79c8eeb78_29 (List.replicate 16 .yes) = .clear := by decide
example : check_b5f79c8eeb78_29 (List.replicate 16 .unknown) = .pending := by decide
example : check_b5f79c8eeb78_29 (List.replicate 15 .no) = .wrongCount := by decide

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文
第三十三条　巡游车经营者应当遵守下列规定：
（一）全额出资购买营运车辆，不得以预收承包费、高额保证金等方式变相转嫁投资风险；
（二）合理确定收费项目、收费标准并向驾驶员公示；
（三）安排专人通过车辆动态监督管理平台对驾驶员日常服务行为进行监督，及时纠正不当行为；
（四）法律、法规和国家规定的其他要求。
分项义务 · 「巡游车经营者应当遵守下列规定：」
-/
def check_b5f79c8eeb78_33 := review .obligation 4
theorem rule_b5f79c8eeb78_33 (xs : List Item) :
    check_b5f79c8eeb78_33 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b5f79c8eeb78_33 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b5f79c8eeb78_33 (List.replicate 4 .yes) = .clear := by decide
example : check_b5f79c8eeb78_33 (List.replicate 4 .unknown) = .pending := by decide
example : check_b5f79c8eeb78_33 (List.replicate 3 .no) = .wrongCount := by decide

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文
第三十四条　驾驶员在从事巡游车服务过程中应当遵守下列规定：
（一）在有客、空车待租、暂停服务和电召时，按照规定显示运营状态的标志；
（二）不得兜揽乘客；
（三）在机场、火车站、汽车客运站、港口、地铁出入口、公共交通枢纽、景区等客流集散地应当文明排队，服从调度管理，不得违反规定在非指定经营区域揽客；
（四）不得使用不合格的计程计价设备或者破坏计程计价设备准确度，不得破坏计价及附属管理功能。
分项义务 · 「驾驶员在从事巡游车服务过程中应当遵守下列规定：」
-/
def check_b5f79c8eeb78_34 := review .obligation 4
theorem rule_b5f79c8eeb78_34 (xs : List Item) :
    check_b5f79c8eeb78_34 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b5f79c8eeb78_34 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b5f79c8eeb78_34 (List.replicate 4 .yes) = .clear := by decide
example : check_b5f79c8eeb78_34 (List.replicate 4 .unknown) = .pending := by decide
example : check_b5f79c8eeb78_34 (List.replicate 3 .no) = .wrongCount := by decide

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文
第四十条　驾驶员在从事网约车营运服务过程中应当遵守下列规定：
（一）约车成功后主动与乘客联系，确认上车时间、地点等信息；
（二）根据网络平台规划线路或者乘客意愿选择合理路线，不得途中甩客或者故意绕道行驶；
（三）不得通过未取得经营许可的网约车平台或者使用未取得经营许可的车辆提供营运服务；
（四）不得违反规定巡游揽客、站点候客；
（五）不得违法使用或者泄露约车人、乘客个人信息；
（六）不得违规收费；
（七）不得对举报、投诉其服务质量或者对其服务作出不满意评价的乘客实施报复行为；
（八）法律、法规和国家规定的其他要求。
分项义务 · 「驾驶员在从事网约车营运服务过程中应当遵守下列规定：」
-/
def check_b5f79c8eeb78_40 := review .obligation 8
theorem rule_b5f79c8eeb78_40 (xs : List Item) :
    check_b5f79c8eeb78_40 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_b5f79c8eeb78_40 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_b5f79c8eeb78_40 (List.replicate 8 .yes) = .clear := by decide
example : check_b5f79c8eeb78_40 (List.replicate 8 .unknown) = .pending := by decide
example : check_b5f79c8eeb78_40 (List.replicate 7 .no) = .wrongCount := by decide

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文
第二条　本市行政区域内的文明城市建设促进工作及其相关活动，适用本条例。
地域和事项 · 「本市行政区域内的文明城市建设促进工作及其相关活动，适用本条例。」
-/
def domain_24ab4220355f_2 : Domain := ⟨"甘肃省", "兰州市", "的文明城市建设促进工作及其相关活动", false⟩
def check_24ab4220355f_2 := route domain_24ab4220355f_2
theorem rule_24ab4220355f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_24ab4220355f_2 p c fact other = .included ↔ territory domain_24ab4220355f_2 p c ∧
    fact domain_24ab4220355f_2.subject = .yes ∧ (domain_24ab4220355f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_24ab4220355f_2 p c fact other
example : check_24ab4220355f_2 "甘肃省" "兰州市" (fun _ => .yes) .no = .included := by decide
example : check_24ab4220355f_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_24ab4220355f_2 "甘肃省" "兰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文
第二条　本市行政区域内无公害蔬菜的生产经营和监督管理活动，适用本条例。本条例所称无公害蔬菜，是指产地环境、生产过程和产品质量符合有关标准和规范要求，经专门认证机构认证合格取得认证证书的蔬菜产品。本条例所称的无公害蔬菜基地，是指按国家有关规定程序认定的无公害蔬菜生产基地。
地域和事项 · 「本市行政区域内无公害蔬菜的生产经营和监督管理活动，适用本条例。」
-/
def domain_903d833d992e_2 : Domain := ⟨"甘肃省", "兰州市", "无公害蔬菜的生产经营和监督管理活动", false⟩
def check_903d833d992e_2 := route domain_903d833d992e_2
theorem rule_903d833d992e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_903d833d992e_2 p c fact other = .included ↔ territory domain_903d833d992e_2 p c ∧
    fact domain_903d833d992e_2.subject = .yes ∧ (domain_903d833d992e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_903d833d992e_2 p c fact other
example : check_903d833d992e_2 "甘肃省" "兰州市" (fun _ => .yes) .no = .included := by decide
example : check_903d833d992e_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_903d833d992e_2 "甘肃省" "兰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《兰州市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03dbb30df764d
原文
第二十条　机动车排放检验机构应当遵守下列规定：
（一）依法通过计量认证，使用经依法检定合格的机动车、非道路移动机械排放检验设备；
（二）按照国家规定的环保检验方法、技术规范进行检验，出具真实、准确的检验报告，并与市生态环境主管部门联网，实时传送检验数据；
（三）接受市生态环境主管部门的远程监控，保证监控设备的正常、有效运转，不得遮挡或者擅自调整监控设备位置，不得损坏或者擅自删除视频录像资料；
（四）公示检验机构资质认定证书、检验方法、排放限制标准、收费标准、检验流程、检验过程及结果和监督投诉电话，接受社会监督。
分项义务 · 「机动车排放检验机构应当遵守下列规定：」
-/
def check_cb1297de6897_20 := review .obligation 4
theorem rule_cb1297de6897_20 (xs : List Item) :
    check_cb1297de6897_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_cb1297de6897_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_cb1297de6897_20 (List.replicate 4 .yes) = .clear := by decide
example : check_cb1297de6897_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_cb1297de6897_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《兰州市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03dbb30df764d
原文
第二十五条　非道路移动机械所有人或者使用人应当遵守下列规定：
（一）保证作业机械达到本市执行的排放标准，不得使用超过本市排放标准或者冒黑烟等明显可视污染物的机械；
（二）定期对作业机械进行排放检测和维修养护；
（三）对超标排放且经维修或者采用排放控制技术后仍不达标的机械，应当停止使用；
（四）接受有关部门的监督检查。
分项义务 · 「非道路移动机械所有人或者使用人应当遵守下列规定：」
-/
def check_cb1297de6897_25 := review .obligation 4
theorem rule_cb1297de6897_25 (xs : List Item) :
    check_cb1297de6897_25 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_cb1297de6897_25 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_cb1297de6897_25 (List.replicate 4 .yes) = .clear := by decide
example : check_cb1297de6897_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_cb1297de6897_25 (List.replicate 3 .no) = .wrongCount := by decide

/- 《兰州市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03dbb30df764d
原文
第二十八条　市生态环境主管部门、机构应当履行下列职责：
（一）按照国家和省、市有关大气污染防治法律、法规的规定和标准，制定、实施机动车排气污染防治方案；
（二）会同公安、交通运输、市场监管、住建、农业农村、水务、城管等有关部门，对机动车排气污染防治工作实施监督管理；
（三）在职责范围内对机动车排放检验机构进行监督管理；
（四）组织、指导机动车排气污染防治监督管理机构开展行政执法活动；
（五）法律、法规规定的其他相关职责。
分项义务 · 「市生态环境主管部门、机构应当履行下列职责：」
-/
def check_cb1297de6897_28 := review .obligation 5
theorem rule_cb1297de6897_28 (xs : List Item) :
    check_cb1297de6897_28 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_cb1297de6897_28 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_cb1297de6897_28 (List.replicate 5 .yes) = .clear := by decide
example : check_cb1297de6897_28 (List.replicate 5 .unknown) = .pending := by decide
example : check_cb1297de6897_28 (List.replicate 4 .no) = .wrongCount := by decide

/- 《兰州市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03dbb30df764d
原文
第二十九条　市、县（区）公安机关交通管理部门应当履行下列职责：
（一）按照国家和省、市有关大气污染防治法律、法规的规定，查处在道路上行驶的经检验排放不合格的机动车；
（二）按照本市机动车排放准入标准规定，办理新车注册登记；对外籍转入本市的在用机动车注册登记时，应当对机动车污染物排放标准、排放检验报告等情况进行审核，合格后核发机动车安全技术检验合格标志；
（三）配合市生态环境主管部门、机构开展在机动车集中停放地、维修地的抽测工作；
（四）配合市生态环境主管部门、机构对通过遥感监测技术认定的违法行为，依法查处；
（五）配合市生态环境主管部门、机构对机动车检验机构违法违规检验、弄虚作假、出具虚假报告等严重问题的查处；
（六）合理规划设置城市道路信号、标志标线等资源，提高城市道路机动车通行能力，减少机动车怠速状况下的排气污染；
（七）法律、法规规定的其他相关职责。
分项义务 · 「市、县（区）公安机关交通管理部门应当履行下列职责：」
-/
def check_cb1297de6897_29 := review .obligation 7
theorem rule_cb1297de6897_29 (xs : List Item) :
    check_cb1297de6897_29 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_cb1297de6897_29 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_cb1297de6897_29 (List.replicate 7 .yes) = .clear := by decide
example : check_cb1297de6897_29 (List.replicate 7 .unknown) = .pending := by decide
example : check_cb1297de6897_29 (List.replicate 6 .no) = .wrongCount := by decide

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文
第二条　在本市行政区域内从事气象灾害防御活动，适用本条例。
本条例所称气象灾害，是指因干旱、大风、沙尘暴（扬沙、浮尘）、暴雨（雪）、雷电、冰雹、大雾、霾、寒潮、霜冻、低温、高温等造成的灾害。
水旱灾害、地质灾害、森林草原火灾、植物病虫害、环境污染、流行疫情等因气象因素引发的衍生、次生灾害的防御工作，适用有关法律、法规的规定。
地域和事项 · 「在本市行政区域内从事气象灾害防御活动，适用本条例。」
-/
def domain_dd3e8bf2a08b_2 : Domain := ⟨"甘肃省", "兰州市", "从事气象灾害防御活动", false⟩
def check_dd3e8bf2a08b_2 := route domain_dd3e8bf2a08b_2
theorem rule_dd3e8bf2a08b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dd3e8bf2a08b_2 p c fact other = .included ↔ territory domain_dd3e8bf2a08b_2 p c ∧
    fact domain_dd3e8bf2a08b_2.subject = .yes ∧ (domain_dd3e8bf2a08b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dd3e8bf2a08b_2 p c fact other
example : check_dd3e8bf2a08b_2 "甘肃省" "兰州市" (fun _ => .yes) .no = .included := by decide
example : check_dd3e8bf2a08b_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dd3e8bf2a08b_2 "甘肃省" "兰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文
第二条　本条例适用于本市行政区域内河道的保护、治理、利用和管理等相关活动。
本条例所称河道包括黄河干支流，湖泊、水库库区、人工水道，洪道等行洪区，蓄洪区、滞洪区。
河道内的航道，同时适用有关航道管理的法律、法规。
地域和事项 · 「本条例适用于本市行政区域内河道的保护、治理、利用和管理等相关活动。」
-/
def domain_f772148ff8c2_2 : Domain := ⟨"甘肃省", "兰州市", "河道的保护、治理、利用和管理等相关活动", false⟩
def check_f772148ff8c2_2 := route domain_f772148ff8c2_2
theorem rule_f772148ff8c2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f772148ff8c2_2 p c fact other = .included ↔ territory domain_f772148ff8c2_2 p c ∧
    fact domain_f772148ff8c2_2.subject = .yes ∧ (domain_f772148ff8c2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f772148ff8c2_2 p c fact other
example : check_f772148ff8c2_2 "甘肃省" "兰州市" (fun _ => .yes) .no = .included := by decide
example : check_f772148ff8c2_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f772148ff8c2_2 "甘肃省" "兰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文
第三十二条　在河道管理范围内，禁止下列行为：
（一）建设妨碍行洪的建筑物、构筑物；
（二）修建围堤、阻水渠道、阻水道路；
（三）在行洪河道内种植阻碍行洪的林木以及高秆作物；
（四）设置拦河渔具；
（五）弃置矿渣、石渣、煤灰、泥土、蔬菜废弃物、垃圾等；
（六）从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动；
（七）堆放、倾倒、掩埋、排放污染水体的物体；
（八）在河道内清洗装贮过油类或者有毒污染物的车辆、容器；
（九）法律、法规禁止的其他行为。
在堤防和护堤地，禁止建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动。
分项禁止 · 「在河道管理范围内，禁止下列行为：」
-/
def check_f772148ff8c2_32 := review .prohibition 9
theorem rule_f772148ff8c2_32 (xs : List Item) :
    check_f772148ff8c2_32 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_f772148ff8c2_32 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_f772148ff8c2_32 (List.replicate 9 .no) = .clear := by decide
example : check_f772148ff8c2_32 (List.replicate 9 .unknown) = .pending := by decide
example : check_f772148ff8c2_32 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文
第三十六条　从事河道采砂活动，应当遵守下列规定：
（一）按照河道采砂许可证规定的开采地点、期限、范围、深度、总量、作业方式采砂；
（二）即时转运、清除砂石料和弃料堆体，回填采砂坑道，不得擅自在河道管理范围内堆放砂石料；
（三）运输砂石的车辆按指定进出场路线行驶；
（四）不得损坏水利工程、堤顶路面、水文监测设施、照明设施、通信电缆、宣传牌、界桩、里程桩和河道生物防护等工程设施；
（五）在禁采期、临时禁采期、临时禁采区内，应当停止河道采砂活动，并将采砂作业设备撤出河道管理范围；
（六）在通航航道进行河道采砂活动应当服从航道主管部门制定的通航安全要求，并在作业区域设立明显作业标志，保证航道畅通和航行安全；
（七）汛期应当服从防汛指挥机构的调度；
（八）法律法规的其他有关规定。
分项义务 · 「从事河道采砂活动，应当遵守下列规定：」
-/
def check_f772148ff8c2_36 := review .obligation 8
theorem rule_f772148ff8c2_36 (xs : List Item) :
    check_f772148ff8c2_36 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_f772148ff8c2_36 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_f772148ff8c2_36 (List.replicate 8 .yes) = .clear := by decide
example : check_f772148ff8c2_36 (List.replicate 8 .unknown) = .pending := by decide
example : check_f772148ff8c2_36 (List.replicate 7 .no) = .wrongCount := by decide

/- 《兰州市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4f368613616
原文
第二条　本市行政区域内烟花爆竹的生产、经营、储存、运输、燃放和销毁处置等活动，适用本条例。
地域和事项 · 「本市行政区域内烟花爆竹的生产、经营、储存、运输、燃放和销毁处置等活动，适用本条例。」
-/
def domain_ce5c991bd739_2 : Domain := ⟨"甘肃省", "兰州市", "烟花爆竹的生产、经营、储存、运输、燃放和销毁处置等活动", false⟩
def check_ce5c991bd739_2 := route domain_ce5c991bd739_2
theorem rule_ce5c991bd739_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ce5c991bd739_2 p c fact other = .included ↔ territory domain_ce5c991bd739_2 p c ∧
    fact domain_ce5c991bd739_2.subject = .yes ∧ (domain_ce5c991bd739_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ce5c991bd739_2 p c fact other
example : check_ce5c991bd739_2 "甘肃省" "兰州市" (fun _ => .yes) .no = .included := by decide
example : check_ce5c991bd739_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ce5c991bd739_2 "甘肃省" "兰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文
第二条　本条例适用于本市行政区域内燃气的规划建设、应急保障、经营服务、安全使用、设施保护、事故预防与处理及相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内燃气的规划建设、应急保障、经营服务、安全使用、设施保护、事故预防与处理及相关管理活动。」
-/
def domain_5e104a6dae02_2 : Domain := ⟨"甘肃省", "兰州市", "燃气的规划建设、应急保障、经营服务、安全使用、设施保护、事故预防与处理及相关管理活动", false⟩
def check_5e104a6dae02_2 := route domain_5e104a6dae02_2
theorem rule_5e104a6dae02_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5e104a6dae02_2 p c fact other = .included ↔ territory domain_5e104a6dae02_2 p c ∧
    fact domain_5e104a6dae02_2.subject = .yes ∧ (domain_5e104a6dae02_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5e104a6dae02_2 p c fact other
example : check_5e104a6dae02_2 "甘肃省" "兰州市" (fun _ => .yes) .no = .included := by decide
example : check_5e104a6dae02_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5e104a6dae02_2 "甘肃省" "兰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文
第十六条　政府投资建设的燃气设施，应当通过招投标方式选择燃气经营者。燃气经营依法实行许可证制度。从事燃气经营活动的企业，应当具备下列条件：
（一）符合燃气发展规划要求；
（二）有符合国家标准的燃气气源和燃气设施；
（三）有固定的经营场所、完善的安全管理制度和健全的经营方案；
（四）企业的主要负责人、安全生产管理人员以及运行、维护和抢修人员经专业培训并考核合格；
（五）法律、法规规定的其他条件。
符合前款规定条件的，由县级以上人民政府燃气管理部门核发燃气经营许可证。申请跨行政区域管道燃气经营许可的企业，应当向市人民政府燃气管理部门提出申请。申请其他燃气经营的企业，应当向所在地的县（区）燃气管理部门提出申请。
燃气管理部门应当自收到申请材料之日起十五个工作日审核完毕。对符合条件的，依法核发燃气经营许可证；不符合条件的，书面告知申请人并说明理由。
燃气经营者应当按照燃气经营许可证批准的经营范围从事经营活动。禁止个人从事管道燃气经营活动。
分项义务 · 「从事燃气经营活动的企业，应当具备下列条件：」
-/
def check_5e104a6dae02_16 := review .obligation 5
theorem rule_5e104a6dae02_16 (xs : List Item) :
    check_5e104a6dae02_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5e104a6dae02_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5e104a6dae02_16 (List.replicate 5 .yes) = .clear := by decide
example : check_5e104a6dae02_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_5e104a6dae02_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文
第十七条　取得燃气经营许可证的瓶装燃气经营者可以设立瓶装燃气服务点，瓶装燃气服务点应当符合下列条件：
（一）符合燃气发展规划，有设计规范和安全条件的固定经营场所；
（二）有符合标准的燃气计量、消防、安全保护等设施；
（三）有相应的安全管理和经营管理制度和燃气事故处置应急预案；
（四）有经培训合格的专业技术人员和专业服务人员。
瓶装燃气经营者应当对其瓶装燃气服务点的工作人员、送气服务人员和车辆加强培训管理，并承担相应的责任。
未取得燃气经营许可证的，不得设立瓶装燃气服务点，不得从事瓶装燃气送气服务等活动。
分项义务 · 「取得燃气经营许可证的瓶装燃气经营者可以设立瓶装燃气服务点，瓶装燃气服务点应当符合下列条件：」
-/
def check_5e104a6dae02_17 := review .obligation 4
theorem rule_5e104a6dae02_17 (xs : List Item) :
    check_5e104a6dae02_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_5e104a6dae02_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_5e104a6dae02_17 (List.replicate 4 .yes) = .clear := by decide
example : check_5e104a6dae02_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_5e104a6dae02_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文
第三十一条　燃气用户及相关单位和个人不得有下列行为：
（一）擅自操作公用燃气阀门；
（二）将燃气管道作为负重支架或者接地引线；
（三）安装、使用不符合气源要求的燃气燃烧器具；
（四）擅自安装、改装、拆除户内燃气设施和燃气计量装置；
（五）在不具备安全条件的场所使用、储存燃气；
（六）盗用燃气；
（七）改变燃气用途或者转供燃气。
燃气用户违反本条第一款规定，使用燃气设施造成安全隐患又拒不整改的，燃气经营者可以暂停供气，直至具备安全供气条件后恢复供气。
分项禁止 · 「燃气用户及相关单位和个人不得有下列行为：」
-/
def check_5e104a6dae02_31 := review .prohibition 7
theorem rule_5e104a6dae02_31 (xs : List Item) :
    check_5e104a6dae02_31 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_5e104a6dae02_31 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_5e104a6dae02_31 (List.replicate 7 .no) = .clear := by decide
example : check_5e104a6dae02_31 (List.replicate 7 .unknown) = .pending := by decide
example : check_5e104a6dae02_31 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文
第二条　本市行政区域内的爱国卫生工作及其监督管理，适用本条例。
本条例所称爱国卫生工作，是指以强化公共卫生意识，预防和控制疾病，减少危害健康因素，改善环境卫生，倡导文明卫生习惯，提高人民健康水平为目的，由政府组织、全社会参与的社会性、群众性卫生活动，包括环境整治、卫生创建、健康教育与健康促进、病媒生物预防控制等工作。
地域和事项 · 「本市行政区域内的爱国卫生工作及其监督管理，适用本条例。」
-/
def domain_8633607682b5_2 : Domain := ⟨"甘肃省", "兰州市", "的爱国卫生工作及其监督管理", false⟩
def check_8633607682b5_2 := route domain_8633607682b5_2
theorem rule_8633607682b5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8633607682b5_2 p c fact other = .included ↔ territory domain_8633607682b5_2 p c ∧
    fact domain_8633607682b5_2.subject = .yes ∧ (domain_8633607682b5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8633607682b5_2 p c fact other
example : check_8633607682b5_2 "甘肃省" "兰州市" (fun _ => .yes) .no = .included := by decide
example : check_8633607682b5_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8633607682b5_2 "甘肃省" "兰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文
第二条　本市行政区域内物业的使用、维护、服务及其监督管理活动，适用本条例。
本条例所称物业管理，是指业主通过自行管理或者共同决定委托物业服务人的形式，对物业管理区域内的建筑物、构筑物及其配套的设施设备和相关场地进行维修、养护、管理，维护环境卫生和相关秩序的活动。物业服务人包括物业服务企业和其他物业管理人。
地域和事项 · 「本市行政区域内物业的使用、维护、服务及其监督管理活动，适用本条例。」
-/
def domain_1688784fbd3c_2 : Domain := ⟨"甘肃省", "兰州市", "物业的使用、维护、服务及其监督管理活动", false⟩
def check_1688784fbd3c_2 := route domain_1688784fbd3c_2
theorem rule_1688784fbd3c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1688784fbd3c_2 p c fact other = .included ↔ territory domain_1688784fbd3c_2 p c ∧
    fact domain_1688784fbd3c_2.subject = .yes ∧ (domain_1688784fbd3c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1688784fbd3c_2 p c fact other
example : check_1688784fbd3c_2 "甘肃省" "兰州市" (fun _ => .yes) .no = .included := by decide
example : check_1688784fbd3c_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1688784fbd3c_2 "甘肃省" "兰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文
第二十八条　业主委员会及其成员应当遵守法律、法规和管理规约，诚实守信、勤勉尽责，不得有下列行为：
（一）拒绝或者放弃履行委员职责；
（二）挪用、侵占业主共有财产；
（三）在本物业管理区域内违法搭建、违法占用物业共有部分；
（四）利用职务之便接受减免物业服务费、停车费，以及索取、非法收受建设单位、物业服务人、有利害关系业主提供的利益、报酬；
（五）与为本物业管理区域提供服务的物业服务人之间具有关联关系；
（六）打击、报复、诽谤、陷害有关投诉、举报人；
（七）泄露业主信息或者将业主信息用于与物业管理无关的活动；
（八）其他损害业主共同利益或者可能影响其公正履行职责的情形。
业主发现业主委员会成员有前款所列行为的，可以依照法律、法规和业主大会议事规则的规定，提议业主大会定期会议或者临时会议审议决定是否终止其委员职务。终止业主委员会成员职务时，应当允许该成员提出申辩并记录归档。
业主大会决定终止业主委员会成员职务的，应当同时补选新的业主委员，并向全体业主公告。
分项禁止 · 「业主委员会及其成员应当遵守法律、法规和管理规约，诚实守信、勤勉尽责，不得有下列行为：」
-/
def check_1688784fbd3c_28 := review .prohibition 8
theorem rule_1688784fbd3c_28 (xs : List Item) :
    check_1688784fbd3c_28 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_1688784fbd3c_28 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_1688784fbd3c_28 (List.replicate 8 .no) = .clear := by decide
example : check_1688784fbd3c_28 (List.replicate 8 .unknown) = .pending := by decide
example : check_1688784fbd3c_28 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文
第五十五条　物业服务人不得有下列行为：
（一）在物业服务管理招标投标活动中提供虚假信息，骗取中标的；
（二）将其应当提供的全部物业服务转委托给第三人，或者将全部物业服务支解后分别转委托给第三人；
（三）违反物业服务合同约定降低物业服务标准；
（四）擅自提高物业服务收费标准；
（五）擅自处分业主共有财产，擅自允许他人利用共有部位、共有设施设备从事广告、宣传、经营等活动；
（六）以业主拖欠物业服务费、不配合管理等理由，中断或者以限时限量等方式变相中断供水、供电、供热、供气等；
（七）原物业服务人拒不撤出物业管理区域，或者撤出时未按规定办理交接手续，造成物业服务管理状况混乱的；
（八）泄露在物业服务活动中获取的业主信息的；
（九）未履行垃圾分类管理人责任的；
（十）对物业管理区域内的乱搭乱建、饲养禁养犬等违法行为不劝阻、不报告的；
（十一）法律法规和管理规约规定的其他行为。
业主对建设单位、物业服务人以及其他业主侵害自己合法权益的行为，有权请求其承担民事责任。
分项禁止 · 「物业服务人不得有下列行为：」
-/
def check_1688784fbd3c_55 := review .prohibition 11
theorem rule_1688784fbd3c_55 (xs : List Item) :
    check_1688784fbd3c_55 xs = .prohibited ↔ xs.length = 11 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 11 xs
example : check_1688784fbd3c_55 (.yes :: List.replicate 10 .unknown) = .prohibited := by decide
example : check_1688784fbd3c_55 (List.replicate 11 .no) = .clear := by decide
example : check_1688784fbd3c_55 (List.replicate 11 .unknown) = .pending := by decide
example : check_1688784fbd3c_55 (List.replicate 10 .yes) = .wrongCount := by decide

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文
第六十二条　业主在物业使用中不得危及建筑物的安全，不得损害其他业主的合法权益，不得有下列行为：
（一）损坏、拆改房屋承重结构、主体结构，破坏房屋外貌，擅自改变房屋用途；
（二）侵占或者损坏物业共用部位、共用设施设备，擅自移动共用设施设备或者擅自改变共用设施设备用途；
（三）将无防水要求的房间或者阳台改为卫生间、厨房，或者将卫生间改在下层住户的卧室、起居室（厅）、书房和厨房的上方；
（四）损害、占用、堵塞、封闭燃气管道及其他管道设施，影响公共安全；
（五）违法搭建、改建建筑物、构筑物；
（六）违法挖掘房屋地下空间；
（七）擅自占用绿地，损毁树木、绿化设施；
（八）随意倾倒或者抛弃垃圾、污水、废旧家具和杂物，违反垃圾分类的规定乱投放垃圾；
（九）违反规定出租房屋，将住宅合租作为员工宿舍供多人居住，影响物业管理区域内的卫生和居民的正常生活；
（十）违反有关法律法规和管理规约的规定饲养动物，影响物业管理区域内的卫生和居民的正常生活；
（十一）排放超过规定标准的噪声；
（十二）高空抛掷物品；
（十三）存放超过安全标准的易燃、易爆、剧毒、放射性物品，排放有毒、有害物质；
（十四）损坏消防设施，占用、堵塞、封闭消防通道、消防登高面等消防场地；
（十五）违规私拉电线、电缆为电动车辆充电；
（十六）法律、法规以及管理规约禁止的其他行为。
对违反前款规定的行为，其他业主和物业使用人、业主委员会、物业管理委员会、物业服务人有权予以劝阻、制止。劝阻、制止无效的，物业服务人、业主委员会、物业管理委员会应当及时报告有关行政主管部门。有关行政主管部门在接到报告后，应当依法予以制止或者依法追究业主、物业使用人的法律责任。
分项禁止 · 「业主在物业使用中不得危及建筑物的安全，不得损害其他业主的合法权益，不得有下列行为：」
-/
def check_1688784fbd3c_62 := review .prohibition 16
theorem rule_1688784fbd3c_62 (xs : List Item) :
    check_1688784fbd3c_62 xs = .prohibited ↔ xs.length = 16 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 16 xs
example : check_1688784fbd3c_62 (.yes :: List.replicate 15 .unknown) = .prohibited := by decide
example : check_1688784fbd3c_62 (List.replicate 16 .no) = .clear := by decide
example : check_1688784fbd3c_62 (List.replicate 16 .unknown) = .pending := by decide
example : check_1688784fbd3c_62 (List.replicate 15 .yes) = .wrongCount := by decide

/- 《兰州市田字型基层治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082
原文
第二条　本市行政区域内的田字型基层治理及其相关活动，适用本条例。
本条例所称田字型基层治理，是指兰州市在基层治理实践创新中，坚持党建引领，以乡镇（街道）、村（社区）、村（居）民小组三级治理层级为基础力量，以数智化赋能、网格化保障、群众路线凝聚合力三类治理机制为主要措施，三级治理层级权责明晰、上下联动，三类治理措施协同发力、融合贯通，形成三横三纵、横向到边、纵向到底的基层治理闭环结构，具象化为“田”字样形状的基层治理模式。
法律、法规对基层治理已有规定的，依照其规定。
地域和事项 · 「本市行政区域内的田字型基层治理及其相关活动，适用本条例。」
-/
def domain_a6cc13ee45bf_2 : Domain := ⟨"甘肃省", "兰州市", "的田字型基层治理及其相关活动", false⟩
def check_a6cc13ee45bf_2 := route domain_a6cc13ee45bf_2
theorem rule_a6cc13ee45bf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a6cc13ee45bf_2 p c fact other = .included ↔ territory domain_a6cc13ee45bf_2 p c ∧
    fact domain_a6cc13ee45bf_2.subject = .yes ∧ (domain_a6cc13ee45bf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a6cc13ee45bf_2 p c fact other
example : check_a6cc13ee45bf_2 "甘肃省" "兰州市" (fun _ => .yes) .no = .included := by decide
example : check_a6cc13ee45bf_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a6cc13ee45bf_2 "甘肃省" "兰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文
第二条　本条例适用于本市行政区域内科学技术的研究、开发、成果转化、普及、管理和服务等活动。
地域和事项 · 「本条例适用于本市行政区域内科学技术的研究、开发、成果转化、普及、管理和服务等活动。」
-/
def domain_7e245bdd920b_2 : Domain := ⟨"甘肃省", "兰州市", "科学技术的研究、开发、成果转化、普及、管理和服务等活动", false⟩
def check_7e245bdd920b_2 := route domain_7e245bdd920b_2
theorem rule_7e245bdd920b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7e245bdd920b_2 p c fact other = .included ↔ territory domain_7e245bdd920b_2 p c ∧
    fact domain_7e245bdd920b_2.subject = .yes ∧ (domain_7e245bdd920b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7e245bdd920b_2 p c fact other
example : check_7e245bdd920b_2 "甘肃省" "兰州市" (fun _ => .yes) .no = .included := by decide
example : check_7e245bdd920b_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7e245bdd920b_2 "甘肃省" "兰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文
第二条　本市行政区域内的药品和医疗器械经营、使用和监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内的药品和医疗器械经营、使用和监督管理活动，适用本条例。」
-/
def domain_42fd2c4c8f83_2 : Domain := ⟨"甘肃省", "兰州市", "的药品和医疗器械经营、使用和监督管理活动", false⟩
def check_42fd2c4c8f83_2 := route domain_42fd2c4c8f83_2
theorem rule_42fd2c4c8f83_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_42fd2c4c8f83_2 p c fact other = .included ↔ territory domain_42fd2c4c8f83_2 p c ∧
    fact domain_42fd2c4c8f83_2.subject = .yes ∧ (domain_42fd2c4c8f83_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_42fd2c4c8f83_2 p c fact other
example : check_42fd2c4c8f83_2 "甘肃省" "兰州市" (fun _ => .yes) .no = .included := by decide
example : check_42fd2c4c8f83_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_42fd2c4c8f83_2 "甘肃省" "兰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文
第二条　本市行政区域内轨道交通的规划、建设、运营、服务以及相关监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内轨道交通的规划、建设、运营、服务以及相关监督管理活动，适用本条例。」
-/
def domain_2472ad7ec116_2 : Domain := ⟨"甘肃省", "兰州市", "轨道交通的规划、建设、运营、服务以及相关监督管理活动", false⟩
def check_2472ad7ec116_2 := route domain_2472ad7ec116_2
theorem rule_2472ad7ec116_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2472ad7ec116_2 p c fact other = .included ↔ territory domain_2472ad7ec116_2 p c ∧
    fact domain_2472ad7ec116_2.subject = .yes ∧ (domain_2472ad7ec116_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2472ad7ec116_2 p c fact other
example : check_2472ad7ec116_2 "甘肃省" "兰州市" (fun _ => .yes) .no = .included := by decide
example : check_2472ad7ec116_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2472ad7ec116_2 "甘肃省" "兰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《兰州市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710
原文
第十六条　行人和乘车人应当遵守下列规定：
（一）不得在道路上使用滑板车、旱冰鞋、独轮车、自平衡车等滑行工具；
（二）不得在车行道上兜售、发送物品；
（三）不得在车行道上等候车辆或者招呼营运车辆；
（四）不得翻越道路隔离设施；
（五）不得在通过人行横道时故意缓行或者滞留；
（六）乘坐两轮摩托车时，应当在驾驶人座后正向骑坐；
（七）不得有影响驾驶人安全驾驶的行为。
违反前款规定，由公安机关交通管理部门处警告；警告后拒不改正的，处二十元罚款。
分项义务 · 「行人和乘车人应当遵守下列规定：」
-/
def check_8e6dd975685d_16 := review .obligation 7
theorem rule_8e6dd975685d_16 (xs : List Item) :
    check_8e6dd975685d_16 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_8e6dd975685d_16 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_8e6dd975685d_16 (List.replicate 7 .yes) = .clear := by decide
example : check_8e6dd975685d_16 (List.replicate 7 .unknown) = .pending := by decide
example : check_8e6dd975685d_16 (List.replicate 6 .no) = .wrongCount := by decide

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文
第二条　本市行政区域内黄河文化的保护传承弘扬活动，适用本条例。
本条例所称黄河文化，包括：
（一）文物；
（二）古生物化石遗址、水文化遗产、农耕文化遗产、工业文化遗产；
（三）历史文化名城名镇名村、历史文化街区、历史建筑、城址遗存、传统街巷、传统村落和少数民族特色村寨；
（四）具有革命纪念意义的旧址、遗址、纪念设施或者场所和实物；
（五）传统戏剧、曲艺、音乐、舞蹈、美术、书法、雕塑、民间文学、医药、体育、游艺、饮食以及传统礼仪、民间节庆等；
（六）地方特有的传统工艺和制作技艺；
（七）传统地名、地方特有的语言；
（八）反映社会发展变迁的重大历史事件和历史文化名人的典籍、档案、书画音像、手稿抄本、口传文化等资料；
（九）具有黄河文化特征的文化景观；
（十）其他需要保护传承弘扬的黄河文化。
法律、法规对黄河文化的保护传承弘扬活动已有规定的，依照其规定执行。
地域和事项 · 「本市行政区域内黄河文化的保护传承弘扬活动，适用本条例。」
-/
def domain_e5b7f3e671d2_2 : Domain := ⟨"甘肃省", "兰州市", "黄河文化的保护传承弘扬活动", false⟩
def check_e5b7f3e671d2_2 := route domain_e5b7f3e671d2_2
theorem rule_e5b7f3e671d2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e5b7f3e671d2_2 p c fact other = .included ↔ territory domain_e5b7f3e671d2_2 p c ∧
    fact domain_e5b7f3e671d2_2.subject = .yes ∧ (domain_e5b7f3e671d2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e5b7f3e671d2_2 p c fact other
example : check_e5b7f3e671d2_2 "甘肃省" "兰州市" (fun _ => .yes) .no = .included := by decide
example : check_e5b7f3e671d2_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e5b7f3e671d2_2 "甘肃省" "兰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文
第六条　市人民政府设置的大景区管理机构负责大景区的统一管理工作，依法履行下列职责：
（一）贯彻落实国家、省市关于风景区、园林绿化、城市管理、土地规划、资源开发、生态保护等方面的法律法规和政策；
（二）组织编制大景区规划；
（三）参与大景区内经营项目的选址和建设方案的制定；
（四）负责大景区内环境卫生以及城市绿地、林地、湿地的管理；
（五）建设、维护和管理大景区文化旅游、服务、景观等设施；
（六）统筹开发管理大景区内的自然生态资源和文化旅游资源，监督管理大景区内的旅游市场开发、宣传推广和投资促进等活动；
（七）建立大景区自然资源和人文资源公共信息服务平台，宣传大景区保护管理有关法律法规和具体措施，发布大景区重要活动信息；
（八）查处大景区内违法建设、毁坏设施、侵占绿地、影响市容和环境卫生等违法行为，受理公众对大景区保护管理的咨询服务、意见建议和举报投诉；
（九）法律法规规定以及市人民政府委托的其他职责。
大景区内未移交的区域，有关保护管理职责由所在地县（区）人民政府或者有关部门履行。
分项义务 · 「市人民政府设置的大景区管理机构负责大景区的统一管理工作，依法履行下列职责：」
-/
def check_02bf2fd9aeaf_6 := review .obligation 9
theorem rule_02bf2fd9aeaf_6 (xs : List Item) :
    check_02bf2fd9aeaf_6 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_02bf2fd9aeaf_6 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_02bf2fd9aeaf_6 (List.replicate 9 .yes) = .clear := by decide
example : check_02bf2fd9aeaf_6 (List.replicate 9 .unknown) = .pending := by decide
example : check_02bf2fd9aeaf_6 (List.replicate 8 .no) = .wrongCount := by decide

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文
第二条　本条例适用于本市行政区域内兰州牛肉拉面原材料供应、产品生产经营、质量监督与管理、品牌保护与培育、产业支持与保障等相关活动。
本条例所称兰州牛肉拉面，俗称兰州牛肉面，始创并发展于兰州市，包括门店堂食（现做）兰州牛肉拉面和采用现代工业技术生产的预包装食品。门店堂食（现做）兰州牛肉拉面传统上以手工拉制面条和熬制的牛肉汤为主料，配以萝卜、油泼辣椒、蒜苗、香菜等辅料，面条采用和面、饧面、溜条、抻拉、对折、摔抖等传统技艺制作，可拉制成“毛细、细的、二细、三细、二柱子、韭叶、薄宽、宽的、大宽、荞麦棱、空心面、五道丝”等不同形态的面型，具有“一清（汤清）、二白（萝卜白）、三红（辣椒油红）、四绿（蒜苗香菜绿）、五黄（面条黄）”等感官特征，其制作技艺是国家级非物质文化遗产。
地域和事项 · 「本条例适用于本市行政区域内兰州牛肉拉面原材料供应、产品生产经营、质量监督与管理、品牌保护与培育、产业支持与保障等相关活动。」
-/
def domain_738d7c8bed5c_2 : Domain := ⟨"甘肃省", "兰州市", "兰州牛肉拉面原材料供应、产品生产经营、质量监督与管理、品牌保护与培育、产业支持与保障等相关活动", false⟩
def check_738d7c8bed5c_2 := route domain_738d7c8bed5c_2
theorem rule_738d7c8bed5c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_738d7c8bed5c_2 p c fact other = .included ↔ territory domain_738d7c8bed5c_2 p c ∧
    fact domain_738d7c8bed5c_2.subject = .yes ∧ (domain_738d7c8bed5c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_738d7c8bed5c_2 p c fact other
example : check_738d7c8bed5c_2 "甘肃省" "兰州市" (fun _ => .yes) .no = .included := by decide
example : check_738d7c8bed5c_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_738d7c8bed5c_2 "甘肃省" "兰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
