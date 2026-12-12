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

/- 《宣城市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef
原文
第二条　本条例适用于本市行政区域内传统村落的保护利用。
本条例所称传统村落，是指形成较早，拥有较丰富的传统资源，具有一定历史、文化、科学、艺术、社会、生态、经济价值，列入国家级、省级传统村落名录的村落。
地域和事项 · 「本条例适用于本市行政区域内传统村落的保护利用。」
-/
def domain_e9ff96859dd0_2 : Domain := ⟨"安徽省", "宣城市", "传统村落的保护利用", false⟩
def check_e9ff96859dd0_2 := route domain_e9ff96859dd0_2
theorem rule_e9ff96859dd0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e9ff96859dd0_2 p c fact other = .included ↔ territory domain_e9ff96859dd0_2 p c ∧
    fact domain_e9ff96859dd0_2.subject = .yes ∧ (domain_e9ff96859dd0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e9ff96859dd0_2 p c fact other
example : check_e9ff96859dd0_2 "安徽省" "宣城市" (fun _ => .yes) .no = .included := by decide
example : check_e9ff96859dd0_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e9ff96859dd0_2 "安徽省" "宣城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宣城市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef
原文
第十八条　建设控制地带内应当遵守下列规定：
（一）新建、改建、扩建、重建，外装修、外装饰和修缮建筑物、构筑物，应当符合传统村落保护发展规划要求，保证体量、高度、色彩、建筑形式与传统村落整体风貌相协调，且不影响传统村落核心保护范围轮廓线和主要视线走廊；
（二）已经存在的与传统村落风貌不相协调的建筑，可以进行整治改造。
分项义务 · 「建设控制地带内应当遵守下列规定：」
-/
def check_e9ff96859dd0_18 := review .obligation 2
theorem rule_e9ff96859dd0_18 (xs : List Item) :
    check_e9ff96859dd0_18 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_e9ff96859dd0_18 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_e9ff96859dd0_18 (List.replicate 2 .yes) = .clear := by decide
example : check_e9ff96859dd0_18 (List.replicate 2 .unknown) = .pending := by decide
example : check_e9ff96859dd0_18 (List.replicate 1 .no) = .wrongCount := by decide

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文
第二条　本条例适用于本市行政区域内住宅小区物业管理活动及其监督管理。
地域和事项 · 「本条例适用于本市行政区域内住宅小区物业管理活动及其监督管理。」
-/
def domain_dab41733de86_2 : Domain := ⟨"安徽省", "宣城市", "住宅小区物业管理活动及其监督管理", false⟩
def check_dab41733de86_2 := route domain_dab41733de86_2
theorem rule_dab41733de86_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dab41733de86_2 p c fact other = .included ↔ territory domain_dab41733de86_2 p c ∧
    fact domain_dab41733de86_2.subject = .yes ∧ (domain_dab41733de86_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dab41733de86_2 p c fact other
example : check_dab41733de86_2 "安徽省" "宣城市" (fun _ => .yes) .no = .included := by decide
example : check_dab41733de86_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dab41733de86_2 "安徽省" "宣城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文
第五条　市人民政府物业管理行政主管部门负责全市物业管理活动的监督管理工作，履行下列职责：
（一）制定物业管理相关政策措施；
（二）建立物业管理信用信息平台；
（三）监督、管理物业专项维修资金；
（四）指导、监督各县（市、区）物业管理行政监管工作；
（五）指导、监督物业管理招投标活动，指导和规范物业管理市场行为、重大物业管理纠纷与投诉的处理；
（六）法律、法规规定的其他职责。
分项义务 · 「市人民政府物业管理行政主管部门负责全市物业管理活动的监督管理工作，履行下列职责：」
-/
def check_dab41733de86_5 := review .obligation 6
theorem rule_dab41733de86_5 (xs : List Item) :
    check_dab41733de86_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_dab41733de86_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_dab41733de86_5 (List.replicate 6 .yes) = .clear := by decide
example : check_dab41733de86_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_dab41733de86_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文
第六条　县（市、区）人民政府物业管理行政主管部门具体负责本行政区域内物业管理活动的监督管理工作，履行下列职责：
（一）指导乡镇人民政府、街道办事处履行物业管理监管职责；
（二）指导、监督物业管理招投标活动；
（三）负责前期物业服务合同、临时管理规约、物业服务合同、承接查验、业主委员会有关材料备案；
（四）负责物业专项维修资金的归集、核算、拨付，对物业专项维修资金的使用进行指导、监督；
（五）采集、核查物业服务企业、项目负责人的信用信息，建立相关物业管理档案，并接受查询；
（六）组织开展乡镇人民政府、街道办事处、居（村）民委员会物业管理相关工作人员和业主委员会委员的培训工作；
（七）法律、法规规定的其他职责。
分项义务 · 「县（市、区）人民政府物业管理行政主管部门具体负责本行政区域内物业管理活动的监督管理工作，履行下列职责：」
-/
def check_dab41733de86_6 := review .obligation 7
theorem rule_dab41733de86_6 (xs : List Item) :
    check_dab41733de86_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_dab41733de86_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_dab41733de86_6 (List.replicate 7 .yes) = .clear := by decide
example : check_dab41733de86_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_dab41733de86_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文
第八条　乡镇人民政府、街道办事处按照规定职责负责辖区内物业管理活动的指导、协调和监督，履行下列职责：
（一）负责本辖区内物业管理工作，健全物业管理工作机制；
（二）指导成立业主大会、选举业主委员会，指导和监督业主大会、业主委员会履行职责；
（三）调解物业管理纠纷；
（四）指导、监督辖区内物业服务项目的移交；
（五）法律、法规规定的其他职责。
居（村）民委员会应当协助乡镇人民政府、街道办事处开展相关工作。
分项义务 · 「乡镇人民政府、街道办事处按照规定职责负责辖区内物业管理活动的指导、协调和监督，履行下列职责：」
-/
def check_dab41733de86_8 := review .obligation 5
theorem rule_dab41733de86_8 (xs : List Item) :
    check_dab41733de86_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_dab41733de86_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_dab41733de86_8 (List.replicate 5 .yes) = .clear := by decide
example : check_dab41733de86_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_dab41733de86_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《宣城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a35315953e7
原文
第十五条　养犬人应当遵守下列行为规范：
（一）不得占用居民区楼道、架空层、绿地、非经营性车场车库等业主共有部位、设施养犬；
（二）不得放任或者驱使犬只恐吓、伤害他人；
（三）采取有效措施防止犬吠干扰他人正常生活；
（四）不得遗弃犬只；
（五）采取有效措施防止犬只自行出户；携带犬只外出为犬只佩戴犬牌，由完全民事行为能力人使用犬绳牵引，即时清除犬只粪便；属于烈性犬、大型犬的，应当为犬只佩戴嘴套，并主动避让他人；
（六）在楼道、电梯及人员密集场所，采取怀抱犬只、收紧犬绳等措施，并主动避让他人；
（七）不得携带犬只进入室内公共场所和设置有犬只禁入标志的室外公共场所；
（八）不得携带犬只乘坐公共交通工具；携带犬只乘坐小型出租汽车的，应当征得驾驶员、同乘人员的同意；
（九）法律、法规规定的其他情形。
分项义务 · 「养犬人应当遵守下列行为规范：」
-/
def check_0785eb40962d_15 := review .obligation 9
theorem rule_0785eb40962d_15 (xs : List Item) :
    check_0785eb40962d_15 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_0785eb40962d_15 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_0785eb40962d_15 (List.replicate 9 .yes) = .clear := by decide
example : check_0785eb40962d_15 (List.replicate 9 .unknown) = .pending := by decide
example : check_0785eb40962d_15 (List.replicate 8 .no) = .wrongCount := by decide

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文
第十四条　城市的道路、桥梁应当符合下列要求：
（一）保持设施完好、路面整洁；主干道有盲道、缘石等无障碍设施并保持完好通畅；地名标志等公共标识设置完好、整洁、规范；
（二）交通信号、技术监控设备以及护栏、隔离桩等安全设施的设置，符合有关标准和道路交通安全的有关规定；
（三）临时占用或者挖掘城市道路、桥涵以及在桥梁上架设各类管线的，应当经过批准。
分项义务 · 「城市的道路、桥梁应当符合下列要求：」
-/
def check_48202f8019e7_14 := review .obligation 3
theorem rule_48202f8019e7_14 (xs : List Item) :
    check_48202f8019e7_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_48202f8019e7_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_48202f8019e7_14 (List.replicate 3 .yes) = .clear := by decide
example : check_48202f8019e7_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_48202f8019e7_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文
第十五条　经批准占用、挖掘市政设施的，应当遵守下列规定：
（一）临时封闭交通的，应当经建设主管部门和公安机关交通管理部门批准，并予以公告；
（二）按批准的位置、面积、期限占用或者挖掘；
（三）施工现场设置明显的安全标志和防护设施；
（四）占用城市道路期满或者挖掘城市道路后，应当及时清理现场或者恢复原状。
分项义务 · 「经批准占用、挖掘市政设施的，应当遵守下列规定：」
-/
def check_48202f8019e7_15 := review .obligation 4
theorem rule_48202f8019e7_15 (xs : List Item) :
    check_48202f8019e7_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_48202f8019e7_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_48202f8019e7_15 (List.replicate 4 .yes) = .clear := by decide
example : check_48202f8019e7_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_48202f8019e7_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文
第十七条　建设工程施工现场管理应当符合下列要求：
（一）施工现场实行围挡封闭，出入口、主要道路、加工区等采取硬化处理措施，出入口位置配备车辆冲洗设施；
（二）施工现场采取洒水、覆盖、铺装、绿化等降尘措施；
（三）建筑垃圾采取封闭清运，严禁高处抛洒；易产生扬尘的建筑材料采取封闭运输；
（四）驶离工地的车辆进行冲洗保洁；
（五）工程竣工后，及时清理和平整场地；
（六）施工现场出入口应当设置视频监控设施；
（七）施工现场围挡墙体应当与美化城市街景相结合，并设置公益广告。
分项义务 · 「建设工程施工现场管理应当符合下列要求：」
-/
def check_48202f8019e7_17 := review .obligation 7
theorem rule_48202f8019e7_17 (xs : List Item) :
    check_48202f8019e7_17 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_48202f8019e7_17 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_48202f8019e7_17 (List.replicate 7 .yes) = .clear := by decide
example : check_48202f8019e7_17 (List.replicate 7 .unknown) = .pending := by decide
example : check_48202f8019e7_17 (List.replicate 6 .no) = .wrongCount := by decide

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文
第十八条　任何单位和个人都应当保护城市照明设施，不得实施下列行为：
（一）在城市照明设施上刻划、涂污；
（二）擅自在城市照明设施上张贴、悬挂、设置宣传品、广告；
（三）擅自占用、拆除、改动、迁移城市照明设施；
（四）其他可能影响城市照明设施正常运行的行为。
分项禁止 · 「任何单位和个人都应当保护城市照明设施，不得实施下列行为：」
-/
def check_48202f8019e7_18 := review .prohibition 4
theorem rule_48202f8019e7_18 (xs : List Item) :
    check_48202f8019e7_18 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_48202f8019e7_18 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_48202f8019e7_18 (List.replicate 4 .no) = .clear := by decide
example : check_48202f8019e7_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_48202f8019e7_18 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文
第二十一条　乡（镇）人民政府、街道办事处应当在公众集中区域或者居民居住区域设置统一的公共信息张贴栏，并负责日常维护和保洁。在公共场所散发、张贴、悬挂宣传品的，应当符合下列要求：
（一）零星粘贴宣传品，应当张贴在公共信息张贴栏中；
（二）不得设置过街横条幅；
（三）未经批准不得在建（构）筑物和其他设施上张贴和悬挂宣传品；
（四）不得影响城市交通、环境卫生和市容市貌。
分项义务 · 「在公共场所散发、张贴、悬挂宣传品的，应当符合下列要求：」
-/
def check_48202f8019e7_21 := review .obligation 4
theorem rule_48202f8019e7_21 (xs : List Item) :
    check_48202f8019e7_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_48202f8019e7_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_48202f8019e7_21 (List.replicate 4 .yes) = .clear := by decide
example : check_48202f8019e7_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_48202f8019e7_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文
第二十四条　禁止在公园、广场、绿道等区域内实施下列行为：
（一）采摘花果、攀折树木、损坏绿地；
（二）随意丢弃瓜果皮壳、塑料袋等废弃物；
（三）晾晒衣被、果蔬等物品；
（四）擅自摆摊设点；
（五）在停车场或者规定区域以外停放、行驶机动车、电动车，但施工养护作业车辆及执行公务的公安、城管、消防、救护、抢险等车辆除外；
（六）其他破坏公园、广场、绿道等环境和秩序的行为。
分项禁止 · 「禁止在公园、广场、绿道等区域内实施下列行为：」
-/
def check_48202f8019e7_24 := review .prohibition 6
theorem rule_48202f8019e7_24 (xs : List Item) :
    check_48202f8019e7_24 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_48202f8019e7_24 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_48202f8019e7_24 (List.replicate 6 .no) = .clear := by decide
example : check_48202f8019e7_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_48202f8019e7_24 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文
第二十五条　市容环境卫生实行责任区制度，环境卫生责任主体应当履行清扫保洁义务。
市容环境卫生责任区管理应当符合下列要求：
（一）责任区域、责任单位、责任人明确；
（二）责任区内环境卫生保持整洁，环境卫生设施保持完好，无乱搭乱建、乱牵乱挂、乱摆乱卖、乱涂乱画等行为；
（三）责任区内无散放宠物和家禽、家畜，无暴露垃圾、粪便、污水，无污迹，无杂物；
（四）责任区内的车辆停放有序。
分项义务 · 「市容环境卫生责任区管理应当符合下列要求：」
-/
def check_48202f8019e7_25 := review .obligation 4
theorem rule_48202f8019e7_25 (xs : List Item) :
    check_48202f8019e7_25 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_48202f8019e7_25 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_48202f8019e7_25 (List.replicate 4 .yes) = .clear := by decide
example : check_48202f8019e7_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_48202f8019e7_25 (List.replicate 3 .no) = .wrongCount := by decide

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文
第二十六条　集贸市场和各类专业市场应当符合下列要求：
（一）市场的设置符合市场布局总体规划；
（二）商品交易划行归市，摆放整齐，保持场内环境卫生整洁、设施完好、通道畅通；
（三）场内经营者在指定区域亮照经营，不短斤少两、强买强卖，不在场外交易；
（四）场内无制售假冒伪劣商品和其他扰乱市场经营秩序的行为。
分项义务 · 「集贸市场和各类专业市场应当符合下列要求：」
-/
def check_48202f8019e7_26 := review .obligation 4
theorem rule_48202f8019e7_26 (xs : List Item) :
    check_48202f8019e7_26 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_48202f8019e7_26 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_48202f8019e7_26 (List.replicate 4 .yes) = .clear := by decide
example : check_48202f8019e7_26 (List.replicate 4 .unknown) = .pending := by decide
example : check_48202f8019e7_26 (List.replicate 3 .no) = .wrongCount := by decide

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文
第二十七条　进入临时设摊经营区域内从事经营活动的，应当符合下列要求：
（一）按照规定的时间、地点、范围经营；
（二）按照规定配备经营和卫生设施，保持整洁完好、摆放有序；
（三）按照规定处理废弃物和污水，保持地面清洁；
（四）使用电、燃气等清洁能源。
划定的临时设摊经营区域，由城市管理部门向社会公布。
分项义务 · 「进入临时设摊经营区域内从事经营活动的，应当符合下列要求：」
-/
def check_48202f8019e7_27 := review .obligation 4
theorem rule_48202f8019e7_27 (xs : List Item) :
    check_48202f8019e7_27 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_48202f8019e7_27 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_48202f8019e7_27 (List.replicate 4 .yes) = .clear := by decide
example : check_48202f8019e7_27 (List.replicate 4 .unknown) = .pending := by decide
example : check_48202f8019e7_27 (List.replicate 3 .no) = .wrongCount := by decide

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文
第二十八条　从事建筑垃圾运输的单位，应当依法向城市管理部门申请办理建筑垃圾处置核准手续。
从事建筑垃圾运输的单位应当符合下列要求：
（一）签订交通安全营运污染防治承诺书；
（二）具有固定的办公场所、机械设备和车辆停放场所；
（三）承运建筑垃圾的运输车辆应当符合相关规定和技术条件。
分项义务 · 「从事建筑垃圾运输的单位应当符合下列要求：」
-/
def check_48202f8019e7_28 := review .obligation 3
theorem rule_48202f8019e7_28 (xs : List Item) :
    check_48202f8019e7_28 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_48202f8019e7_28 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_48202f8019e7_28 (List.replicate 3 .yes) = .clear := by decide
example : check_48202f8019e7_28 (List.replicate 3 .unknown) = .pending := by decide
example : check_48202f8019e7_28 (List.replicate 2 .no) = .wrongCount := by decide

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文
第三十条　城市市区环境噪声污染防治应当符合下列要求：
（一）经营中的歌舞、游艺、餐饮等场所，其边界噪声不超过国家规定的环境噪声排放标准；
（二）禁止使用高音喇叭或者采用其他超出规定标准噪声的方法招揽顾客、宣传商品或者进行流动性商业宣传；
（三）使用空调器、排风扇、冷却塔等可能产生环境噪声污染的设备、设施的，其边界噪声不超过国家规定的环境噪声排放标准；
（四）禁止任何单位、个人在机关、医院、学校、住宅等噪声敏感建筑物集中区域内使用高音广播喇叭，但是紧急情况以及地方人民政府规定的特殊情形除外；
（五）在公园、广场、街道等公共场所组织广场舞等娱乐、健身活动，使用音响器材产生的音量，应当符合相关规定；
（六）使用家用电器、乐器或者进行其他家庭室内娱乐活动时，不得对周围居民生活造成影响；
（七）对已竣工交付使用的住宅楼、商铺、办公楼等建筑物进行室内装修活动，应当在十二时至十四时、十九时至次日七时以外的时间开展，并采取有效措施，防止、减轻噪声污染；
（八）十二时至十四时、二十二时至次日六时禁止在噪声敏感建筑物集中区域内从事产生环境噪声污染的建筑施工作业，但抢修、抢险作业要求或特殊需要必须连续作业的除外；
（九）高考、中考等特殊活动期间，不得违反规定进行产生环境噪声污染的活动。
分项义务 · 「城市市区环境噪声污染防治应当符合下列要求：」
-/
def check_48202f8019e7_30 := review .obligation 9
theorem rule_48202f8019e7_30 (xs : List Item) :
    check_48202f8019e7_30 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_48202f8019e7_30 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_48202f8019e7_30 (List.replicate 9 .yes) = .clear := by decide
example : check_48202f8019e7_30 (List.replicate 9 .unknown) = .pending := by decide
example : check_48202f8019e7_30 (List.replicate 8 .no) = .wrongCount := by decide

/- 《宣城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560dd979f3f61
原文
第二条　本条例适用于本市行政区域内居家养老服务及其监督管理工作。
本条例所称居家养老服务，是指以家庭为基础、村（居）为依托，由基本公共服务、社会化服务和公益互助服务等共同组成的，为居家老年人提供的养老服务。
居家养老服务包括下列内容：
（一）助餐、助洁、助浴、助行、代办、日间照料等日常生活服务；
（二）健康体检、医疗康复、安宁疗护等健康护理服务；
（三）关怀探视、生活陪伴、心理咨询等精神慰藉服务；
（四）文化娱乐、体育健身、老年教育等文体教育服务；
（五）法律咨询、识骗防骗、安全指导、紧急救援等安全保障服务；
（六）老年人需要的其他居家养老服务。
地域和事项 · 「本条例适用于本市行政区域内居家养老服务及其监督管理工作。」
-/
def domain_045075261cb0_2 : Domain := ⟨"安徽省", "宣城市", "居家养老服务及其监督管理工作", false⟩
def check_045075261cb0_2 := route domain_045075261cb0_2
theorem rule_045075261cb0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_045075261cb0_2 p c fact other = .included ↔ territory domain_045075261cb0_2 p c ∧
    fact domain_045075261cb0_2.subject = .yes ∧ (domain_045075261cb0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_045075261cb0_2 p c fact other
example : check_045075261cb0_2 "安徽省" "宣城市" (fun _ => .yes) .no = .included := by decide
example : check_045075261cb0_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_045075261cb0_2 "安徽省" "宣城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宣城市敬亭山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b
原文
第六条　市人民政府设立的风景区管理机构履行下列职责：
（一）负责风景名胜资源、自然和文化生态环境的保护工作；
（二）参与编制并组织实施风景区总体规划和详细规划，合理利用风景名胜资源；
（三）负责风景区内建设项目和有关活动的监督管理；
（四）建设、管理和保护风景区的基础设施及其他公共设施；
（五）负责风景区市容、环境卫生、旅游安全管理等工作；
（六）市人民政府赋予的其他职权。
市人民政府有关部门按照各自职责，负责风景区的监督和管理工作。设在风景区的派出机构，实行主管部门和风景区管理机构双重管理。
风景区和风景协调区所在地的县级人民政府、乡（镇）人民政府、街道办事处应当按照各自职责，做好风景名胜资源的管理和保护工作。
经依法批准，风景区管理机构可以设立综合执法机构，相对集中行使行政处罚权。
分项义务 · 「市人民政府设立的风景区管理机构履行下列职责：」
-/
def check_44669932dc69_6 := review .obligation 6
theorem rule_44669932dc69_6 (xs : List Item) :
    check_44669932dc69_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_44669932dc69_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_44669932dc69_6 (List.replicate 6 .yes) = .clear := by decide
example : check_44669932dc69_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_44669932dc69_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《宣城市敬亭山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b
原文
第二十六条　风景区内禁止下列行为：
（一）攀折林木，损坏绿地，擅自挖掘竹笋、树根或者采摘花果；
（二）在景物、设施上刻划、涂污；
（三）损毁园林建筑、雕塑以及界桩、标牌、座椅、垃圾箱等公共设施；
（四）倾倒建筑垃圾、工程渣土；
（五）向水体超标准排放污水；
（六）乱扔瓜果皮核、食品包装物和其他杂物；
（七）垂钓或者破坏水生植物；
（八）在非指定区域吸烟、烧香燃烛；
（九）擅自在林区内野外用火；
（十）开山、采石、开矿、开荒等破坏景观、植被、地形、地貌的活动；
（十一）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（十二）捕猎野生动物；
（十三）其他破坏风景名胜资源和公共设施的行为。
分项禁止 · 「风景区内禁止下列行为：」
-/
def check_44669932dc69_26 := review .prohibition 13
theorem rule_44669932dc69_26 (xs : List Item) :
    check_44669932dc69_26 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_44669932dc69_26 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_44669932dc69_26 (List.replicate 13 .no) = .clear := by decide
example : check_44669932dc69_26 (List.replicate 13 .unknown) = .pending := by decide
example : check_44669932dc69_26 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_ee2f43aacf4d_2 : Domain := ⟨"安徽省", "宣城市", "的文明行为促进工作", false⟩
def check_ee2f43aacf4d_2 := route domain_ee2f43aacf4d_2
theorem rule_ee2f43aacf4d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ee2f43aacf4d_2 p c fact other = .included ↔ territory domain_ee2f43aacf4d_2 p c ∧
    fact domain_ee2f43aacf4d_2.subject = .yes ∧ (domain_ee2f43aacf4d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ee2f43aacf4d_2 p c fact other
example : check_ee2f43aacf4d_2 "安徽省" "宣城市" (fun _ => .yes) .no = .included := by decide
example : check_ee2f43aacf4d_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ee2f43aacf4d_2 "安徽省" "宣城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宣城市民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b2251dc65e0
原文
第二条　本条例适用于本市行政区域内民宿促进发展、经营及监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内民宿促进发展、经营及监督管理等活动。」
-/
def domain_ceaa559ef4f6_2 : Domain := ⟨"安徽省", "宣城市", "民宿促进发展、经营及监督管理等活动", false⟩
def check_ceaa559ef4f6_2 := route domain_ceaa559ef4f6_2
theorem rule_ceaa559ef4f6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ceaa559ef4f6_2 p c fact other = .included ↔ territory domain_ceaa559ef4f6_2 p c ∧
    fact domain_ceaa559ef4f6_2.subject = .yes ∧ (domain_ceaa559ef4f6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ceaa559ef4f6_2 p c fact other
example : check_ceaa559ef4f6_2 "安徽省" "宣城市" (fun _ => .yes) .no = .included := by decide
example : check_ceaa559ef4f6_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ceaa559ef4f6_2 "安徽省" "宣城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宣城市民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b2251dc65e0
原文
第二十条　民宿经营者应当遵守下列规定：
（一）办理相关经营许可和登记，尊重当地民俗，公开服务项目和收费标准，诚信守法经营，不得虚假宣传，不得向消费者强行销售商品或者捆绑消费；
（二）配备必要的污水处理设施，经处理后排放的污水应当符合相关标准，或者接入污水管网统一收集处理；提供餐饮服务的，配备油烟净化处理设施，油烟排放符合饮食业相关标准；设置固定和围闭的垃圾存放设施，分类收集、投放垃圾；
（三）承担安全生产、消防安全的主体责任，制定安全管理制度和应急预案，设置应急疏散、防火警示等安全图示；配备必要的安防、消防设施，明示设施设备的使用说明，定期检验、监测和评估用水、用电、用气、特种设备安全，采取必要措施防止危害发生；
（四）加强卫生管理，保持环境卫生整洁，公共用品用具一客一换一消毒，一次性用品用具一客一换；从业人员应当持有效健康证明；
（五）民宿兼营食品销售和餐饮服务的，应当遵守食品安全相关规定，规范经营，厉行节约、反对浪费；
（六）查验消费者的居民身份证、护照等有效身份证件，如实登记相关信息，依法保护消费者个人隐私和信息；
（七）其他依法应当遵守的规定。
分项义务 · 「民宿经营者应当遵守下列规定：」
-/
def check_ceaa559ef4f6_20 := review .obligation 7
theorem rule_ceaa559ef4f6_20 (xs : List Item) :
    check_ceaa559ef4f6_20 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_ceaa559ef4f6_20 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_ceaa559ef4f6_20 (List.replicate 7 .yes) = .clear := by decide
example : check_ceaa559ef4f6_20 (List.replicate 7 .unknown) = .pending := by decide
example : check_ceaa559ef4f6_20 (List.replicate 6 .no) = .wrongCount := by decide

/- 《宣城市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e700f33130b93
原文
第二条　本条例适用于本市行政区域内燃放烟花爆竹及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内燃放烟花爆竹及其监督管理活动。」
-/
def domain_28623019e2ca_2 : Domain := ⟨"安徽省", "宣城市", "燃放烟花爆竹及其监督管理活动", false⟩
def check_28623019e2ca_2 := route domain_28623019e2ca_2
theorem rule_28623019e2ca_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_28623019e2ca_2 p c fact other = .included ↔ territory domain_28623019e2ca_2 p c ∧
    fact domain_28623019e2ca_2.subject = .yes ∧ (domain_28623019e2ca_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_28623019e2ca_2 p c fact other
example : check_28623019e2ca_2 "安徽省" "宣城市" (fun _ => .yes) .no = .included := by decide
example : check_28623019e2ca_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_28623019e2ca_2 "安徽省" "宣城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宣城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba08333c74eed
原文
第二条　本条例适用于本市行政区域内电梯的选型配置、设计、制造、安装、改造、修理、使用、维护保养、检验、检测、安全评估、应急处置及其监督管理等活动。
本条例所称电梯，包括载人（货）电梯、自动扶梯、自动人行道等，具体范围按照国务院批准的特种设备目录确定。
地域和事项 · 「本条例适用于本市行政区域内电梯的选型配置、设计、制造、安装、改造、修理、使用、维护保养、检验、检测、安全评估、应急处置及其监督管理等活动。」
-/
def domain_4bb4480c8135_2 : Domain := ⟨"安徽省", "宣城市", "电梯的选型配置、设计、制造、安装、改造、修理、使用、维护保养、检验、检测、安全评估、应急处置及其监督管理等活动", false⟩
def check_4bb4480c8135_2 := route domain_4bb4480c8135_2
theorem rule_4bb4480c8135_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4bb4480c8135_2 p c fact other = .included ↔ territory domain_4bb4480c8135_2 p c ∧
    fact domain_4bb4480c8135_2.subject = .yes ∧ (domain_4bb4480c8135_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4bb4480c8135_2 p c fact other
example : check_4bb4480c8135_2 "安徽省" "宣城市" (fun _ => .yes) .no = .included := by decide
example : check_4bb4480c8135_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4bb4480c8135_2 "安徽省" "宣城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宣城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba08333c74eed
原文
第十七条　电梯检验、检测机构应当履行下列义务：
（一）接到检验、检测申请之后，及时安排具有相应检验资格的人员进行检验、检测，并在形成检验、检测结论后及时出具检验、检测报告；
（二）发现电梯存在一般事故隐患的，应当书面告知电梯使用单位；
（三）发现电梯存在严重事故隐患或者重大事故隐患的，应当及时告知电梯使用单位，并立即向所在地市场监督管理部门报告；
（四）配合、协助市场监督管理部门开展监督检查和事故调查工作；
（五）法律法规和安全技术规范规定的其他义务。
分项义务 · 「电梯检验、检测机构应当履行下列义务：」
-/
def check_4bb4480c8135_17 := review .obligation 5
theorem rule_4bb4480c8135_17 (xs : List Item) :
    check_4bb4480c8135_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_4bb4480c8135_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_4bb4480c8135_17 (List.replicate 5 .yes) = .clear := by decide
example : check_4bb4480c8135_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_4bb4480c8135_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《宣城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba08333c74eed
原文
第十八条　乘用人应当正确、文明使用电梯，不得实施下列行为：
（一）使用明示停止使用的电梯；
（二）采用非安全手段开启电梯层门、轿厢门或者强行阻挡关门；
（三）在电梯内嬉戏、打闹、蹦跳、吸烟、遗撒垃圾或者在运行的自动扶梯、自动人行道上逆行、攀爬以及在其出入口滞留；
（四）破坏电梯使用标志、安全使用说明、应急救援标识、安全警示标志、视频监控设施、报警装置、电梯专用操作按钮、电梯零部件等设施；
（五）用载人电梯运载电动车或者其蓄电池；
（六）非紧急状态下使用紧急停止装置；
（七）携带易燃易爆物品、危险物质或者其他可能影响电梯安全的物品；
（八）运送装修材料未采取防洒漏措施，运送大件物品未采取安全防护措施；
（九）其他影响电梯安全运行的行为。
监护人应当履行对被监护人安全、文明乘用电梯的监护义务。
分项禁止 · 「乘用人应当正确、文明使用电梯，不得实施下列行为：」
-/
def check_4bb4480c8135_18 := review .prohibition 9
theorem rule_4bb4480c8135_18 (xs : List Item) :
    check_4bb4480c8135_18 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_4bb4480c8135_18 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_4bb4480c8135_18 (List.replicate 9 .no) = .clear := by decide
example : check_4bb4480c8135_18 (List.replicate 9 .unknown) = .pending := by decide
example : check_4bb4480c8135_18 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《宣纸保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01632382915e41b8
原文
第十条　宣纸生产者申请使用地理标志产品专用标志，应当符合下列要求：
（一）具有合法有效的营业执照；
（二）由宣纸地理标志产品管理部门出具产品产自特定地域的证明；
（三）按照宣纸国家标准组织生产，能保持正常生产活动，并建立有完整、可追溯的产品质量档案；
（四）符合地理标志产品专用标志申请的其他要求。
分项义务 · 「宣纸生产者申请使用地理标志产品专用标志，应当符合下列要求：」
-/
def check_408092141103_10 := review .obligation 4
theorem rule_408092141103_10 (xs : List Item) :
    check_408092141103_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_408092141103_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_408092141103_10 (List.replicate 4 .yes) = .clear := by decide
example : check_408092141103_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_408092141103_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《宣纸保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01632382915e41b8
原文
第十二条　宣纸生产应当遵守下列规范：
（一）采用产自泾县境内及周边地区的青檀皮和沙田稻草，不掺杂其他原材料；
（二）利用泾县山泉水并在泾县境内生产；
（三）采用传统选料、制浆、配料、制纸等特殊工艺；
（四）产品质量符合宣纸国家标准。
分项义务 · 「宣纸生产应当遵守下列规范：」
-/
def check_408092141103_12 := review .obligation 4
theorem rule_408092141103_12 (xs : List Item) :
    check_408092141103_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_408092141103_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_408092141103_12 (List.replicate 4 .yes) = .clear := by decide
example : check_408092141103_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_408092141103_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《宣纸保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01632382915e41b8
原文
第十九条　宣纸及其主要生产工具制作技艺代表性传承人、宣纸工匠，泾县人民政府应当给予相应的补助、奖励。
依照前款规定获得补助的人员应当履行下列义务：
（一）传授宣纸制作技艺，培养后继人才；
（二）收集、整理并妥善保存与宣纸制作技艺相关的实物、资料；
（三）参加与宣纸保护和发展有关的公益性宣传。
宣纸及其主要生产工具制作技艺代表性传承人应当按照规定使用政府给予的补助。
分项义务 · 「依照前款规定获得补助的人员应当履行下列义务：」
-/
def check_408092141103_19 := review .obligation 3
theorem rule_408092141103_19 (xs : List Item) :
    check_408092141103_19 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_408092141103_19 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_408092141103_19 (List.replicate 3 .yes) = .clear := by decide
example : check_408092141103_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_408092141103_19 (List.replicate 2 .no) = .wrongCount := by decide

end LocalLaw.Supplement
