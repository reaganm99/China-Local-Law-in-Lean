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
第十一条（节选）　勤务辅警可以协助人民警察从事下列执法执勤和其他勤务工作：（一）预防、制止违法犯罪活动；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b4cb86695b0f_11 : Rule :=
  ⟨"勤务辅警可以协助人民警察从事下列执法执勤和其他勤务工作", .includeItem, ["预防、制止违法犯罪活动"]⟩
theorem rule_b4cb86695b0f_11 (e : Evidence) :
    review check_b4cb86695b0f_11 1 e = positive check_b4cb86695b0f_11.mode ↔
    e.scope check_b4cb86695b0f_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b4cb86695b0f_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b4cb86695b0f_11 1 e
set_option maxRecDepth 4096 in
example : tests check_b4cb86695b0f_11 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b4cb86695b0f_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第二十三条（节选）　医疗保健机构应当积极推行母乳喂养，并为儿童提供保健服务：（一）提供科学育儿、母乳喂养和合理营养的指导；
原列首项的适用要件与按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_78aeaaba71f9_23 : Rule :=
  ⟨"医疗保健机构应当积极推行母乳喂养，并为儿童提供保健服务", .duty, ["提供科学育儿、母乳喂养和合理营养的指导"]⟩
theorem rule_78aeaaba71f9_23 (e : Evidence) :
    review check_78aeaaba71f9_23 1 e = positive check_78aeaaba71f9_23.mode ↔
    e.scope check_78aeaaba71f9_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_78aeaaba71f9_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_78aeaaba71f9_23 1 e
set_option maxRecDepth 4096 in
example : tests check_78aeaaba71f9_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_78aeaaba71f9_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
