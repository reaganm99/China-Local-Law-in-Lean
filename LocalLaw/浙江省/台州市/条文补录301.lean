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

/- 《台州市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c565239e0827
原文
第二条　本市行政区域内企业信用促进及相关工作，适用本条例。
地域和事项 · 「本市行政区域内企业信用促进及相关工作，适用本条例。」
-/
def domain_e1917e0f8ae2_2 : Domain := ⟨"浙江省", "台州市", "企业信用促进及相关工作", false⟩
def check_e1917e0f8ae2_2 := route domain_e1917e0f8ae2_2
theorem rule_e1917e0f8ae2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e1917e0f8ae2_2 p c fact other = .included ↔ territory domain_e1917e0f8ae2_2 p c ∧
    fact domain_e1917e0f8ae2_2.subject = .yes ∧ (domain_e1917e0f8ae2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e1917e0f8ae2_2 p c fact other
example : check_e1917e0f8ae2_2 "浙江省" "台州市" (fun _ => .yes) .no = .included := by decide
example : check_e1917e0f8ae2_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e1917e0f8ae2_2 "浙江省" "台州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文
第六条　传统村落所在地乡（镇）人民政府、街道办事处应当加强传统村落的日常管理，履行下列工作职责：
（一）组织编制传统村落保护发展规划；
（二）制定传统村落保护和利用实施方案，并组织实施；
（三）指导、监督村民委员会做好传统村落保护和利用工作；
（四）法律、法规规定的其他职责。
分项义务 · 「传统村落所在地乡（镇）人民政府、街道办事处应当加强传统村落的日常管理，履行下列工作职责：」
-/
def check_eb7ff3bd2059_6 := review .obligation 4
theorem rule_eb7ff3bd2059_6 (xs : List Item) :
    check_eb7ff3bd2059_6 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_eb7ff3bd2059_6 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_eb7ff3bd2059_6 (List.replicate 4 .yes) = .clear := by decide
example : check_eb7ff3bd2059_6 (List.replicate 4 .unknown) = .pending := by decide
example : check_eb7ff3bd2059_6 (List.replicate 3 .no) = .wrongCount := by decide

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文
第七条　传统村落所在地村民委员会应当履行下列工作职责：
（一）参与编制和实施传统村落保护发展规划；
（二）宣传传统村落保护的相关法律、法规，指导、督促村民遵守传统村落保护要求；
（三）收集、保护已坍塌、散落的传统建筑的构件，对有损毁危险的传统建筑进行登记，并及时向乡（镇）人民政府、街道办事处报告；
（四）对违反传统村落保护和利用规定的行为进行劝阻和制止，并及时向乡（镇）人民政府、街道办事处报告；
（五）指导村民在传统村落内开展民俗文化和经营活动；
（六）做好传统村落保护和利用的其他工作。
本条例所称传统建筑，是指使用传统材料、具有传统形制、运用传统工艺建造的、建成年代较远并且具有一定历史、艺术、科学、社会文化价值，基本能够反映城乡发展史和地方特色，未公布为文物保护单位、文物保护点或者历史建筑，列入传统建筑保护名录的建（构）筑物。
分项义务 · 「传统村落所在地村民委员会应当履行下列工作职责：」
-/
def check_eb7ff3bd2059_7 := review .obligation 6
theorem rule_eb7ff3bd2059_7 (xs : List Item) :
    check_eb7ff3bd2059_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_eb7ff3bd2059_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_eb7ff3bd2059_7 (List.replicate 6 .yes) = .clear := by decide
example : check_eb7ff3bd2059_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_eb7ff3bd2059_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文
第十七条　在传统村落核心保护区内应当遵守下列规定：
（一）不得进行新建、扩建活动，保护发展规划确定的基础设施和公共服务设施建设除外；
（二）重建、改建房屋，外装修、外装饰和修缮建（构）筑物，设置标识、户外广告等，应当符合传统村落保护发展规划的要求，与传统村落整体风貌相协调；
（三）与传统村落风貌不相协调的建（构）筑物应当进行改造、拆除或者重新装修、装饰。
分项义务 · 「在传统村落核心保护区内应当遵守下列规定：」
-/
def check_eb7ff3bd2059_17 := review .obligation 3
theorem rule_eb7ff3bd2059_17 (xs : List Item) :
    check_eb7ff3bd2059_17 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_eb7ff3bd2059_17 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_eb7ff3bd2059_17 (List.replicate 3 .yes) = .clear := by decide
example : check_eb7ff3bd2059_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_eb7ff3bd2059_17 (List.replicate 2 .no) = .wrongCount := by decide

/- 《台州市促进乡村片区组团发展规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196579a5d246baf
原文
第二条　本市行政区域内乡村片区组团发展的相关活动，适用本规定。
本规定所称乡村片区组团发展（以下简称片区组团发展），是指以党建联建为抓手，以产业为纽带，通过多村合作、整镇组团、跨镇抱团等方式，推动空间特点、资源禀赋、产业特色具有互补互促条件的乡村，进行片区化、组团式建设，实现乡村共建共赢、共同富裕的发展模式。
地域和事项 · 「本市行政区域内乡村片区组团发展的相关活动，适用本规定。」
-/
def domain_09e0775738ae_2 : Domain := ⟨"浙江省", "台州市", "乡村片区组团发展的相关活动", false⟩
def check_09e0775738ae_2 := route domain_09e0775738ae_2
theorem rule_09e0775738ae_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_09e0775738ae_2 p c fact other = .included ↔ territory domain_09e0775738ae_2 p c ∧
    fact domain_09e0775738ae_2.subject = .yes ∧ (domain_09e0775738ae_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_09e0775738ae_2 p c fact other
example : check_09e0775738ae_2 "浙江省" "台州市" (fun _ => .yes) .no = .included := by decide
example : check_09e0775738ae_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_09e0775738ae_2 "浙江省" "台州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《台州市共富工坊建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8baec20468c
原文
第二条　本市行政区域内共富工坊建设和管理工作，适用本规定。
本规定所称共富工坊，是指综合集成各方政策、资源、力量，依法利用村（社区）党群服务阵地、闲置房屋土地等，引导企业等市场主体将相关产业的生产加工环节、各类新产业新业态布局到农村，带动当地富余劳动力和低收入群体共同富裕的就业创业平台。
地域和事项 · 「本市行政区域内共富工坊建设和管理工作，适用本规定。」
-/
def domain_b7a5371a28f7_2 : Domain := ⟨"浙江省", "台州市", "共富工坊建设和管理工作", false⟩
def check_b7a5371a28f7_2 := route domain_b7a5371a28f7_2
theorem rule_b7a5371a28f7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b7a5371a28f7_2 p c fact other = .included ↔ territory domain_b7a5371a28f7_2 p c ∧
    fact domain_b7a5371a28f7_2.subject = .yes ∧ (domain_b7a5371a28f7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b7a5371a28f7_2 p c fact other
example : check_b7a5371a28f7_2 "浙江省" "台州市" (fun _ => .yes) .no = .included := by decide
example : check_b7a5371a28f7_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b7a5371a28f7_2 "浙江省" "台州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文
第十六条　个人饲养犬只的，应当具备下列条件：
（一）具有完全民事行为能力；
（二）在本市有固定居住场所且独户居住。
重点管理区内每一户籍和每一固定居住场所饲养犬只不得超过一只。
本条例公布前已经饲养的禁养犬只，养犬人应当在条例施行前将禁养犬只送至犬只收容场所等政府指定的场所。
饲养犬只繁殖的，养犬人应当自幼犬出生之日起三个月内将超过限养数量的犬只送交依法可以饲养的其他个人、单位或者送至犬只收容场所。
分项义务 · 「个人饲养犬只的，应当具备下列条件：」
-/
def check_de02767fde9a_16 := review .obligation 2
theorem rule_de02767fde9a_16 (xs : List Item) :
    check_de02767fde9a_16 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_de02767fde9a_16 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_de02767fde9a_16 (List.replicate 2 .yes) = .clear := by decide
example : check_de02767fde9a_16 (List.replicate 2 .unknown) = .pending := by decide
example : check_de02767fde9a_16 (List.replicate 1 .no) = .wrongCount := by decide

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文
第十八条　个人申请养犬登记应当提供下列材料：
（一）个人身份证明或者户口簿；
（二）犬只饲养地的房产权属证明、房屋租赁合同或者房屋居住权合同；
（三）犬只的狂犬病免疫证明；
（四）法律、法规规定的其他材料。
因导盲、导听、扶助等助残需要饲养大型服务犬的，还应当提供残疾证和服务犬的相关专业训练证明或者工作证明。
分项义务 · 「个人申请养犬登记应当提供下列材料：」
-/
def check_de02767fde9a_18 := review .obligation 4
theorem rule_de02767fde9a_18 (xs : List Item) :
    check_de02767fde9a_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_de02767fde9a_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_de02767fde9a_18 (List.replicate 4 .yes) = .clear := by decide
example : check_de02767fde9a_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_de02767fde9a_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文
第十九条　单位申请养犬登记应当提供下列材料：
（一）统一社会信用代码；
（二）养犬用途说明；
（三）养犬安全管理制度；
（四）饲养管理人员的身份证明；
（五）专门饲养犬只的场所说明；
（六）犬只的狂犬病免疫证明；
（七）法律、法规规定的其他材料。
分项义务 · 「单位申请养犬登记应当提供下列材料：」
-/
def check_de02767fde9a_19 := review .obligation 7
theorem rule_de02767fde9a_19 (xs : List Item) :
    check_de02767fde9a_19 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_de02767fde9a_19 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_de02767fde9a_19 (List.replicate 7 .yes) = .clear := by decide
example : check_de02767fde9a_19 (List.replicate 7 .unknown) = .pending := by decide
example : check_de02767fde9a_19 (List.replicate 6 .no) = .wrongCount := by decide

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文
第二十四条　有下列情形之一的，终身不予办理养犬登记：
（一）养犬人违法饲养烈性犬、大型犬并伤害他人的；
（二）养犬人故意驱使犬只伤害他人的；
（三）非因他人过错，养犬人饲养犬只累计两次以上伤害他人、一次伤害两人以上或者伤害他人造成轻伤以上后果的；
（四）养犬人遗弃或者虐杀犬只的。
养犬人非因前款第三项情形被没收犬只或者违反本条例规定一年内被行政处罚三次以上的，自最后一次行政处罚作出之日起三年内不予办理养犬登记或者延续登记。
列举情形之一 · 「有下列情形之一的，终身不予办理养犬登记：」
-/
def check_de02767fde9a_24 := review .alternative 4
theorem rule_de02767fde9a_24 (xs : List Item) :
    check_de02767fde9a_24 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_de02767fde9a_24 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_de02767fde9a_24 (List.replicate 4 .no) = .clear := by decide
example : check_de02767fde9a_24 (List.replicate 4 .unknown) = .pending := by decide
example : check_de02767fde9a_24 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文
第二十六条　养犬人应当遵守下列规范：
（一）采取有效措施防止犬只吠叫、气味等干扰他人正常生活；
（二）不得放任、驱使犬只恐吓、伤害他人；
（三）不得放任犬只影响环境卫生、破坏公共设施；
（四）不得在重点管理区内的公共楼道、楼顶、绿地、地下室等公共区域饲养犬只；
（五）一般管理区内，烈性犬、大型犬圈养或者拴养；
（六）重点管理区犬只佩戴犬牌，一般管理区犬只佩戴免疫牌；
（七）不得遗弃、虐待或者虐杀犬只；
（八）犬只死亡的，对犬只尸体进行无害化处理，不得随意丢弃；
（九）法律、法规的其他规定。
鼓励养犬人对饲养的犬只实施绝育。
分项义务 · 「养犬人应当遵守下列规范：」
-/
def check_de02767fde9a_26 := review .obligation 9
theorem rule_de02767fde9a_26 (xs : List Item) :
    check_de02767fde9a_26 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_de02767fde9a_26 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_de02767fde9a_26 (List.replicate 9 .yes) = .clear := by decide
example : check_de02767fde9a_26 (List.replicate 9 .unknown) = .pending := by decide
example : check_de02767fde9a_26 (List.replicate 8 .no) = .wrongCount := by decide

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文
第二十七条　重点管理区内，养犬人携犬出户应当遵守下列规范：
（一）由完全民事行为能力人携带；
（二）使用一点五米以下的牵引带牵领犬只，每人牵领不得超过一只；
（三）避开上下班高峰期等时间和人员密集区域；
（四）即时清理犬只排泄物；
（五）进入公共楼道、电梯等狭小空间，采取为犬只佩戴嘴套、收紧牵引带、怀抱、装入犬笼或者犬袋等安全措施；
（六）主动避让他人；
（七）乘坐小型出租汽车，征得驾驶员以及同乘人员同意；
（八）法律、法规的其他规定。
一般管理区内，携带烈性犬、大型犬出户应当束牵引带，并为犬只佩戴嘴套。
分项义务 · 「重点管理区内，养犬人携犬出户应当遵守下列规范：」
-/
def check_de02767fde9a_27 := review .obligation 8
theorem rule_de02767fde9a_27 (xs : List Item) :
    check_de02767fde9a_27 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_de02767fde9a_27 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_de02767fde9a_27 (List.replicate 8 .yes) = .clear := by decide
example : check_de02767fde9a_27 (List.replicate 8 .unknown) = .pending := by decide
example : check_de02767fde9a_27 (List.replicate 7 .no) = .wrongCount := by decide

/- 《台州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679
原文
第二条　本市行政区域内的城市更新活动及其监督管理，适用本条例。
本条例所称城市更新，是指对本市建成区内城市空间形态和城市功能的持续完善和优化调整。
地域和事项 · 「本市行政区域内的城市更新活动及其监督管理，适用本条例。」
-/
def domain_4464008d9449_2 : Domain := ⟨"浙江省", "台州市", "的城市更新活动及其监督管理", false⟩
def check_4464008d9449_2 := route domain_4464008d9449_2
theorem rule_4464008d9449_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4464008d9449_2 p c fact other = .included ↔ territory domain_4464008d9449_2 p c ∧
    fact domain_4464008d9449_2.subject = .yes ∧ (domain_4464008d9449_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4464008d9449_2 p c fact other
example : check_4464008d9449_2 "浙江省" "台州市" (fun _ => .yes) .no = .included := by decide
example : check_4464008d9449_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4464008d9449_2 "浙江省" "台州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文
第二条　本市行政区域内城市轨道交通的规划、建设、运营及其相关监督管理活动，适用本条例。
本条例所称城市轨道交通，是指地铁、轻轨、市域快速轨道等采用专用轨道导向运行的城市公共交通系统。
本条例所称城市轨道交通设施设备，是指城市轨道交通的路基、轨道、隧道、高架（含桥梁）、车站（含出入口、通道）、车辆基地、控制中心、车辆、机电设备、供电系统、通信系统、信号系统和其他与城市轨道交通相关的附属设施设备。
地域和事项 · 「本市行政区域内城市轨道交通的规划、建设、运营及其相关监督管理活动，适用本条例。」
-/
def domain_b709531ec42e_2 : Domain := ⟨"浙江省", "台州市", "城市轨道交通的规划、建设、运营及其相关监督管理活动", false⟩
def check_b709531ec42e_2 := route domain_b709531ec42e_2
theorem rule_b709531ec42e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b709531ec42e_2 p c fact other = .included ↔ territory domain_b709531ec42e_2 p c ∧
    fact domain_b709531ec42e_2.subject = .yes ∧ (domain_b709531ec42e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b709531ec42e_2 p c fact other
example : check_b709531ec42e_2 "浙江省" "台州市" (fun _ => .yes) .no = .included := by decide
example : check_b709531ec42e_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b709531ec42e_2 "浙江省" "台州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文
第三十二条　禁止下列危害或者可能危害城市轨道交通运营安全的行为：
（一）非法拦截列车、阻断列车运行或者强行上下列车；
（二）故意阻碍车门、站台门开启或者关闭，强行上下车；
（三）擅自进入驾驶室、隧道、轨道或者其他禁入区域；
（四）攀爬、翻越或者钻越围墙、护栏、护网、闸机、列车、站台门等；
（五）在非紧急状态下擅自操作有安全警示标志的安全设备；
（六）在车站、列车车厢、通风亭（井）等城市轨道交通设施内吸烟、用火；
（七）在轨道上放置、丢弃障碍物，向轨道、列车、通风亭（井）、接触轨（网）等城市轨道交通设施设备投掷物品；
（八）在出入口、通风亭（井）、变电站、冷却塔周边躺卧、留宿、堆放和晾晒物品；
（九）在城市轨道交通线路弯道内侧修建影响行车视线的建（构）筑物或者种植有碍行车视线的植物；
（十）在城市轨道交通车站出入口五米范围内停放车辆、乱设摊点等，妨碍乘客通行和救援疏散；
（十一）在地面或者高架线路两侧各一百米范围内升放风筝、孔明灯、气球等低空飘浮物体和无人机、航空模型等低空飞行器；
（十二）在通风口、车站出入口五十米范围内存放有毒、有害、易燃、易爆、放射性和腐蚀性等物品；
（十三）其他危害或者可能危害城市轨道交通运营安全的行为。
分项禁止 · 「禁止下列危害或者可能危害城市轨道交通运营安全的行为：」
-/
def check_b709531ec42e_32 := review .prohibition 13
theorem rule_b709531ec42e_32 (xs : List Item) :
    check_b709531ec42e_32 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_b709531ec42e_32 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_b709531ec42e_32 (List.replicate 13 .no) = .clear := by decide
example : check_b709531ec42e_32 (List.replicate 13 .unknown) = .pending := by decide
example : check_b709531ec42e_32 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《台州市居住出租房屋安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a6d46233307b2
原文
第五条　乡（镇）人民政府、街道办事处应当履行下列职责：
（一）完善居住出租房屋安全管理工作机制，将居住出租房屋安全纳入网格化管理；
（二）掌握本辖区内居住出租房屋以及出租人、承租人等基本信息；
（三）组织开展居住出租房屋安全检查；
（四）督促消除居住出租房屋安全隐患；
（五）对违反居住出租房屋安全管理相关规定的行为及时抄告有关部门依法处理；
（六）法律、法规规定的其他职责。
乡（镇）人民政府、街道办事处可以整合有关行政主管部门在基层的办事机构以及网格员、各类协管员等人员力量，开展居住出租房屋安全管理工作。
分项义务 · 「乡（镇）人民政府、街道办事处应当履行下列职责：」
-/
def check_b2492acd9a8e_5 := review .obligation 6
theorem rule_b2492acd9a8e_5 (xs : List Item) :
    check_b2492acd9a8e_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b2492acd9a8e_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b2492acd9a8e_5 (List.replicate 6 .yes) = .clear := by decide
example : check_b2492acd9a8e_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_b2492acd9a8e_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《台州市居住出租房屋安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a6d46233307b2
原文
第六条　村（居）民委员会应当履行下列职责：
（一）按照要求协助设立居住出租房屋“旅馆式”服务管理平台，并落实专人负责；
（二）协助做好本村、社区居住出租房屋登记备案工作；
（三）协助有关部门和乡（镇）人民政府、街道办事处进行居住出租房屋安全检查，及时报告安全隐患；
（四）法律、法规规定的其他职责。
鼓励村（居）民委员会组织村（居）民会议，将居住出租房屋安全使用要求纳入村规民约、居民公约。
分项义务 · 「村（居）民委员会应当履行下列职责：」
-/
def check_b2492acd9a8e_6 := review .obligation 4
theorem rule_b2492acd9a8e_6 (xs : List Item) :
    check_b2492acd9a8e_6 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b2492acd9a8e_6 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b2492acd9a8e_6 (List.replicate 4 .yes) = .clear := by decide
example : check_b2492acd9a8e_6 (List.replicate 4 .unknown) = .pending := by decide
example : check_b2492acd9a8e_6 (List.replicate 3 .no) = .wrongCount := by decide

/- 《台州市居住出租房屋安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a6d46233307b2
原文
第十一条　出租人应当遵守下列规定：
（一）提供符合安全要求的出租房屋；
（二）核对承租人的身份证件信息，不得将房屋出租给无身份证件的人居住；
（三）按照本规定要求报送房屋出租信息；
（四）书面告知承租人消防设施、器材操作使用方法等消防安全常识和用火、用电、用气、电动车停放充电等消防安全注意事项；
（五）发现居住出租房屋存在安全隐患的，及时消除或者通知承租人消除；
（六）配合有关单位对居住出租房屋实施安全管理；
（七）发现承租人涉嫌违法犯罪行为的，及时报告公安机关，并配合查处；
（八）接受消防安全等教育培训；
（九）依法应当遵守的其他规定。
消防管理部门应当制作居住出租房屋消防安全常识和消防安全注意事项的示范文本，供出租人使用。
分项义务 · 「出租人应当遵守下列规定：」
-/
def check_b2492acd9a8e_11 := review .obligation 9
theorem rule_b2492acd9a8e_11 (xs : List Item) :
    check_b2492acd9a8e_11 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_b2492acd9a8e_11 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_b2492acd9a8e_11 (List.replicate 9 .yes) = .clear := by decide
example : check_b2492acd9a8e_11 (List.replicate 9 .unknown) = .pending := by decide
example : check_b2492acd9a8e_11 (List.replicate 8 .no) = .wrongCount := by decide

/- 《台州市居住出租房屋安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a6d46233307b2
原文
第十二条　承租人应当遵守下列规定：
（一）向出租人如实提供身份证件；
（二）承租人是流动人口的，按照规定及时办理居住登记；
（三）承租人是境外人员的，及时到公安机关办理临时住宿登记；
（四）安全使用所居住的房屋，不得改变影响房屋安全的结构和使用功能，不得违规使用明火、电气和燃气设施，不得违规停放电动车和给电动车充电；
（五）发现居住房屋存在安全隐患的，及时消除或者通知出租人消除；
（六）配合有关单位对居住出租房屋的检查；
（七）不得留宿无有效身份证明的人员；
（八）不得利用出租房屋进行违法犯罪和违背公序良俗的活动；
（九）接受消防安全等教育培训；
（十）依法应当遵守的其他规定。
经营转租业务的承租人还应当遵守本规定第十一条的规定。
居住出租房屋实际居住人应当履行本规定承租人的义务。
分项义务 · 「承租人应当遵守下列规定：」
-/
def check_b2492acd9a8e_12 := review .obligation 10
theorem rule_b2492acd9a8e_12 (xs : List Item) :
    check_b2492acd9a8e_12 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_b2492acd9a8e_12 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_b2492acd9a8e_12 (List.replicate 10 .yes) = .clear := by decide
example : check_b2492acd9a8e_12 (List.replicate 10 .unknown) = .pending := by decide
example : check_b2492acd9a8e_12 (List.replicate 9 .no) = .wrongCount := by decide

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文
第二条　本市行政区域内的居家养老服务及其监督管理工作，适用本条例。
本条例所称居家养老服务，是指以家庭为基础、社区（村）为依托，由政府基本公共服务、企事业单位和社会组织专业化服务、基层群众性自治组织和志愿者公益互助服务共同组成的，为居家老年人提供的养老服务。
居家养老服务主要包括以下内容：
（一）日间照料、短期托养、助餐、助浴、助洁、助行、助急、代办等生活服务；
（二）体检、医疗、护理、康复、用药指导、家庭病床、紧急救援、安宁疗护等医疗卫生和护理服务；
（三）关怀访视、生活陪伴、心理咨询、情绪疏导等精神慰藉服务；
（四）文化娱乐、体育健身等有益于老年人身心健康的服务；
（五）法律咨询、识骗防骗教育等服务；
（六）老年人需要的其他居家养老服务。
地域和事项 · 「本市行政区域内的居家养老服务及其监督管理工作，适用本条例。」
-/
def domain_173307afd12c_2 : Domain := ⟨"浙江省", "台州市", "的居家养老服务及其监督管理工作", false⟩
def check_173307afd12c_2 := route domain_173307afd12c_2
theorem rule_173307afd12c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_173307afd12c_2 p c fact other = .included ↔ territory domain_173307afd12c_2 p c ∧
    fact domain_173307afd12c_2.subject = .yes ∧ (domain_173307afd12c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_173307afd12c_2 p c fact other
example : check_173307afd12c_2 "浙江省" "台州市" (fun _ => .yes) .no = .included := by decide
example : check_173307afd12c_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_173307afd12c_2 "浙江省" "台州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文
第五条　市、县（市、区）人民政府应当履行下列职责：
（一）将居家养老服务工作纳入本地国民经济和社会发展规划以及政府年度工作计划，将农村居家养老服务工作纳入乡村振兴战略规划；
（二）建立与社会养老服务需求和经济社会发展水平相适应的财政保障机制；
（三）按照有关规定统筹规划和配置居家养老服务设施；
（四）明确相关部门职责，建立居家养老服务工作协调、监督、考核制度；
（五）培育居家养老服务产业，支持、引导社会力量参与居家养老服务工作；
（六）推进居家养老服务数字化、智能化建设；
（七）做好其他居家养老服务相关工作。
台州湾新区管理机构按照市人民政府赋予的职责，做好辖区内居家养老服务相关工作。
分项义务 · 「市、县（市、区）人民政府应当履行下列职责：」
-/
def check_173307afd12c_5 := review .obligation 7
theorem rule_173307afd12c_5 (xs : List Item) :
    check_173307afd12c_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_173307afd12c_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_173307afd12c_5 (List.replicate 7 .yes) = .clear := by decide
example : check_173307afd12c_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_173307afd12c_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文
第七条　乡（镇）人民政府、街道办事处应当履行下列职责：
（一）组织实施本辖区内居家养老服务工作；
（二）管理居家养老服务设施；
（三）指导村（居）民委员会开展居家养老服务工作；
（四）协助有关部门做好居家养老服务监督管理工作；
（五）引导和支持企事业单位、社会组织以及个人参与居家养老服务工作；
（六）市、县（市、区）人民政府规定的其他职责。
分项义务 · 「乡（镇）人民政府、街道办事处应当履行下列职责：」
-/
def check_173307afd12c_7 := review .obligation 6
theorem rule_173307afd12c_7 (xs : List Item) :
    check_173307afd12c_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_173307afd12c_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_173307afd12c_7 (List.replicate 6 .yes) = .clear := by decide
example : check_173307afd12c_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_173307afd12c_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《台州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_25db63ff0069_2 : Domain := ⟨"浙江省", "台州市", "的文明行为促进工作", false⟩
def check_25db63ff0069_2 := route domain_25db63ff0069_2
theorem rule_25db63ff0069_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_25db63ff0069_2 p c fact other = .included ↔ territory domain_25db63ff0069_2 p c ∧
    fact domain_25db63ff0069_2.subject = .yes ∧ (domain_25db63ff0069_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_25db63ff0069_2 p c fact other
example : check_25db63ff0069_2 "浙江省" "台州市" (fun _ => .yes) .no = .included := by decide
example : check_25db63ff0069_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_25db63ff0069_2 "浙江省" "台州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《台州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005
原文
第四条　市、县（市、区）精神文明建设委员会统一领导本行政区域内的文明行为促进工作。
市、县（市、区）精神文明建设工作机构具体负责本行政区域内的文明行为促进工作，履行下列职责：
（一）制定文明行为促进工作相关规划和计划；
（二）指导、协调相关单位开展文明行为促进工作；
（三）督促、检查文明行为促进工作落实情况；
（四）定期评估和通报本条例的实施情况。
分项义务 · 「市、县（市、区）精神文明建设工作机构具体负责本行政区域内的文明行为促进工作，履行下列职责：」
-/
def check_25db63ff0069_4 := review .obligation 4
theorem rule_25db63ff0069_4 (xs : List Item) :
    check_25db63ff0069_4 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_25db63ff0069_4 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_25db63ff0069_4 (List.replicate 4 .yes) = .clear := by decide
example : check_25db63ff0069_4 (List.replicate 4 .unknown) = .pending := by decide
example : check_25db63ff0069_4 (List.replicate 3 .no) = .wrongCount := by decide

/- 《台州市母婴设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9207dac04bb9
原文
第二条　本市行政区域内母婴设施的建设管理活动，适用本规定。
本规定所称的母婴设施，是指建于相关公共场所或者用人单位，为孕妇、哺乳期妇女、婴幼儿以及其他照护婴幼儿人员提供休息、哺乳、护理等服务的专门空间和设施，包括母婴室、哺乳室、休息室、婴幼儿护理设施等。
地域和事项 · 「本市行政区域内母婴设施的建设管理活动，适用本规定。」
-/
def domain_f51160a49b48_2 : Domain := ⟨"浙江省", "台州市", "母婴设施的建设管理活动", false⟩
def check_f51160a49b48_2 := route domain_f51160a49b48_2
theorem rule_f51160a49b48_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f51160a49b48_2 p c fact other = .included ↔ territory domain_f51160a49b48_2 p c ∧
    fact domain_f51160a49b48_2.subject = .yes ∧ (domain_f51160a49b48_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f51160a49b48_2 p c fact other
example : check_f51160a49b48_2 "浙江省" "台州市" (fun _ => .yes) .no = .included := by decide
example : check_f51160a49b48_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f51160a49b48_2 "浙江省" "台州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《台州市母婴设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9207dac04bb9
原文
第九条　母婴设施所使用的材料和物品应当符合安全、环保标准。母婴设施使用区域应当有明显禁烟标志。
公共场所母婴室的设置除符合前款规定的要求外，还应当符合下列要求：
（一）设置在便于人员和婴儿车出入的位置；
（二）在公共场所入口处设置完整、清晰、连续的导向指示标识，有导向图的应当标明母婴室的位置，母婴室门口醒目位置张贴统一标志；
（三）室内面积符合国家和省有关规定要求；
（四）配置方便哺乳、盥洗、备餐、休憩、紧急呼叫等设施；
（五）哺乳区应当独立、私密，设置隔间或者设有帘布等遮挡物；
（六）装饰色调柔和温馨，地面铺装采用防滑、易清洁的材料，内设家具坚固安全、无尖锐棱角，电源插座应当带有安全保护装置；
（七）室内灯光柔和明亮，不得使用射灯、镭射灯等非漫反射光源，尿布台和哺乳区上方光源不得向下直射；
（八）按照国家和省有关规定配套建设无障碍设施；
（九）室内保持温湿度适宜，环境整洁、无异味；
（十）国家和省其他有关规定要求。
鼓励为母婴室配置空调、冰箱、母婴用品自助售卖设备等。
鼓励用人单位参照本条第二款规定要求设置母婴室。
分项义务 · 「公共场所母婴室的设置除符合前款规定的要求外，还应当符合下列要求：」
-/
def check_f51160a49b48_9 := review .obligation 10
theorem rule_f51160a49b48_9 (xs : List Item) :
    check_f51160a49b48_9 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_f51160a49b48_9 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_f51160a49b48_9 (List.replicate 10 .yes) = .clear := by decide
example : check_f51160a49b48_9 (List.replicate 10 .unknown) = .pending := by decide
example : check_f51160a49b48_9 (List.replicate 9 .no) = .wrongCount := by decide

/- 《台州市母婴设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9207dac04bb9
原文
第十条　公共场所管理单位为公共场所母婴设施的管理责任人，应当履行下列职责：
（一）建立健全母婴设施使用管理制度，明确负责日常管理的人员；
（二）保持母婴室专室专用，不得挪作他用；
（三）保持母婴设施开放时间与公共场所服务时间相一致；
（四）定期对母婴设施进行清洁消毒、安全检查，保持母婴设施整洁卫生、功能完好；
（五）及时补给和更新母婴室相关耗材；
（六）在醒目位置公布服务电话、开放时间、使用规范和投诉渠道等信息；
（七）及时劝阻、制止不规范使用母婴设施的行为；
（八）其他应当履行的管理责任。
鼓励用人单位参照前款规定加强母婴设施日常管理。
分项义务 · 「公共场所管理单位为公共场所母婴设施的管理责任人，应当履行下列职责：」
-/
def check_f51160a49b48_10 := review .obligation 8
theorem rule_f51160a49b48_10 (xs : List Item) :
    check_f51160a49b48_10 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_f51160a49b48_10 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_f51160a49b48_10 (List.replicate 8 .yes) = .clear := by decide
example : check_f51160a49b48_10 (List.replicate 8 .unknown) = .pending := by decide
example : check_f51160a49b48_10 (List.replicate 7 .no) = .wrongCount := by decide

/- 《台州市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea69c405751
原文
第二条　本市行政区域内浙东唐诗之路文化资源的保护、利用及其监督管理等活动，适用本条例。
本条例所称浙东唐诗之路文化资源，是指本市与浙东唐诗之路相关的，具有历史、文学、艺术、科学等价值的物质和非物质文化资源。浙东唐诗之路的具体范围按照《浙江省诗路文化带发展规划》执行。
法律、法规对属于浙东唐诗之路文化资源的文物、非物质文化遗产、历史文化名城名镇名村、历史文化街区和历史建筑、传统村落、风景名胜区等已有规定的，从其规定。
地域和事项 · 「本市行政区域内浙东唐诗之路文化资源的保护、利用及其监督管理等活动，适用本条例。」
-/
def domain_ac19a48ff19b_2 : Domain := ⟨"浙江省", "台州市", "浙东唐诗之路文化资源的保护、利用及其监督管理等活动", false⟩
def check_ac19a48ff19b_2 := route domain_ac19a48ff19b_2
theorem rule_ac19a48ff19b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ac19a48ff19b_2 p c fact other = .included ↔ territory domain_ac19a48ff19b_2 p c ∧
    fact domain_ac19a48ff19b_2.subject = .yes ∧ (domain_ac19a48ff19b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ac19a48ff19b_2 p c fact other
example : check_ac19a48ff19b_2 "浙江省" "台州市" (fun _ => .yes) .no = .included := by decide
example : check_ac19a48ff19b_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ac19a48ff19b_2 "浙江省" "台州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《台州市海洋塑料废弃物治理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0574de82928
原文
第六条　有关部门和管理机构应当履行下列职责：
（一）生态环境主管部门负责海洋塑料废弃物治理的指导协调、监督管理工作；
（二）渔业主管部门负责渔港水域内非军事船舶、渔港水域外渔业船舶和渔业水域塑料废弃物清理、收集的监督管理；
（三）水行政主管部门负责入海河口界线向内一侧水域及海塘、水闸管理范围塑料废弃物清理、收集的监督管理；
（四）文化和旅游主管部门负责滨海旅游景区景点和宾馆（酒店）塑料废弃物清理、收集的监督管理；
（五）市容环境卫生主管部门负责未经处理的海洋塑料废弃物接收和分类处理工作，配合有关部门加强海上环卫和陆上环卫的衔接；
（六）商务主管部门负责建立与海洋塑料废弃物治理相适应的回收体系，推进再生资源回收网点建设；
（七）经济和信息化主管部门负责海洋塑料废弃物综合利用企业技术改造的指导、服务工作，推动工业企业参与海洋塑料废弃物治理；
（八）海事管理机构负责所管辖港区水域内非军事船舶和港区水域外非渔业、非军事船舶塑料废弃物清理、收集的监督管理；
（九）其他有关部门按照各自职责，做好海洋塑料废弃物治理及其监督管理相关工作。
分项义务 · 「有关部门和管理机构应当履行下列职责：」
-/
def check_938631de3541_6 := review .obligation 9
theorem rule_938631de3541_6 (xs : List Item) :
    check_938631de3541_6 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_938631de3541_6 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_938631de3541_6 (List.replicate 9 .yes) = .clear := by decide
example : check_938631de3541_6 (List.replicate 9 .unknown) = .pending := by decide
example : check_938631de3541_6 (List.replicate 8 .no) = .wrongCount := by decide

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文
第四条　市、县（市、区）物业主管部门负责本行政区域内物业管理活动的监督管理工作，履行下列职责：
（一）制定物业管理相关政策并组织实施；
（二）指导和协助业主大会的设立和业主委员会的选举；
（三）实施对物业服务人的监督管理；
（四）指导和监督物业专项维修资金的管理工作；
（五）推进物业管理信息化建设；
（六）指导街道办事处、乡（镇）人民政府对物业管理活动进行监督管理；
（七）指导物业服务行业协会开展工作；
（八）组织开展物业管理知识培训工作；
（九）法律、法规、规章规定的其他职责。
发展和改革、公安、民政、司法行政、财政、自然资源和规划、生态环境、住房城乡建设、卫生健康、应急管理、市场监督管理、人防、综合行政执法等部门和消防救援机构按照各自职责，共同做好本行政区域内物业管理的监督管理工作。
分项义务 · 「市、县（市、区）物业主管部门负责本行政区域内物业管理活动的监督管理工作，履行下列职责：」
-/
def check_2a6797460486_4 := review .obligation 9
theorem rule_2a6797460486_4 (xs : List Item) :
    check_2a6797460486_4 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_2a6797460486_4 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_2a6797460486_4 (List.replicate 9 .yes) = .clear := by decide
example : check_2a6797460486_4 (List.replicate 9 .unknown) = .pending := by decide
example : check_2a6797460486_4 (List.replicate 8 .no) = .wrongCount := by decide

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文
第十九条　业主委员会由业主大会会议选举产生，是业主大会的执行机构，自选举产生之日起成立，履行下列职责：
（一）召集业主大会会议，报告物业管理的实施情况；
（二）代表业主与业主大会选聘的物业服务人签订物业服务合同；
（三）及时了解业主、非业主使用人的意见和建议，调解业主纠纷，监督和协助物业服务人履行物业服务合同；
（四）监督管理规约的实施；
（五）业主大会赋予的其他职责。
业主委员会每届任期为三至五年，由五至十一名的单数成员组成，设主任一名，副主任若干名。主任、副主任在业主委员会成员中推选产生。
业主委员会成员应当是物业管理区域内的业主，具有完全民事行为能力，遵守国家法律、法规，热心公益事业，责任心强，公正廉洁，具有一定的组织能力。
鼓励符合条件的党员、党代表、人大代表、政协委员、劳动模范、社区居民委员会成员以及具有专业技术特长的业主积极参选业主委员会成员。
业主委员会根据中国共产党章程的规定，设立党的组织，开展党的活动。
有条件的物业管理区域，业主大会可以决定给予业主委员会成员一定的津贴。
分项义务 · 「业主委员会由业主大会会议选举产生，是业主大会的执行机构，自选举产生之日起成立，履行下列职责：」
-/
def check_2a6797460486_19 := review .obligation 5
theorem rule_2a6797460486_19 (xs : List Item) :
    check_2a6797460486_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2a6797460486_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2a6797460486_19 (List.replicate 5 .yes) = .clear := by decide
example : check_2a6797460486_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_2a6797460486_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文
第四十条　物业管理区域内禁止下列行为：
（一）违法搭建、改建建筑物、构筑物或者擅自改变房屋外立面；
（二）违法拆除、变动房屋主体或者承重结构，违法挖掘房屋地下空间，或者超过原设计标准增加房屋使用载荷；
（三）将阳台或者无防水要求的房间改为卫生间、厨房，或者将卫生间改在下层住户的卧室、客厅、餐厅、书房和厨房的上方；
（四）擅自占用绿地、道路，损毁绿化植物和设施；
（五）损坏消防设施等公用设施设备，占用、堵塞、封闭公共通道、疏散通道、安全出口、消防车通道和消防登高场地等，或者长期占用公用空间摆放私人物品；
（六）擅自改变房屋用途、将配套设施挪作他用或者违规出租房屋等；
（七）违规私拉乱接电线和插座或者在楼道等非指定位置为电动汽车、电动自行车和电动三轮车等充电；
（八）擅自将雨污水管道混接；损害管道燃气设施，占用、堵塞、封闭管道设施影响公共安全；
（九）乱排污水油烟、乱倒乱堆垃圾、产生超标环境噪声等影响环境的行为；
（十）高空抛物、违规饲养动物等影响居住安全和正常生活的行为；
（十一）法律、法规禁止的其他行为。
物业管理区域内发生上述行为时，业主、非业主使用人有权投诉、举报，物业服务人、业主委员会应当及时劝阻、制止；劝阻、制止无效的，物业服务人、业主委员会应当及时报告有关行政主管部门，行政主管部门应当依法及时处理，相关业主和非业主使用人应当积极予以配合。
分项禁止 · 「物业管理区域内禁止下列行为：」
-/
def check_2a6797460486_40 := review .prohibition 11
theorem rule_2a6797460486_40 (xs : List Item) :
    check_2a6797460486_40 xs = .prohibited ↔ xs.length = 11 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 11 xs
example : check_2a6797460486_40 (.yes :: List.replicate 10 .unknown) = .prohibited := by decide
example : check_2a6797460486_40 (List.replicate 11 .no) = .clear := by decide
example : check_2a6797460486_40 (List.replicate 11 .unknown) = .pending := by decide
example : check_2a6797460486_40 (List.replicate 10 .yes) = .wrongCount := by decide

/- 《台州市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168d003f000c2
原文
第十九条　乘用电梯应当文明有序，自觉遵守电梯安全注意事项，服从有关工作人员的指挥，不得实施下列行为：
（一）乘坐明确标示处于非安全状态下的电梯；
（二）使用电梯操作按钮之外的方式开启电梯层门、轿厢门；
（三）超过额定载荷使用电梯；
（四）在电梯内嬉戏、打闹、蹦跳或者在自动扶梯、自动人行道上攀爬、玩耍、逆行；
（五）损坏或者拆除电梯标志、紧急报警装置以及安全部件；
（六）其他危及人身安全或者电梯安全运行的行为。
分项禁止 · 「乘用电梯应当文明有序，自觉遵守电梯安全注意事项，服从有关工作人员的指挥，不得实施下列行为：」
-/
def check_8fe19cdc3d45_19 := review .prohibition 6
theorem rule_8fe19cdc3d45_19 (xs : List Item) :
    check_8fe19cdc3d45_19 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_8fe19cdc3d45_19 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_8fe19cdc3d45_19 (List.replicate 6 .no) = .clear := by decide
example : check_8fe19cdc3d45_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_8fe19cdc3d45_19 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《台州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e2eb723bef
原文
第二条　本市行政区域内职业教育校企合作及其保障促进等相关活动，适用本条例。
本条例所称职业教育校企合作（以下简称校企合作），是指职业院校与企业通过共同育人、合作研究、共建平台、共享资源等方式所实施的合作活动。
本条例所称职业院校，是指国家或者社会力量依法举办的全日制职业院校（包括普通中等专业学校、成人中等专业学校、职业高中学校、高等职业学校、技工学校、高级技工学校、技师学院等）和开展职业教育的普通本科高等学校。
地域和事项 · 「本市行政区域内职业教育校企合作及其保障促进等相关活动，适用本条例。」
-/
def domain_1893699d781c_2 : Domain := ⟨"浙江省", "台州市", "职业教育校企合作及其保障促进等相关活动", false⟩
def check_1893699d781c_2 := route domain_1893699d781c_2
theorem rule_1893699d781c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1893699d781c_2 p c fact other = .included ↔ territory domain_1893699d781c_2 p c ∧
    fact domain_1893699d781c_2.subject = .yes ∧ (domain_1893699d781c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1893699d781c_2 p c fact other
example : check_1893699d781c_2 "浙江省" "台州市" (fun _ => .yes) .no = .included := by decide
example : check_1893699d781c_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1893699d781c_2 "浙江省" "台州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《台州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e2eb723bef
原文
第四条　市、县（市、区）人民政府应当加强对校企合作工作的领导，履行下列职责：
（一）将促进校企合作纳入国民经济和社会发展规划纲要；
（二）根据国土空间总体规划、产业发展总体规划以及有关规定，优化职业教育资源的结构和布局；
（三）建立与经济社会发展、职业学校办学规模和校企合作目标相适应的财政投入机制；
（四）定期召开职业教育联席会议，听取校企合作等有关工作情况报告，统筹、协调和研究解决校企合作工作中的重大问题；
（五）对校企合作工作开展情况进行评估；
（六）对在校企合作工作中有突出贡献的单位和个人，按照有关规定给予褒扬和奖励；
（七）加强与职业教育创新试点地区的合作交流；
（八）法律、法规规定的其他职责。
分项义务 · 「市、县（市、区）人民政府应当加强对校企合作工作的领导，履行下列职责：」
-/
def check_1893699d781c_4 := review .obligation 8
theorem rule_1893699d781c_4 (xs : List Item) :
    check_1893699d781c_4 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_1893699d781c_4 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_1893699d781c_4 (List.replicate 8 .yes) = .clear := by decide
example : check_1893699d781c_4 (List.replicate 8 .unknown) = .pending := by decide
example : check_1893699d781c_4 (List.replicate 7 .no) = .wrongCount := by decide

/- 《台州市长潭水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907c9d646d5cf3
原文
第十二条　在饮用水水源一级保护区、二级保护区和准保护区内，任何单位和个人除不得从事法律、行政法规、省的地方性法规规定的禁止行为外，还应当遵守下列规定：
（一）在饮用水水源一级保护区内，禁止野炊、放生、停泊与保护水源无关的浮动设施；
（二）在饮用水水源一级保护区和二级保护区内，禁止畜禽养殖户从事畜禽养殖活动；
（三）在饮用水水源准保护区内，禁止使用剧毒、高毒、高残留农药和含磷洗涤剂。
前款第二项规定的畜禽养殖户的具体认定标准，由黄岩区人民政府确定。
分项义务 · 「在饮用水水源一级保护区、二级保护区和准保护区内，任何单位和个人除不得从事法律、行政法规、省的地方性法规规定的禁止行为外，还应当遵守下列规定：」
-/
def check_b34c6488b7fd_12 := review .obligation 3
theorem rule_b34c6488b7fd_12 (xs : List Item) :
    check_b34c6488b7fd_12 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b34c6488b7fd_12 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b34c6488b7fd_12 (List.replicate 3 .yes) = .clear := by decide
example : check_b34c6488b7fd_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_b34c6488b7fd_12 (List.replicate 2 .no) = .wrongCount := by decide

end LocalLaw.Supplement
