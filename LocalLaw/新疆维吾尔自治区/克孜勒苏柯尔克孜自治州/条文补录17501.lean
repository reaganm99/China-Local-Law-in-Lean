import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc9b68d54c7e
原文节选
第十七条（节选）　机动车停放者应当遵守下列规定：（一）遵守停车场管理制度，服从管理人员引导，在规定的停车泊位停放车辆；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f50eb2e5cae2_17 : Rule :=
  ⟨"机动车停放者应当遵守下列规定", .duty, ["遵守停车场管理制度，服从管理人员引导，在规定的停车泊位停放车辆"]⟩
theorem rule_f50eb2e5cae2_17 (e : Evidence) :
    review check_f50eb2e5cae2_17 1 e = positive check_f50eb2e5cae2_17.mode ↔
    e.scope check_f50eb2e5cae2_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f50eb2e5cae2_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f50eb2e5cae2_17 1 e
set_option maxRecDepth 4096 in
example : tests check_f50eb2e5cae2_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f50eb2e5cae2_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
