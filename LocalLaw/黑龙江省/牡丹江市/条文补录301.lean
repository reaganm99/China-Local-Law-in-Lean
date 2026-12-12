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

/- 《牡丹江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3fbb34d29a3
原文
第二条　本市行政区域内的住宅物业管理及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内的住宅物业管理及其监督管理活动，适用本条例。」
-/
def domain_e0f78c6b535f_2 : Domain := ⟨"黑龙江省", "牡丹江市", "的住宅物业管理及其监督管理活动", false⟩
def check_e0f78c6b535f_2 := route domain_e0f78c6b535f_2
theorem rule_e0f78c6b535f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e0f78c6b535f_2 p c fact other = .included ↔ territory domain_e0f78c6b535f_2 p c ∧
    fact domain_e0f78c6b535f_2.subject = .yes ∧ (domain_e0f78c6b535f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e0f78c6b535f_2 p c fact other
example : check_e0f78c6b535f_2 "黑龙江省" "牡丹江市" (fun _ => .yes) .no = .included := by decide
example : check_e0f78c6b535f_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e0f78c6b535f_2 "黑龙江省" "牡丹江市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《牡丹江市废弃食用菌菌包污染防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143925d9860d6
原文
第二条　本市行政区域内废弃食用菌菌包污染防治和综合利用，适用本条例。
本条例所称废弃食用菌菌包，是指在食用菌生产活动中产生的丧失原有利用价值或者虽未丧失利用价值但被抛弃或者放弃的由食用菌培养物和外包装组成的固体废物。
地域和事项 · 「本市行政区域内废弃食用菌菌包污染防治和综合利用，适用本条例。」
-/
def domain_afcd06292221_2 : Domain := ⟨"黑龙江省", "牡丹江市", "废弃食用菌菌包污染防治和综合利用", false⟩
def check_afcd06292221_2 := route domain_afcd06292221_2
theorem rule_afcd06292221_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_afcd06292221_2 p c fact other = .included ↔ territory domain_afcd06292221_2 p c ∧
    fact domain_afcd06292221_2.subject = .yes ∧ (domain_afcd06292221_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_afcd06292221_2 p c fact other
example : check_afcd06292221_2 "黑龙江省" "牡丹江市" (fun _ => .yes) .no = .included := by decide
example : check_afcd06292221_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_afcd06292221_2 "黑龙江省" "牡丹江市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《牡丹江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143908c4511f4
原文
第二条　本市行政区域内文明行为促进及其相关工作，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规，坚持社会主义核心价值体系，符合社会主义道德规范，维护公序良俗，引领社会风尚，推动社会文明进步的行为。
地域和事项 · 「本市行政区域内文明行为促进及其相关工作，适用本条例。」
-/
def domain_dddb7f1c173c_2 : Domain := ⟨"黑龙江省", "牡丹江市", "文明行为促进及其相关工作", false⟩
def check_dddb7f1c173c_2 := route domain_dddb7f1c173c_2
theorem rule_dddb7f1c173c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dddb7f1c173c_2 p c fact other = .included ↔ territory domain_dddb7f1c173c_2 p c ∧
    fact domain_dddb7f1c173c_2.subject = .yes ∧ (domain_dddb7f1c173c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dddb7f1c173c_2 p c fact other
example : check_dddb7f1c173c_2 "黑龙江省" "牡丹江市" (fun _ => .yes) .no = .included := by decide
example : check_dddb7f1c173c_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dddb7f1c173c_2 "黑龙江省" "牡丹江市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
