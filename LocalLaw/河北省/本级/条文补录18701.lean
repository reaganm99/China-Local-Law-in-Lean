import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《河北省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63
原文节选
第十八条（节选）　具有下列情形之一的，不得招聘为辅警:（一）本人或者家庭成员参加非法组织、邪教组织或者从事其他危害国家安全活动的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b4cb86695b0f_18 : Rule :=
  ⟨"具有下列情形之一的，不得招聘为辅警:", .includeItem, ["本人或者家庭成员参加非法组织、邪教组织或者从事其他危害国家安全活动的；"]⟩
theorem rule_b4cb86695b0f_18 (e : Evidence) :
    review check_b4cb86695b0f_18 1 e = positive check_b4cb86695b0f_18.mode ↔
    e.scope check_b4cb86695b0f_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b4cb86695b0f_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b4cb86695b0f_18 1 e
set_option maxRecDepth 4096 in
example : tests check_b4cb86695b0f_18 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b4cb86695b0f_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第十六条（节选）　生态环境主管部门应当会同自然资源主管部门对下列建设用地地块进行重点监测：（一）曾用于生产、使用、贮存、回收、处置有毒有害物质的；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_81c1a6dd6b79_16 : Rule :=
  ⟨"生态环境主管部门应当会同自然资源主管部门对下列建设用地地块进行重点监测：", .duty, ["曾用于生产、使用、贮存、回收、处置有毒有害物质的；"]⟩
theorem rule_81c1a6dd6b79_16 (e : Evidence) :
    review check_81c1a6dd6b79_16 1 e = positive check_81c1a6dd6b79_16.mode ↔
    e.scope check_81c1a6dd6b79_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_81c1a6dd6b79_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_81c1a6dd6b79_16 1 e
set_option maxRecDepth 4096 in
example : tests check_81c1a6dd6b79_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_81c1a6dd6b79_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
