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

/- 《济南市行政村档案管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d500e11405
原文
第二条　本办法适用于本市行政区域内行政村的档案管理工作。
地域和事项 · 「本办法适用于本市行政区域内行政村的档案管理工作。」
-/
def domain_3e43724c290b_2 : Domain := ⟨"山东省", "济南市", "行政村的档案管理工作", false⟩
def check_3e43724c290b_2 := route domain_3e43724c290b_2
theorem rule_3e43724c290b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3e43724c290b_2 p c fact other = .included ↔ territory domain_3e43724c290b_2 p c ∧
    fact domain_3e43724c290b_2.subject = .yes ∧ (domain_3e43724c290b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3e43724c290b_2 p c fact other
example : check_3e43724c290b_2 "山东省" "济南市" (fun _ => .yes) .no = .included := by decide
example : check_3e43724c290b_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3e43724c290b_2 "山东省" "济南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济南市人工影响天气安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf8b3d973009
原文
第二条　本规定适用于本市行政区域内人工影响天气安全管理等活动。
本规定所称人工影响天气，是指在适宜条件下通过科技手段对局部大气的物理、化学过程进行人工影响，合理开发利用空中云水资源，实现增雨雪、防雹、消减雨雾、防霜等目的的活动。
地域和事项 · 「本规定适用于本市行政区域内人工影响天气安全管理等活动。」
-/
def domain_db1af6d6b201_2 : Domain := ⟨"山东省", "济南市", "人工影响天气安全管理等活动", false⟩
def check_db1af6d6b201_2 := route domain_db1af6d6b201_2
theorem rule_db1af6d6b201_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_db1af6d6b201_2 p c fact other = .included ↔ territory domain_db1af6d6b201_2 p c ∧
    fact domain_db1af6d6b201_2.subject = .yes ∧ (domain_db1af6d6b201_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_db1af6d6b201_2 p c fact other
example : check_db1af6d6b201_2 "山东省" "济南市" (fun _ => .yes) .no = .included := by decide
example : check_db1af6d6b201_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_db1af6d6b201_2 "山东省" "济南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济南市人工影响天气安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf8b3d973009
原文
第五条　人工影响天气作业点和作业环境依法受到保护，任何单位和个人不得实施下列行为：
（一）在高炮作业点周边500米、火箭作业点周边100米范围内新建、改建、扩建建（构）筑物妨碍人工影响天气作业安全；
（二）侵占人工影响天气作业场地；
（三）损毁、擅自移动人工影响天气作业设施、设备；
（四）破坏人工影响天气作业点水电线路、交通道路；
（五）扰乱实施人工影响天气作业秩序；
（六）其他危害人工影响天气作业的行为。
分项禁止 · 「人工影响天气作业点和作业环境依法受到保护，任何单位和个人不得实施下列行为：」
-/
def check_db1af6d6b201_5 := review .prohibition 6
theorem rule_db1af6d6b201_5 (xs : List Item) :
    check_db1af6d6b201_5 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_db1af6d6b201_5 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_db1af6d6b201_5 (List.replicate 6 .no) = .clear := by decide
example : check_db1af6d6b201_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_db1af6d6b201_5 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文
第二十九条　职工代表应当履行下列义务：
（一）遵守法律、法规、企业的规章制度，保守企业的商业和技术秘密，做好本职工作；
（二）听取和反映所在选举单位职工对企业生产经营、管理以及涉及职工切身利益等方面的意见、建议和要求；
（三）每年向所在选举单位职工述职，接受职工的评议和监督；
（四）执行职工代表大会的决议，完成职工代表大会交付的任务；
（五）法律、法规规定的其他义务。
分项义务 · 「职工代表应当履行下列义务：」
-/
def check_441b8cf717e2_29 := review .obligation 5
theorem rule_441b8cf717e2_29 (xs : List Item) :
    check_441b8cf717e2_29 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_441b8cf717e2_29 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_441b8cf717e2_29 (List.replicate 5 .yes) = .clear := by decide
example : check_441b8cf717e2_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_441b8cf717e2_29 (List.replicate 4 .no) = .wrongCount := by decide

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文
第三十二条　企业工会是职工代表大会的工作机构，负责职工代表大会的日常工作，并履行下列职责：
（一）制定职工代表选举和罢免办法，组织职工选举职工代表，负责将职工代表大会代表名单在本选举单位内进行公示；
（二）负责职工代表大会会议的筹备工作和组织工作，征集代表提案，提出职工代表大会的议题、议程和日程建议；
（三）主持召开职工代表大会代表团（组）长和专门委员会（小组）负责人联席会议；
（四）组织专门委员会（小组）进行调查研究，向职工代表大会提出建议，检查督促职工代表大会决议的执行情况，发动职工落实职工代表大会决议；
（五）受理职工的申诉和征集职工的建议，维护职工的合法权益；
（六）宣传有关民主管理的法律、法规和政策，增强职工参与民主管理的意识，提高职工素质和参与能力；
（七）法律、法规规定的其他事项。
分项义务 · 「企业工会是职工代表大会的工作机构，负责职工代表大会的日常工作，并履行下列职责：」
-/
def check_441b8cf717e2_32 := review .obligation 7
theorem rule_441b8cf717e2_32 (xs : List Item) :
    check_441b8cf717e2_32 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_441b8cf717e2_32 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_441b8cf717e2_32 (List.replicate 7 .yes) = .clear := by decide
example : check_441b8cf717e2_32 (List.replicate 7 .unknown) = .pending := by decide
example : check_441b8cf717e2_32 (List.replicate 6 .no) = .wrongCount := by decide

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文
第二条　本市行政区域内与优化营商环境相关的工作，适用本条例。
地域和事项 · 「本市行政区域内与优化营商环境相关的工作，适用本条例。」
-/
def domain_3f81740941e3_2 : Domain := ⟨"山东省", "济南市", "与优化营商环境相关的工作", false⟩
def check_3f81740941e3_2 := route domain_3f81740941e3_2
theorem rule_3f81740941e3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3f81740941e3_2 p c fact other = .included ↔ territory domain_3f81740941e3_2 p c ∧
    fact domain_3f81740941e3_2.subject = .yes ∧ (domain_3f81740941e3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3f81740941e3_2 p c fact other
example : check_3f81740941e3_2 "山东省" "济南市" (fun _ => .yes) .no = .included := by decide
example : check_3f81740941e3_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3f81740941e3_2 "山东省" "济南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文
第十六条　市、区县人民政府有关部门应当依法制定并向社会公开行政审批中介服务事项清单，需要委托中介服务机构提供技术性服务的，应当通过竞争性方式选择，并自行承担服务费用。
中介服务机构应当公开中介服务的条件、流程、时限和收费标准，依法规范、诚实守信，为市场主体提供质量合格的服务。市场主体有权自主选择中介服务机构。
涉及中介服务的事项，有关部门不得实施下列行为：
（一）对通过征求有关部门意见、加强事中事后监管能够解决的事项设定中介服务；
（二）对市场主体按照要求可以自行完成的事项设定中介服务；
（三）将现有的或者已经取消的行政审批事项转为中介服务；
（四）将一项中介服务拆分为多个中介服务事项；
（五）指定或者变相指定中介服务机构；
（六）中介服务费用转嫁给市场主体承担。
分项禁止 · 「涉及中介服务的事项，有关部门不得实施下列行为：」
-/
def check_3f81740941e3_16 := review .prohibition 6
theorem rule_3f81740941e3_16 (xs : List Item) :
    check_3f81740941e3_16 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_3f81740941e3_16 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_3f81740941e3_16 (List.replicate 6 .no) = .clear := by decide
example : check_3f81740941e3_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_3f81740941e3_16 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《济南市保障残疾人合法权益的若干规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4efb6fc7b07
原文
第二条　本市行政区域内的残疾人保障工作及其相关的活动，适用本规定。
地域和事项 · 「本市行政区域内的残疾人保障工作及其相关的活动，适用本规定。」
-/
def domain_1f90cda263ef_2 : Domain := ⟨"山东省", "济南市", "的残疾人保障工作及其相关的活动", false⟩
def check_1f90cda263ef_2 := route domain_1f90cda263ef_2
theorem rule_1f90cda263ef_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1f90cda263ef_2 p c fact other = .included ↔ territory domain_1f90cda263ef_2 p c ∧
    fact domain_1f90cda263ef_2.subject = .yes ∧ (domain_1f90cda263ef_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1f90cda263ef_2 p c fact other
example : check_1f90cda263ef_2 "山东省" "济南市" (fun _ => .yes) .no = .included := by decide
example : check_1f90cda263ef_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1f90cda263ef_2 "山东省" "济南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济南市保障老年人合法权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b39cb0a0e
原文
第二条　本规定适用于本市行政区域内的老年人权益保障活动。
本规定所称老年人是指六十周岁以上的公民。
地域和事项 · 「本规定适用于本市行政区域内的老年人权益保障活动。」
-/
def domain_a7c6648bb08a_2 : Domain := ⟨"山东省", "济南市", "的老年人权益保障活动", false⟩
def check_a7c6648bb08a_2 := route domain_a7c6648bb08a_2
theorem rule_a7c6648bb08a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a7c6648bb08a_2 p c fact other = .included ↔ territory domain_a7c6648bb08a_2 p c ∧
    fact domain_a7c6648bb08a_2.subject = .yes ∧ (domain_a7c6648bb08a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a7c6648bb08a_2 p c fact other
example : check_a7c6648bb08a_2 "山东省" "济南市" (fun _ => .yes) .no = .included := by decide
example : check_a7c6648bb08a_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a7c6648bb08a_2 "山东省" "济南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文
第二十一条　根据规划独立建设的公共停车场、建筑物配建的公共停车场，设置停车泊位应当符合下列条件：
（一）按照规范设置停车场标志牌；
（二）使用混凝土、沥青、砂石或者植草砖等进行地面硬化处理，并保持坚实、平整；
（三）按照标准设置交通标志，划设交通标线、泊位标线、停泊方向和车辆进出引导标志，对停车泊位进行编号；
（四）安装车轮定位器；
（五）按照标准和规范配备通风、照明、排水等设施设备，并保障其正常使用；
（六）按照标准和规范设置停车场的出入口；
（七）按照标准设置视频监控、出入口控制、车牌识别等安全技术防范系统，并保障其安全运行；
（八）按照规定配建、加装电动汽车充电基础设施，配套用电设备、线路应当符合相关技术规范，保证用电安全；
（九）按照规定设置并标明专用的无障碍停车位；
（十）符合建设工程消防技术标准要求，按照规定配置消防设备、设施，并保持消防车通道畅通；
（十一）法律、法规规定的其他要求。
在城市道路红线以外临时占地设置的公共停车场设置停车泊位应当符合第一款第一项、第二项、第五项、第六项、第十项的有关规定。
利用桥下空间设置停车泊位的，还应当符合桥梁养护相关技术规范要求，不得影响桥梁的管理维护、使用功能和结构安全。
分项义务 · 「根据规划独立建设的公共停车场、建筑物配建的公共停车场，设置停车泊位应当符合下列条件：」
-/
def check_097c51d32d21_21 := review .obligation 11
theorem rule_097c51d32d21_21 (xs : List Item) :
    check_097c51d32d21_21 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_097c51d32d21_21 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_097c51d32d21_21 (List.replicate 11 .yes) = .clear := by decide
example : check_097c51d32d21_21 (List.replicate 11 .unknown) = .pending := by decide
example : check_097c51d32d21_21 (List.replicate 10 .no) = .wrongCount := by decide

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文
第二十二条　公安机关交通管理部门根据道路交通状况和区域停车需求，可以在城市道路规定范围内设置道路停车泊位并适时增减，向社会公示。
设置道路停车泊位应当遵守下列规定：
（一）保障道路交通有序、畅通；
（二）保障车辆和行人通行安全；
（三）合理确定停车泊位数量，集约利用道路资源；
（四）按照国家标准划设道路停车泊位标志和标线，对停车泊位进行编号；
（五）符合国家关于道路停车泊位施划规范的其他要求。
分项义务 · 「设置道路停车泊位应当遵守下列规定：」
-/
def check_097c51d32d21_22 := review .obligation 5
theorem rule_097c51d32d21_22 (xs : List Item) :
    check_097c51d32d21_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_097c51d32d21_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_097c51d32d21_22 (List.replicate 5 .yes) = .clear := by decide
example : check_097c51d32d21_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_097c51d32d21_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文
第二十八条　在公共停车场或者道路停车泊位停放车辆，应当遵守下列规定：
（一）在允许停放的时段停放车辆；
（二）遵守管理规定，服从管理人员指挥，按照交通标志和标线的指示行驶或者停放，不得占用消防车通道；
（三）不得故意损坏停车设施、设备；
（四）不得停放载有爆炸性、毒害性、放射性、腐蚀性等危险物品的车辆；
（五）非残疾人驾驶的机动车不得占用无障碍停车位；
（六）按照规定标准缴纳停车费用；
（七）因突发事件、交通管制、应急抢险等需要车辆立即驶离的，应当驶离；
（八）法律、法规规定的其他情形。
在道路停车泊位停车的，不得逆向停放车辆。
分项义务 · 「在公共停车场或者道路停车泊位停放车辆，应当遵守下列规定：」
-/
def check_097c51d32d21_28 := review .obligation 8
theorem rule_097c51d32d21_28 (xs : List Item) :
    check_097c51d32d21_28 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_097c51d32d21_28 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_097c51d32d21_28 (List.replicate 8 .yes) = .clear := by decide
example : check_097c51d32d21_28 (List.replicate 8 .unknown) = .pending := by decide
example : check_097c51d32d21_28 (List.replicate 7 .no) = .wrongCount := by decide

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文
第三十三条　公共停车场、道路停车泊位管理者应当遵守下列规定：
（一）配备相应的管理人员，负责维护停车秩序，提供停车服务，协助疏导停车场出入口的交通；
（二）实行电子收费的停车场，同时提供现金收费服务，满足多元化支付需求；
（三）做好停车场防火、防汛、防盗等安全防范工作；
（四）在停车场内发生火警、交通事故以及治安、刑事案件等情况时，采取应急措施并及时向有关部门报告；
（五）依法应当遵守的其他规定。
道路停车泊位管理者不得将停车泊位出租给单位或者个人使用。
分项义务 · 「公共停车场、道路停车泊位管理者应当遵守下列规定：」
-/
def check_097c51d32d21_33 := review .obligation 5
theorem rule_097c51d32d21_33 (xs : List Item) :
    check_097c51d32d21_33 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_097c51d32d21_33 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_097c51d32d21_33 (List.replicate 5 .yes) = .clear := by decide
example : check_097c51d32d21_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_097c51d32d21_33 (List.replicate 4 .no) = .wrongCount := by decide

/- 《济南市公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285904bc1863
原文
第四条　公安机关在公共场所治安管理中，应当履行下列职责：
（一）督促落实各项安全措施，组织、指导治安责任人和治安保卫人员的业务培训工作；
（二）进行治安安全检查，发现隐患及时提出整改措施并督促整改；
（三）及时查处治安案件，处置突发事件和治安灾害事故。
分项义务 · 「公安机关在公共场所治安管理中，应当履行下列职责：」
-/
def check_36bd767f9057_4 := review .obligation 3
theorem rule_36bd767f9057_4 (xs : List Item) :
    check_36bd767f9057_4 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_36bd767f9057_4 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_36bd767f9057_4 (List.replicate 3 .yes) = .clear := by decide
example : check_36bd767f9057_4 (List.replicate 3 .unknown) = .pending := by decide
example : check_36bd767f9057_4 (List.replicate 2 .no) = .wrongCount := by decide

/- 《济南市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840056c7f81
原文
第六条　禁止吸烟的公共场所的管理单位应当履行下列职责：
（一）制定本单位禁止吸烟的制度和措施；
（二）在禁止吸烟的公共场所设置统一的禁止吸烟标志；
（三）在禁止吸烟的公共场所不得设置吸烟器具和附有烟草广告的标志。
禁止吸烟的公共场所的管理单位应当配备检查人员。
分项义务 · 「禁止吸烟的公共场所的管理单位应当履行下列职责：」
-/
def check_b2e6a5198328_6 := review .obligation 3
theorem rule_b2e6a5198328_6 (xs : List Item) :
    check_b2e6a5198328_6 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b2e6a5198328_6 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b2e6a5198328_6 (List.replicate 3 .yes) = .clear := by decide
example : check_b2e6a5198328_6 (List.replicate 3 .unknown) = .pending := by decide
example : check_b2e6a5198328_6 (List.replicate 2 .no) = .wrongCount := by decide

/- 《济南市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1666f8c8321ca
原文
第二条　本市行政区域内单用途预付卡经营活动及其监督管理，适用本条例。
本条例所称单用途预付卡（以下简称预付卡），是指经营者以预收资金方式面向消费者发行的，供消费者按照约定仅在经营者及其所属集团、同一品牌特许经营体系内，按照自愿有偿的原则，以分次或者计时等方式，兑付商品或者服务的实体凭证或者虚拟凭证。实体凭证包括磁条卡、芯片卡、纸券等载体；虚拟凭证包括密码、串码、图形、生物特征信息以及其他约定信息等载体。
地域和事项 · 「本市行政区域内单用途预付卡经营活动及其监督管理，适用本条例。」
-/
def domain_d69e5555fb81_2 : Domain := ⟨"山东省", "济南市", "单用途预付卡经营活动及其监督管理", false⟩
def check_d69e5555fb81_2 := route domain_d69e5555fb81_2
theorem rule_d69e5555fb81_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d69e5555fb81_2 p c fact other = .included ↔ territory domain_d69e5555fb81_2 p c ∧
    fact domain_d69e5555fb81_2.subject = .yes ∧ (domain_d69e5555fb81_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d69e5555fb81_2 p c fact other
example : check_d69e5555fb81_2 "山东省" "济南市" (fun _ => .yes) .no = .included := by decide
example : check_d69e5555fb81_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d69e5555fb81_2 "山东省" "济南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文
第二条　本市行政区域内历史文化名城的保护和监督管理，适用本条例。
地域和事项 · 「本市行政区域内历史文化名城的保护和监督管理，适用本条例。」
-/
def domain_bf198918c95b_2 : Domain := ⟨"山东省", "济南市", "历史文化名城的保护和监督管理", false⟩
def check_bf198918c95b_2 := route domain_bf198918c95b_2
theorem rule_bf198918c95b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bf198918c95b_2 p c fact other = .included ↔ territory domain_bf198918c95b_2 p c ∧
    fact domain_bf198918c95b_2.subject = .yes ∧ (domain_bf198918c95b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bf198918c95b_2 p c fact other
example : check_bf198918c95b_2 "山东省" "济南市" (fun _ => .yes) .no = .included := by decide
example : check_bf198918c95b_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bf198918c95b_2 "山东省" "济南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文
第二十一条　市、县自然资源和规划主管部门应当会同同级文物、住房和城乡建设主管部门，编制历史建筑的保护图则，经专家论证后，报本级人民政府确定公布。
历史建筑保护图则用于指导历史建筑保护工作，应当包括下列内容：
（一）名称、所在位置和建设年代；
（二）核心价值要素；
（三）保护类别、保护要求和利用建议；
（四）保护范围、建设活动控制要求和禁止使用功能；
（五）法律、法规规定的其他内容。
市、县自然资源和规划主管部门应当将历史建筑保护图则及使用说明书，免费向所有权人、使用人、管理人（代管人）和物业服务单位提供。
分项义务 · 「历史建筑保护图则用于指导历史建筑保护工作，应当包括下列内容：」
-/
def check_bf198918c95b_21 := review .obligation 5
theorem rule_bf198918c95b_21 (xs : List Item) :
    check_bf198918c95b_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_bf198918c95b_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_bf198918c95b_21 (List.replicate 5 .yes) = .clear := by decide
example : check_bf198918c95b_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_bf198918c95b_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文
第三十九条　市、县自然资源和规划主管部门应当会同同级住房和城乡建设主管部门建立历史建筑档案。
历史建筑档案应当包括下列内容：
（一）建筑艺术特征、历史特征、建设年代及稀有程度；
（二）建筑保护图则；
（三）建筑的使用现状和权属变化情况；
（四）建筑修缮、装饰装修、迁移和拆除过程中形成的文字、图纸、图片和影像等资料；
（五）建筑的测绘信息记录和相关资料；
（六）其他需要保存的资料。
历史建筑保护责任人应当配合历史建筑的建档调查、测绘工作。
分项义务 · 「历史建筑档案应当包括下列内容：」
-/
def check_bf198918c95b_39 := review .obligation 6
theorem rule_bf198918c95b_39 (xs : List Item) :
    check_bf198918c95b_39 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_bf198918c95b_39 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_bf198918c95b_39 (List.replicate 6 .yes) = .clear := by decide
example : check_bf198918c95b_39 (List.replicate 6 .unknown) = .pending := by decide
example : check_bf198918c95b_39 (List.replicate 5 .no) = .wrongCount := by decide

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文
第三十五条　在名泉泉池、泉渠及沿岸禁止下列行为：
（一）填埋、占压、损毁名泉泉池、泉渠及其人文景观；
（二）排放污水；
（三）排放、倾倒工业废渣、城镇垃圾或者其他废弃物；
（四）排放、倾倒个人产生的垃圾、污物；
（五）洗澡、清洗车辆、洗涮物品；
（六）法律、法规规定的其他妨碍名泉保护、有碍名泉风貌、污染泉水的行为。
除市人民政府设置的泉水游泳场所外，禁止在名泉泉池、泉渠内游泳。
分项禁止 · 「在名泉泉池、泉渠及沿岸禁止下列行为：」
-/
def check_c423a8a4710f_35 := review .prohibition 6
theorem rule_c423a8a4710f_35 (xs : List Item) :
    check_c423a8a4710f_35 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_c423a8a4710f_35 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_c423a8a4710f_35 (List.replicate 6 .no) = .clear := by decide
example : check_c423a8a4710f_35 (List.replicate 6 .unknown) = .pending := by decide
example : check_c423a8a4710f_35 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《济南市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
原文
第二条　本市行政区域内地名的命名、使用、标志设置及其相关的管理活动，适用本办法。
地域和事项 · 「本市行政区域内地名的命名、使用、标志设置及其相关的管理活动，适用本办法。」
-/
def domain_d29f06259dff_2 : Domain := ⟨"山东省", "济南市", "地名的命名、使用、标志设置及其相关的管理活动", false⟩
def check_d29f06259dff_2 := route domain_d29f06259dff_2
theorem rule_d29f06259dff_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d29f06259dff_2 p c fact other = .included ↔ territory domain_d29f06259dff_2 p c ∧
    fact domain_d29f06259dff_2.subject = .yes ∧ (domain_d29f06259dff_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d29f06259dff_2 p c fact other
example : check_d29f06259dff_2 "山东省" "济南市" (fun _ => .yes) .no = .included := by decide
example : check_d29f06259dff_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d29f06259dff_2 "山东省" "济南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济南市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
原文
第七条　地名的命名应当遵循下列规定：
（一）维护国家主权、领土完整和民族尊严，有利于人民团结，符合社会道德风尚和人们的认知习惯；
（二）体现当地历史、文化、地理或者经济特征，与城市规划所确定的使用功能相适应，符合命名对象的性质、功能、形态、规模和环境等实际情况；
（三）一般不以人名、外国地名和外国词汇音译的词语作地名，禁止使用国家领导人的名字作地名；
（四）一地一名，名地相符，派生地名与主地名相协调；
（五）用字符合国家通用语言文字的规定。
乡（镇）一般以乡（镇）人民政府驻地的村名命名。
分项义务 · 「地名的命名应当遵循下列规定：」
-/
def check_d29f06259dff_7 := review .obligation 5
theorem rule_d29f06259dff_7 (xs : List Item) :
    check_d29f06259dff_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d29f06259dff_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d29f06259dff_7 (List.replicate 5 .yes) = .clear := by decide
example : check_d29f06259dff_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_d29f06259dff_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《济南市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
原文
第三十条　地名标志的设置应当符合下列规定：
（一）点状地域至少设置一处标志；
（二）片状地域根据范围大小设置两处以上标志；
（三）线状地域在起点、终点、交叉路口必须设置标志，必要时在适当地段增设标志；
（四）国家有关技术规范。
分项义务 · 「地名标志的设置应当符合下列规定：」
-/
def check_d29f06259dff_30 := review .obligation 4
theorem rule_d29f06259dff_30 (xs : List Item) :
    check_d29f06259dff_30 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d29f06259dff_30 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d29f06259dff_30 (List.replicate 4 .yes) = .clear := by decide
example : check_d29f06259dff_30 (List.replicate 4 .unknown) = .pending := by decide
example : check_d29f06259dff_30 (List.replicate 3 .no) = .wrongCount := by decide

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文
第二条　本条例适用于本市行政区域内城市供水、用水及相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内城市供水、用水及相关管理活动。」
-/
def domain_9af1d8333214_2 : Domain := ⟨"山东省", "济南市", "城市供水、用水及相关管理活动", false⟩
def check_9af1d8333214_2 := route domain_9af1d8333214_2
theorem rule_9af1d8333214_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9af1d8333214_2 p c fact other = .included ↔ territory domain_9af1d8333214_2 p c ∧
    fact domain_9af1d8333214_2.subject = .yes ∧ (domain_9af1d8333214_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9af1d8333214_2 p c fact other
example : check_9af1d8333214_2 "山东省" "济南市" (fun _ => .yes) .no = .included := by decide
example : check_9af1d8333214_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9af1d8333214_2 "山东省" "济南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文
第二十六条　公交经营者应当遵守下列规定：
（一）有健全的安全生产管理制度和服务质量保障措施；
（二）定期组织从业人员进行职业道德和技能、交通安全、服务规范、治安防范等方面的教育和培训；
（三）按照规定的线路、站点、班次、时间组织运营；
（四）按照规定统一制作和悬挂运营标志；
（五）执行核定的票价标准，使用统一印制的票证；
（六）定期维护和检测运营车辆，使其符合国家有关安全、环保标准。
分项义务 · 「公交经营者应当遵守下列规定：」
-/
def check_480ef3e46de0_26 := review .obligation 6
theorem rule_480ef3e46de0_26 (xs : List Item) :
    check_480ef3e46de0_26 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_480ef3e46de0_26 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_480ef3e46de0_26 (List.replicate 6 .yes) = .clear := by decide
example : check_480ef3e46de0_26 (List.replicate 6 .unknown) = .pending := by decide
example : check_480ef3e46de0_26 (List.replicate 5 .no) = .wrongCount := by decide

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文
第二十七条　公交经营者投入运营的公交车辆应当符合下列要求：
（一）保持清洁，定期消毒；
（二）安装电子信息系统，配备消防、逃生设施；
（三）设立老、弱、病、残、孕专座，有条件的配备无障碍设施；
（四）标明经营者名称、线路编号、途经站点、票价；
（五）张贴乘车规则和服务监督电话。
分项义务 · 「公交经营者投入运营的公交车辆应当符合下列要求：」
-/
def check_480ef3e46de0_27 := review .obligation 5
theorem rule_480ef3e46de0_27 (xs : List Item) :
    check_480ef3e46de0_27 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_480ef3e46de0_27 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_480ef3e46de0_27 (List.replicate 5 .yes) = .clear := by decide
example : check_480ef3e46de0_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_480ef3e46de0_27 (List.replicate 4 .no) = .wrongCount := by decide

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文
第二十八条　司乘人员应当遵守下列规定：
（一）遵守交通安全法规，文明驾驶；
（二）向乘客提供有效票据；
（三）正确播报线路名称、走向、停靠站点和提示语；
（四）在规定的区域停靠，不得擅自越站甩客、改道行驶；
（五）维护运营车辆内秩序，劝阻不文明行为。
分项义务 · 「司乘人员应当遵守下列规定：」
-/
def check_480ef3e46de0_28 := review .obligation 5
theorem rule_480ef3e46de0_28 (xs : List Item) :
    check_480ef3e46de0_28 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_480ef3e46de0_28 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_480ef3e46de0_28 (List.replicate 5 .yes) = .clear := by decide
example : check_480ef3e46de0_28 (List.replicate 5 .unknown) = .pending := by decide
example : check_480ef3e46de0_28 (List.replicate 4 .no) = .wrongCount := by decide

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文
第三十二条　乘客应当遵守下列规定：
（一）遵守社会公德，爱护公共交通设施，维护乘车秩序；
（二）按照规定购票，不得使用过期、伪造的乘车票证；
（三）不得携带宠物或者易污染、损伤他人的物品乘车；
（四）不得在车辆、站台内饮酒、吸烟、乞讨、卖艺；
（五）不得有其他侵害乘客、司乘人员人身安全或者妨碍车辆正常运营的行为。
乘客违反前款规定，经劝阻拒不改正的，司乘人员有权拒绝为其提供运营服务。
分项义务 · 「乘客应当遵守下列规定：」
-/
def check_480ef3e46de0_32 := review .obligation 5
theorem rule_480ef3e46de0_32 (xs : List Item) :
    check_480ef3e46de0_32 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_480ef3e46de0_32 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_480ef3e46de0_32 (List.replicate 5 .yes) = .clear := by decide
example : check_480ef3e46de0_32 (List.replicate 5 .unknown) = .pending := by decide
example : check_480ef3e46de0_32 (List.replicate 4 .no) = .wrongCount := by decide

/- 《济南市城市建设档案管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b143109ea
原文
第二条　本规定适用于本市行政区域内城市建设档案（以下简称城建档案）的管理。
地域和事项 · 「本规定适用于本市行政区域内城市建设档案（以下简称城建档案）的管理。」
-/
def domain_5c7b1c73ca37_2 : Domain := ⟨"山东省", "济南市", "城市建设档案（以下简称城建档案）的管理", false⟩
def check_5c7b1c73ca37_2 := route domain_5c7b1c73ca37_2
theorem rule_5c7b1c73ca37_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5c7b1c73ca37_2 p c fact other = .included ↔ territory domain_5c7b1c73ca37_2 p c ∧
    fact domain_5c7b1c73ca37_2.subject = .yes ∧ (domain_5c7b1c73ca37_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5c7b1c73ca37_2 p c fact other
example : check_5c7b1c73ca37_2 "山东省" "济南市" (fun _ => .yes) .no = .included := by decide
example : check_5c7b1c73ca37_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5c7b1c73ca37_2 "山东省" "济南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文
第二条　本市行政区域内的城市更新活动及其监督管理，适用本条例。
本条例所称城市更新，是指在城镇开发边界以内，开展城市空间形态、城市功能持续完善和优化调整的活动，主要包括：
（一）推进城中村、老旧小区、危旧住房改造，提升人居环境品质的居住类城市更新；
（二）推动老旧工业区、老旧厂区厂房、老旧商业区、旧市场、低效产业园区、低效楼宇、传统商业设施等存量空间资源提质增效的产业类城市更新；
（三）改造和完善城市基础设施、公共服务设施，提升城市功能的设施类城市更新；
（四）加强名泉、历史文化街区、传统风貌区、不可移动文物、历史建筑等保护利用，彰显泉城特色风貌的名城保护类城市更新；
（五）推进山体、滨水、湿地、公园、生态廊道以及城市生态基础设施修复完善，提升生态环境品质的生态类城市更新；
（六）统筹多类存量空间资源配置、优化功能布局，实现片区可持续发展的综合类城市更新；
（七）市人民政府确定的其他城市更新活动。
地域和事项 · 「本市行政区域内的城市更新活动及其监督管理，适用本条例。」
-/
def domain_ee104240cedd_2 : Domain := ⟨"山东省", "济南市", "的城市更新活动及其监督管理", false⟩
def check_ee104240cedd_2 := route domain_ee104240cedd_2
theorem rule_ee104240cedd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ee104240cedd_2 p c fact other = .included ↔ territory domain_ee104240cedd_2 p c ∧
    fact domain_ee104240cedd_2.subject = .yes ∧ (domain_ee104240cedd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ee104240cedd_2 p c fact other
example : check_ee104240cedd_2 "山东省" "济南市" (fun _ => .yes) .no = .included := by decide
example : check_ee104240cedd_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ee104240cedd_2 "山东省" "济南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文
第二条　本市行政区域内城市轨道交通规划、建设、运营及其相关管理活动，适用本条例。
本条例所称城市轨道交通，是指地铁、轻轨、单轨、有轨电车、磁浮、自动导向轨道、导轨式胶轮、市域快速轨道等采用专用轨道导向运行的城市公共客运交通系统。
地域和事项 · 「本市行政区域内城市轨道交通规划、建设、运营及其相关管理活动，适用本条例。」
-/
def domain_43b306a64e48_2 : Domain := ⟨"山东省", "济南市", "城市轨道交通规划、建设、运营及其相关管理活动", false⟩
def check_43b306a64e48_2 := route domain_43b306a64e48_2
theorem rule_43b306a64e48_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_43b306a64e48_2 p c fact other = .included ↔ territory domain_43b306a64e48_2 p c ∧
    fact domain_43b306a64e48_2.subject = .yes ∧ (domain_43b306a64e48_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_43b306a64e48_2 p c fact other
example : check_43b306a64e48_2 "山东省" "济南市" (fun _ => .yes) .no = .included := by decide
example : check_43b306a64e48_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_43b306a64e48_2 "山东省" "济南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文
第五十条　禁止下列危害城市轨道交通设施设备和运营安全的行为：
（一）拦截列车；
（二）阻碍站台门、车门正常运行，强行上下车；
（三）擅自进入轨道、隧道或者其他有禁止进入标志的区域；
（四）在轨道上放置、丢弃障碍物，向城市轨道交通列车、机车、维修工程车等投掷物品；
（五）攀爬或者跨越围墙、围栏、护栏、护网、通风亭、闸机、站台门等；
（六）擅自操作有警示标志的按钮、开关装置，非紧急情况下动用紧急或者安全装置；
（七）在城市轨道交通车站出入口五米范围内堆放物品、摆设摊点、乱停车辆、揽客拉客等，妨碍乘客通行和救援疏散；
（八）在通风口、车站出入口五十米范围内存放有毒、有害、易燃、易爆、放射性和腐蚀性等物品；
（九）在出入口、通风亭、变电站、冷却塔周边躺卧、留宿、堆放和晾晒物品；
（十）在地面线路或者高架线路两侧各一百米范围内升放风筝、气球等低空漂浮物体和无人机等低空飞行器；
（十一）损坏列车、隧道、轨道、路基、车站、高架、通风亭、冷却塔、变电站、管线、护栏护网等设施设备；
（十二）损坏机电、电缆、自动售检票等设备，干扰通信信号、视频监控设备等系统；
（十三）伪造、毁损、遮盖或者移动安全、消防警示标志和疏散导向、站牌等标志以及防护监视等设备；
（十四）损坏城市轨道交通变电设施、电力线路设施的行为；
（十五）擅自在高架桥梁及附属结构上钻孔打眼，搭设电线或者其他承力绳索，设置附着物；
（十六）其他损坏城市轨道交通设施设备和影响运营安全的行为。
分项禁止 · 「禁止下列危害城市轨道交通设施设备和运营安全的行为：」
-/
def check_43b306a64e48_50 := review .prohibition 16
theorem rule_43b306a64e48_50 (xs : List Item) :
    check_43b306a64e48_50 xs = .prohibited ↔ xs.length = 16 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 16 xs
example : check_43b306a64e48_50 (.yes :: List.replicate 15 .unknown) = .prohibited := by decide
example : check_43b306a64e48_50 (List.replicate 16 .no) = .clear := by decide
example : check_43b306a64e48_50 (List.replicate 16 .unknown) = .pending := by decide
example : check_43b306a64e48_50 (List.replicate 15 .yes) = .wrongCount := by decide

/- 《济南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7
原文
第二条　本条例适用于本市行政区域内的大气污染防治。
地域和事项 · 「本条例适用于本市行政区域内的大气污染防治。」
-/
def domain_c779bbecc27a_2 : Domain := ⟨"山东省", "济南市", "的大气污染防治", false⟩
def check_c779bbecc27a_2 := route domain_c779bbecc27a_2
theorem rule_c779bbecc27a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c779bbecc27a_2 p c fact other = .included ↔ territory domain_c779bbecc27a_2 p c ∧
    fact domain_c779bbecc27a_2.subject = .yes ∧ (domain_c779bbecc27a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c779bbecc27a_2 p c fact other
example : check_c779bbecc27a_2 "山东省" "济南市" (fun _ => .yes) .no = .included := by decide
example : check_c779bbecc27a_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c779bbecc27a_2 "山东省" "济南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济南市山体保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6
原文
第二条　本市行政区域内开展山体保护以及其他有关活动，适用本办法。
地域和事项 · 「本市行政区域内开展山体保护以及其他有关活动，适用本办法。」
-/
def domain_f1add642c296_2 : Domain := ⟨"山东省", "济南市", "开展山体保护以及其他有关活动", false⟩
def check_f1add642c296_2 := route domain_f1add642c296_2
theorem rule_f1add642c296_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f1add642c296_2 p c fact other = .included ↔ territory domain_f1add642c296_2 p c ∧
    fact domain_f1add642c296_2.subject = .yes ∧ (domain_f1add642c296_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f1add642c296_2 p c fact other
example : check_f1add642c296_2 "山东省" "济南市" (fun _ => .yes) .no = .included := by decide
example : check_f1add642c296_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f1add642c296_2 "山东省" "济南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文
第二条　本市行政区域内的房屋登记，适用本条例。
本条例所称房屋登记，是指房产行政主管部门依法将房屋所有权、房屋他项权等房屋权利和其他应当登记的事项记载于房屋登记簿的行为。房屋登记包括所有权登记、抵押权登记、预告登记、更正登记和异议登记。
地域和事项 · 「本市行政区域内的房屋登记，适用本条例。」
-/
def domain_94a182d77e32_2 : Domain := ⟨"山东省", "济南市", "的房屋登记", false⟩
def check_94a182d77e32_2 := route domain_94a182d77e32_2
theorem rule_94a182d77e32_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_94a182d77e32_2 p c fact other = .included ↔ territory domain_94a182d77e32_2 p c ∧
    fact domain_94a182d77e32_2.subject = .yes ∧ (domain_94a182d77e32_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_94a182d77e32_2 p c fact other
example : check_94a182d77e32_2 "山东省" "济南市" (fun _ => .yes) .no = .included := by decide
example : check_94a182d77e32_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_94a182d77e32_2 "山东省" "济南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文
第二十七条　在国有土地上合法建造房屋申请房屋所有权初始登记的，申请人应当提交下列材料：
（一）申请书；
（二）身份证明或者单位负责人证明、单位资格证明；
（三）国有建设用地使用权证；
（四）建设工程规划许可证；
（五）建筑工程竣工验收报告；
（六）房屋测绘报告；
（七）法律、法规规定的其他材料。
单位在国有土地上合法建造房屋申请房屋所有权初始登记的，还应当提交规划核实证明。
对国有土地上新建的商品房，该建筑区划内依法属于全体业主共有的公共场所、公用设施和物业服务用房等房屋，由房地产开发企业申请登记。
分项义务 · 「在国有土地上合法建造房屋申请房屋所有权初始登记的，申请人应当提交下列材料：」
-/
def check_94a182d77e32_27 := review .obligation 7
theorem rule_94a182d77e32_27 (xs : List Item) :
    check_94a182d77e32_27 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_94a182d77e32_27 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_94a182d77e32_27 (List.replicate 7 .yes) = .clear := by decide
example : check_94a182d77e32_27 (List.replicate 7 .unknown) = .pending := by decide
example : check_94a182d77e32_27 (List.replicate 6 .no) = .wrongCount := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文
第二十八条　在宅基地或者其他集体所有建设用地上建造房屋申请房屋所有权初始登记的，申请人应当提交下列材料：
（一）申请书；
（二）身份证明或者单位负责人证明、单位资格证明；
（三）宅基地使用权证或者集体所有建设用地使用权证；
（四）建设工程规划许可证或者乡村建设规划许可证；
（五）房屋测绘报告。
单位按照前款规定提交建设工程规划许可证申请房屋所有权初始登记的，还应当提交规划核实证明。
在宅基地上建造房屋申请房屋所有权初始登记的，还应当提交房屋所在地农村集体经济组织或者村民委员会出具的属于该集体经济组织成员或者村民的证明。
分项义务 · 「在宅基地或者其他集体所有建设用地上建造房屋申请房屋所有权初始登记的，申请人应当提交下列材料：」
-/
def check_94a182d77e32_28 := review .obligation 5
theorem rule_94a182d77e32_28 (xs : List Item) :
    check_94a182d77e32_28 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_94a182d77e32_28 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_94a182d77e32_28 (List.replicate 5 .yes) = .clear := by decide
example : check_94a182d77e32_28 (List.replicate 5 .unknown) = .pending := by decide
example : check_94a182d77e32_28 (List.replicate 4 .no) = .wrongCount := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文
第三十二条　对经登记的集体土地上的房屋申请所有权转移登记的，申请人应当提交下列材料：
（一）申请书；
（二）身份证明或者单位负责人证明、单位资格证明；
（三）房屋所有权证；
（四）宅基地使用权证或者集体所有建设用地使用权证；
（五）房屋所有权发生转移的证明材料。
按照国家规定须纳税的，还应当提交完税凭证。
申请村民住房所有权转移登记的，还应当提交农村集体经济组织或者村民委员会同意转移的证明。
农村集体经济组织或者村民委员会申请房屋所有权转移登记的，还应当提交经村民会议或者由村民会议授权经村民代表会议同意的证明。
分项义务 · 「对经登记的集体土地上的房屋申请所有权转移登记的，申请人应当提交下列材料：」
-/
def check_94a182d77e32_32 := review .obligation 5
theorem rule_94a182d77e32_32 (xs : List Item) :
    check_94a182d77e32_32 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_94a182d77e32_32 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_94a182d77e32_32 (List.replicate 5 .yes) = .clear := by decide
example : check_94a182d77e32_32 (List.replicate 5 .unknown) = .pending := by decide
example : check_94a182d77e32_32 (List.replicate 4 .no) = .wrongCount := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文
第四十七条　以国有土地上未销售的在建房屋申请抵押权登记的，应当提交下列材料：
（一）申请书；
（二）单位负责人证明、单位资格证明；
（三）主债权合同；
（四）抵押合同；
（五）国有建设用地使用权证；
（六）建设工程规划许可证；
（七）房屋抵押范围平面图。
分项义务 · 「以国有土地上未销售的在建房屋申请抵押权登记的，应当提交下列材料：」
-/
def check_94a182d77e32_47 := review .obligation 7
theorem rule_94a182d77e32_47 (xs : List Item) :
    check_94a182d77e32_47 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_94a182d77e32_47 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_94a182d77e32_47 (List.replicate 7 .yes) = .clear := by decide
example : check_94a182d77e32_47 (List.replicate 7 .unknown) = .pending := by decide
example : check_94a182d77e32_47 (List.replicate 6 .no) = .wrongCount := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文
第四十八条　以国有土地上预购商品房申请抵押权登记的，应当提交下列材料：
（一）申请书；
（二）身份证明或者单位负责人证明、单位资格证明；
（三）主债权合同；
（四）抵押合同；
（五）经登记备案的商品房预售合同或者预购商品房预告登记证明；
（六）房屋抵押范围平面图。
分项义务 · 「以国有土地上预购商品房申请抵押权登记的，应当提交下列材料：」
-/
def check_94a182d77e32_48 := review .obligation 6
theorem rule_94a182d77e32_48 (xs : List Item) :
    check_94a182d77e32_48 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_94a182d77e32_48 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_94a182d77e32_48 (List.replicate 6 .yes) = .clear := by decide
example : check_94a182d77e32_48 (List.replicate 6 .unknown) = .pending := by decide
example : check_94a182d77e32_48 (List.replicate 5 .no) = .wrongCount := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文
第四十九条　以集体土地上的乡（镇）、村企业的厂房等建筑物申请抵押权登记的，应当提交下列材料：
（一）申请书；
（二）单位负责人证明、单位资格证明；
（三）主债权合同；
（四）抵押合同；
（五）集体所有建设用地使用权证；
（六）房屋所有权证；
（七）房屋抵押范围平面图。
分项义务 · 「以集体土地上的乡（镇）、村企业的厂房等建筑物申请抵押权登记的，应当提交下列材料：」
-/
def check_94a182d77e32_49 := review .obligation 7
theorem rule_94a182d77e32_49 (xs : List Item) :
    check_94a182d77e32_49 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_94a182d77e32_49 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_94a182d77e32_49 (List.replicate 7 .yes) = .clear := by decide
example : check_94a182d77e32_49 (List.replicate 7 .unknown) = .pending := by decide
example : check_94a182d77e32_49 (List.replicate 6 .no) = .wrongCount := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文
第五十二条　抵押人、抵押权人和债务人的名称或者姓名、被担保债权的数额等事项和抵押合同发生变更申请抵押权变更登记的，抵押人和抵押权人应当提交下列材料：
（一）申请书；
（二）身份证明或者单位负责人证明、单位资格证明；
（三）房屋他项权证或者抵押登记证明；
（四）变更抵押权的书面协议。
分项义务 · 「抵押人、抵押权人和债务人的名称或者姓名、被担保债权的数额等事项和抵押合同发生变更申请抵押权变更登记的，抵押人和抵押权人应当提交下列材料：」
-/
def check_94a182d77e32_52 := review .obligation 4
theorem rule_94a182d77e32_52 (xs : List Item) :
    check_94a182d77e32_52 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_94a182d77e32_52 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_94a182d77e32_52 (List.replicate 4 .yes) = .clear := by decide
example : check_94a182d77e32_52 (List.replicate 4 .unknown) = .pending := by decide
example : check_94a182d77e32_52 (List.replicate 3 .no) = .wrongCount := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文
第五十三条　已登记的抵押权因其主债权转让而转让申请抵押权转移登记的，主债权的转让人和受让人应当提交下列材料：
（一）申请书；
（二）身份证明或者单位负责人证明、单位资格证明；
（三）房屋他项权证或者抵押登记证明；
（四）抵押权发生转移的证明材料。
分项义务 · 「已登记的抵押权因其主债权转让而转让申请抵押权转移登记的，主债权的转让人和受让人应当提交下列材料：」
-/
def check_94a182d77e32_53 := review .obligation 4
theorem rule_94a182d77e32_53 (xs : List Item) :
    check_94a182d77e32_53 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_94a182d77e32_53 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_94a182d77e32_53 (List.replicate 4 .yes) = .clear := by decide
example : check_94a182d77e32_53 (List.replicate 4 .unknown) = .pending := by decide
example : check_94a182d77e32_53 (List.replicate 3 .no) = .wrongCount := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文
第五十六条　申请抵押权注销登记的，应当提交下列材料：
（一）申请书；
（二）身份证明或者单位负责人证明、单位资格证明；
（三）房屋他项权证或者抵押登记证明；
（四）证明房屋抵押权消灭的材料。
分项义务 · 「申请抵押权注销登记的，应当提交下列材料：」
-/
def check_94a182d77e32_56 := review .obligation 4
theorem rule_94a182d77e32_56 (xs : List Item) :
    check_94a182d77e32_56 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_94a182d77e32_56 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_94a182d77e32_56 (List.replicate 4 .yes) = .clear := by decide
example : check_94a182d77e32_56 (List.replicate 4 .unknown) = .pending := by decide
example : check_94a182d77e32_56 (List.replicate 3 .no) = .wrongCount := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文
第五十九条　申请最高额抵押权登记的，当事人应当根据不同情形，分别按照本条例第四十六条、第四十七条、第四十八条、第四十九条规定提交有关材料外，还应当提交下列材料：
（一）最高额抵押合同；
（二）一定期间内将要连续发生的债权的合同或者其他证明材料。
分项义务 · 「申请最高额抵押权登记的，当事人应当根据不同情形，分别按照本条例第四十六条、第四十七条、第四十八条、第四十九条规定提交有关材料外，还应当提交下列材料：」
-/
def check_94a182d77e32_59 := review .obligation 2
theorem rule_94a182d77e32_59 (xs : List Item) :
    check_94a182d77e32_59 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_94a182d77e32_59 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_94a182d77e32_59 (List.replicate 2 .yes) = .clear := by decide
example : check_94a182d77e32_59 (List.replicate 2 .unknown) = .pending := by decide
example : check_94a182d77e32_59 (List.replicate 1 .no) = .wrongCount := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文
第六十二条　申请最高额抵押权变更登记的，应当提交下列材料：
（一）申请书；
（二）身份证明或者单位负责人证明、单位资格证明；
（三）房屋他项权证或者抵押登记证明；
（四）最高额抵押权担保的债权尚未确定的证明材料；
（五）最高额抵押权发生变更的证明材料。
因最高债权额、债权确定期间发生变更申请变更登记的，还应当提交其他抵押权人书面同意的证明。
分项义务 · 「申请最高额抵押权变更登记的，应当提交下列材料：」
-/
def check_94a182d77e32_62 := review .obligation 5
theorem rule_94a182d77e32_62 (xs : List Item) :
    check_94a182d77e32_62 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_94a182d77e32_62 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_94a182d77e32_62 (List.replicate 5 .yes) = .clear := by decide
example : check_94a182d77e32_62 (List.replicate 5 .unknown) = .pending := by decide
example : check_94a182d77e32_62 (List.replicate 4 .no) = .wrongCount := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文
第六十三条　最高额抵押担保的债权确定前，最高额抵押权发生转移,申请最高额抵押权转移登记的，转让人和受让人应当提交下列材料：
（一）申请书；
（二）身份证明或者单位负责人证明、单位资格证明；
（三）房屋他项权证或者抵押登记证明；
（四）最高额抵押权担保的债权尚未确定的证明材料；
（五）最高额抵押权发生转移的证明材料。
最高额抵押担保的债权确定前，债权人转让部分债权的，房屋登记机构不予办理最高额抵押权转移登记。当事人另有约定的，应当在办理最高额抵押权确定登记之后，按照本条例第五十三条的规定提交材料，申请抵押权转移登记。
分项义务 · 「最高额抵押担保的债权确定前，最高额抵押权发生转移,申请最高额抵押权转移登记的，转让人和受让人应当提交下列材料：」
-/
def check_94a182d77e32_63 := review .obligation 5
theorem rule_94a182d77e32_63 (xs : List Item) :
    check_94a182d77e32_63 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_94a182d77e32_63 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_94a182d77e32_63 (List.replicate 5 .yes) = .clear := by decide
example : check_94a182d77e32_63 (List.replicate 5 .unknown) = .pending := by decide
example : check_94a182d77e32_63 (List.replicate 4 .no) = .wrongCount := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文
第六十四条　最高额抵押担保的债权依法确定后申请最高额抵押权确定登记的，抵押人和抵押权人应当提交下列材料：
（一）申请书；
（二）身份证明或者单位负责人证明、单位资格证明；
（三）房屋他项权证或者抵押登记证明；
（四）最高额抵押担保的债权已确定的证明材料。
分项义务 · 「最高额抵押担保的债权依法确定后申请最高额抵押权确定登记的，抵押人和抵押权人应当提交下列材料：」
-/
def check_94a182d77e32_64 := review .obligation 4
theorem rule_94a182d77e32_64 (xs : List Item) :
    check_94a182d77e32_64 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_94a182d77e32_64 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_94a182d77e32_64 (List.replicate 4 .yes) = .clear := by decide
example : check_94a182d77e32_64 (List.replicate 4 .unknown) = .pending := by decide
example : check_94a182d77e32_64 (List.replicate 3 .no) = .wrongCount := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文
第七十一条　申请房屋所有权转让预告登记的，应当提交下列材料：
（一）申请书；
（二）身份证明或者单位负责人证明、单位资格证明；
（三）房屋所有权转让合同；
（四）房屋所有权证；
（五）房屋所有权转让预告登记的约定。
分项义务 · 「申请房屋所有权转让预告登记的，应当提交下列材料：」
-/
def check_94a182d77e32_71 := review .obligation 5
theorem rule_94a182d77e32_71 (xs : List Item) :
    check_94a182d77e32_71 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_94a182d77e32_71 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_94a182d77e32_71 (List.replicate 5 .yes) = .clear := by decide
example : check_94a182d77e32_71 (List.replicate 5 .unknown) = .pending := by decide
example : check_94a182d77e32_71 (List.replicate 4 .no) = .wrongCount := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文
第七十六条　房屋登记簿记载的权利人申请更正登记的，应当提交下列材料：
（一）申请书；
（二）身份证明或者单位负责人证明、单位资格证明；
（三）证明房屋登记簿记载确有错误的人民法院或者仲裁委员会生效的法律文书或者行政机关依法出具的证明材料。
房屋登记机构应当依据人民法院或者仲裁委员会生效的法律文书或者行政机关依法出具的证明材料予以更正，并向权利人换发房屋所有权证、房屋他项权证或者登记证明。
分项义务 · 「房屋登记簿记载的权利人申请更正登记的，应当提交下列材料：」
-/
def check_94a182d77e32_76 := review .obligation 3
theorem rule_94a182d77e32_76 (xs : List Item) :
    check_94a182d77e32_76 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_94a182d77e32_76 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_94a182d77e32_76 (List.replicate 3 .yes) = .clear := by decide
example : check_94a182d77e32_76 (List.replicate 3 .unknown) = .pending := by decide
example : check_94a182d77e32_76 (List.replicate 2 .no) = .wrongCount := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文
第七十七条　利害关系人申请更正登记的，应当提交下列材料：
（一）申请书；
（二）身份证明或者单位负责人证明、单位资格证明；
（三）证明房屋登记簿记载确有错误的证明材料。
利害关系人提交的证明材料为人民法院或者仲裁委员会生效的法律文书的，房屋登记机构应当予以更正，并书面通知房屋登记簿记载的权利人。
利害关系人提交其他证明材料，并经房屋登记簿记载的权利人书面同意更正的，房屋登记机构应当予以更正；房屋登记簿记载的权利人不同意更正的，利害关系人可以申请异议登记。
分项义务 · 「利害关系人申请更正登记的，应当提交下列材料：」
-/
def check_94a182d77e32_77 := review .obligation 3
theorem rule_94a182d77e32_77 (xs : List Item) :
    check_94a182d77e32_77 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_94a182d77e32_77 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_94a182d77e32_77 (List.replicate 3 .yes) = .clear := by decide
example : check_94a182d77e32_77 (List.replicate 3 .unknown) = .pending := by decide
example : check_94a182d77e32_77 (List.replicate 2 .no) = .wrongCount := by decide

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文
第二条　本市行政区域内促进数字经济发展的相关活动，适用本条例。
本条例所称数字经济，是指以数据资源为关键要素，以现代信息网络为主要载体，以信息通信技术融合应用、全要素数字化转型为重要推动力，促进公平与效率更加统一的新经济形态。
地域和事项 · 「本市行政区域内促进数字经济发展的相关活动，适用本条例。」
-/
def domain_bc4d8377eac5_2 : Domain := ⟨"山东省", "济南市", "促进数字经济发展的相关活动", false⟩
def check_bc4d8377eac5_2 := route domain_bc4d8377eac5_2
theorem rule_bc4d8377eac5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bc4d8377eac5_2 p c fact other = .included ↔ territory domain_bc4d8377eac5_2 p c ∧
    fact domain_bc4d8377eac5_2.subject = .yes ∧ (domain_bc4d8377eac5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bc4d8377eac5_2 p c fact other
example : check_bc4d8377eac5_2 "山东省" "济南市" (fun _ => .yes) .no = .included := by decide
example : check_bc4d8377eac5_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bc4d8377eac5_2 "山东省" "济南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文
第二十二条　养犬人应当遵守下列行为规范：
（一）不得侵扰邻里及他人的正常生活，犬吠干扰他人正常生活时，应当采取使用止吠器等有效措施及时制止；
（二）不得放任、驱使犬只恐吓或者伤害他人；
（三）不得虐待、遗弃犬只；
（四）不得实施其他违反法律、法规规定的养犬行为。
分项义务 · 「养犬人应当遵守下列行为规范：」
-/
def check_d8558067ceb3_22 := review .obligation 4
theorem rule_d8558067ceb3_22 (xs : List Item) :
    check_d8558067ceb3_22 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d8558067ceb3_22 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d8558067ceb3_22 (List.replicate 4 .yes) = .clear := by decide
example : check_d8558067ceb3_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_d8558067ceb3_22 (List.replicate 3 .no) = .wrongCount := by decide

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文
第二十六条　在重点管理区内，养犬人携带犬只外出应当遵守下列规定：
（一）为犬只戴束项圈、系挂号牌，由完全民事行为能力人用1.5米以下的束犬链（绳）牵领携带，禁止使用伸缩犬绳，未成年人不得独自携带犬只外出；
（二）避开市民出行高峰时段和人员密集区域，并主动避让他人尤其是老年人、残疾人、孕妇和儿童；
（三）携犬乘坐电梯的，应当避开乘坐电梯的高峰时间，并为犬只配戴嘴套，束紧犬链（绳）或者将犬只装入犬笼、犬袋；
（四）随身携带清除犬粪的物品、器具，及时清除犬粪，并投放至其他垃圾收集容器或者犬粪专用收集容器中；
（五）有效制止犬只持续吠叫等行为；
（六）不得放任犬只在他人车辆等私有财产或者楼道、电梯等区域便溺；
（七）不得携带或者放任犬只在泉池、泉渠、泉水供给区以及其他公共水域内洗澡、游泳、便溺；
（八）不得携带犬只乘坐公共交通工具，盲人携带导盲犬、肢体重残的残疾人携带扶助犬的除外；乘坐小型出租汽车的，须征得驾驶员以及同乘人员的同意；
（九）法律法规规定的其他情形。
分项义务 · 「在重点管理区内，养犬人携带犬只外出应当遵守下列规定：」
-/
def check_d8558067ceb3_26 := review .obligation 9
theorem rule_d8558067ceb3_26 (xs : List Item) :
    check_d8558067ceb3_26 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_d8558067ceb3_26 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_d8558067ceb3_26 (List.replicate 9 .yes) = .clear := by decide
example : check_d8558067ceb3_26 (List.replicate 9 .unknown) = .pending := by decide
example : check_d8558067ceb3_26 (List.replicate 8 .no) = .wrongCount := by decide

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_4a785150e67e_2 : Domain := ⟨"山东省", "济南市", "的文明行为促进工作", false⟩
def check_4a785150e67e_2 := route domain_4a785150e67e_2
theorem rule_4a785150e67e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4a785150e67e_2 p c fact other = .included ↔ territory domain_4a785150e67e_2 p c ∧
    fact domain_4a785150e67e_2.subject = .yes ∧ (domain_4a785150e67e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4a785150e67e_2 p c fact other
example : check_4a785150e67e_2 "山东省" "济南市" (fun _ => .yes) .no = .included := by decide
example : check_4a785150e67e_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4a785150e67e_2 "山东省" "济南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文
第二条　本市行政区域内有关促进旅游发展的规划建设、产业扶持、业态培育、服务保障等活动，适用本条例。
地域和事项 · 「本市行政区域内有关促进旅游发展的规划建设、产业扶持、业态培育、服务保障等活动，适用本条例。」
-/
def domain_ea6bed7598ef_2 : Domain := ⟨"山东省", "济南市", "有关促进旅游发展的规划建设、产业扶持、业态培育、服务保障等活动", false⟩
def check_ea6bed7598ef_2 := route domain_ea6bed7598ef_2
theorem rule_ea6bed7598ef_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ea6bed7598ef_2 p c fact other = .included ↔ territory domain_ea6bed7598ef_2 p c ∧
    fact domain_ea6bed7598ef_2.subject = .yes ∧ (domain_ea6bed7598ef_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ea6bed7598ef_2 p c fact other
example : check_ea6bed7598ef_2 "山东省" "济南市" (fun _ => .yes) .no = .included := by decide
example : check_ea6bed7598ef_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ea6bed7598ef_2 "山东省" "济南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济南市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03
原文
第二条　本市行政区域内机动车和非道路移动机械排气污染防治，适用本条例。
地域和事项 · 「本市行政区域内机动车和非道路移动机械排气污染防治，适用本条例。」
-/
def domain_e93ddb2ef599_2 : Domain := ⟨"山东省", "济南市", "机动车和非道路移动机械排气污染防治", false⟩
def check_e93ddb2ef599_2 := route domain_e93ddb2ef599_2
theorem rule_e93ddb2ef599_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e93ddb2ef599_2 p c fact other = .included ↔ territory domain_e93ddb2ef599_2 p c ∧
    fact domain_e93ddb2ef599_2.subject = .yes ∧ (domain_e93ddb2ef599_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e93ddb2ef599_2 p c fact other
example : check_e93ddb2ef599_2 "山东省" "济南市" (fun _ => .yes) .no = .included := by decide
example : check_e93ddb2ef599_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e93ddb2ef599_2 "山东省" "济南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济南市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467
原文
第二条　本市行政区域内气象灾害的预防、监测、预报、预警和应急处置等防御活动，适用本条例。
本条例所称气象灾害，是指暴雨、暴雪、大风、台风、沙尘暴、高温、低温、寒潮、雷电、冰雹、连阴雨、龙卷风、大雾、干旱、干热风、热浪、洪涝、积涝、霜冻、结（积）冰等所造成的天气、气候灾害，以及因气象因素引起的山体滑坡、泥石流、森林火灾等气象次生、衍生灾害。
地域和事项 · 「本市行政区域内气象灾害的预防、监测、预报、预警和应急处置等防御活动，适用本条例。」
-/
def domain_556720ee47d8_2 : Domain := ⟨"山东省", "济南市", "气象灾害的预防、监测、预报、预警和应急处置等防御活动", false⟩
def check_556720ee47d8_2 := route domain_556720ee47d8_2
theorem rule_556720ee47d8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_556720ee47d8_2 p c fact other = .included ↔ territory domain_556720ee47d8_2 p c ∧
    fact domain_556720ee47d8_2.subject = .yes ∧ (domain_556720ee47d8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_556720ee47d8_2 p c fact other
example : check_556720ee47d8_2 "山东省" "济南市" (fun _ => .yes) .no = .included := by decide
example : check_556720ee47d8_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_556720ee47d8_2 "山东省" "济南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济南市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467
原文
第十六条　气象灾害防御重点单位应当履行下列职责：
（一）制定、完善本单位气象灾害应急预案，组织开展气象灾害防御培训，并定期组织应急演练和隐患排查；
（二）确定气象灾害防御重点部位，设置安全警示标志，并定期开展巡查；
（三）配备气象灾害防御设施设备和应急物资；
（四）配备必要的气象灾害预警信息接收和播发设施，及时接收气象灾害预警等相关信息；
（五）达到应急预案启动条件的，及时启动应急响应，采取相应的应急处置措施，同时按照有关要求报告；
（六）法律、法规规定的其他职责。
行业主管部门应当会同气象主管机构，加强对重点单位落实气象灾害防御责任情况的监督检查。
分项义务 · 「气象灾害防御重点单位应当履行下列职责：」
-/
def check_556720ee47d8_16 := review .obligation 6
theorem rule_556720ee47d8_16 (xs : List Item) :
    check_556720ee47d8_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_556720ee47d8_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_556720ee47d8_16 (List.replicate 6 .yes) = .clear := by decide
example : check_556720ee47d8_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_556720ee47d8_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文
第二条　在本市行政区域内从事水土保持及其相关活动，适用本条例。
地域和事项 · 「在本市行政区域内从事水土保持及其相关活动，适用本条例。」
-/
def domain_3c9b7394c1ce_2 : Domain := ⟨"山东省", "济南市", "从事水土保持及其相关活动", false⟩
def check_3c9b7394c1ce_2 := route domain_3c9b7394c1ce_2
theorem rule_3c9b7394c1ce_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3c9b7394c1ce_2 p c fact other = .included ↔ territory domain_3c9b7394c1ce_2 p c ∧
    fact domain_3c9b7394c1ce_2.subject = .yes ∧ (domain_3c9b7394c1ce_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3c9b7394c1ce_2 p c fact other
example : check_3c9b7394c1ce_2 "山东省" "济南市" (fun _ => .yes) .no = .included := by decide
example : check_3c9b7394c1ce_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3c9b7394c1ce_2 "山东省" "济南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文
第二条　本条例适用于本市行政区域内水资源的开发、利用、节约、保护和管理。
本条例所称水资源是指地表水、地下水。
地域和事项 · 「本条例适用于本市行政区域内水资源的开发、利用、节约、保护和管理。」
-/
def domain_c2dd07cbd482_2 : Domain := ⟨"山东省", "济南市", "水资源的开发、利用、节约、保护和管理", false⟩
def check_c2dd07cbd482_2 := route domain_c2dd07cbd482_2
theorem rule_c2dd07cbd482_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c2dd07cbd482_2 p c fact other = .included ↔ territory domain_c2dd07cbd482_2 p c ∧
    fact domain_c2dd07cbd482_2.subject = .yes ∧ (domain_c2dd07cbd482_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c2dd07cbd482_2 p c fact other
example : check_c2dd07cbd482_2 "山东省" "济南市" (fun _ => .yes) .no = .included := by decide
example : check_c2dd07cbd482_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c2dd07cbd482_2 "山东省" "济南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文
第二条　本条例适用于本市行政区域内河道的规划、治理、管理、保护及利用等相关活动。
地域和事项 · 「本条例适用于本市行政区域内河道的规划、治理、管理、保护及利用等相关活动。」
-/
def domain_6699a2a37f4b_2 : Domain := ⟨"山东省", "济南市", "河道的规划、治理、管理、保护及利用等相关活动", false⟩
def check_6699a2a37f4b_2 := route domain_6699a2a37f4b_2
theorem rule_6699a2a37f4b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6699a2a37f4b_2 p c fact other = .included ↔ territory domain_6699a2a37f4b_2 p c ∧
    fact domain_6699a2a37f4b_2.subject = .yes ∧ (domain_6699a2a37f4b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6699a2a37f4b_2 p c fact other
example : check_6699a2a37f4b_2 "山东省" "济南市" (fun _ => .yes) .no = .included := by decide
example : check_6699a2a37f4b_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6699a2a37f4b_2 "山东省" "济南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文
第二十四条　在河道管理范围内，禁止下列行为：
（一）修建围堤、阻水渠道、阻水道路；
（二）种植阻碍行洪的林木和高杆作物（堤防防护林除外）；
（三）设置拦河渔具；
（四）排放、倾倒、堆放、贮存工业废渣等工业固体废物和其他污染物；
（五）排放、倾倒、堆放、贮存垃圾和其他废弃物；
（六）向水体排放油类、酸液、碱液、剧毒废液；在水体清洗装贮过油类或者有毒有害污染物的车辆和容器；
（七）建设妨碍行洪的建筑物、构筑物；
（八）法律、法规规定的其他行为。
在堤防和护堤地，禁止取土、打井、放牧、挖窖、建窑、葬坟、晒粮、垦植、建房、开渠、存放物料、开采地下资源、进行考古发掘、设立集市贸易活动。
分项禁止 · 「在河道管理范围内，禁止下列行为：」
-/
def check_6699a2a37f4b_24 := review .prohibition 8
theorem rule_6699a2a37f4b_24 (xs : List Item) :
    check_6699a2a37f4b_24 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_6699a2a37f4b_24 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_6699a2a37f4b_24 (List.replicate 8 .no) = .clear := by decide
example : check_6699a2a37f4b_24 (List.replicate 8 .unknown) = .pending := by decide
example : check_6699a2a37f4b_24 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第二条　本市行政区域内物业管理以及相关监督管理活动，适用本条例。
本条例所称物业管理，是指业主对物业管理区域内的建（构）筑物及其配套设施设备和相关场地进行维修、养护、管理，维护环境卫生和相关秩序的活动。
物业管理可以通过选聘物业服务人或者自行管理的方式实施。
地域和事项 · 「本市行政区域内物业管理以及相关监督管理活动，适用本条例。」
-/
def domain_6a0924ef5b6d_2 : Domain := ⟨"山东省", "济南市", "物业管理以及相关监督管理活动", false⟩
def check_6a0924ef5b6d_2 := route domain_6a0924ef5b6d_2
theorem rule_6a0924ef5b6d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6a0924ef5b6d_2 p c fact other = .included ↔ territory domain_6a0924ef5b6d_2 p c ∧
    fact domain_6a0924ef5b6d_2.subject = .yes ∧ (domain_6a0924ef5b6d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6a0924ef5b6d_2 p c fact other
example : check_6a0924ef5b6d_2 "山东省" "济南市" (fun _ => .yes) .no = .included := by decide
example : check_6a0924ef5b6d_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6a0924ef5b6d_2 "山东省" "济南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第二十九条　业主委员会是业主大会的执行机构，向业主大会负责，定期向业主大会或者全体业主报告，接受业主大会及业主监督，履行下列职责：
（一）召集业主大会会议，报告年度物业管理实施情况、业主委员会履职情况；
（二）代表业主与业主大会选聘的物业服务人签订物业服务合同；
（三）监督和协助物业服务人履行物业服务合同；
（四）监督管理规约的实施，对业主违反管理规约的行为进行制止，督促业主支付物业费；
（五）拟订需要提交业主大会决定事项的方案；
（六）监督住宅专项维修资金的使用，按照业主大会的决定组织维修资金的归集、补交和续交；
（七）每半年至少公开征集一次业主的意见和建议；
（八）配合和支持居民委员会依法履行职责，并接受其指导和监督；
（九）制作和保管会议记录、业主共有部分的档案、会计凭证以及账簿、财务报表等有关文件，会议记录应当由参加会议人员签字；
（十）每半年至少公示一次公共收入的使用情况以及未交纳物业费的业主名单；
（十一）协调解决因物业使用、维护和管理产生的纠纷；
（十二）法律、法规以及业主大会赋予的其他职责。
业主提出查询共同事务和共决事项的原始资料的，业主委员会应当提供。
分项义务 · 「业主委员会是业主大会的执行机构，向业主大会负责，定期向业主大会或者全体业主报告，接受业主大会及业主监督，履行下列职责：」
-/
def check_6a0924ef5b6d_29 := review .obligation 12
theorem rule_6a0924ef5b6d_29 (xs : List Item) :
    check_6a0924ef5b6d_29 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_6a0924ef5b6d_29 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_6a0924ef5b6d_29 (List.replicate 12 .yes) = .clear := by decide
example : check_6a0924ef5b6d_29 (List.replicate 12 .unknown) = .pending := by decide
example : check_6a0924ef5b6d_29 (List.replicate 11 .no) = .wrongCount := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第三十八条　业主委员会成员有下列情形之一的，其成员资格自然终止，由候补成员自然递补，业主委员会应当在物业管理区域内公示，并向业主大会报告：
（一）因物业转让等原因失去业主身份的；
（二）因疾病等原因失去履行职责能力的；
（三）依法被限制人身自由的。
业主委员会成员人数不足时，可以按照业主大会议事规则进行增补，但业主委员会成员人数不足总数二分之一时，业主委员会自然终止。
列举情形之一 · 「业主委员会成员有下列情形之一的，其成员资格自然终止，由候补成员自然递补，业主委员会应当在物业管理区域内公示，并向业主大会报告：」
-/
def check_6a0924ef5b6d_38 := review .alternative 3
theorem rule_6a0924ef5b6d_38 (xs : List Item) :
    check_6a0924ef5b6d_38 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_6a0924ef5b6d_38 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_6a0924ef5b6d_38 (List.replicate 3 .no) = .clear := by decide
example : check_6a0924ef5b6d_38 (List.replicate 3 .unknown) = .pending := by decide
example : check_6a0924ef5b6d_38 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第四十二条　有下列情形之一的，所在地的街道办事处、镇人民政府应当及时组建临时物业管理委员会：
（一）具备成立业主大会条件，经两次筹备组织召开业主大会会议但未选举出业主委员会的；
（二）业主委员会因任期届满或者成员缺额、被罢免等情形之一，需要重新选举，但经街道办事处、镇人民政府组织、指导两次仍不能选举产生新的业主委员会的。
自前款规定情形发生之日起三个月内，应当组建临时物业管理委员会。
列举情形之一 · 「有下列情形之一的，所在地的街道办事处、镇人民政府应当及时组建临时物业管理委员会：」
-/
def check_6a0924ef5b6d_42 := review .alternative 2
theorem rule_6a0924ef5b6d_42 (xs : List Item) :
    check_6a0924ef5b6d_42 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_6a0924ef5b6d_42 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_6a0924ef5b6d_42 (List.replicate 2 .no) = .clear := by decide
example : check_6a0924ef5b6d_42 (List.replicate 2 .unknown) = .pending := by decide
example : check_6a0924ef5b6d_42 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第五十六条　物业服务人提供物业服务应当遵守下列规定：
（一）及时向业主告知安全、合理使用物业的注意事项；
（二）定期听取业主的意见和建议，接受业主监督，改进和完善服务；
（三）对业主违反临时管理规约、管理规约的行为进行劝阻和制止，并及时报告业主委员会；
（四）对违法建设、违规出租房屋、私拉电线、占用消防通道和疏散通道、噪音扰民等行为进行劝阻和制止，劝阻、制止无效的，及时报告相关主管部门；
（五）发现有安全风险隐患的，及时设置警示标志，采取措施排除隐患或者向有关专业机构报告；
（六）配合街道办事处、镇人民政府、行政执法机关和居民委员会做好物业管理相关工作。
分项义务 · 「物业服务人提供物业服务应当遵守下列规定：」
-/
def check_6a0924ef5b6d_56 := review .obligation 6
theorem rule_6a0924ef5b6d_56 (xs : List Item) :
    check_6a0924ef5b6d_56 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6a0924ef5b6d_56 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6a0924ef5b6d_56 (List.replicate 6 .yes) = .clear := by decide
example : check_6a0924ef5b6d_56 (List.replicate 6 .unknown) = .pending := by decide
example : check_6a0924ef5b6d_56 (List.replicate 5 .no) = .wrongCount := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第六十七条　业主、物业使用人应当遵守法律、法规和规章的规定以及（临时）管理规约的约定，按照规划用途合理、安全使用物业。
业主、物业使用人、物业服务人不得实施下列行为：
（一）违法搭建建（构）筑物、障碍物或者挖掘地下空间；
（二）侵占绿地，毁坏绿化植物和绿化设施；
（三）占用楼顶等共有部分放置杂物；
（四）破坏或者擅自改变建（构）筑物外立面造型；
（五）未按规定分类并投放生活垃圾；
（六）将房间或者阳台改为卫生间、厨房，或者将卫生间改在下层住户的卧室、起居室（厅）、书房和厨房的上方；
（七）损坏、擅自拆改建（构）筑物承重结构、主体结构；
（八）通过设置地锁、石墩、栅栏等障碍物和乱堆乱放杂物等方式，占用、堵塞、封闭消防通道和疏散通道等业主共有部分，或者损坏消防设施等共用设施设备；
（九）从建（构）筑物中向外抛掷物品；
（十）饲养动物干扰他人正常生活；
（十一）产生社会生活噪声干扰他人正常生活；
（十二）在共用走廊、门厅、楼梯间、楼道、安全出口等位置停放摩托车、电动车、自行车或者私拉电线为电动车充电；
（十三）违反规定出租房屋；
（十四）法律、法规禁止的其他行为。
发现有本条第二款规定行为的，任何组织和个人有权进行投诉举报；业主委员会、物业服务人应当及时劝阻，劝阻无效的，向有关部门报告。有关部门接到投诉举报或者报告后应当及时受理并依法处理。其中，第一项至第七项由综合行政执法部门负责，第八项由应急管理部门负责，第九项至第十二项由公安部门负责，第十三项由住房和城乡建设部门负责。
前款规定的部门和单位应当建立投诉和举报受理制度，并在物业管理区域内公布投诉电话，及时受理并查处投诉举报事项。在作出行政处罚决定前需要相关部门提供技术认定的,相关部门应当予以配合。
分项禁止 · 「业主、物业使用人、物业服务人不得实施下列行为：」
-/
def check_6a0924ef5b6d_67 := review .prohibition 14
theorem rule_6a0924ef5b6d_67 (xs : List Item) :
    check_6a0924ef5b6d_67 xs = .prohibited ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 14 xs
example : check_6a0924ef5b6d_67 (.yes :: List.replicate 13 .unknown) = .prohibited := by decide
example : check_6a0924ef5b6d_67 (List.replicate 14 .no) = .clear := by decide
example : check_6a0924ef5b6d_67 (List.replicate 14 .unknown) = .pending := by decide
example : check_6a0924ef5b6d_67 (List.replicate 13 .yes) = .wrongCount := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第八十二条　区县住房和城乡建设主管部门履行下列管理职责：
（一）依照本条例规定负责本辖区内物业管理区域划分登记、业主委员会备案和物业服务合同备案；
（二）负责前期物业管理项目招标投标管理和住宅专项维修资金使用监管；
（三）定期开展物业服务质量专项检查，做好物业服务人及从业人员的信用信息征集、核查和监管工作，并接受查询；
（四）组织开展辖区内物业管理项目调查，建立相关物业管理档案；
（五）指导、服务和监督辖区内街道办事处、镇人民政府调处物业管理矛盾纠纷；
（六）定期组织业主委员会、物业服务人开展免费业务培训；
（七）法律、法规规定的其他职责。
分项义务 · 「区县住房和城乡建设主管部门履行下列管理职责：」
-/
def check_6a0924ef5b6d_82 := review .obligation 7
theorem rule_6a0924ef5b6d_82 (xs : List Item) :
    check_6a0924ef5b6d_82 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_6a0924ef5b6d_82 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_6a0924ef5b6d_82 (List.replicate 7 .yes) = .clear := by decide
example : check_6a0924ef5b6d_82 (List.replicate 7 .unknown) = .pending := by decide
example : check_6a0924ef5b6d_82 (List.replicate 6 .no) = .wrongCount := by decide

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文
第二条　本市行政区域内生活垃圾的源头减量与分类管理活动，适用本条例。
本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。
地域和事项 · 「本市行政区域内生活垃圾的源头减量与分类管理活动，适用本条例。」
-/
def domain_5792722dfe78_2 : Domain := ⟨"山东省", "济南市", "生活垃圾的源头减量与分类管理活动", false⟩
def check_5792722dfe78_2 := route domain_5792722dfe78_2
theorem rule_5792722dfe78_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5792722dfe78_2 p c fact other = .included ↔ territory domain_5792722dfe78_2 p c ∧
    fact domain_5792722dfe78_2.subject = .yes ∧ (domain_5792722dfe78_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5792722dfe78_2 p c fact other
example : check_5792722dfe78_2 "山东省" "济南市" (fun _ => .yes) .no = .included := by decide
example : check_5792722dfe78_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5792722dfe78_2 "山东省" "济南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文
第三十四条　生活垃圾处置单位应当遵守下列规定：
（一）按照规定配置处理与资源化利用设施以及相应的管理人员及操作人员；
（二）按照规定要求接收生活垃圾，进行标准化处理与资源化利用，不得混合处置；
（三）按照国家有关规定安装使用监测设备，实时监测污染物的排放情况，将污染排放数据实时公开；
（四）按照规定处理处置过程中产生的污水、废气、废渣、粉尘等，防止污染周边环境；
（五）建立生活垃圾处理台账，并按照要求向城市管理部门、生态环境部门报送数据、报表及相关情况；
（六）关于生活垃圾处理与资源化利用的其他规定。
分项义务 · 「生活垃圾处置单位应当遵守下列规定：」
-/
def check_5792722dfe78_34 := review .obligation 6
theorem rule_5792722dfe78_34 (xs : List Item) :
    check_5792722dfe78_34 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5792722dfe78_34 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5792722dfe78_34 (List.replicate 6 .yes) = .clear := by decide
example : check_5792722dfe78_34 (List.replicate 6 .unknown) = .pending := by decide
example : check_5792722dfe78_34 (List.replicate 5 .no) = .wrongCount := by decide

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文
第二条　本市行政区域内的电力规划、建设、生产、供应、使用、用户权益保障和监督管理，适用本条例。
地域和事项 · 「本市行政区域内的电力规划、建设、生产、供应、使用、用户权益保障和监督管理，适用本条例。」
-/
def domain_65a54c721f6f_2 : Domain := ⟨"山东省", "济南市", "的电力规划、建设、生产、供应、使用、用户权益保障和监督管理", false⟩
def check_65a54c721f6f_2 := route domain_65a54c721f6f_2
theorem rule_65a54c721f6f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_65a54c721f6f_2 p c fact other = .included ↔ territory domain_65a54c721f6f_2 p c ∧
    fact domain_65a54c721f6f_2.subject = .yes ∧ (domain_65a54c721f6f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_65a54c721f6f_2 p c fact other
example : check_65a54c721f6f_2 "山东省" "济南市" (fun _ => .yes) .no = .included := by decide
example : check_65a54c721f6f_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_65a54c721f6f_2 "山东省" "济南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文
第四十一条　任何单位和个人不得实施下列危害电力设施的行为：
（一）盗窃、破坏、哄抢电力设施及器材；
（二）损坏发电厂、变电站、水电站的建（构）筑物；
（三）拆卸变压器及其附属设施，堵塞发电设施附属的输油、供水、供热、排灰、送汽等管道；
（四）损坏、封堵发电厂、变电站的铁路专用线、专用公路或者专用码头；
（五）损坏、擅自移动、涂改电力设施标志；
（六）在火力发电厂冷却池、输水管道、沟渠的进出水口禁区范围内游泳、捕鱼；
（七）在水底电缆和水电厂禁区范围内游泳、捕鱼、停泊船筏、抛锚、拖锚、挖沙取土；
（八）在电力线路杆塔、拉线基础规定范围内和地下电缆保护区内取土、开挖、打桩、钻探、堆放物品，修建建（构）筑物或者倾倒酸、碱、盐及其他有害化学物品；
（九）违章攀爬变压器台架、电力杆塔，擅自在电力杆塔上搭挂各类缆线、广播器材和广告牌等外挂装置，未经电力设施产权人许可在电力设施上安装其他设施；
（十）向导线抛掷物体；
（十一）擅自在电缆沟道中铺设各类缆线，向电缆沟内排放污水，在电缆井盖附近堆放易燃易爆物品；
（十二）在电力设施保护范围或者保护区内钓鱼、燃放烟花爆竹或者放风筝、气球及其他空中物体；
（十三）更改、涂抹电杆警示、标志符号或者利用变电所、配电室为依托搭建房屋等；
（十四）法律、法规禁止的危害电力设施的其他行为。
分项禁止 · 「任何单位和个人不得实施下列危害电力设施的行为：」
-/
def check_65a54c721f6f_41 := review .prohibition 14
theorem rule_65a54c721f6f_41 (xs : List Item) :
    check_65a54c721f6f_41 xs = .prohibited ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 14 xs
example : check_65a54c721f6f_41 (.yes :: List.replicate 13 .unknown) = .prohibited := by decide
example : check_65a54c721f6f_41 (List.replicate 14 .no) = .clear := by decide
example : check_65a54c721f6f_41 (List.replicate 14 .unknown) = .pending := by decide
example : check_65a54c721f6f_41 (List.replicate 13 .yes) = .wrongCount := by decide

/- 《济南市电动自行车消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f5093f237c45
原文
第二条　本市行政区域内电动自行车的生产、销售、运营、回收以及停放、充电等使用过程中涉及消防安全管理的活动，适用本规定。
本规定所称电动自行车是指以车载电池为能源，实现电驱动或者电助力功能的两轮自行车。
地域和事项 · 「本市行政区域内电动自行车的生产、销售、运营、回收以及停放、充电等使用过程中涉及消防安全管理的活动，适用本规定。」
-/
def domain_34e99ad760b3_2 : Domain := ⟨"山东省", "济南市", "电动自行车的生产、销售、运营、回收以及停放、充电等使用过程中涉及消防安全管理的活动", false⟩
def check_34e99ad760b3_2 := route domain_34e99ad760b3_2
theorem rule_34e99ad760b3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_34e99ad760b3_2 p c fact other = .included ↔ territory domain_34e99ad760b3_2 p c ∧
    fact domain_34e99ad760b3_2.subject = .yes ∧ (domain_34e99ad760b3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_34e99ad760b3_2 p c fact other
example : check_34e99ad760b3_2 "山东省" "济南市" (fun _ => .yes) .no = .included := by decide
example : check_34e99ad760b3_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_34e99ad760b3_2 "山东省" "济南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文
第二条　本市行政区域内矛盾纠纷预防、化解、保障与监督等工作和活动，适用本条例。
地域和事项 · 「本市行政区域内矛盾纠纷预防、化解、保障与监督等工作和活动，适用本条例。」
-/
def domain_dab875d950e5_2 : Domain := ⟨"山东省", "济南市", "矛盾纠纷预防、化解、保障与监督等工作和活动", false⟩
def check_dab875d950e5_2 := route domain_dab875d950e5_2
theorem rule_dab875d950e5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dab875d950e5_2 p c fact other = .included ↔ territory domain_dab875d950e5_2 p c ∧
    fact domain_dab875d950e5_2.subject = .yes ∧ (domain_dab875d950e5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dab875d950e5_2 p c fact other
example : check_dab875d950e5_2 "山东省" "济南市" (fun _ => .yes) .no = .included := by decide
example : check_dab875d950e5_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dab875d950e5_2 "山东省" "济南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济南市禁止燃放烟花爆竹的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169760bec805e96
原文
第二条　本市行政区域内禁止燃放烟花爆竹的活动，适用本规定。
地域和事项 · 「本市行政区域内禁止燃放烟花爆竹的活动，适用本规定。」
-/
def domain_ce7f697be9e7_2 : Domain := ⟨"山东省", "济南市", "禁止燃放烟花爆竹的活动", false⟩
def check_ce7f697be9e7_2 := route domain_ce7f697be9e7_2
theorem rule_ce7f697be9e7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ce7f697be9e7_2 p c fact other = .included ↔ territory domain_ce7f697be9e7_2 p c ∧
    fact domain_ce7f697be9e7_2.subject = .yes ∧ (domain_ce7f697be9e7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ce7f697be9e7_2 p c fact other
example : check_ce7f697be9e7_2 "山东省" "济南市" (fun _ => .yes) .no = .included := by decide
example : check_ce7f697be9e7_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ce7f697be9e7_2 "山东省" "济南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文
第二条　本市行政区域内从事科学研究、技术开发、科学技术成果的推广应用、科学技术知识的普及与提高等各项科学技术进步活动以及相关的服务和行政管理，适用本条例。
地域和事项 · 「本市行政区域内从事科学研究、技术开发、科学技术成果的推广应用、科学技术知识的普及与提高等各项科学技术进步活动以及相关的服务和行政管理，适用本条例。」
-/
def domain_a73b39daba73_2 : Domain := ⟨"山东省", "济南市", "从事科学研究、技术开发、科学技术成果的推广应用、科学技术知识的普及与提高等各项科学技术进步活动以及相关的服务和行政管理", false⟩
def check_a73b39daba73_2 := route domain_a73b39daba73_2
theorem rule_a73b39daba73_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a73b39daba73_2 p c fact other = .included ↔ territory domain_a73b39daba73_2 p c ∧
    fact domain_a73b39daba73_2.subject = .yes ∧ (domain_a73b39daba73_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a73b39daba73_2 p c fact other
example : check_a73b39daba73_2 "山东省" "济南市" (fun _ => .yes) .no = .included := by decide
example : check_a73b39daba73_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a73b39daba73_2 "山东省" "济南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文
第二条　本市行政区域内绿化的规划建设、保护管理、监督保障工作，适用本条例。
地域和事项 · 「本市行政区域内绿化的规划建设、保护管理、监督保障工作，适用本条例。」
-/
def domain_d875caf8823f_2 : Domain := ⟨"山东省", "济南市", "绿化的规划建设、保护管理、监督保障工作", false⟩
def check_d875caf8823f_2 := route domain_d875caf8823f_2
theorem rule_d875caf8823f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d875caf8823f_2 p c fact other = .included ↔ territory domain_d875caf8823f_2 p c ∧
    fact domain_d875caf8823f_2.subject = .yes ∧ (domain_d875caf8823f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d875caf8823f_2 p c fact other
example : check_d875caf8823f_2 "山东省" "济南市" (fun _ => .yes) .no = .included := by decide
example : check_d875caf8823f_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d875caf8823f_2 "山东省" "济南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文
第二条　在本市行政区域内从事地震监测预报、地震灾害预防、地震应急救援等防震减灾活动，适用本条例。
地域和事项 · 「在本市行政区域内从事地震监测预报、地震灾害预防、地震应急救援等防震减灾活动，适用本条例。」
-/
def domain_6130f85cc416_2 : Domain := ⟨"山东省", "济南市", "从事地震监测预报、地震灾害预防、地震应急救援等防震减灾活动", false⟩
def check_6130f85cc416_2 := route domain_6130f85cc416_2
theorem rule_6130f85cc416_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6130f85cc416_2 p c fact other = .included ↔ territory domain_6130f85cc416_2 p c ∧
    fact domain_6130f85cc416_2.subject = .yes ∧ (domain_6130f85cc416_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6130f85cc416_2 p c fact other
example : check_6130f85cc416_2 "山东省" "济南市" (fun _ => .yes) .no = .included := by decide
example : check_6130f85cc416_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6130f85cc416_2 "山东省" "济南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文
第二条　本市行政区域内的院前医疗急救相关活动及其监督管理，适用本条例。
本条例所称院前医疗急救，是指院前医疗急救人员将急危重症患者送达接诊医疗机构救治之前开展的以现场抢救、转运途中救治和监护以及与院内救护交接为主的医疗活动。
地域和事项 · 「本市行政区域内的院前医疗急救相关活动及其监督管理，适用本条例。」
-/
def domain_cbf5d8cc7190_2 : Domain := ⟨"山东省", "济南市", "的院前医疗急救相关活动及其监督管理", false⟩
def check_cbf5d8cc7190_2 := route domain_cbf5d8cc7190_2
theorem rule_cbf5d8cc7190_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cbf5d8cc7190_2 p c fact other = .included ↔ territory domain_cbf5d8cc7190_2 p c ∧
    fact domain_cbf5d8cc7190_2.subject = .yes ∧ (domain_cbf5d8cc7190_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cbf5d8cc7190_2 p c fact other
example : check_cbf5d8cc7190_2 "山东省" "济南市" (fun _ => .yes) .no = .included := by decide
example : check_cbf5d8cc7190_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cbf5d8cc7190_2 "山东省" "济南市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
