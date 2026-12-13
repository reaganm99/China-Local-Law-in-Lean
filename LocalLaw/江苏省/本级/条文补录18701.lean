import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《江苏省企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c84ec10931
原文节选
第十一条（节选）　引导企业开展下列活动：（一）独自设立或者联合建立企业技术中心、工程技术研究中心、工程中心等研究开发机构；
列举首项与共同条件之按项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7dea78ae7455_11 : Rule :=
  ⟨"引导企业开展下列活动：", .support, ["独自设立或者联合建立企业技术中心、工程技术研究中心、工程中心等研究开发机构；"]⟩
theorem rule_7dea78ae7455_11 (e : Evidence) :
    review check_7dea78ae7455_11 1 e = positive check_7dea78ae7455_11.mode ↔
    e.scope check_7dea78ae7455_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7dea78ae7455_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7dea78ae7455_11 1 e
set_option maxRecDepth 4096 in
example : tests check_7dea78ae7455_11 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7dea78ae7455_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江苏省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128432296029b
原文节选
第九条（节选）　公用企业或者其他依法具有独占地位的经营者，不得实施下列限制竞争的行为：\（一）限定用户、消费者只能购买、使用其附带提供的或者其指定的经营者提供的相关商品，而不得购买、使用其他经营者提供的符合技术标准的同类商品；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_25d9b6c42f86_9 : Rule :=
  ⟨"公用企业或者其他依法具有独占地位的经营者，不得实施下列限制竞争的行为：", .ban, ["限定用户、消费者只能购买、使用其附带提供的或者其指定的经营者提供的相关商品，而不得购买、使用其他经营者提供的符合技术标准的同类商品；"]⟩
theorem rule_25d9b6c42f86_9 (e : Evidence) :
    review check_25d9b6c42f86_9 1 e = positive check_25d9b6c42f86_9.mode ↔
    e.scope check_25d9b6c42f86_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_25d9b6c42f86_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_25d9b6c42f86_9 1 e
set_option maxRecDepth 4096 in
example : tests check_25d9b6c42f86_9 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_25d9b6c42f86_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江苏省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128432296029b
原文节选
第十四条（节选）　投标者和招标者不得实施下列不正当竞争行为：\（一）投标者之间串通，一致抬高或者压低投标报价；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_25d9b6c42f86_14 : Rule :=
  ⟨"投标者和招标者不得实施下列不正当竞争行为：", .ban, ["投标者之间串通，一致抬高或者压低投标报价；"]⟩
theorem rule_25d9b6c42f86_14 (e : Evidence) :
    review check_25d9b6c42f86_14 1 e = positive check_25d9b6c42f86_14.mode ↔
    e.scope check_25d9b6c42f86_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_25d9b6c42f86_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_25d9b6c42f86_14 1 e
set_option maxRecDepth 4096 in
example : tests check_25d9b6c42f86_14 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_25d9b6c42f86_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江苏省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128432296029b
原文节选
第十五条（节选）　经营者在经营活动中不得实施下列行为：\（一）胁迫他人同自己交易；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_25d9b6c42f86_15 : Rule :=
  ⟨"经营者在经营活动中不得实施下列行为：", .ban, ["胁迫他人同自己交易；"]⟩
theorem rule_25d9b6c42f86_15 (e : Evidence) :
    review check_25d9b6c42f86_15 1 e = positive check_25d9b6c42f86_15.mode ↔
    e.scope check_25d9b6c42f86_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_25d9b6c42f86_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_25d9b6c42f86_15 1 e
set_option maxRecDepth 4096 in
example : tests check_25d9b6c42f86_15 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_25d9b6c42f86_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
