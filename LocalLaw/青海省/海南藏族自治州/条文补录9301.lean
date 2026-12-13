import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《海南藏族自治州城镇集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c
原文节选
第二十九条（节选）　城镇供热设施的维护管理责任按下列规定划分：（一）热源厂区规划红线至住宅小区建筑区划红线之间的供热设施，由供热单位负责；（二）住宅小区建筑区划红线至住宅热用户入户阀门（含入户阀门）之间的供热设施，保修期内由建设单位负责，保修期外除移交供热单位管理的，由供热设施所有权人负责；（三）住宅热用户入户阀门以内的供热设施由热用户负责。
按项核对办理规定
-/
def check_9c863a61df97_29 : Rule :=
  ⟨"城镇供热设施的维护管理责任按下列规定划分：", .standard, ["热源厂区规划红线至住宅小区建筑区划红线之间的供热设施，由供热单位负责", "住宅小区建筑区划红线至住宅热用户入户阀门（含入户阀门）之间的供热设施，保修期内由建设单位负责，保修期外除移交供热单位管理的，由供热设施所有权人负责", "住宅热用户入户阀门以内的供热设施由热用户负责"]⟩
theorem rule_9c863a61df97_29 (i : Nat) (e : Evidence) :
    review check_9c863a61df97_29 i e = positive check_9c863a61df97_29.mode ↔
    e.scope check_9c863a61df97_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9c863a61df97_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9c863a61df97_29 i e
example : tests check_9c863a61df97_29 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
