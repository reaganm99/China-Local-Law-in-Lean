import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第三十四条（节选）　禁止下列行为：（一）对胎儿进行非医学需要的性别鉴定和非医学需要的选择性别的人工终止妊娠；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a0e9d924ed5c_34 : Rule :=
  ⟨"禁止下列行为", .ban, ["对胎儿进行非医学需要的性别鉴定和非医学需要的选择性别的人工终止妊娠"]⟩
theorem rule_a0e9d924ed5c_34 (e : Evidence) :
    review check_a0e9d924ed5c_34 1 e = positive check_a0e9d924ed5c_34.mode ↔
    e.scope check_a0e9d924ed5c_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a0e9d924ed5c_34 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a0e9d924ed5c_34 1 e
set_option maxRecDepth 4096 in
example : tests check_a0e9d924ed5c_34 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a0e9d924ed5c_34 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
原文节选
第二十五条（节选）　物业服务人应当对下列资料建立档案进行保存：（一）业主共有部分经营管理档案；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e2279b50fbf3_25 : Rule :=
  ⟨"物业服务人应当对下列资料建立档案进行保存", .duty, ["业主共有部分经营管理档案"]⟩
theorem rule_e2279b50fbf3_25 (e : Evidence) :
    review check_e2279b50fbf3_25 1 e = positive check_e2279b50fbf3_25.mode ↔
    e.scope check_e2279b50fbf3_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e2279b50fbf3_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e2279b50fbf3_25 1 e
set_option maxRecDepth 4096 in
example : tests check_e2279b50fbf3_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e2279b50fbf3_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
