import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《荆州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378
原文节选
第二十六条（节选）　从事犬只销售、运输、诊疗、美容、寄养、训练等活动的经营者，应当接受市场监督管理、农业农村等部门的监督检查，并遵守下列规定：（一）建立犬只品种、来源、流向、诊疗记录等台账；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7050ce6b1e91_26 : Rule :=
  ⟨"从事犬只销售、运输、诊疗、美容、寄养、训练等活动的经营者，应当接受市场监督管理、农业农村等部门的监督检查，并遵守下列规定", .duty, ["建立犬只品种、来源、流向、诊疗记录等台账"]⟩
theorem rule_7050ce6b1e91_26 (e : Evidence) :
    review check_7050ce6b1e91_26 1 e = positive check_7050ce6b1e91_26.mode ↔
    e.scope check_7050ce6b1e91_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7050ce6b1e91_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7050ce6b1e91_26 1 e
set_option maxRecDepth 4096 in
example : tests check_7050ce6b1e91_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7050ce6b1e91_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
