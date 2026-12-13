import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《海南省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a7785095a
原文节选
第七条（节选）　集会、游行、示威的申请：(一)举行集会、游行、示威必须有负责人，负责人有2人以上的，应确定1人为主要负责人；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b0ec215c7918_7 : Rule :=
  ⟨"集会、游行、示威的申请", .includeItem, ["举行集会、游行、示威必须有负责人，负责人有2人以上的，应确定1人为主要负责人"]⟩
theorem rule_b0ec215c7918_7 (e : Evidence) :
    review check_b0ec215c7918_7 1 e = positive check_b0ec215c7918_7.mode ↔
    e.scope check_b0ec215c7918_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b0ec215c7918_7 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b0ec215c7918_7 1 e
set_option maxRecDepth 4096 in
example : tests check_b0ec215c7918_7 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b0ec215c7918_7 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第十四条（节选）　凡具有下列条件之一的，应当建立自然保护区：（一）热带雨林、红树林、珊瑚礁、海草床等各种典型的自然生态系统区域，或者已经遭到破坏但经保护能够恢复的同类自然生态系统区域;
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_91fccf5c65b4_14 : Rule :=
  ⟨"凡具有下列条件之一的，应当建立自然保护区", .includeItem, ["热带雨林、红树林、珊瑚礁、海草床等各种典型的自然生态系统区域，或者已经遭到破坏但经保护能够恢复的同类自然生态系统区域"]⟩
theorem rule_91fccf5c65b4_14 (e : Evidence) :
    review check_91fccf5c65b4_14 1 e = positive check_91fccf5c65b4_14.mode ↔
    e.scope check_91fccf5c65b4_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_91fccf5c65b4_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_91fccf5c65b4_14 1 e
set_option maxRecDepth 4096 in
example : tests check_91fccf5c65b4_14 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_91fccf5c65b4_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
