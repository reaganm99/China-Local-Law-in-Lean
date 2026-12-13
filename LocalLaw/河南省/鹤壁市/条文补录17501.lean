import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《鹤壁市民营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a59fc5007fc
原文节选
第十条（节选）　任何单位和个人不得有下列干扰民营企业生产经营、侵害民营企业合法权益的行为：（一）要求民营企业无偿或者以明显不合理的低价提供劳务、无偿占用民营企业财物或者以明显不对等的价格从民营企业取得财物，向民营企业转嫁各种费用等；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ca5b4197d59e_10 : Rule :=
  ⟨"任何单位和个人不得有下列干扰民营企业生产经营、侵害民营企业合法权益的行为", .ban, ["要求民营企业无偿或者以明显不合理的低价提供劳务、无偿占用民营企业财物或者以明显不对等的价格从民营企业取得财物，向民营企业转嫁各种费用等"]⟩
theorem rule_ca5b4197d59e_10 (e : Evidence) :
    review check_ca5b4197d59e_10 1 e = positive check_ca5b4197d59e_10.mode ↔
    e.scope check_ca5b4197d59e_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ca5b4197d59e_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ca5b4197d59e_10 1 e
set_option maxRecDepth 4096 in
example : tests check_ca5b4197d59e_10 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ca5b4197d59e_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
