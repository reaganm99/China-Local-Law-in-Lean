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

/- 《黄南藏族自治州不可降解一次性塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189438497ca3005
原文
第二条　本州行政区域内不可降解一次性塑料制品的污染防治和监督管理等，适用本条例。
地域和事项 · 「本州行政区域内不可降解一次性塑料制品的污染防治和监督管理等，适用本条例。」
-/
def domain_1eb94c265baf_2 : Domain := ⟨"青海省", "黄南藏族自治州", "不可降解一次性塑料制品的污染防治和监督管理等", false⟩
def check_1eb94c265baf_2 := route domain_1eb94c265baf_2
theorem rule_1eb94c265baf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1eb94c265baf_2 p c fact other = .included ↔ territory domain_1eb94c265baf_2 p c ∧
    fact domain_1eb94c265baf_2.subject = .yes ∧ (domain_1eb94c265baf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1eb94c265baf_2 p c fact other
example : check_1eb94c265baf_2 "青海省" "黄南藏族自治州" (fun _ => .yes) .no = .included := by decide
example : check_1eb94c265baf_2 "青海省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1eb94c265baf_2 "青海省" "黄南藏族自治州" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
