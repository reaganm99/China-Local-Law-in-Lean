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

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文
第二条　本条例适用于本州行政区域内生态环境保护与修复及其监督管理工作。
地域和事项 · 「本条例适用于本州行政区域内生态环境保护与修复及其监督管理工作。」
-/
def domain_5f7d6001e15f_2 : Domain := ⟨"青海省", "海北藏族自治州", "生态环境保护与修复及其监督管理工作", false⟩
def check_5f7d6001e15f_2 := route domain_5f7d6001e15f_2
theorem rule_5f7d6001e15f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5f7d6001e15f_2 p c fact other = .included ↔ territory domain_5f7d6001e15f_2 p c ∧
    fact domain_5f7d6001e15f_2.subject = .yes ∧ (domain_5f7d6001e15f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5f7d6001e15f_2 p c fact other
example : check_5f7d6001e15f_2 "青海省" "海北藏族自治州" (fun _ => .yes) .no = .included := by decide
example : check_5f7d6001e15f_2 "青海省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5f7d6001e15f_2 "青海省" "海北藏族自治州" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海北藏族自治州社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099
原文
第二条　本条例适用于本州行政区域内社会治理及其监督活动。
本条例所称社会治理，是指运用自治、法治、德治相结合的方式开展的社会治安防控、公共安全保障、矛盾纠纷化解等活动。
地域和事项 · 「本条例适用于本州行政区域内社会治理及其监督活动。」
-/
def domain_70dc30a3bc9b_2 : Domain := ⟨"青海省", "海北藏族自治州", "社会治理及其监督活动", false⟩
def check_70dc30a3bc9b_2 := route domain_70dc30a3bc9b_2
theorem rule_70dc30a3bc9b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_70dc30a3bc9b_2 p c fact other = .included ↔ territory domain_70dc30a3bc9b_2 p c ∧
    fact domain_70dc30a3bc9b_2.subject = .yes ∧ (domain_70dc30a3bc9b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_70dc30a3bc9b_2 p c fact other
example : check_70dc30a3bc9b_2 "青海省" "海北藏族自治州" (fun _ => .yes) .no = .included := by decide
example : check_70dc30a3bc9b_2 "青海省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_70dc30a3bc9b_2 "青海省" "海北藏族自治州" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
