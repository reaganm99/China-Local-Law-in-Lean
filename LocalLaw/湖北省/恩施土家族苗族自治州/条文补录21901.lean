import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《恩施土家族苗族自治州硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e00fcd44961
原文节选
第九条（节选）　州、县（市）人民政府应当组织相关部门对硒资源状况进行调查：（一）自然资源主管部门负责勘查硒矿床、硒矿点和硒矿化点；
原列首项的适用要件与按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8aceb647e993_9 : Rule :=
  ⟨"州、县（市）人民政府应当组织相关部门对硒资源状况进行调查", .duty, ["自然资源主管部门负责勘查硒矿床、硒矿点和硒矿化点"]⟩
theorem rule_8aceb647e993_9 (e : Evidence) :
    review check_8aceb647e993_9 1 e = positive check_8aceb647e993_9.mode ↔
    e.scope check_8aceb647e993_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8aceb647e993_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8aceb647e993_9 1 e
set_option maxRecDepth 4096 in
example : tests check_8aceb647e993_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8aceb647e993_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
