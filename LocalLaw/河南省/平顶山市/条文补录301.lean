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

/- 《平顶山市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d169fa0e63c03
原文
第二条　本市行政区域内传统村落的保护工作，适用本条例。
本条例所称传统村落，是指拥有物质形态和非物质形态文化遗产，具备较高的历史、文化、科学、艺术、社会、经济价值，列入国家级、省级传统村落名录的村落。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本市行政区域内传统村落的保护工作，适用本条例。」
-/
def domain_de5ed7ab6582_2 : Domain := ⟨"河南省", "平顶山市", "传统村落的保护工作", false⟩
def check_de5ed7ab6582_2 := route domain_de5ed7ab6582_2
theorem rule_de5ed7ab6582_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_de5ed7ab6582_2 p c fact other = .included ↔ territory domain_de5ed7ab6582_2 p c ∧
    fact domain_de5ed7ab6582_2.subject = .yes ∧ (domain_de5ed7ab6582_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_de5ed7ab6582_2 p c fact other
example : check_de5ed7ab6582_2 "河南省" "平顶山市" (fun _ => .yes) .no = .included := by decide
example : check_de5ed7ab6582_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_de5ed7ab6582_2 "河南省" "平顶山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《平顶山市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d169fa0e63c03
原文
第六条　传统村落所在地乡镇人民政府应当履行下列职责：
（一）组织编制传统村落保护发展规划；
（二）制定并组织实施传统村落保护发展方案；
（三）完善传统村落基础设施和公共服务设施；
（四）维护传统风貌，合理利用传统村落资源，改善人居环境；
（五）落实消防安全责任；
（六）指导、督促村民委员会做好传统村落保护发展工作；
（七）法律、法规规定的其他职责。
分项义务 · 「传统村落所在地乡镇人民政府应当履行下列职责：」
-/
def check_de5ed7ab6582_6 := review .obligation 7
theorem rule_de5ed7ab6582_6 (xs : List Item) :
    check_de5ed7ab6582_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_de5ed7ab6582_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_de5ed7ab6582_6 (List.replicate 7 .yes) = .clear := by decide
example : check_de5ed7ab6582_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_de5ed7ab6582_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《平顶山市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d169fa0e63c03
原文
第七条　传统村落所在地村民委员会应当履行下列职责：
（一）参与传统村落保护发展规划的编制与实施；
（二）将传统村落保护事项纳入村规民约；
（三）对有损毁危险的传统建筑进行登记，对已经坍塌、散落的传统建筑构件进行收集、保护，并及时向乡镇人民政府报告；
（四）依法协助做好消防安全工作；
（五）对违反传统村落保护规定的行为进行劝阻、制止，并及时向乡镇人民政府报告；
（六）做好传统村落保护的其他工作。
分项义务 · 「传统村落所在地村民委员会应当履行下列职责：」
-/
def check_de5ed7ab6582_7 := review .obligation 6
theorem rule_de5ed7ab6582_7 (xs : List Item) :
    check_de5ed7ab6582_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_de5ed7ab6582_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_de5ed7ab6582_7 (List.replicate 6 .yes) = .clear := by decide
example : check_de5ed7ab6582_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_de5ed7ab6582_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《平顶山市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eba13c0499d
原文
第二条　本市行政区域内住宅电梯的安装、使用、维护保养、检验、检测和监督管理等活动，适用本条例。
本条例所称住宅电梯（以下简称“电梯”），是指居民住宅楼（含商住楼内的住宅）安装使用的公用电梯。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本市行政区域内住宅电梯的安装、使用、维护保养、检验、检测和监督管理等活动，适用本条例。」
-/
def domain_9e69ad47517e_2 : Domain := ⟨"河南省", "平顶山市", "住宅电梯的安装、使用、维护保养、检验、检测和监督管理等活动", false⟩
def check_9e69ad47517e_2 := route domain_9e69ad47517e_2
theorem rule_9e69ad47517e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9e69ad47517e_2 p c fact other = .included ↔ territory domain_9e69ad47517e_2 p c ∧
    fact domain_9e69ad47517e_2.subject = .yes ∧ (domain_9e69ad47517e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9e69ad47517e_2 p c fact other
example : check_9e69ad47517e_2 "河南省" "平顶山市" (fun _ => .yes) .no = .included := by decide
example : check_9e69ad47517e_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9e69ad47517e_2 "河南省" "平顶山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《平顶山市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eba13c0499d
原文
第十四条　电梯乘用人应当按照电梯使用安全注意事项和警示标志的要求乘用电梯，不得有下列行为：
（一）乘用明示处于非正常状态的电梯；
（二）运载超重货物或者乘用超过额定载重量的电梯；
（三）运载电动自行车或者蓄电池；
（四）未采取安全防护、防洒漏措施运送装修材料以及家具、电器等易造成电梯损坏的物品；
（五）强行开启电梯层门、轿门；
（六）破坏电梯零部件、其他附属设施或者标志、标识；
（七）非紧急状态下拨打应急救援电话或者启动紧急报警装置；
（八）在电梯内嬉戏、打闹、蹦跳；
（九）其他危害电梯安全运行的行为。
电梯乘用人发现电梯运行异常的，应当立即告知电梯使用单位或者其他相关人员。
分项禁止 · 「电梯乘用人应当按照电梯使用安全注意事项和警示标志的要求乘用电梯，不得有下列行为：」
-/
def check_9e69ad47517e_14 := review .prohibition 9
theorem rule_9e69ad47517e_14 (xs : List Item) :
    check_9e69ad47517e_14 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_9e69ad47517e_14 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_9e69ad47517e_14 (List.replicate 9 .no) = .clear := by decide
example : check_9e69ad47517e_14 (List.replicate 9 .unknown) = .pending := by decide
example : check_9e69ad47517e_14 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《平顶山市农村自建住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101945d94fc3e57b4
原文
第十八条　建筑施工单位或者乡村建设工匠应当遵守下列规定：
（一）严格执行农村自建住房建设相关标准和操作规范，严格按照设计图纸和操作规程施工；
（二）不得承揽未经依法审批的农村自建住房建设项目，不得偷工减料或者使用不符合工程质量要求的建筑材料和建筑构配件；
（三）采取安全施工措施，及时发现和消除施工、消防等安全隐患；
（四）法律、法规其他有关规定。
乡镇人民政府应当加强对村民自建住房施工现场的监督检查。有关单位和个人应当予以配合，不得拒绝或者阻碍。
分项义务 · 「建筑施工单位或者乡村建设工匠应当遵守下列规定：」
-/
def check_c797a636dfcc_18 := review .obligation 4
theorem rule_c797a636dfcc_18 (xs : List Item) :
    check_c797a636dfcc_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c797a636dfcc_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c797a636dfcc_18 (List.replicate 4 .yes) = .clear := by decide
example : check_c797a636dfcc_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_c797a636dfcc_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文
第十六条　有关部门应当依法履行下列职责：
（一）住房城乡建设行政主管部门对未取得规划许可证的建设项目不得核发施工许可证，不得进行建设工程竣工验收备案；
（二）发展改革、农业农村、林业、财政等有关行政主管部门在审批建设项目专项扶持资金申请报告时，依据国家相关专项资金管理办法，对无合法手续的项目不得批准核拨扶持资金，对已发放的专项扶持资金，应当依法追回；
（三）不动产登记部门对违法建筑物、构筑物、设施不得办理相关登记；
（四）卫生健康、市场监管、文化广电和旅游、生态环境、公安等行政主管部门接到协助拆除违法建筑物、构筑物、设施通知后，对申请使用违法建筑物、构筑物、设施从事经营活动的，不得核发相关证照；
（五）公安机关对以暴力、威胁或者其他方法阻碍依法执行职务的行为，应当立即制止；对组织、策划、教唆、煽动群众妨碍依法查封、强制拆除违法建筑物、构筑物、设施的人员，依法追究其法律责任。
分项义务 · 「有关部门应当依法履行下列职责：」
-/
def check_fc9e81568cf3_16 := review .obligation 5
theorem rule_fc9e81568cf3_16 (xs : List Item) :
    check_fc9e81568cf3_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_fc9e81568cf3_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_fc9e81568cf3_16 (List.replicate 5 .yes) = .clear := by decide
example : check_fc9e81568cf3_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_fc9e81568cf3_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文
第二十一条　有关单位在接到县级以上人民政府协助拆除违法建筑物、构筑物、设施通知后，应当遵守下列规定：
（一）供水、供电、供气等单位不得为违法建筑物、构筑物、设施提供相关服务，法律、法规另有规定的除外；
（二）设计单位、施工单位不得为违法建筑物、构筑物、设施提供相关工程设计服务或者施工作业；
（三）监理单位不得为违法建筑物、构筑物、设施提供相关工程监理服务。
分项义务 · 「有关单位在接到县级以上人民政府协助拆除违法建筑物、构筑物、设施通知后，应当遵守下列规定：」
-/
def check_fc9e81568cf3_21 := review .obligation 3
theorem rule_fc9e81568cf3_21 (xs : List Item) :
    check_fc9e81568cf3_21 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_fc9e81568cf3_21 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_fc9e81568cf3_21 (List.replicate 3 .yes) = .clear := by decide
example : check_fc9e81568cf3_21 (List.replicate 3 .unknown) = .pending := by decide
example : check_fc9e81568cf3_21 (List.replicate 2 .no) = .wrongCount := by decide

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文
第二十五条　违法建设有下列情形之一的，属于尚可采取改正措施消除对规划实施影响的情形：
（一）取得建设工程规划许可证或者乡村建设规划许可证，但是未按照许可证的要求进行建设，在限期内采取改正措施能够符合规划许可证要求的；
（二）未取得建设工程规划许可证或者乡村建设规划许可证即开工建设，但是建设工程设计方案已经通过城乡规划主管部门依法审定，建设内容符合经审定的建设工程设计方案要求的。
列举情形之一 · 「违法建设有下列情形之一的，属于尚可采取改正措施消除对规划实施影响的情形：」
-/
def check_fc9e81568cf3_25 := review .alternative 2
theorem rule_fc9e81568cf3_25 (xs : List Item) :
    check_fc9e81568cf3_25 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_fc9e81568cf3_25 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_fc9e81568cf3_25 (List.replicate 2 .no) = .clear := by decide
example : check_fc9e81568cf3_25 (List.replicate 2 .unknown) = .pending := by decide
example : check_fc9e81568cf3_25 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《平顶山市城区机动车停车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a80699bf20b5f
原文
第二十条　停车设施的经营管理者应当遵守下列规定：
（一）在停车场出入口设置醒目的停车场标志，标明经营者信息、开放时间、停车泊位数量、收费标准和监督电话；
（二）保持停车设施标志、标线等交通安全设施正常使用；
（三）维护车辆停放秩序和行驶秩序；
（四）按照规定收取停车费用；
（五）定期检定电子停车计时收费装置；
（六）法律、法规的其他规定。
分项义务 · 「停车设施的经营管理者应当遵守下列规定：」
-/
def check_93cc26c20709_20 := review .obligation 6
theorem rule_93cc26c20709_20 (xs : List Item) :
    check_93cc26c20709_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_93cc26c20709_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_93cc26c20709_20 (List.replicate 6 .yes) = .clear := by decide
example : check_93cc26c20709_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_93cc26c20709_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《平顶山市城区机动车停车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a80699bf20b5f
原文
第二十一条　机动车驾驶人停放车辆应当遵守下列规定：
（一）在允许停放的区域、时段停放车辆；
（二）服从管理人员指挥，按照交通标志和标线的指示行驶或者停放；
（三）正确使用和爱护停车设备、设施；
（四）按照规定缴纳停车费用；
（五）法律、法规的其他规定。
分项义务 · 「机动车驾驶人停放车辆应当遵守下列规定：」
-/
def check_93cc26c20709_21 := review .obligation 5
theorem rule_93cc26c20709_21 (xs : List Item) :
    check_93cc26c20709_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_93cc26c20709_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_93cc26c20709_21 (List.replicate 5 .yes) = .clear := by decide
example : check_93cc26c20709_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_93cc26c20709_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《平顶山市城区机动车停车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a80699bf20b5f
原文
第二十二条　任何单位和个人不得实施下列行为：
（一）擅自设置、毁损、撤除停车泊位标志、标线；
（二）擅自以设置地桩、地锁等方式圈占公共停车泊位；
（三）占用公共停车泊位从事车辆销售、维修、清洗等经营性活动；
（四）擅自收取停车费用；
（五）违规占用无障碍停车泊位；
（六）非新能源汽车占用新能源汽车专用泊位停放；
（七）将废弃机动车在道路、广场等公共区域停放；
（八）违反法律、法规规定的其他行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_93cc26c20709_22 := review .prohibition 8
theorem rule_93cc26c20709_22 (xs : List Item) :
    check_93cc26c20709_22 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_93cc26c20709_22 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_93cc26c20709_22 (List.replicate 8 .no) = .clear := by decide
example : check_93cc26c20709_22 (List.replicate 8 .unknown) = .pending := by decide
example : check_93cc26c20709_22 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文
第二条　本市行政区域内城市公共汽车客运的规划、建设、运营、安全、管理等，适用本条例。
地域和事项 · 「本市行政区域内城市公共汽车客运的规划、建设、运营、安全、管理等，适用本条例。」
-/
def domain_010104d99d63_2 : Domain := ⟨"河南省", "平顶山市", "城市公共汽车客运的规划、建设、运营、安全、管理等", false⟩
def check_010104d99d63_2 := route domain_010104d99d63_2
theorem rule_010104d99d63_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_010104d99d63_2 p c fact other = .included ↔ territory domain_010104d99d63_2 p c ∧
    fact domain_010104d99d63_2.subject = .yes ∧ (domain_010104d99d63_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_010104d99d63_2 p c fact other
example : check_010104d99d63_2 "河南省" "平顶山市" (fun _ => .yes) .no = .included := by decide
example : check_010104d99d63_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_010104d99d63_2 "河南省" "平顶山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文
第十条　城市市容和环境卫生责任区的责任人应当履行下列责任：
（一）保持城市市容整洁，无乱设摊、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放、乱圈占、乱停放等情形；
（二）保持环境卫生，按照规定维护环境卫生设施，无暴露垃圾、粪便、污水和引发病媒生物孳生的其他污染源，及时清除影响通行的积雪残冰；
（三）对责任区内发生损害城市市容和环境卫生的行为予以劝阻，被劝阻人拒不改正的，及时向城市市容和环境卫生行政主管部门报告；
（四）法律、法规规定的其他城市市容和环境卫生管理责任。
分项义务 · 「城市市容和环境卫生责任区的责任人应当履行下列责任：」
-/
def check_f98936faa82b_10 := review .obligation 4
theorem rule_f98936faa82b_10 (xs : List Item) :
    check_f98936faa82b_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_f98936faa82b_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_f98936faa82b_10 (List.replicate 4 .yes) = .clear := by decide
example : check_f98936faa82b_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_f98936faa82b_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文
第二十六条　城市河道、人工湖等景观水系应当符合下列要求：
（一）水面保持清洁，及时清除塑料袋、油污、动物尸体、有害水生植物等漂浮废物，水体无发绿、发黑、发臭等污染现象；
（二）岸坡保持整洁完好，无破损，无堆放垃圾，无定置渔网、渔箱，亲水平台等休闲设施安全、整洁、完好；
（三）码头等临水建筑和船舶保持容貌整洁。
分项义务 · 「城市河道、人工湖等景观水系应当符合下列要求：」
-/
def check_f98936faa82b_26 := review .obligation 3
theorem rule_f98936faa82b_26 (xs : List Item) :
    check_f98936faa82b_26 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_f98936faa82b_26 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_f98936faa82b_26 (List.replicate 3 .yes) = .clear := by decide
example : check_f98936faa82b_26 (List.replicate 3 .unknown) = .pending := by decide
example : check_f98936faa82b_26 (List.replicate 2 .no) = .wrongCount := by decide

/- 《平顶山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19417844b9c
原文
第二条　本市行政区域内居民住宅区的消防安全管理，适用本条例。
本条例所称居民住宅区是指供居民居住使用的建筑及配套的设施、设备和相关场地，包括城镇居民住宅区、农村居民集中居住区域等。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本市行政区域内居民住宅区的消防安全管理，适用本条例。」
-/
def domain_9665922ead78_2 : Domain := ⟨"河南省", "平顶山市", "居民住宅区的消防安全管理", false⟩
def check_9665922ead78_2 := route domain_9665922ead78_2
theorem rule_9665922ead78_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9665922ead78_2 p c fact other = .included ↔ territory domain_9665922ead78_2 p c ∧
    fact domain_9665922ead78_2.subject = .yes ∧ (domain_9665922ead78_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9665922ead78_2 p c fact other
example : check_9665922ead78_2 "河南省" "平顶山市" (fun _ => .yes) .no = .included := by decide
example : check_9665922ead78_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9665922ead78_2 "河南省" "平顶山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《平顶山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19417844b9c
原文
第二十七条　在居民住宅区，任何单位和个人不得实施下列行为：
（一）遮挡、覆盖疏散指示标志，占用、堵塞、封闭疏散通道、安全出口、消防车通道；
（二）占用、堵塞、封闭消防车登高作业场地，在消防车通道上方、登高作业面设置妨碍消防车作业的障碍物；
（三）在建筑的公共门厅、疏散走道、楼梯间、安全出口及居住场所内停放电动车或者对其充电；
（四）损坏、挪用或者擅自拆除、停用消防设施、器材；
（五）埋压、圈占、遮挡消火栓或者占用防火间距；
（六）妨碍防火门、防火卷帘的正常使用，或者拆除防火门、防火卷帘；
（七）侵占、损坏建筑共用部位、共用设施设备影响消防安全；
（八）违反燃气安全使用规定，擅自安装、改装、拆除燃气设备和用具；
（九）在人员密集场所的窗户、阳台安装影响逃生和灭火救援的防盗网、户外广告、大型显示器等障碍物；
（十）其他影响消防安全的行为。
分项禁止 · 「在居民住宅区，任何单位和个人不得实施下列行为：」
-/
def check_9665922ead78_27 := review .prohibition 10
theorem rule_9665922ead78_27 (xs : List Item) :
    check_9665922ead78_27 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_9665922ead78_27 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_9665922ead78_27 (List.replicate 10 .no) = .clear := by decide
example : check_9665922ead78_27 (List.replicate 10 .unknown) = .pending := by decide
example : check_9665922ead78_27 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《平顶山市建设工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b89881f465e
原文
第九条　建设单位应当遵守下列规定：
（一）制定建设工地扬尘污染的评估和防治措施，并列入建设项目环境影响评价文件；
（二）将建设工地防治扬尘污染费用列入工程造价，并在施工承包合同中予以明确，按时足额拨付；
（三）明确施工单位的建设工地扬尘污染防治责任，并列入招标文件和施工承包合同；
（四）监督施工单位落实扬尘污染防治措施；
（五）暂时不能开工的建设用地，应当对其裸露地面进行覆盖；超过三个月的，应当进行绿化、铺装或者遮盖。
分项义务 · 「建设单位应当遵守下列规定：」
-/
def check_a44181cdb2bd_9 := review .obligation 5
theorem rule_a44181cdb2bd_9 (xs : List Item) :
    check_a44181cdb2bd_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a44181cdb2bd_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a44181cdb2bd_9 (List.replicate 5 .yes) = .clear := by decide
example : check_a44181cdb2bd_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_a44181cdb2bd_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《平顶山市建设工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b89881f465e
原文
第十条　施工单位应当遵守下列规定：
（一）依照施工合同约定，具体承担建设工程施工工地扬尘污染防治工作，配备相关管理人员，落实施工工地各项扬尘污染防治措施，建立施工工地扬尘污染防治检查制度，定期组织建设工程施工工地扬尘污染防治专项检查；
（二）建立施工工地扬尘污染防治公示制度，在施工工地出入口将工程概况、扬尘污染防治措施、建设各方责任单位名称及项目负责人姓名、本企业以及工程所在地负有扬尘污染防治监督管理职责的部门及其举报电话等信息向社会公示，接受社会监督；
（三）在项目实施前编制防治扬尘污染费用使用计划，确保防治扬尘污染费用落实到位；
（四）与具备相应资格的运输企业、建筑废弃物处置场所签订处置协议，及时清运建筑土方、工程渣土、建筑废弃物等散装物料。
分项义务 · 「施工单位应当遵守下列规定：」
-/
def check_a44181cdb2bd_10 := review .obligation 4
theorem rule_a44181cdb2bd_10 (xs : List Item) :
    check_a44181cdb2bd_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a44181cdb2bd_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a44181cdb2bd_10 (List.replicate 4 .yes) = .clear := by decide
example : check_a44181cdb2bd_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_a44181cdb2bd_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《平顶山市建设工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b89881f465e
原文
第十六条　绿化施工和养护作业除应当遵守本条例第十二条的规定外，还应当遵守下列规定：
（一）绿化作业土壤不得直接倾倒在道路上，种植土、弃土及时清运，不能及时清运的，采取覆盖、洒水等防尘措施；
（二）栽植行道树所挖树穴不能及时栽植的，对种植土和树穴采取覆盖、洒水等防尘措施，并设置警示标志；
（三）道路中心隔离带、分车带以及路边绿化时，回填土边缘应当低于路缘石；
（四）实施翻土施肥、消毒等工序导致土地裸露的，采取有效措施防治扬尘污染。
分项义务 · 「绿化施工和养护作业除应当遵守本条例第十二条的规定外，还应当遵守下列规定：」
-/
def check_a44181cdb2bd_16 := review .obligation 4
theorem rule_a44181cdb2bd_16 (xs : List Item) :
    check_a44181cdb2bd_16 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a44181cdb2bd_16 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a44181cdb2bd_16 (List.replicate 4 .yes) = .clear := by decide
example : check_a44181cdb2bd_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_a44181cdb2bd_16 (List.replicate 3 .no) = .wrongCount := by decide

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作及相关活动。
本条例所称文明行为，是指遵守宪法和法律、法规，体现社会主义核心价值观，符合新时代社会主义道德要求，传承和弘扬中华优秀传统文化，维护公序良俗，引领社会风尚，推动社会文明进步的行为。
本条例未做规定的，适用有关法律、法规的规定。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作及相关活动。」
-/
def domain_050614f793e3_2 : Domain := ⟨"河南省", "平顶山市", "的文明行为促进工作及相关活动", false⟩
def check_050614f793e3_2 := route domain_050614f793e3_2
theorem rule_050614f793e3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_050614f793e3_2 p c fact other = .included ↔ territory domain_050614f793e3_2 p c ∧
    fact domain_050614f793e3_2.subject = .yes ∧ (domain_050614f793e3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_050614f793e3_2 p c fact other
example : check_050614f793e3_2 "河南省" "平顶山市" (fun _ => .yes) .no = .included := by decide
example : check_050614f793e3_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_050614f793e3_2 "河南省" "平顶山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文
第二十三条　在河道管理范围内，禁止下列行为：
（一）修建围堤、阻水渠道、阻水道路；
（二）种植高秆农作物、芦苇、杞柳、荻柴和树木，堤防防护林除外；
（三）挖筑鱼塘；
（四）网箱、围网水产养殖；
（五）设置拦河渔具、地笼网等捕鱼工具；
（六）弃置矿渣、石渣、煤灰、泥土、垃圾等；
（七）堆放、倾倒、掩埋、排放污染水体的物体；
（八）在河道内清洗装贮过油类或者有毒污染物的车辆、容器；
（九）法律、法规禁止的其他行为。
分项禁止 · 「在河道管理范围内，禁止下列行为：」
-/
def check_64c74ade5b74_23 := review .prohibition 9
theorem rule_64c74ade5b74_23 (xs : List Item) :
    check_64c74ade5b74_23 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_64c74ade5b74_23 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_64c74ade5b74_23 (List.replicate 9 .no) = .clear := by decide
example : check_64c74ade5b74_23 (List.replicate 9 .unknown) = .pending := by decide
example : check_64c74ade5b74_23 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文
第三十一条　从事河道采砂活动应当遵守下列规定：
（一）按照河道采砂许可证规定的开采地点、期限、范围、深度、作业方式等进行采砂；
（二）不得将河道采砂业务转包给其他单位和个人；
（三）及时将砂石清运出河道、平整弃料堆体、修复河道生态；
（四）按照夜间停歇制度，严格在规定时间段内采砂；
（五）法律、法规的其他有关规定。
分项义务 · 「从事河道采砂活动应当遵守下列规定：」
-/
def check_64c74ade5b74_31 := review .obligation 5
theorem rule_64c74ade5b74_31 (xs : List Item) :
    check_64c74ade5b74_31 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_64c74ade5b74_31 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_64c74ade5b74_31 (List.replicate 5 .yes) = .clear := by decide
example : check_64c74ade5b74_31 (List.replicate 5 .unknown) = .pending := by decide
example : check_64c74ade5b74_31 (List.replicate 4 .no) = .wrongCount := by decide

/- 《平顶山市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bec9e1249c1
原文
第二条　本市行政区域内的节约用水及其管理活动，适用本条例。
地域和事项 · 「本市行政区域内的节约用水及其管理活动，适用本条例。」
-/
def domain_e66fd5f03f7b_2 : Domain := ⟨"河南省", "平顶山市", "的节约用水及其管理活动", false⟩
def check_e66fd5f03f7b_2 := route domain_e66fd5f03f7b_2
theorem rule_e66fd5f03f7b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e66fd5f03f7b_2 p c fact other = .included ↔ territory domain_e66fd5f03f7b_2 p c ∧
    fact domain_e66fd5f03f7b_2.subject = .yes ∧ (domain_e66fd5f03f7b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e66fd5f03f7b_2 p c fact other
example : check_e66fd5f03f7b_2 "河南省" "平顶山市" (fun _ => .yes) .no = .included := by decide
example : check_e66fd5f03f7b_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e66fd5f03f7b_2 "河南省" "平顶山市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
