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

/- 《洛阳市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f123b730ea
原文
第二条　本市行政区域内的专利创造、运用、保护、管理及其相关活动，适用本条例。
地域和事项 · 「本市行政区域内的专利创造、运用、保护、管理及其相关活动，适用本条例。」
-/
def domain_a1bbd7e17e95_2 : Domain := ⟨"河南省", "洛阳市", "的专利创造、运用、保护、管理及其相关活动", false⟩
def check_a1bbd7e17e95_2 := route domain_a1bbd7e17e95_2
theorem rule_a1bbd7e17e95_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a1bbd7e17e95_2 p c fact other = .included ↔ territory domain_a1bbd7e17e95_2 p c ∧
    fact domain_a1bbd7e17e95_2.subject = .yes ∧ (domain_a1bbd7e17e95_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a1bbd7e17e95_2 p c fact other
example : check_a1bbd7e17e95_2 "河南省" "洛阳市" (fun _ => .yes) .no = .included := by decide
example : check_a1bbd7e17e95_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a1bbd7e17e95_2 "河南省" "洛阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《洛阳市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d438cb134e
原文
第二条　本市行政区域内的中小学校（以下简称学校）学生人身伤害事故（以下简称伤害事故）的预防与教育教学活动期间伤害事故的处理，适用本条例。
地域和事项 · 「本市行政区域内的中小学校（以下简称学校）学生人身伤害事故（以下简称伤害事故）的预防与教育教学活动期间伤害事故的处理，适用本条例。」
-/
def domain_86f0be16c33f_2 : Domain := ⟨"河南省", "洛阳市", "的中小学校（以下简称学校）学生人身伤害事故（以下简称伤害事故）的预防与教育教学活动期间伤害事故的处理", false⟩
def check_86f0be16c33f_2 := route domain_86f0be16c33f_2
theorem rule_86f0be16c33f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_86f0be16c33f_2 p c fact other = .included ↔ territory domain_86f0be16c33f_2 p c ∧
    fact domain_86f0be16c33f_2.subject = .yes ∧ (domain_86f0be16c33f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_86f0be16c33f_2 p c fact other
example : check_86f0be16c33f_2 "河南省" "洛阳市" (fun _ => .yes) .no = .included := by decide
example : check_86f0be16c33f_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_86f0be16c33f_2 "河南省" "洛阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《洛阳市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d438cb134e
原文
第八条　教育行政部门应当履行下列职责：
（一）督促学校遵守有关安全法律、法规；
（二）会同有关部门制定伤害事故预防与处理的具体办法和应急预案；
（三）将学校安全工作纳入学校目标管理；
（四）定期检查学校落实预防措施情况；
（五）法律、法规规定的其他职责。
分项义务 · 「教育行政部门应当履行下列职责：」
-/
def check_86f0be16c33f_8 := review .obligation 5
theorem rule_86f0be16c33f_8 (xs : List Item) :
    check_86f0be16c33f_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_86f0be16c33f_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_86f0be16c33f_8 (List.replicate 5 .yes) = .clear := by decide
example : check_86f0be16c33f_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_86f0be16c33f_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《洛阳市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d438cb134e
原文
第九条　公安机关应当履行下列职责：
（一）协助学校开展治安、消防和交通安全知识教育活动；
（二）加强学校及其周边区域的治安管理，在学生上学和放学时加强巡逻，及时制止和查处危害学生安全的违法犯罪行为；
（三）指导和监督学校做好校内防火工作，定期对学校进行消防安全监督检查，督促学校限期消除消防安全隐患；
（四）加强学校及其周边区域的交通安全管理，在学校附近应当设立学校交通安全警示标志，在学校门前路段应当施划人行横道线，设置车辆警示、限速等标志和设施，维护交通繁忙路段学校出入口道路的交通秩序；
（五）加强对校车及驾驶人的管理和监督检查。
分项义务 · 「公安机关应当履行下列职责：」
-/
def check_86f0be16c33f_9 := review .obligation 5
theorem rule_86f0be16c33f_9 (xs : List Item) :
    check_86f0be16c33f_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_86f0be16c33f_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_86f0be16c33f_9 (List.replicate 5 .yes) = .clear := by decide
example : check_86f0be16c33f_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_86f0be16c33f_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文
第六条　市、县、区人民政府住房和城乡建设行政主管部门（以下简称物业管理行政主管部门）负责住宅物业管理活动的监督管理工作，应当履行下列职责：
（一）会同有关部门研究制定住宅物业管理的相关政策和物业服务行业规范并组织实施；
（二）指导、监督物业服务从业人员培训；
（三）指导街道办事处、乡镇人民政府开展物业管理工作；
（四）指导、监督前期物业管理招投标、物业承接查验、物业服务人退出交接活动；
（五）处理物业管理中的投诉；
（六）对建筑物及其附属设施的维修资金的缴存和使用情况进行监督管理；
（七）建立健全物业管理电子信息平台；
（八）完善物业服务行业信用管理体系，对物业服务人服务质量进行监督管理，组织开展相关考核考评；
（九）法律、法规规定的其他职责。
其他相关部门按照各自职责，负责物业管理活动相关的监督管理工作。
分项义务 · 「市、县、区人民政府住房和城乡建设行政主管部门（以下简称物业管理行政主管部门）负责住宅物业管理活动的监督管理工作，应当履行下列职责：」
-/
def check_f5f9713e0230_6 := review .obligation 9
theorem rule_f5f9713e0230_6 (xs : List Item) :
    check_f5f9713e0230_6 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_f5f9713e0230_6 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_f5f9713e0230_6 (List.replicate 9 .yes) = .clear := by decide
example : check_f5f9713e0230_6 (List.replicate 9 .unknown) = .pending := by decide
example : check_f5f9713e0230_6 (List.replicate 8 .no) = .wrongCount := by decide

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文
第七条　街道办事处、乡镇人民政府监督管理辖区内的住宅物业管理活动，履行下列职责：
（一）组织、指导、协助业主成立业主大会、选举业主委员会；
（二）组织成立或者重新组建物业管理委员会；
（三）监督业主大会、业主委员会依法履行职责；
（四）协调指导物业服务项目移交和接管工作；
（五）调解物业管理中的纠纷，协调解决物业管理中的相关问题；
（六）组织实施老旧住宅小区基本物业服务工作；
（七）法律、法规规定的其他职责。
分项义务 · 「街道办事处、乡镇人民政府监督管理辖区内的住宅物业管理活动，履行下列职责：」
-/
def check_f5f9713e0230_7 := review .obligation 7
theorem rule_f5f9713e0230_7 (xs : List Item) :
    check_f5f9713e0230_7 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_f5f9713e0230_7 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_f5f9713e0230_7 (List.replicate 7 .yes) = .clear := by decide
example : check_f5f9713e0230_7 (List.replicate 7 .unknown) = .pending := by decide
example : check_f5f9713e0230_7 (List.replicate 6 .no) = .wrongCount := by decide

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文
第十九条　业主委员会成员不得有下列行为：
（一）违反规定使用业主大会或者业主委员会印章；
（二）未经业主大会决定，擅自签订或者解除物业服务合同；
（三）转移、隐匿、篡改、毁弃有关文件资料；
（四）骗取、挪用、侵占建筑物及其附属设施的维修资金或者公共收益等业主共有财产；
（五）索取或者接受建设单位、物业服务人的财物或者其他利益；
（六）法律、法规、管理规约或者业主大会议事规则规定的其他情形。
业主委员会成员出现上述行为之一的，社区、居（村）民委员会应当监督、指导业主委员会暂停其履行职务，由业主大会决定罢免其业主委员会成员职务。涉嫌违法的，由相关部门依法查处。
分项禁止 · 「业主委员会成员不得有下列行为：」
-/
def check_f5f9713e0230_19 := review .prohibition 6
theorem rule_f5f9713e0230_19 (xs : List Item) :
    check_f5f9713e0230_19 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_f5f9713e0230_19 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_f5f9713e0230_19 (List.replicate 6 .no) = .clear := by decide
example : check_f5f9713e0230_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_f5f9713e0230_19 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文
第二十六条　停车场经营者应当遵守下列规定：
（一）不得擅自改变停车场用途；
（二）维护停车场内车辆停放秩序和行驶秩序；
（三）在经营场所显著位置设置信息公示牌，公示价格、泊位信息、投诉举报电话等内容；
（四）维护和管理停车场标识和设施设备，保持正常使用；
（五）对车辆停放在场地内发生损坏、物品丢失等情形，积极配合处理；
（六）法律、法规规定的其他情形。
分项义务 · 「停车场经营者应当遵守下列规定：」
-/
def check_baf0b35fe86c_26 := review .obligation 6
theorem rule_baf0b35fe86c_26 (xs : List Item) :
    check_baf0b35fe86c_26 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_baf0b35fe86c_26 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_baf0b35fe86c_26 (List.replicate 6 .yes) = .clear := by decide
example : check_baf0b35fe86c_26 (List.replicate 6 .unknown) = .pending := by decide
example : check_baf0b35fe86c_26 (List.replicate 5 .no) = .wrongCount := by decide

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文
第二十八条　在公共停车场、向社会开放的专用停车场停放车辆应当遵守下列规定：
（一）遵守停车场管理制度，服从工作人员引导；
（二）将车辆停放在施划的停车泊位上，按照标识方向或者顺行方向停车；
（三）按照规定缴纳停车费；
（四）燃油车辆不得占用新能源车辆充电车位，新能源车辆充电完成后及时驶离充电车位；
（五）法律、法规规定的其他情形。
分项义务 · 「在公共停车场、向社会开放的专用停车场停放车辆应当遵守下列规定：」
-/
def check_baf0b35fe86c_28 := review .obligation 5
theorem rule_baf0b35fe86c_28 (xs : List Item) :
    check_baf0b35fe86c_28 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_baf0b35fe86c_28 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_baf0b35fe86c_28 (List.replicate 5 .yes) = .clear := by decide
example : check_baf0b35fe86c_28 (List.replicate 5 .unknown) = .pending := by decide
example : check_baf0b35fe86c_28 (List.replicate 4 .no) = .wrongCount := by decide

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文
第二十九条　在道路停车泊位停放车辆的，应当遵守下列规定：
（一）按照规定的车型、时段停放车辆；
（二）按照顺行方向停放车辆，车身不得超出停车泊位；
（三）按照规定缴纳停车费；
（四）因交通管制、突发事件处置、应急抢险等需要车辆驶离的，服从管理；
（五）法律、法规规定的其他情形。
分项义务 · 「在道路停车泊位停放车辆的，应当遵守下列规定：」
-/
def check_baf0b35fe86c_29 := review .obligation 5
theorem rule_baf0b35fe86c_29 (xs : List Item) :
    check_baf0b35fe86c_29 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_baf0b35fe86c_29 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_baf0b35fe86c_29 (List.replicate 5 .yes) = .clear := by decide
example : check_baf0b35fe86c_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_baf0b35fe86c_29 (List.replicate 4 .no) = .wrongCount := by decide

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文
第三十条　任何单位和个人不得实施下列行为：
（一）擅自在道路泊位外停放车辆；
（二）擅自在道路设置停车泊位；
（三）擅自在道路或者其他公共区域的停车泊位上设置地桩、地锁、杂物等障碍物；
（四）损坏道路停车设施、设备；
（五）占用无障碍停车泊位；
（六）擅自利用公共场地收取停车费；
（七）在道路停车泊位上从事车辆销售、修理、装饰、清洗等经营性活动；
（八）擅自在道路范围内设置新能源车辆充电设施；
（九）法律、法规禁止的其他行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_baf0b35fe86c_30 := review .prohibition 9
theorem rule_baf0b35fe86c_30 (xs : List Item) :
    check_baf0b35fe86c_30 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_baf0b35fe86c_30 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_baf0b35fe86c_30 (List.replicate 9 .no) = .clear := by decide
example : check_baf0b35fe86c_30 (List.replicate 9 .unknown) = .pending := by decide
example : check_baf0b35fe86c_30 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《洛阳市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328
原文
第十五条　公园和广场管理机构应当履行下列职责：
（一）健全管理制度，完善安全措施；
（二）保护和维护自然、人文景观以及相关设施；
（三）保持园容美观、环境整洁、水体清洁；
（四）合理分布服务设施，方便游客；
（五）各类标牌图形文字准确、规范，警示标志清晰、醒目；
（六）依法做好其他保护和管理工作。
分项义务 · 「公园和广场管理机构应当履行下列职责：」
-/
def check_9884e0b93c7b_15 := review .obligation 6
theorem rule_9884e0b93c7b_15 (xs : List Item) :
    check_9884e0b93c7b_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9884e0b93c7b_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9884e0b93c7b_15 (List.replicate 6 .yes) = .clear := by decide
example : check_9884e0b93c7b_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_9884e0b93c7b_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《洛阳市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328
原文
第二十四条　在公园和广场管理范围内，禁止下列行为：
（一）乱丢果皮、纸屑、烟头等废弃物以及随地吐痰、便溺；
（二）在非指定区域内垂钓、游泳、轮滑、踢球、甩鞭和操控无人机等；
（三）擅自散发广告宣传品或者在树木、建筑物、构筑物、标志标牌、雕塑、景石上攀爬、喷涂、刻画、吊挂、张贴等破坏景观的行为；
（四）组织或者开展广场舞、健步走、唱歌、唱戏、奏乐、甩鞭等娱乐、健身活动未遵守公园和广场管理机构有关活动区域、时段、音量等规定，采取有效措施，防止噪声污染；违反规定使用音响器材产生过大音量；
（五）组织多人在空中乐道、桥梁上开展齐步走、跑、跳等影响他人及设施安全的行为；
（六）擅自圈占场地；
（七）擅自进入动物豢养区或者惊吓、挑逗、投打、捕捉、自带食物投喂动物，捕捞水生动植物；
（八）携带犬类和其他具有攻击性或者恐吓性的宠物进入公园和广场管理机构禁止进入的公园和广场，盲人、肢体重残人士携带的导盲犬、扶助犬除外；
（九）酗酒、赌博、占卜算命、烧纸祭奠；
（十）其他违反法律、法规的行为。
分项禁止 · 「在公园和广场管理范围内，禁止下列行为：」
-/
def check_9884e0b93c7b_24 := review .prohibition 10
theorem rule_9884e0b93c7b_24 (xs : List Item) :
    check_9884e0b93c7b_24 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_9884e0b93c7b_24 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_9884e0b93c7b_24 (List.replicate 10 .no) = .clear := by decide
example : check_9884e0b93c7b_24 (List.replicate 10 .unknown) = .pending := by decide
example : check_9884e0b93c7b_24 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《洛阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec29e47959ad
原文
第二条　本市行政区域内的养犬行为以及相关管理活动，适用本条例。
法律、法规另有规定的，从其规定。
地域及另有规定 · 「本市行政区域内的养犬行为以及相关管理活动，适用本条例。法律、法规另有规定的，从其规定。」
-/
def domain_9b3fd1a20095_2 : Domain := ⟨"河南省", "洛阳市", "的养犬行为以及相关管理活动", true⟩
def check_9b3fd1a20095_2 := route domain_9b3fd1a20095_2
theorem rule_9b3fd1a20095_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9b3fd1a20095_2 p c fact other = .included ↔ territory domain_9b3fd1a20095_2 p c ∧
    fact domain_9b3fd1a20095_2.subject = .yes ∧ (domain_9b3fd1a20095_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9b3fd1a20095_2 p c fact other
example : check_9b3fd1a20095_2 "河南省" "洛阳市" (fun _ => .yes) .no = .included := by decide
example : check_9b3fd1a20095_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9b3fd1a20095_2 "河南省" "洛阳市" (fun _ => .unknown) .no = .unconfirmed := by decide
example : check_9b3fd1a20095_2 "河南省" "洛阳市" (fun _ => .yes) .yes = .refer := by decide
example : check_9b3fd1a20095_2 "河南省" "洛阳市" (fun _ => .yes) .unknown = .unconfirmed := by decide

/- 《洛阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec29e47959ad
原文
第十二条　单位在重点管理区内申请饲养犬只，应当符合下列条件：
（一）文物保护、重要仓储等治安保卫重点单位工作需要；
（二）有安全牢固的犬笼、犬舍和围墙等圈养设施并树立明显的养犬标识；
（三）有健全的养犬管理制度，并有专人管理；
（四）犬只有合法有效的免疫证；
（五）法律、法规规定的其他条件。
单位养犬的，应当在单位内拴养或者圈养，因免疫、登记、诊疗、培训、配种等需要外出的，应当将犬只装入犬笼或者束犬链、戴嘴罩，由管理人员牵领。
分项义务 · 「单位在重点管理区内申请饲养犬只，应当符合下列条件：」
-/
def check_9b3fd1a20095_12 := review .obligation 5
theorem rule_9b3fd1a20095_12 (xs : List Item) :
    check_9b3fd1a20095_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_9b3fd1a20095_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_9b3fd1a20095_12 (List.replicate 5 .yes) = .clear := by decide
example : check_9b3fd1a20095_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_9b3fd1a20095_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《洛阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec29e47959ad
原文
第十六条　重点管理区内携犬出户时应当遵守下列规定：
（一）由完全民事行为能力人使用不超过15米的犬链牵引犬只；
（二）为犬只系带犬牌，并避开人群出行高峰时段，主动避让他人尤其是老年人、残疾人、孕妇和儿童，有效控制犬只吠叫、追咬，不得放任犬只在公共道路上影响交通秩序和安全；
（三）携带犬只乘坐电梯时，应当采取怀抱、贴身约束等措施，或者主动避让他人；
（四）不得在公共地下车库遛犬；
（五）不得携带犬只乘坐公共交通工具，乘坐小型出租汽车（网约车）的，须征得驾驶员以及同乘人员的同意；
（六）遛犬时应当即时清除犬只粪便，不得放任犬只在楼道、电梯等区域便溺；
（七）不得携带犬只在城市景观水系以及其他公共水域内洗澡、游泳；
（八）不得进入党政机关、企事业单位等办公场所，以及学校、幼儿园和医院等教育医疗场所；
（九）不得进入博物馆、展览馆、美术馆、图书馆、科技馆、影剧院、体育场馆、青少年宫、工人文化宫、老年活动中心等文化体育活动场所；
（十）不得进入集贸市场、商场、餐厅等经营场所；
（十一）不得进入公园、广场等公共场所；
（十二）法律、法规规定的其他情形。
分项义务 · 「重点管理区内携犬出户时应当遵守下列规定：」
-/
def check_9b3fd1a20095_16 := review .obligation 12
theorem rule_9b3fd1a20095_16 (xs : List Item) :
    check_9b3fd1a20095_16 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_9b3fd1a20095_16 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_9b3fd1a20095_16 (List.replicate 12 .yes) = .clear := by decide
example : check_9b3fd1a20095_16 (List.replicate 12 .unknown) = .pending := by decide
example : check_9b3fd1a20095_16 (List.replicate 11 .no) = .wrongCount := by decide

/- 《洛阳市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69267158a
原文
第二条　本条例适用于本市行政区域内古树名木的保护管理工作。
地域和事项 · 「本条例适用于本市行政区域内古树名木的保护管理工作。」
-/
def domain_e841f9f58b3b_2 : Domain := ⟨"河南省", "洛阳市", "古树名木的保护管理工作", false⟩
def check_e841f9f58b3b_2 := route domain_e841f9f58b3b_2
theorem rule_e841f9f58b3b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e841f9f58b3b_2 p c fact other = .included ↔ territory domain_e841f9f58b3b_2 p c ∧
    fact domain_e841f9f58b3b_2.subject = .yes ∧ (domain_e841f9f58b3b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e841f9f58b3b_2 p c fact other
example : check_e841f9f58b3b_2 "河南省" "洛阳市" (fun _ => .yes) .no = .included := by decide
example : check_e841f9f58b3b_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e841f9f58b3b_2 "河南省" "洛阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文
第十九条　修改城镇体系规划、县域村镇体系规划、城市总体规划、镇总体规划，组织编制机关应当履行下列程序：
（一）组织专家对修改的必要性和可行性进行论证；
（二）在本地的主要媒体上公示或者采用其他方式征求公众意见，必要时组织听证；
（三）经同级人民代表大会常务委员会或者镇人民代表大会审议；
（四）依法提出修改建议并附论证、公示等相关材料，报原审批机关审查同意。
分项义务 · 「修改城镇体系规划、县域村镇体系规划、城市总体规划、镇总体规划，组织编制机关应当履行下列程序：」
-/
def check_a3a759068a4b_19 := review .obligation 4
theorem rule_a3a759068a4b_19 (xs : List Item) :
    check_a3a759068a4b_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a3a759068a4b_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a3a759068a4b_19 (List.replicate 4 .yes) = .clear := by decide
example : check_a3a759068a4b_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_a3a759068a4b_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文
第三条　本市行政区域内城市公共交通的规划、建设、运营、服务和管理，适用本条例。
地域和事项 · 「本市行政区域内城市公共交通的规划、建设、运营、服务和管理，适用本条例。」
-/
def domain_f26ccb379476_3 : Domain := ⟨"河南省", "洛阳市", "城市公共交通的规划、建设、运营、服务和管理", false⟩
def check_f26ccb379476_3 := route domain_f26ccb379476_3
theorem rule_f26ccb379476_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f26ccb379476_3 p c fact other = .included ↔ territory domain_f26ccb379476_3 p c ∧
    fact domain_f26ccb379476_3.subject = .yes ∧ (domain_f26ccb379476_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_f26ccb379476_3 p c fact other
example : check_f26ccb379476_3 "河南省" "洛阳市" (fun _ => .yes) .no = .included := by decide
example : check_f26ccb379476_3 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f26ccb379476_3 "河南省" "洛阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文
第三十二条　驾驶员、售票员从事运营服务时，应当遵守下列规定：
（一）着装整洁，文明服务，安全行车，规范作业；
（二）遵守道路交通安全法律、法规，按规定携带、佩戴相关证件；
（三）按照运营路线、班次、时间发车和行车，不得滞站、甩站、拒载、中途逐客、强行拉客；
（四）按照规定报清线路名称、车辆开往方向和停靠站点名称；
（五）在规定的区域内停靠，并做到依次进站、出站；
（六）为老、弱、病、残、孕等特殊乘客提供必要的帮助；
（七）维持车内秩序，对运营中车内发生的违法犯罪行为，应当协助公安机关调查处理；
（八）不得要求乘客超出价格行政主管部门核定的票价标准购票。
分项义务 · 「驾驶员、售票员从事运营服务时，应当遵守下列规定：」
-/
def check_f26ccb379476_32 := review .obligation 8
theorem rule_f26ccb379476_32 (xs : List Item) :
    check_f26ccb379476_32 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_f26ccb379476_32 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_f26ccb379476_32 (List.replicate 8 .yes) = .clear := by decide
example : check_f26ccb379476_32 (List.replicate 8 .unknown) = .pending := by decide
example : check_f26ccb379476_32 (List.replicate 7 .no) = .wrongCount := by decide

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文
第三十一条　从事对城市排水设施有影响的活动，应当遵守下列规定：
（一）建设工程施工时，应当采取措施，确保城市排水设施不受损坏，造成损坏的，应当承担赔偿责任；
（二）其他地下管线与城市排水管道及其附属设施交汇时，必须遵守后建让先建、压力管道让无压力管道的原则，禁止穿通排水管道、检查井和雨水井；
（三）有害工业污水应当经过处理符合排放标准，建筑废水应当经过沉淀，方可排入城市排水设施；
（四）生活污水应当通过户管连接排入城市下水道或其他排水设施，不能通过户管直接排入的，应当经过化粪池等设施消解、过滤处理后排入；
（五）因突发事件排放、泄漏有毒有害污水的用户，应当立即采取补救措施，及时向排水设施养护管理单位和有关部门报告，并对其后果承担责任。
分项义务 · 「从事对城市排水设施有影响的活动，应当遵守下列规定：」
-/
def check_9ed1898c7425_31 := review .obligation 5
theorem rule_9ed1898c7425_31 (xs : List Item) :
    check_9ed1898c7425_31 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_9ed1898c7425_31 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_9ed1898c7425_31 (List.replicate 5 .yes) = .clear := by decide
example : check_9ed1898c7425_31 (List.replicate 5 .unknown) = .pending := by decide
example : check_9ed1898c7425_31 (List.replicate 4 .no) = .wrongCount := by decide

/- 《洛阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee
原文
第五条　政府投资项目应当遵循下列原则：
（一）科学民主、公开透明；
（二）统筹规划、注重效益；
（三）量入为出、综合平衡。
分项义务 · 「政府投资项目应当遵循下列原则：」
-/
def check_7af87f512e5e_5 := review .obligation 3
theorem rule_7af87f512e5e_5 (xs : List Item) :
    check_7af87f512e5e_5 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_7af87f512e5e_5 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_7af87f512e5e_5 (List.replicate 3 .yes) = .clear := by decide
example : check_7af87f512e5e_5 (List.replicate 3 .unknown) = .pending := by decide
example : check_7af87f512e5e_5 (List.replicate 2 .no) = .wrongCount := by decide

/- 《洛阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee
原文
第十二条　市发展改革行政主管部门会同财政等相关部门，依据年度经济社会发展目标，编制年度政府投资项目计划草案，报市人民政府审核。
年度政府投资项目计划草案应当包括下列内容：
（一）年度政府投资项目投资总额；
（二）项目名称、项目建设单位、建设内容和规模、项目总投资和资金来源、建设期限、年度投资额和资金来源、年度建设内容；
（三）重大项目前期工作费用；
（四）其他应当说明的情况。
分项义务 · 「年度政府投资项目计划草案应当包括下列内容：」
-/
def check_7af87f512e5e_12 := review .obligation 4
theorem rule_7af87f512e5e_12 (xs : List Item) :
    check_7af87f512e5e_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7af87f512e5e_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7af87f512e5e_12 (List.replicate 4 .yes) = .clear := by decide
example : check_7af87f512e5e_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_7af87f512e5e_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《洛阳市村级道路管理养护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f84bbf38e1
原文
第二条　本市行政区域内村级道路的管理养护，适用本条例。
地域和事项 · 「本市行政区域内村级道路的管理养护，适用本条例。」
-/
def domain_51c67d151935_2 : Domain := ⟨"河南省", "洛阳市", "村级道路的管理养护", false⟩
def check_51c67d151935_2 := route domain_51c67d151935_2
theorem rule_51c67d151935_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_51c67d151935_2 p c fact other = .included ↔ territory domain_51c67d151935_2 p c ∧
    fact domain_51c67d151935_2.subject = .yes ∧ (domain_51c67d151935_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_51c67d151935_2 p c fact other
example : check_51c67d151935_2 "河南省" "洛阳市" (fun _ => .yes) .no = .included := by decide
example : check_51c67d151935_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_51c67d151935_2 "河南省" "洛阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《洛阳市村级道路管理养护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f84bbf38e1
原文
第六条　县（市、区）人民政府是村级道路管理养护的责任主体，履行下列职责：
（一）安排必要的财政资金用于村级道路管理养护，督促本县（市、区）各方面养护资金及时到位；
（二）负责村级道路养护资金的落实、使用和管理，保障村级道路日常小修保养费用每年每公里不低于二千元；
（三）保证养护人员工资按时足额发放；
（四）安排实施村级道路冬春普修工作。
分项义务 · 「县（市、区）人民政府是村级道路管理养护的责任主体，履行下列职责：」
-/
def check_51c67d151935_6 := review .obligation 4
theorem rule_51c67d151935_6 (xs : List Item) :
    check_51c67d151935_6 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_51c67d151935_6 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_51c67d151935_6 (List.replicate 4 .yes) = .clear := by decide
example : check_51c67d151935_6 (List.replicate 4 .unknown) = .pending := by decide
example : check_51c67d151935_6 (List.replicate 3 .no) = .wrongCount := by decide

/- 《洛阳市村级道路管理养护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f84bbf38e1
原文
第七条　乡（镇）人民政府在村级道路管理养护中，履行下列职责：
（一）拟订年度管理养护工作计划，组织村级道路中修、大修专项工程招标工作；
（二）编报村级道路年度养护预算；
（三）筹集落实村级道路管理养护资金，并负责监督村民委员会对养护资金的使用，督促所辖行政村按合同兑现养护工工资；
（四）组织村级道路受灾的抢修和修复；
（五）完善村级道路标志及安全保障设施；
（六）组织开展村级道路的冬春普修；
（七）协助农村公路路政管理机构做好村级道路路政管理。
分项义务 · 「乡（镇）人民政府在村级道路管理养护中，履行下列职责：」
-/
def check_51c67d151935_7 := review .obligation 7
theorem rule_51c67d151935_7 (xs : List Item) :
    check_51c67d151935_7 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_51c67d151935_7 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_51c67d151935_7 (List.replicate 7 .yes) = .clear := by decide
example : check_51c67d151935_7 (List.replicate 7 .unknown) = .pending := by decide
example : check_51c67d151935_7 (List.replicate 6 .no) = .wrongCount := by decide

/- 《洛阳市村级道路管理养护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f84bbf38e1
原文
第八条　村民委员会在村级道路管理养护中，履行下列职责：
（一）实施日常小修保养、冬春普修，协助有关部门处理路政案件；
（二）依照法律和有关规定负责本村村级道路日常小修保养应当负担资金的筹集；
（三）确定专人负责村级道路管理养护工作，签订管理养护合同，经常检查养护队伍工作情况，提供路政管理信息；
（四）管理维护道路交通标志；
（五）负责村级道路两侧环境的整治和保持。
分项义务 · 「村民委员会在村级道路管理养护中，履行下列职责：」
-/
def check_51c67d151935_8 := review .obligation 5
theorem rule_51c67d151935_8 (xs : List Item) :
    check_51c67d151935_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_51c67d151935_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_51c67d151935_8 (List.replicate 5 .yes) = .clear := by decide
example : check_51c67d151935_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_51c67d151935_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《洛阳市村级道路管理养护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f84bbf38e1
原文
第九条　市交通行政主管部门或者其委托的农村公路管理机构履行下列职责：
（一）制定全市村级道路养护政策，指导全市村级道路养护工作；
（二）编报全市村级道路发展规划；
（三）编报市级养护资金预算，督促养护资金及时到位；
（四）审批下达省级补助养护资金使用计划，监督和考核全市村级道路养护计划执行情况和养护质量，监管村级道路养护市场运作情况；
（五）为村级道路养护提供技术服务。
分项义务 · 「市交通行政主管部门或者其委托的农村公路管理机构履行下列职责：」
-/
def check_51c67d151935_9 := review .obligation 5
theorem rule_51c67d151935_9 (xs : List Item) :
    check_51c67d151935_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_51c67d151935_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_51c67d151935_9 (List.replicate 5 .yes) = .clear := by decide
example : check_51c67d151935_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_51c67d151935_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《洛阳市村级道路管理养护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f84bbf38e1
原文
第十条　县（市、区）交通行政主管部门或者其委托的农村公路管理机构履行下列职责：
（一）检查指导村级道路养护工作；
（二）做好村级道路路政管理工作；
（三）协助乡（镇）人民政府进行村级道路普修；
（四）指导乡（镇）人民政府编报大修技术方案，审查确定中修方案；
（五）为村级道路养护提供技术服务，负责养护人员的技术培训。
分项义务 · 「县（市、区）交通行政主管部门或者其委托的农村公路管理机构履行下列职责：」
-/
def check_51c67d151935_10 := review .obligation 5
theorem rule_51c67d151935_10 (xs : List Item) :
    check_51c67d151935_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_51c67d151935_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_51c67d151935_10 (List.replicate 5 .yes) = .clear := by decide
example : check_51c67d151935_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_51c67d151935_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《洛阳市民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efad10c35a43
原文
第五条　市、县、区人民政府应当加强本行政区域内民宿业发展工作的组织领导，履行下列职责：
（一）组织文化广电和旅游、发展改革、公安、财政、自然资源和规划、住房城乡建设、农业农村、商务、卫生健康、应急管理、市场监管、消防救援等部门和机构定期召开联席会议，负责研究制定促进行业发展的政策措施，协调解决民宿业发展中的重大问题；
（二）制定民宿业发展规划，纳入国民经济和社会发展规划，与旅游发展规划相衔接；
（三）加强民宿业发展相关基础设施和公共服务设施的建设和改造；
（四）指导协调相关部门优化证照办理流程、简化审批手续，实施开办民宿一件事一个窗口一次办；
（五）将民宿业促进工作所需经费列入本级财政预算。
分项义务 · 「市、县、区人民政府应当加强本行政区域内民宿业发展工作的组织领导，履行下列职责：」
-/
def check_b15aa76890a7_5 := review .obligation 5
theorem rule_b15aa76890a7_5 (xs : List Item) :
    check_b15aa76890a7_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b15aa76890a7_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b15aa76890a7_5 (List.replicate 5 .yes) = .clear := by decide
example : check_b15aa76890a7_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_b15aa76890a7_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《洛阳市民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efad10c35a43
原文
第二十六条　民宿经营应当遵守下列规定：
（一）依法取得民宿相关经营证照，公开服务项目和收费标准，诚信守法经营，不得虚假宣传，不得向消费者强行销售商品或者捆绑消费；
（二）按照公安机关有关规定在民宿公共区域安装视频监控设备，确保视频监控设备正常运行；
（三）加强卫生管理，保持环境卫生整洁，公共用品用具一客一换一消毒，一次性用品用具一客一换；直接为顾客服务的人员应当持有效健康证明；
（四）兼营食品销售和餐饮服务的，应当遵守食品安全相关规定，确保食品安全；
（五）如实登记消费者身份相关信息，依法保护消费者个人隐私和信息，不得传播、出售、泄露、删改消费者信息或者监控资料；
（六）遵守法律、法规和村规民约，尊重当地民俗，创建主客共享、文明和谐的旅游环境。
分项义务 · 「民宿经营应当遵守下列规定：」
-/
def check_b15aa76890a7_26 := review .obligation 6
theorem rule_b15aa76890a7_26 (xs : List Item) :
    check_b15aa76890a7_26 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b15aa76890a7_26 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b15aa76890a7_26 (List.replicate 6 .yes) = .clear := by decide
example : check_b15aa76890a7_26 (List.replicate 6 .unknown) = .pending := by decide
example : check_b15aa76890a7_26 (List.replicate 5 .no) = .wrongCount := by decide

/- 《洛阳市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3fc191322
原文
第二条　本市行政区域内的国家机关、社会团体、企业事业单位、其他组织和公民，均适用本条例。
地域和事项 · 「本市行政区域内的国家机关、社会团体、企业事业单位、其他组织和公民，均适用本条例。」
-/
def domain_745bc3093c10_2 : Domain := ⟨"河南省", "洛阳市", "的国家机关、社会团体、企业事业单位、其他组织和公民", false⟩
def check_745bc3093c10_2 := route domain_745bc3093c10_2
theorem rule_745bc3093c10_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_745bc3093c10_2 p c fact other = .included ↔ territory domain_745bc3093c10_2 p c ∧
    fact domain_745bc3093c10_2.subject = .yes ∧ (domain_745bc3093c10_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_745bc3093c10_2 p c fact other
example : check_745bc3093c10_2 "河南省" "洛阳市" (fun _ => .yes) .no = .included := by decide
example : check_745bc3093c10_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_745bc3093c10_2 "河南省" "洛阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
原文
第二十条　公园管理机构应当履行下列职责：
（一）依据公园规划和有关规范进行管理和保护，落实相应的管理、技术、保洁、养护和安保等人员；
（二）建立健全公园管理制度，根据公园实际情况制定公园管理细则和游园须知；
（三）制订突发事件应急预案；
（四）管理公园内服务、公用、管理、文化等设施，保持公园设施和景观良好，做好安全管理、卫生保洁，维持正常游览秩序；
（五）负责植物保护，协助相关单位做好动物保护工作；
（六）管理公园内文化健身娱乐及配套服务等活动；
（七）定期组织公园内各类设施质量评估，并依据评估报告制定维护计划；
（八）制止破坏公园设施、景观的行为，依法要求责任人赔偿；
（九）鼓励、支持并引导公众、志愿者参与公园管理服务活动；
（十）公园主管部门规定的其他职责。
分项义务 · 「公园管理机构应当履行下列职责：」
-/
def check_2c8faa8e105d_20 := review .obligation 10
theorem rule_2c8faa8e105d_20 (xs : List Item) :
    check_2c8faa8e105d_20 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_2c8faa8e105d_20 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_2c8faa8e105d_20 (List.replicate 10 .yes) = .clear := by decide
example : check_2c8faa8e105d_20 (List.replicate 10 .unknown) = .pending := by decide
example : check_2c8faa8e105d_20 (List.replicate 9 .no) = .wrongCount := by decide

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
原文
第三十条　公园内禁止下列行为：
（一）乱丢果皮、纸屑、烟头等废弃物以及随地吐痰、便溺；
（二）损毁花草树木，损坏各类设施、设备；
（三）圈占场地、擅自摆摊设点、张挂广告、兜售物品、散发宣传品；
（四）点燃篝火，露天烧烤食品或者为露天烧烤食品提供场地，宿营，露天焚烧落叶、荒草等产生烟尘污染的物质，焚烧生活垃圾、建筑垃圾；
（五）携犬进入公园，但盲人、肢体重残人士携带导盲犬、扶助犬除外；
（六）燃放烟花爆竹，携带易燃、易爆物品及其他危险品；
（七）打骂吵闹、酗酒滋事，影响他人游园；
（八）其他损害绿化植物、公园设施等妨碍公园安全和影响景观的行为。
分项禁止 · 「公园内禁止下列行为：」
-/
def check_2c8faa8e105d_30 := review .prohibition 8
theorem rule_2c8faa8e105d_30 (xs : List Item) :
    check_2c8faa8e105d_30 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_2c8faa8e105d_30 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_2c8faa8e105d_30 (List.replicate 8 .no) = .clear := by decide
example : check_2c8faa8e105d_30 (List.replicate 8 .unknown) = .pending := by decide
example : check_2c8faa8e105d_30 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文
第二十条　湿地保护范围内禁止下列行为：
（一）设立开发区、产业园区；
（二）开（围）垦湿地、排干自然湿地；
（三）擅自填埋湿地、采砂、采矿、取土；
（四）过度放牧或者滥采野生植物，过度捕捞或者灭绝式捕捞，过度施肥、投药、投饵等污染湿地的种植养殖行为；
（五）焚烧湿地植被；
（六）擅自排放湿地水资源或者永久性截断湿地水系与外围水系的通道；
（七）非法砍伐林木；
（八）投放有毒有害物质，倾倒、堆放、丢弃、抛撒、遗撒固体废物或者排放不符合水污染物排放标准的生活污水、工业废水及其他污染湿地的废水、污水；
（九）破坏野生动物繁殖区和栖息地、鱼类洄游通道，猎捕野生动物；
（十）擅自引进、释放或者丢弃外来物种；
（十一）移动、掩埋、损毁湿地保护设施；
（十二）擅自建造建筑物、构筑物；
（十三）其他破坏湿地及其生态功能的行为。
分项禁止 · 「湿地保护范围内禁止下列行为：」
-/
def check_feaebb307d06_20 := review .prohibition 13
theorem rule_feaebb307d06_20 (xs : List Item) :
    check_feaebb307d06_20 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_feaebb307d06_20 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_feaebb307d06_20 (List.replicate 13 .no) = .clear := by decide
example : check_feaebb307d06_20 (List.replicate 13 .unknown) = .pending := by decide
example : check_feaebb307d06_20 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文
第二条　本市行政区域内燃气规划建设与应急保障、燃气经营与服务、燃气使用、燃气安全管理与监督、燃气安全事故预防与处理等相关管理与服务活动，适用本条例。
地域和事项 · 「本市行政区域内燃气规划建设与应急保障、燃气经营与服务、燃气使用、燃气安全管理与监督、燃气安全事故预防与处理等相关管理与服务活动，适用本条例。」
-/
def domain_615ac503356b_2 : Domain := ⟨"河南省", "洛阳市", "燃气规划建设与应急保障、燃气经营与服务、燃气使用、燃气安全管理与监督、燃气安全事故预防与处理等相关管理与服务活动", false⟩
def check_615ac503356b_2 := route domain_615ac503356b_2
theorem rule_615ac503356b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_615ac503356b_2 p c fact other = .included ↔ territory domain_615ac503356b_2 p c ∧
    fact domain_615ac503356b_2.subject = .yes ∧ (domain_615ac503356b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_615ac503356b_2 p c fact other
example : check_615ac503356b_2 "河南省" "洛阳市" (fun _ => .yes) .no = .included := by decide
example : check_615ac503356b_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_615ac503356b_2 "河南省" "洛阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文
第十六条　燃气经营企业应当遵守下列规定：
（一）建立并落实企业安全管理制度，确保安全投入比例不低于国家规定标准；
（二）按照国家燃气服务标准提供服务；
（三）供应的燃气符合国家气质标准；
（四）定期向燃气管理部门报送燃气种类、气质成分和其他统计数据；
（五）燃气价格和服务项目的收费应当符合价格管理部门有关规定，并公示其收费标准；
（六）优先保障居民生活用气。
分项义务 · 「燃气经营企业应当遵守下列规定：」
-/
def check_615ac503356b_16 := review .obligation 6
theorem rule_615ac503356b_16 (xs : List Item) :
    check_615ac503356b_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_615ac503356b_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_615ac503356b_16 (List.replicate 6 .yes) = .clear := by decide
example : check_615ac503356b_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_615ac503356b_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文
第十九条　瓶装燃气经营企业应当遵守下列规定：
（一）建立气瓶管理台账制度；
（二）不得为不合格、超过检验期限、初次使用或者重新检验后使用未抽取真空的气瓶充装燃气，不得改变气瓶规定的充装介质；
（三）充装重量符合国家标准，实行残液计量和退还制度；
（四）不得用储罐、槽车直接向气瓶充装燃气或者用气瓶相互倒装燃气；
（五）不得违规排放燃气或者倾倒残液；
（六）不得向本企业以外的供应站点提供燃气；
（七）负责气瓶的维护、保养，并按照有关规定将气瓶送检验机构进行检验，经检验不合格的，应当由气瓶检验机构予以报废销毁；
（八）对送气服务的人员和车辆进行管理，并承担相应责任；
（九）不得超过瓶装燃气供应站点等级规定的容积存放燃气。
鼓励瓶装燃气企业采用物联网新技术、新手段，逐步实现气瓶信息化跟踪管理和实名登记。
分项义务 · 「瓶装燃气经营企业应当遵守下列规定：」
-/
def check_615ac503356b_19 := review .obligation 9
theorem rule_615ac503356b_19 (xs : List Item) :
    check_615ac503356b_19 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_615ac503356b_19 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_615ac503356b_19 (List.replicate 9 .yes) = .clear := by decide
example : check_615ac503356b_19 (List.replicate 9 .unknown) = .pending := by decide
example : check_615ac503356b_19 (List.replicate 8 .no) = .wrongCount := by decide

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文
第二十条　汽车加气经营企业应当遵守下列规定：
（一）对汽车加气前，主动提示驾驶员将加气车辆熄火并在车旁监护，乘客离车到安全区域等候；
（二）加气前检查汽车储气瓶、车载储气瓶组及装置状况；
（三）不得向无压力容器使用证、与使用证登记信息不一致的汽车储气瓶和车载储气瓶组加气；
（四）不得向汽车储气瓶和车载储气瓶组以外的其他气瓶或者装置加气；
（五）不得在有燃气泄漏、燃气压力异常、附近发生火灾、雷击天气等不安全情况下进行加气或者卸气作业；
（六）车载储气瓶组和拖车应当在划定区域内停放，站内车载储气瓶组总容量不得超过核定容量。
分项义务 · 「汽车加气经营企业应当遵守下列规定：」
-/
def check_615ac503356b_20 := review .obligation 6
theorem rule_615ac503356b_20 (xs : List Item) :
    check_615ac503356b_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_615ac503356b_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_615ac503356b_20 (List.replicate 6 .yes) = .clear := by decide
example : check_615ac503356b_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_615ac503356b_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《洛阳市社会团体登记管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846bc6805d7
原文
第十二条　登记管理机关履行下列职责：
（一）国务院《社会团体登记管理条例》第二十七条规定的职责；
（二）可协助业务主管单位和有关部门对社会团体的人事、财务、员工社会保障等工作进行检查；
（三）为社会团体提供政策解答和服务。
分项义务 · 「登记管理机关履行下列职责：」
-/
def check_9c37f08165b3_12 := review .obligation 3
theorem rule_9c37f08165b3_12 (xs : List Item) :
    check_9c37f08165b3_12 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_9c37f08165b3_12 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_9c37f08165b3_12 (List.replicate 3 .yes) = .clear := by decide
example : check_9c37f08165b3_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_9c37f08165b3_12 (List.replicate 2 .no) = .wrongCount := by decide

/- 《洛阳市社会团体登记管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846bc6805d7
原文
第十三条　业务主管单位履行下列职责：
（一）国务院《社会团体登记管理条例》第二十八条第一款规定的职责；
（二）对社会团体人事和劳动工资进行监督；
（三）对社会团体的财务活动、接受资助和兴办经济实体进行监督；
（四）负责社会团体对外交流等重大活动的审定。
业务主管单位履行前款规定的职责，不得向社会团体收取费用。
分项义务 · 「业务主管单位履行下列职责：」
-/
def check_9c37f08165b3_13 := review .obligation 4
theorem rule_9c37f08165b3_13 (xs : List Item) :
    check_9c37f08165b3_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_9c37f08165b3_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_9c37f08165b3_13 (List.replicate 4 .yes) = .clear := by decide
example : check_9c37f08165b3_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_9c37f08165b3_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《洛阳市社会团体登记管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846bc6805d7
原文
第十五条　社会团体有下列行为之一的，为年度检查不合格：
（一）一年中未开展任何业务活动的；
（二）违反章程规定开展活动的；
（三）违反财务管理规定的；
（四）违反规定收取会费的；
（五）无固定办公场所一年以上的；
（六）应办理而未办理变更和备案登记手续的；
（七）无特殊情况，未在规定时限内年检的；
（八）年检中弄虚作假的；
（九）违反其他有关法律、法规、规章规定的。
年度检查不合格的社会团体，由登记管理机关责令其限期整改。整改后仍不合格的，按照有关规定处理。
列举情形之一 · 「社会团体有下列行为之一的，为年度检查不合格：」
-/
def check_9c37f08165b3_15 := review .alternative 9
theorem rule_9c37f08165b3_15 (xs : List Item) :
    check_9c37f08165b3_15 xs = .matched ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 9 xs
example : check_9c37f08165b3_15 (.yes :: List.replicate 8 .unknown) = .matched := by decide
example : check_9c37f08165b3_15 (List.replicate 9 .no) = .clear := by decide
example : check_9c37f08165b3_15 (List.replicate 9 .unknown) = .pending := by decide
example : check_9c37f08165b3_15 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文
第二条　在本市行政区域内从事科学研究、技术创新、科技成果转化、科学技术普及以及相关的服务和管理活动，适用本条例。
地域和事项 · 「在本市行政区域内从事科学研究、技术创新、科技成果转化、科学技术普及以及相关的服务和管理活动，适用本条例。」
-/
def domain_9bd25fc7e989_2 : Domain := ⟨"河南省", "洛阳市", "从事科学研究、技术创新、科技成果转化、科学技术普及以及相关的服务和管理活动", false⟩
def check_9bd25fc7e989_2 := route domain_9bd25fc7e989_2
theorem rule_9bd25fc7e989_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9bd25fc7e989_2 p c fact other = .included ↔ territory domain_9bd25fc7e989_2 p c ∧
    fact domain_9bd25fc7e989_2.subject = .yes ∧ (domain_9bd25fc7e989_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9bd25fc7e989_2 p c fact other
example : check_9bd25fc7e989_2 "河南省" "洛阳市" (fun _ => .yes) .no = .included := by decide
example : check_9bd25fc7e989_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9bd25fc7e989_2 "河南省" "洛阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文
第二条　本市行政区域内的节约用水及其管理活动，适用本条例。
地域和事项 · 「本市行政区域内的节约用水及其管理活动，适用本条例。」
-/
def domain_e0e9044255aa_2 : Domain := ⟨"河南省", "洛阳市", "的节约用水及其管理活动", false⟩
def check_e0e9044255aa_2 := route domain_e0e9044255aa_2
theorem rule_e0e9044255aa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e0e9044255aa_2 p c fact other = .included ↔ territory domain_e0e9044255aa_2 p c ∧
    fact domain_e0e9044255aa_2.subject = .yes ∧ (domain_e0e9044255aa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e0e9044255aa_2 p c fact other
example : check_e0e9044255aa_2 "河南省" "洛阳市" (fun _ => .yes) .no = .included := by decide
example : check_e0e9044255aa_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e0e9044255aa_2 "河南省" "洛阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文
第二十七条　机动车驾驶人使用远光灯应当遵守下列规定：
（一）在有路灯照明的路段不得使用远光灯；
（二）通过有交通信号灯的路口时不得使用远光灯；
（三）会车时，不得使用远光灯；
（四）超车时，应当交替使用远近光灯；
（五）在没有中心隔离设施或者没有中心线的窄桥、窄路与非机动车会车时，不得使用远光灯。
分项义务 · 「机动车驾驶人使用远光灯应当遵守下列规定：」
-/
def check_1a070ede4f66_27 := review .obligation 5
theorem rule_1a070ede4f66_27 (xs : List Item) :
    check_1a070ede4f66_27 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1a070ede4f66_27 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1a070ede4f66_27 (List.replicate 5 .yes) = .clear := by decide
example : check_1a070ede4f66_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_1a070ede4f66_27 (List.replicate 4 .no) = .wrongCount := by decide

/- 《洛阳市陆浑水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e3f837b6754
原文
第六条　河南省陆浑水库管理机构负责水库的日常管理工作，履行下列职责：
（一）宣传贯彻水库水质保护有关法律、法规；
（二）参与水库饮用水水源保护区内建设项目的审核工作；
（三）对其管理范围内的水库进行日常巡查管理；
（四）负责清理库床淤积物，打捞和处置垃圾、树枝、杂草等漂浮物；
（五）协助市、县人民政府及有关部门依法保护饮用水水源。
分项义务 · 「河南省陆浑水库管理机构负责水库的日常管理工作，履行下列职责：」
-/
def check_3cf0aa85e823_6 := review .obligation 5
theorem rule_3cf0aa85e823_6 (xs : List Item) :
    check_3cf0aa85e823_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3cf0aa85e823_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3cf0aa85e823_6 (List.replicate 5 .yes) = .clear := by decide
example : check_3cf0aa85e823_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_3cf0aa85e823_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《洛阳市陆浑水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e3f837b6754
原文
第十四条　陆浑水库饮用水水源二级保护区内禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）设置装卸垃圾、危险化学品、煤炭、矿砂、水泥、粪便、油渍和有毒物品的码头；
（四）向水体倾倒垃圾、工业废弃物等有毒有害物质；
（五）网箱养殖以及畜禽养殖；
（六）经营有污染物排放的餐饮、住宿和娱乐场所；
（七）未采取防护措施从事旅游活动；
（八）法律、法规禁止的其他行为。
已建成的排放污染物的建设项目，由嵩县人民政府责令限期拆除或者关闭，并进行生态修复。
分项禁止 · 「陆浑水库饮用水水源二级保护区内禁止下列行为：」
-/
def check_3cf0aa85e823_14 := review .prohibition 8
theorem rule_3cf0aa85e823_14 (xs : List Item) :
    check_3cf0aa85e823_14 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_3cf0aa85e823_14 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_3cf0aa85e823_14 (List.replicate 8 .no) = .clear := by decide
example : check_3cf0aa85e823_14 (List.replicate 8 .unknown) = .pending := by decide
example : check_3cf0aa85e823_14 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《洛阳市陆浑水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e3f837b6754
原文
第十五条　陆浑水库饮用水水源一级保护区内，除二级保护区禁止的行为以外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）设置与供水设施和保护水源无关的码头；
（三）与水库管理和保护水源无关的船舶进入；
（四）从事游泳、垂钓、餐饮、住宿、旅游以及其他水上体育、娱乐等可能污染水体的活动；
（五）法律、法规禁止的其他行为。
已建成的与供水设施和保护水源无关的建设项目，由嵩县人民政府责令限期拆除或者关闭，并进行生态修复。
分项禁止 · 「陆浑水库饮用水水源一级保护区内，除二级保护区禁止的行为以外，还禁止下列行为：」
-/
def check_3cf0aa85e823_15 := review .prohibition 5
theorem rule_3cf0aa85e823_15 (xs : List Item) :
    check_3cf0aa85e823_15 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_3cf0aa85e823_15 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_3cf0aa85e823_15 (List.replicate 5 .no) = .clear := by decide
example : check_3cf0aa85e823_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_3cf0aa85e823_15 (List.replicate 4 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
