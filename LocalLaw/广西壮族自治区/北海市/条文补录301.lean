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

/- 《北海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301912ae62b483a7f
原文
第二十一条　重点管理区内，携带犬只出户的，应当遵守下列规定：
（一）由完全民事行为能力人使用长度不超过1.5米的系犬绳（链）牵领犬只；
（二）在公安机关公布的遛犬区域和时间段内遛犬；
（三）为犬只佩戴犬只标识牌；
（四）避让他人，防止犬只攻击行为；
（五）携犬进入电梯、楼梯等狭窄空间或者人员密集场所的，应当收紧系犬绳（链）并为犬只佩戴嘴套，或者将犬只装入犬笼（袋）；
（六）携犬乘坐出租汽车的，应当征得驾驶人及同乘人员同意，并为犬只佩戴嘴套或者将犬只装入犬笼（袋）；
（七）及时清除犬只排泄物；
（八）法律、法规规定的其他行为。
一般管理区内饲养的烈性犬和大型犬，不得进入重点管理区。确因疾病需要到重点管理区诊疗的，养犬人应当为犬只佩戴嘴套并系犬绳（链）或者装入犬笼（袋）。
分项义务 · 「重点管理区内，携带犬只出户的，应当遵守下列规定：」
-/
def check_87a1d7fc743c_21 := review .obligation 8
theorem rule_87a1d7fc743c_21 (xs : List Item) :
    check_87a1d7fc743c_21 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_87a1d7fc743c_21 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_87a1d7fc743c_21 (List.replicate 8 .yes) = .clear := by decide
example : check_87a1d7fc743c_21 (List.replicate 8 .unknown) = .pending := by decide
example : check_87a1d7fc743c_21 (List.replicate 7 .no) = .wrongCount := by decide

/- 《北海市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde4baef3110c
原文
第二条　本市行政区域内农贸市场的规划建设、经营规范和监督管理等活动，适用本条例。
地域和事项 · 「本市行政区域内农贸市场的规划建设、经营规范和监督管理等活动，适用本条例。」
-/
def domain_1ceda34ac6d6_2 : Domain := ⟨"广西壮族自治区", "北海市", "农贸市场的规划建设、经营规范和监督管理等活动", false⟩
def check_1ceda34ac6d6_2 := route domain_1ceda34ac6d6_2
theorem rule_1ceda34ac6d6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1ceda34ac6d6_2 p c fact other = .included ↔ territory domain_1ceda34ac6d6_2 p c ∧
    fact domain_1ceda34ac6d6_2.subject = .yes ∧ (domain_1ceda34ac6d6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1ceda34ac6d6_2 p c fact other
example : check_1ceda34ac6d6_2 "广西壮族自治区" "北海市" (fun _ => .yes) .no = .included := by decide
example : check_1ceda34ac6d6_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1ceda34ac6d6_2 "广西壮族自治区" "北海市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文
第十二条　市容和环境卫生责任人应当履行下列义务：
（一）保持责任区市容整洁，无违反规定停车、设摊、搭建、张贴、涂写、刻画、吊挂、堆放物品等行为；
（二）保持责任区环境卫生整洁，无暴露垃圾、粪便、污水和引发病媒生物孳生的其他污染源；
（三）按照规定设置环境卫生设施，保持其整洁、完好；
（四）法律、法规规定的其他责任。
分项义务 · 「市容和环境卫生责任人应当履行下列义务：」
-/
def check_1a2c3b94b74e_12 := review .obligation 4
theorem rule_1a2c3b94b74e_12 (xs : List Item) :
    check_1a2c3b94b74e_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1a2c3b94b74e_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1a2c3b94b74e_12 (List.replicate 4 .yes) = .clear := by decide
example : check_1a2c3b94b74e_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_1a2c3b94b74e_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《北海市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20
原文
第十九条　任何单位和个人都不得擅自砍伐城市内的树木。
有下列情形之一，确需砍伐树木的，应当向行政审批部门申请，依照相关规定执行：
（一）已经死亡的；
（二）发生检疫性病虫害或者其他严重病虫害的；
（三）因城市建设需要无法保留且无移植价值的；
（四）法律、行政法规规定的其他情形。
经批准砍伐的，申请人应当按照国家、自治区有关规定补植相应的树木或者采取其他补救措施。
列举情形之一 · 「有下列情形之一，确需砍伐树木的，应当向行政审批部门申请，依照相关规定执行：」
-/
def check_5beb8b9688e2_19 := review .alternative 4
theorem rule_5beb8b9688e2_19 (xs : List Item) :
    check_5beb8b9688e2_19 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_5beb8b9688e2_19 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_5beb8b9688e2_19 (List.replicate 4 .no) = .clear := by decide
example : check_5beb8b9688e2_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_5beb8b9688e2_19 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《北海市民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894907a71a449e
原文
第三条　本市行政区域内民宿的开办经营、监督管理和发展促进，适用本条例。
地域和事项 · 「本市行政区域内民宿的开办经营、监督管理和发展促进，适用本条例。」
-/
def domain_81b656b923e3_3 : Domain := ⟨"广西壮族自治区", "北海市", "民宿的开办经营、监督管理和发展促进", false⟩
def check_81b656b923e3_3 := route domain_81b656b923e3_3
theorem rule_81b656b923e3_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_81b656b923e3_3 p c fact other = .included ↔ territory domain_81b656b923e3_3 p c ∧
    fact domain_81b656b923e3_3.subject = .yes ∧ (domain_81b656b923e3_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_81b656b923e3_3 p c fact other
example : check_81b656b923e3_3 "广西壮族自治区" "北海市" (fun _ => .yes) .no = .included := by decide
example : check_81b656b923e3_3 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_81b656b923e3_3 "广西壮族自治区" "北海市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北海市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f33a08d0079
原文
第二条　本市行政区域内海丝史迹的保护、利用和管理，适用本条例。
本条例所称海丝史迹，是指历史上反映北海与海上丝绸之路相关联的，具有历史、艺术、科学价值的遗迹、遗址。
地域和事项 · 「本市行政区域内海丝史迹的保护、利用和管理，适用本条例。」
-/
def domain_cdb6d0aa831b_2 : Domain := ⟨"广西壮族自治区", "北海市", "海丝史迹的保护、利用和管理", false⟩
def check_cdb6d0aa831b_2 := route domain_cdb6d0aa831b_2
theorem rule_cdb6d0aa831b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cdb6d0aa831b_2 p c fact other = .included ↔ territory domain_cdb6d0aa831b_2 p c ∧
    fact domain_cdb6d0aa831b_2.subject = .yes ∧ (domain_cdb6d0aa831b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cdb6d0aa831b_2 p c fact other
example : check_cdb6d0aa831b_2 "广西壮族自治区" "北海市" (fun _ => .yes) .no = .included := by decide
example : check_cdb6d0aa831b_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cdb6d0aa831b_2 "广西壮族自治区" "北海市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北海市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cae4f8513ac6
原文
第二条　本市行政区域内网格化服务管理及其相关活动，适用本条例。
本条例所称网格，是指在本市所辖城乡社区、行政村及其他特定空间区划之内划分的基层综合服务管理单元。
本条例所称网格化服务管理，是指基层社会治理以网格为载体，整合各方面力量，综合运用信息化、数字化、智能化等手段，在网格内提供社会服务和进行社会管理的活动。
地域和事项 · 「本市行政区域内网格化服务管理及其相关活动，适用本条例。」
-/
def domain_bd1c3c02e585_2 : Domain := ⟨"广西壮族自治区", "北海市", "网格化服务管理及其相关活动", false⟩
def check_bd1c3c02e585_2 := route domain_bd1c3c02e585_2
theorem rule_bd1c3c02e585_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bd1c3c02e585_2 p c fact other = .included ↔ territory domain_bd1c3c02e585_2 p c ∧
    fact domain_bd1c3c02e585_2.subject = .yes ∧ (domain_bd1c3c02e585_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bd1c3c02e585_2 p c fact other
example : check_bd1c3c02e585_2 "广西壮族自治区" "北海市" (fun _ => .yes) .no = .included := by decide
example : check_bd1c3c02e585_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bd1c3c02e585_2 "广西壮族自治区" "北海市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北海市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cae4f8513ac6
原文
第十九条　网格化服务管理联动部门办理网格化服务管理事项时应当遵守下列规定：
（一）及时联系提出诉求的单位和个人，了解具体诉求情况；
（二）及时办理网格化服务管理事项，确需延长办理时限或者受客观因素制约暂时无法解决的，应当说明理由，做好解释工作；
（三）在规定时限内向提出诉求的单位、个人和网格化服务管理机构反馈办理情况。
分项义务 · 「网格化服务管理联动部门办理网格化服务管理事项时应当遵守下列规定：」
-/
def check_bd1c3c02e585_19 := review .obligation 3
theorem rule_bd1c3c02e585_19 (xs : List Item) :
    check_bd1c3c02e585_19 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_bd1c3c02e585_19 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_bd1c3c02e585_19 (List.replicate 3 .yes) = .clear := by decide
example : check_bd1c3c02e585_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_bd1c3c02e585_19 (List.replicate 2 .no) = .wrongCount := by decide

/- 《北海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187fa54459f2aa9
原文
第二条　本市行政区域内非物质文化遗产的保护和传承，适用本条例。
地域和事项 · 「本市行政区域内非物质文化遗产的保护和传承，适用本条例。」
-/
def domain_167d3175d0d2_2 : Domain := ⟨"广西壮族自治区", "北海市", "非物质文化遗产的保护和传承", false⟩
def check_167d3175d0d2_2 := route domain_167d3175d0d2_2
theorem rule_167d3175d0d2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_167d3175d0d2_2 p c fact other = .included ↔ territory domain_167d3175d0d2_2 p c ∧
    fact domain_167d3175d0d2_2.subject = .yes ∧ (domain_167d3175d0d2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_167d3175d0d2_2 p c fact other
example : check_167d3175d0d2_2 "广西壮族自治区" "北海市" (fun _ => .yes) .no = .included := by decide
example : check_167d3175d0d2_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_167d3175d0d2_2 "广西壮族自治区" "北海市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
