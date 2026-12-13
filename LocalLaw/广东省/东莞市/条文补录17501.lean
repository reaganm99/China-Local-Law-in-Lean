import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文节选
第十七条（节选）　公民和餐饮经营者应当践行健康文明餐饮理念，自觉遵守以下文明行为规范：（一）革除滥食野生动物的陋习，遵守禁止食用野生动物的规定；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c6ed0a405891_17 : Rule :=
  ⟨"公民和餐饮经营者应当践行健康文明餐饮理念，自觉遵守以下文明行为规范", .includeItem, ["革除滥食野生动物的陋习，遵守禁止食用野生动物的规定"]⟩
theorem rule_c6ed0a405891_17 (e : Evidence) :
    review check_c6ed0a405891_17 1 e = positive check_c6ed0a405891_17.mode ↔
    e.scope check_c6ed0a405891_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c6ed0a405891_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c6ed0a405891_17 1 e
set_option maxRecDepth 4096 in
example : tests check_c6ed0a405891_17 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c6ed0a405891_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文节选
第三十六条（节选）　全社会应当营造关心关爱残疾人的良好氛围，做好以下促进工作：（一）发扬人道主义精神，理解、尊重、关心、帮助残疾人；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c6ed0a405891_36 : Rule :=
  ⟨"全社会应当营造关心关爱残疾人的良好氛围，做好以下促进工作", .duty, ["发扬人道主义精神，理解、尊重、关心、帮助残疾人"]⟩
theorem rule_c6ed0a405891_36 (e : Evidence) :
    review check_c6ed0a405891_36 1 e = positive check_c6ed0a405891_36.mode ↔
    e.scope check_c6ed0a405891_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c6ed0a405891_36 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c6ed0a405891_36 1 e
set_option maxRecDepth 4096 in
example : tests check_c6ed0a405891_36 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c6ed0a405891_36 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文节选
第二十三条（节选）　在饮用水源二级保护区内禁止建设下列项目：（一）新建、改建、扩建排放含有持久性有机污染物和含汞、镉、铅、砷、铬等污染物的项目；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9e981f3d65a4_23 : Rule :=
  ⟨"在饮用水源二级保护区内禁止建设下列项目", .ban, ["新建、改建、扩建排放含有持久性有机污染物和含汞、镉、铅、砷、铬等污染物的项目"]⟩
theorem rule_9e981f3d65a4_23 (e : Evidence) :
    review check_9e981f3d65a4_23 1 e = positive check_9e981f3d65a4_23.mode ↔
    e.scope check_9e981f3d65a4_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9e981f3d65a4_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9e981f3d65a4_23 1 e
set_option maxRecDepth 4096 in
example : tests check_9e981f3d65a4_23 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9e981f3d65a4_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
