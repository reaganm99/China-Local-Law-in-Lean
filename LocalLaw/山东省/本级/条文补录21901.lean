import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文节选
第四十条（节选）　任何单位和个人不得实施下列危害供热设施安全的行为：（一）破坏或者擅自改装、拆除供热管网、标志、井盖、阀门和仪表等供热设施；
原列首项的适用要件与按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a01acc47c94e_40 : Rule :=
  ⟨"任何单位和个人不得实施下列危害供热设施安全的行为", .ban, ["破坏或者擅自改装、拆除供热管网、标志、井盖、阀门和仪表等供热设施"]⟩
theorem rule_a01acc47c94e_40 (e : Evidence) :
    review check_a01acc47c94e_40 1 e = positive check_a01acc47c94e_40.mode ↔
    e.scope check_a01acc47c94e_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a01acc47c94e_40 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a01acc47c94e_40 1 e
set_option maxRecDepth 4096 in
example : tests check_a01acc47c94e_40 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a01acc47c94e_40 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文节选
第十七条（节选）　禁止在公路、公路用地范围内从事下列活动：（一）破坏、损坏公路、公路用地和公路附属设施；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2dc39b38b2df_17 : Rule :=
  ⟨"禁止在公路、公路用地范围内从事下列活动", .includeItem, ["破坏、损坏公路、公路用地和公路附属设施"]⟩
theorem rule_2dc39b38b2df_17 (e : Evidence) :
    review check_2dc39b38b2df_17 1 e = positive check_2dc39b38b2df_17.mode ↔
    e.scope check_2dc39b38b2df_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2dc39b38b2df_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2dc39b38b2df_17 1 e
set_option maxRecDepth 4096 in
example : tests check_2dc39b38b2df_17 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2dc39b38b2df_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文节选
第二十八条（节选）　农田水利、田间道路、农田林网等工程设施移交后，应当确定工程设施管护主体：（一）受益范围跨乡（镇）行政区域的工程设施，由县级人民政府确定管护单位；
原列首项的适用要件与按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e93f5c3223c4_28 : Rule :=
  ⟨"农田水利、田间道路、农田林网等工程设施移交后，应当确定工程设施管护主体", .duty, ["受益范围跨乡（镇）行政区域的工程设施，由县级人民政府确定管护单位"]⟩
theorem rule_e93f5c3223c4_28 (e : Evidence) :
    review check_e93f5c3223c4_28 1 e = positive check_e93f5c3223c4_28.mode ↔
    e.scope check_e93f5c3223c4_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e93f5c3223c4_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e93f5c3223c4_28 1 e
set_option maxRecDepth 4096 in
example : tests check_e93f5c3223c4_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e93f5c3223c4_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
