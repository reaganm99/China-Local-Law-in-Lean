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

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文
第四十四条　物业管理区域内不得有法律法规规定的禁止性行为外，还不得有下列行为：
（一）无序停放车辆，堵塞车辆出入口；
（二）违规私拉电线、电缆为电动汽车、电动自行车和电动三轮车等充电；
（三）占用、堵塞、封闭公共疏散通道、安全出口、消防车通道或公共场地，在公共疏散通道、安全出口、消防车通道或公共场地上设置障碍、损坏、挪用或者停用消防设施和器材，常闭式防火门未能保持关闭状态；
（四）违法饲养动物；
（五）擅自在共有部分开展经营、营销、表演等活动的；
（六）在共有部分进行网络直播噪声扰民的；
（七）在住宅小区沿街商铺门前及非封闭区域乱摆卖，擅自堆放建筑垃圾、生活垃圾等影响环境卫生的；
（八）法律法规和管理规约禁止的其他行为。
物业管理区域内发生上述行为时，业主大会或者业主委员会有权依照法律法规以及管理规约的规定，要求停止侵害、排除妨碍、消除危险、恢复原状、赔偿损失；物业服务人应当及时予以劝阻、制止，并报告有关行政主管部门，有关行政主管部门应当依法处理，并反馈处理结果。
分项禁止 · 「物业管理区域内不得有法律法规规定的禁止性行为外，还不得有下列行为：」
-/
def check_d79d5dd38fd4_44 := review .prohibition 8
theorem rule_d79d5dd38fd4_44 (xs : List Item) :
    check_d79d5dd38fd4_44 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_d79d5dd38fd4_44 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_d79d5dd38fd4_44 (List.replicate 8 .no) = .clear := by decide
example : check_d79d5dd38fd4_44 (List.replicate 8 .unknown) = .pending := by decide
example : check_d79d5dd38fd4_44 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文
第二条　本条例适用于本市行政区域内养老服务及其监督管理工作。
地域和事项 · 「本条例适用于本市行政区域内养老服务及其监督管理工作。」
-/
def domain_cb2e96c044b7_2 : Domain := ⟨"广东省", "佛山市", "养老服务及其监督管理工作", false⟩
def check_cb2e96c044b7_2 := route domain_cb2e96c044b7_2
theorem rule_cb2e96c044b7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cb2e96c044b7_2 p c fact other = .included ↔ territory domain_cb2e96c044b7_2 p c ∧
    fact domain_cb2e96c044b7_2.subject = .yes ∧ (domain_cb2e96c044b7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cb2e96c044b7_2 p c fact other
example : check_cb2e96c044b7_2 "广东省" "佛山市" (fun _ => .yes) .no = .included := by decide
example : check_cb2e96c044b7_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cb2e96c044b7_2 "广东省" "佛山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文
第五十条　养老服务从业人员应当遵守法律法规、职业道德规范和行业规范，不得有下列行为：
（一）歧视、侮辱、虐待老年人；
（二）偷盗、骗取、侵占、强行索要或者故意损毁老年人的财物；
（三）诱骗老年人消费和投资；
（四）泄露老年人及相关人员的个人信息和隐私；
（五）其他违反法律法规、职业道德和公序良俗的行为。
养老服务从业人员有上述行为的，养老服务组织应当及时处理，并将处理情况报告民政部门；构成违反治安管理行为的，由公安机关依法给予处罚；构成犯罪的，依法追究刑事责任。
分项禁止 · 「养老服务从业人员应当遵守法律法规、职业道德规范和行业规范，不得有下列行为：」
-/
def check_cb2e96c044b7_50 := review .prohibition 5
theorem rule_cb2e96c044b7_50 (xs : List Item) :
    check_cb2e96c044b7_50 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_cb2e96c044b7_50 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_cb2e96c044b7_50 (List.replicate 5 .no) = .clear := by decide
example : check_cb2e96c044b7_50 (List.replicate 5 .unknown) = .pending := by decide
example : check_cb2e96c044b7_50 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文
第二条　本条例适用于本市行政区域内历史文化街区和历史建筑的保护管理。
地域和事项 · 「本条例适用于本市行政区域内历史文化街区和历史建筑的保护管理。」
-/
def domain_998ca2410280_2 : Domain := ⟨"广东省", "佛山市", "历史文化街区和历史建筑的保护管理", false⟩
def check_998ca2410280_2 := route domain_998ca2410280_2
theorem rule_998ca2410280_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_998ca2410280_2 p c fact other = .included ↔ territory domain_998ca2410280_2 p c ∧
    fact domain_998ca2410280_2.subject = .yes ∧ (domain_998ca2410280_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_998ca2410280_2 p c fact other
example : check_998ca2410280_2 "广东省" "佛山市" (fun _ => .yes) .no = .included := by decide
example : check_998ca2410280_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_998ca2410280_2 "广东省" "佛山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文
第二十二条　历史文化街区保护规划应当包括下列内容：
（一）评估历史文化价值、特点和存在问题；
（二）确定保护原则和保护内容；
（三）确定保护范围，包括核心保护范围和建设控制地带界线，制定相应的保护控制措施；
（四）提出保护范围内建（构）筑物和环境要素的分类保护整治要求，对历史建筑进行编号，分别提出保护利用的内容和要求；
（五）提出延续继承和弘扬传统文化、保护非物质文化遗产的内容和规划措施；
（六）提出改善交通等基础设施、公共服务设施、居住环境的规划方案；
（七）提出规划实施保障措施。
分项义务 · 「历史文化街区保护规划应当包括下列内容：」
-/
def check_998ca2410280_22 := review .obligation 7
theorem rule_998ca2410280_22 (xs : List Item) :
    check_998ca2410280_22 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_998ca2410280_22 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_998ca2410280_22 (List.replicate 7 .yes) = .clear := by decide
example : check_998ca2410280_22 (List.replicate 7 .unknown) = .pending := by decide
example : check_998ca2410280_22 (List.replicate 6 .no) = .wrongCount := by decide

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文
第三十条　市自然资源主管部门会同市建设主管部门、文物主管部门组织编制历史建筑的保护规划，经征求专家和公众意见后，报市人民政府审批。历史建筑保护规划的编制参照本条例第二十一条规定执行。
历史建筑保护规划应当包括下列内容：
（一）划定核心保护范围和建设控制地带，并附有明确的地理坐标及相应的界址地形图；
（二）保护和利用原则；
（三）具体保护措施；
（四）明确使用功能；
（五）历史建筑的保护类别和活化利用的要求。
分项义务 · 「历史建筑保护规划应当包括下列内容：」
-/
def check_998ca2410280_30 := review .obligation 5
theorem rule_998ca2410280_30 (xs : List Item) :
    check_998ca2410280_30 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_998ca2410280_30 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_998ca2410280_30 (List.replicate 5 .yes) = .clear := by decide
example : check_998ca2410280_30 (List.replicate 5 .unknown) = .pending := by decide
example : check_998ca2410280_30 (List.replicate 4 .no) = .wrongCount := by decide

/- 《佛山市广府菜传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f90972df02f4
原文
第二条　本条例适用于本市行政区域内广府菜文化传承、人才培养、体系建设、产业发展等活动。
地域和事项 · 「本条例适用于本市行政区域内广府菜文化传承、人才培养、体系建设、产业发展等活动。」
-/
def domain_f4ce1ba99966_2 : Domain := ⟨"广东省", "佛山市", "广府菜文化传承、人才培养、体系建设、产业发展等活动", false⟩
def check_f4ce1ba99966_2 := route domain_f4ce1ba99966_2
theorem rule_f4ce1ba99966_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f4ce1ba99966_2 p c fact other = .included ↔ territory domain_f4ce1ba99966_2 p c ∧
    fact domain_f4ce1ba99966_2.subject = .yes ∧ (domain_f4ce1ba99966_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f4ce1ba99966_2 p c fact other
example : check_f4ce1ba99966_2 "广东省" "佛山市" (fun _ => .yes) .no = .included := by decide
example : check_f4ce1ba99966_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f4ce1ba99966_2 "广东省" "佛山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《佛山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210507317055d
原文
第二条　本条例适用于本市行政区域内扬尘污染防治与监督管理活动。
本条例所称扬尘污染，是指在建设工程施工、建（构）筑物拆除、物料运输与堆放、预拌混凝土生产、市容保洁、绿化作业等活动以及因裸露地面在自然力或人力作用下产生颗粒物对大气环境造成的污染。
地域和事项 · 「本条例适用于本市行政区域内扬尘污染防治与监督管理活动。」
-/
def domain_c1a3000fc9b2_2 : Domain := ⟨"广东省", "佛山市", "扬尘污染防治与监督管理活动", false⟩
def check_c1a3000fc9b2_2 := route domain_c1a3000fc9b2_2
theorem rule_c1a3000fc9b2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c1a3000fc9b2_2 p c fact other = .included ↔ territory domain_c1a3000fc9b2_2 p c ∧
    fact domain_c1a3000fc9b2_2.subject = .yes ∧ (domain_c1a3000fc9b2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c1a3000fc9b2_2 p c fact other
example : check_c1a3000fc9b2_2 "广东省" "佛山市" (fun _ => .yes) .no = .included := by decide
example : check_c1a3000fc9b2_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c1a3000fc9b2_2 "广东省" "佛山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《佛山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210507317055d
原文
第九条　建设单位应当采取下列措施：
（一）依法进行生态环境影响评价的，建设项目生态环境影响评价文件应当包括施工扬尘对生态环境影响的评价内容和防治措施等；
（二）在编制工程概算时，根据工程总量等因素，确定扬尘污染防治所需费用；
（三）在施工承包合同中应当明确施工单位的扬尘污染防治责任；
（四）明确扬尘污染防治措施和扬尘污染防治费用支付计划；
（五）监督施工单位落实扬尘污染防治措施，监督监理单位落实扬尘污染防治监理责任；
（六）负责暂时不能开工的建设用地的扬尘污染防治。
分项义务 · 「建设单位应当采取下列措施：」
-/
def check_c1a3000fc9b2_9 := review .obligation 6
theorem rule_c1a3000fc9b2_9 (xs : List Item) :
    check_c1a3000fc9b2_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c1a3000fc9b2_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c1a3000fc9b2_9 (List.replicate 6 .yes) = .clear := by decide
example : check_c1a3000fc9b2_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_c1a3000fc9b2_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《佛山市批发市场消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b6646e069e2
原文
第二条　本规定适用于本市行政区域内单层建筑面积大于1500平方米或者总建筑面积大于3000平方米的批发市场消防安全管理工作。
地域和事项 · 「本规定适用于本市行政区域内单层建筑面积大于1500平方米或者总建筑面积大于3000平方米的批发市场消防安全管理工作。」
-/
def domain_19ca93178b8b_2 : Domain := ⟨"广东省", "佛山市", "单层建筑面积大于1500平方米或者总建筑面积大于3000平方米的批发市场消防安全管理工作", false⟩
def check_19ca93178b8b_2 := route domain_19ca93178b8b_2
theorem rule_19ca93178b8b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_19ca93178b8b_2 p c fact other = .included ↔ territory domain_19ca93178b8b_2 p c ∧
    fact domain_19ca93178b8b_2.subject = .yes ∧ (domain_19ca93178b8b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_19ca93178b8b_2 p c fact other
example : check_19ca93178b8b_2 "广东省" "佛山市" (fun _ => .yes) .no = .included := by decide
example : check_19ca93178b8b_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_19ca93178b8b_2 "广东省" "佛山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《佛山市批发市场消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b6646e069e2
原文
第十条　市场开办者或者市场服务管理机构应当每日进行防火巡查，确定巡查人员、内容、部位和频次，并填写巡查记录。防火巡查应当包括下列内容：
（一）有无违反用火、用电安全规定的情况；
（二）经营场所内是否存在违规住人情况；
（三）安全出口、疏散通道、消防车通道是否畅通，安全疏散指示标志、应急照明是否完好有效；
（四）消防设施、器材和消防安全标志是否完好有效；
（五）常闭式防火门是否处于关闭状态，防火卷帘下是否堆放物品影响使用；
（六）消防安全重点部位的人员在岗情况；
（七）其他消防安全情况。
分项义务 · 「防火巡查应当包括下列内容：」
-/
def check_19ca93178b8b_10 := review .obligation 7
theorem rule_19ca93178b8b_10 (xs : List Item) :
    check_19ca93178b8b_10 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_19ca93178b8b_10 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_19ca93178b8b_10 (List.replicate 7 .yes) = .clear := by decide
example : check_19ca93178b8b_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_19ca93178b8b_10 (List.replicate 6 .no) = .wrongCount := by decide

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作及其相关活动。
本条例所称文明行为，是指遵守宪法和法律法规，践行社会主义核心价值观，符合社会主义道德和公序良俗的要求，引领社会风尚，推动社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作及其相关活动。」
-/
def domain_8449a2a20fc1_2 : Domain := ⟨"广东省", "佛山市", "的文明行为促进工作及其相关活动", false⟩
def check_8449a2a20fc1_2 := route domain_8449a2a20fc1_2
theorem rule_8449a2a20fc1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8449a2a20fc1_2 p c fact other = .included ↔ territory domain_8449a2a20fc1_2 p c ∧
    fact domain_8449a2a20fc1_2.subject = .yes ∧ (domain_8449a2a20fc1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8449a2a20fc1_2 p c fact other
example : check_8449a2a20fc1_2 "广东省" "佛山市" (fun _ => .yes) .no = .included := by decide
example : check_8449a2a20fc1_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8449a2a20fc1_2 "广东省" "佛山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文
第二条　本条例适用于本市行政区域内的残疾人保障工作。
地域和事项 · 「本条例适用于本市行政区域内的残疾人保障工作。」
-/
def domain_ad368ed28607_2 : Domain := ⟨"广东省", "佛山市", "的残疾人保障工作", false⟩
def check_ad368ed28607_2 := route domain_ad368ed28607_2
theorem rule_ad368ed28607_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ad368ed28607_2 p c fact other = .included ↔ territory domain_ad368ed28607_2 p c ∧
    fact domain_ad368ed28607_2.subject = .yes ∧ (domain_ad368ed28607_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ad368ed28607_2 p c fact other
example : check_ad368ed28607_2 "广东省" "佛山市" (fun _ => .yes) .no = .included := by decide
example : check_ad368ed28607_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ad368ed28607_2 "广东省" "佛山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《佛山市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740f24a72b5915
原文
第二条　本条例适用于本市行政区域内货物运输车辆超限超载的治理。
本条例所称超限，是指货物运输车辆装载货物总体的外廓尺寸、轴荷或者总质量超过公路、公路桥梁、公路隧道限载、限高、限宽、限长标准，擅自在公路、公路桥梁、公路隧道上行驶的行为。
本条例所称超载，是指货物运输车辆装载的货物重量超过车辆行驶证标注的核定载质量，在道路上行驶的行为。
地域和事项 · 「本条例适用于本市行政区域内货物运输车辆超限超载的治理。」
-/
def domain_55ea5c3b1fac_2 : Domain := ⟨"广东省", "佛山市", "货物运输车辆超限超载的治理", false⟩
def check_55ea5c3b1fac_2 := route domain_55ea5c3b1fac_2
theorem rule_55ea5c3b1fac_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_55ea5c3b1fac_2 p c fact other = .included ↔ territory domain_55ea5c3b1fac_2 p c ∧
    fact domain_55ea5c3b1fac_2.subject = .yes ∧ (domain_55ea5c3b1fac_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_55ea5c3b1fac_2 p c fact other
example : check_55ea5c3b1fac_2 "广东省" "佛山市" (fun _ => .yes) .no = .included := by decide
example : check_55ea5c3b1fac_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_55ea5c3b1fac_2 "广东省" "佛山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《佛山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd56c1132f9
原文
第二条　本条例适用于本市行政区域内海绵城市的规划、设计、建设、运行维护及其监督管理等活动。
本条例所称海绵城市，是指通过加强城市规划建设管理，保护和利用城市自然山体、河湖湿地、耕地、林地、草地等生态空间，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，提升城市蓄水、渗水和涵养水的能力，有效控制雨水径流，实现水的自然积存、自然渗透、自然净化，促进形成生态、安全、可持续的城市水循环发展方式。
地域和事项 · 「本条例适用于本市行政区域内海绵城市的规划、设计、建设、运行维护及其监督管理等活动。」
-/
def domain_8bd2d2edc5cc_2 : Domain := ⟨"广东省", "佛山市", "海绵城市的规划、设计、建设、运行维护及其监督管理等活动", false⟩
def check_8bd2d2edc5cc_2 := route domain_8bd2d2edc5cc_2
theorem rule_8bd2d2edc5cc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8bd2d2edc5cc_2 p c fact other = .included ↔ territory domain_8bd2d2edc5cc_2 p c ∧
    fact domain_8bd2d2edc5cc_2.subject = .yes ∧ (domain_8bd2d2edc5cc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8bd2d2edc5cc_2 p c fact other
example : check_8bd2d2edc5cc_2 "广东省" "佛山市" (fun _ => .yes) .no = .included := by decide
example : check_8bd2d2edc5cc_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8bd2d2edc5cc_2 "广东省" "佛山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《佛山市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ffa28d366ad
原文
第二条　本条例适用于本市行政区域内窨井盖的设计、施工、安装、验收、检查、维护、保护、应急处置、监督管理等活动。
本条例所称窨井盖，是指在道路、公共广场、公共绿地、住宅小区、工业园区、旅游景区等范围内设置的供水、排污、排水、燃气、电力、通信、广播电视、公安、交通、照明设施等各类地下管线检查井、工作井的井座及其井箅、井盖。
地域和事项 · 「本条例适用于本市行政区域内窨井盖的设计、施工、安装、验收、检查、维护、保护、应急处置、监督管理等活动。」
-/
def domain_180ad57e456b_2 : Domain := ⟨"广东省", "佛山市", "窨井盖的设计、施工、安装、验收、检查、维护、保护、应急处置、监督管理等活动", false⟩
def check_180ad57e456b_2 := route domain_180ad57e456b_2
theorem rule_180ad57e456b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_180ad57e456b_2 p c fact other = .included ↔ territory domain_180ad57e456b_2 p c ∧
    fact domain_180ad57e456b_2.subject = .yes ∧ (domain_180ad57e456b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_180ad57e456b_2 p c fact other
example : check_180ad57e456b_2 "广东省" "佛山市" (fun _ => .yes) .no = .included := by decide
example : check_180ad57e456b_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_180ad57e456b_2 "广东省" "佛山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《佛山市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ffa28d366ad
原文
第十二条　窨井盖安全管理责任人应当履行下列职责：
（一）建立日常巡护制度，配备专门巡护人员，定期对窨井盖进行巡查、养护、维修，鼓励采取信息化、智能化等技术进行线上智能巡护；
（二）建立工作日志，对日常巡护、报修抢险、紧急救助等工作和处理结果进行记录，并及时上传至城市运行管理服务平台；
（三）建立管理档案制度，完善窨井盖档案信息更新机制，确保窨井盖信息完整准确，并及时上传至城市运行管理服务平台；
（四）建立值班制度，向社会公布二十四小时窨井盖报修专线电话，实时接收窨井盖报修抢险、坠井紧急求救、投诉举报等信息，并及时指挥线下工作人员有效处理；
（五）建立隐患排查整改制度，并在暴雨等极端天气时加强巡护，及时消除安全隐患；
（六）制定应急处置预案，配备应急抢修人员和设备，库存一定数量的窨井盖备用物资，定期开展应急处置演练；
（七）对废旧、破损的窨井盖统一回收处理；
（八）对废弃、已停止使用的窨井采取拆除、封填等处置措施；
（九）发现所属管理区域内其他安全管理责任人负责的窨井盖存在安全隐患的，立即告知有关窨井盖安全管理责任人。
窨井盖安全管理责任人委托其他单位管理窨井盖的，双方应当签订委托安全管理协议，明确各自的权利义务。
城市管理和综合执法部门以及相关行业主管部门应当建立监管机制，督促窨井盖安全管理责任人履行职责。
分项义务 · 「窨井盖安全管理责任人应当履行下列职责：」
-/
def check_180ad57e456b_12 := review .obligation 9
theorem rule_180ad57e456b_12 (xs : List Item) :
    check_180ad57e456b_12 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_180ad57e456b_12 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_180ad57e456b_12 (List.replicate 9 .yes) = .clear := by decide
example : check_180ad57e456b_12 (List.replicate 9 .unknown) = .pending := by decide
example : check_180ad57e456b_12 (List.replicate 8 .no) = .wrongCount := by decide

/- 《佛山市经营性自建房使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990810ee9b252e
原文
第二条　本条例适用于本市行政区域内经营性自建房使用安全管理及其监督活动。
本条例所称经营性自建房是指城乡居民自行组织建设，并用于生产、租赁等经营性活动的房屋（包括附属建筑物、构筑物和其他设施）。
地域和事项 · 「本条例适用于本市行政区域内经营性自建房使用安全管理及其监督活动。」
-/
def domain_e9b4d559a1b3_2 : Domain := ⟨"广东省", "佛山市", "经营性自建房使用安全管理及其监督活动", false⟩
def check_e9b4d559a1b3_2 := route domain_e9b4d559a1b3_2
theorem rule_e9b4d559a1b3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e9b4d559a1b3_2 p c fact other = .included ↔ territory domain_e9b4d559a1b3_2 p c ∧
    fact domain_e9b4d559a1b3_2.subject = .yes ∧ (domain_e9b4d559a1b3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e9b4d559a1b3_2 p c fact other
example : check_e9b4d559a1b3_2 "广东省" "佛山市" (fun _ => .yes) .no = .included := by decide
example : check_e9b4d559a1b3_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e9b4d559a1b3_2 "广东省" "佛山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《佛山市经营性自建房使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990810ee9b252e
原文
第十条　安全责任人禁止实施下列危害经营性自建房使用安全的行为：
（一）擅自变动或者损坏房屋建筑主体和承重结构；
（二）擅自改变房屋及其附属设施的用途；
（三）擅自改建、扩建房屋；
（四）违反安全标准和其他相关规定储存易燃、易爆、剧毒、放射性等可能危及人身和财产安全的危险物品；
（五）存放、铺设超负荷物品；
（六）其他危及经营性自建房使用安全的行为。
分项禁止 · 「安全责任人禁止实施下列危害经营性自建房使用安全的行为：」
-/
def check_e9b4d559a1b3_10 := review .prohibition 6
theorem rule_e9b4d559a1b3_10 (xs : List Item) :
    check_e9b4d559a1b3_10 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_e9b4d559a1b3_10 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_e9b4d559a1b3_10 (List.replicate 6 .no) = .clear := by decide
example : check_e9b4d559a1b3_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_e9b4d559a1b3_10 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《佛山市非户籍人口居住登记条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36bc11b50300
原文
第二条　本条例适用于本市行政区域内非本市户籍人口居住登记服务管理活动。
本条例所称非本市户籍人口，是指离开常住户口所在地进入本市居住的人员。
地域和事项 · 「本条例适用于本市行政区域内非本市户籍人口居住登记服务管理活动。」
-/
def domain_3f45855cd70b_2 : Domain := ⟨"广东省", "佛山市", "非本市户籍人口居住登记服务管理活动", false⟩
def check_3f45855cd70b_2 := route domain_3f45855cd70b_2
theorem rule_3f45855cd70b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3f45855cd70b_2 p c fact other = .included ↔ territory domain_3f45855cd70b_2 p c ∧
    fact domain_3f45855cd70b_2.subject = .yes ∧ (domain_3f45855cd70b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3f45855cd70b_2 p c fact other
example : check_3f45855cd70b_2 "广东省" "佛山市" (fun _ => .yes) .no = .included := by decide
example : check_3f45855cd70b_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3f45855cd70b_2 "广东省" "佛山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《佛山市非户籍人口居住登记条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36bc11b50300
原文
第五条　镇、街道承担非本市户籍人口居住登记服务管理工作职能的机构（以下简称服务管理机构）受公安机关委托，履行下列职责：
（一）开展非本市户籍人口居住登记、居住变更登记，以及居住证申领的受理、核查、发放和签注工作；
（二）接受和管理居所报送人报送的非本市户籍人口居住信息；
（三）开展非本市户籍人口及其居所的巡查、走访、登记、注销、信息核查等日常工作；
（四）发现治安、消防等安全隐患及违法犯罪线索时，及时向相关行政主管部门反映，协助查处涉及非本市户籍人口或者其居所的违法违规行为；
（五）开展非本市户籍人口居住登记服务管理法律法规、政策的宣传工作。
公安派出所应当组织、协调、指导、督促辖区内服务管理机构开展前款规定的工作。
分项义务 · 「镇、街道承担非本市户籍人口居住登记服务管理工作职能的机构（以下简称服务管理机构）受公安机关委托，履行下列职责：」
-/
def check_3f45855cd70b_5 := review .obligation 5
theorem rule_3f45855cd70b_5 (xs : List Item) :
    check_3f45855cd70b_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3f45855cd70b_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3f45855cd70b_5 (List.replicate 5 .yes) = .clear := by decide
example : check_3f45855cd70b_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_3f45855cd70b_5 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement
