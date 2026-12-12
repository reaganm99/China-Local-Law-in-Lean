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

/- 《儋州市东坡文化资源保护利用规定》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019763050d6200cb
原文
第二条　本市行政区域内东坡文化资源的保护、挖掘、传承、利用等活动，适用本规定。
地域和事项 · 「本市行政区域内东坡文化资源的保护、挖掘、传承、利用等活动，适用本规定。」
-/
def domain_8065ca860bdc_2 : Domain := ⟨"海南省", "儋州市", "东坡文化资源的保护、挖掘、传承、利用等活动", false⟩
def check_8065ca860bdc_2 := route domain_8065ca860bdc_2
theorem rule_8065ca860bdc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8065ca860bdc_2 p c fact other = .included ↔ territory domain_8065ca860bdc_2 p c ∧
    fact domain_8065ca860bdc_2.subject = .yes ∧ (domain_8065ca860bdc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8065ca860bdc_2 p c fact other
example : check_8065ca860bdc_2 "海南省" "儋州市" (fun _ => .yes) .no = .included := by decide
example : check_8065ca860bdc_2 "海南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8065ca860bdc_2 "海南省" "儋州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《儋州市矿山生态修复规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e1de4d73fb2
原文
第二条　本规定适用于本市行政区域内的矿山生态修复及其监督管理活动。
本规定所称矿山生态修复是指对因矿产资源开发利用造成生态环境破坏，采取水土保持、生态复绿、复垦利用等方式进行的治理修复活动。
地域和事项 · 「本规定适用于本市行政区域内的矿山生态修复及其监督管理活动。」
-/
def domain_8287cffa24ff_2 : Domain := ⟨"海南省", "儋州市", "的矿山生态修复及其监督管理活动", false⟩
def check_8287cffa24ff_2 := route domain_8287cffa24ff_2
theorem rule_8287cffa24ff_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8287cffa24ff_2 p c fact other = .included ↔ territory domain_8287cffa24ff_2 p c ∧
    fact domain_8287cffa24ff_2.subject = .yes ∧ (domain_8287cffa24ff_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8287cffa24ff_2 p c fact other
example : check_8287cffa24ff_2 "海南省" "儋州市" (fun _ => .yes) .no = .included := by decide
example : check_8287cffa24ff_2 "海南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8287cffa24ff_2 "海南省" "儋州市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
