import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文节选
第四十一条（节选）　任何单位和个人不得实施下列危害集中供热设施安全的行为：（一）破坏或者擅自改装、拆除集中供热管网以及管井设施；
原列首项的适用要件与按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e238e6cd1021_41 : Rule :=
  ⟨"任何单位和个人不得实施下列危害集中供热设施安全的行为", .ban, ["破坏或者擅自改装、拆除集中供热管网以及管井设施"]⟩
theorem rule_e238e6cd1021_41 (e : Evidence) :
    review check_e238e6cd1021_41 1 e = positive check_e238e6cd1021_41.mode ↔
    e.scope check_e238e6cd1021_41.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e238e6cd1021_41 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e238e6cd1021_41 1 e
set_option maxRecDepth 4096 in
example : tests check_e238e6cd1021_41 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e238e6cd1021_41 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山西省见义勇为人员保护和奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077786494b
原文节选
第二十八条（节选）　见义勇为基金、见义勇为专项资金的用途:（一）表彰、奖励见义勇为人员;
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bc1593e02c5e_28 : Rule :=
  ⟨"见义勇为基金、见义勇为专项资金的用途", .includeItem, ["表彰、奖励见义勇为人员"]⟩
theorem rule_bc1593e02c5e_28 (e : Evidence) :
    review check_bc1593e02c5e_28 1 e = positive check_bc1593e02c5e_28.mode ↔
    e.scope check_bc1593e02c5e_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bc1593e02c5e_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bc1593e02c5e_28 1 e
set_option maxRecDepth 4096 in
example : tests check_bc1593e02c5e_28 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bc1593e02c5e_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第二十三条（节选）　任何单位和个人不得在风景名胜区内从事下列活动:（一）开山、采石、开矿、挖砂、取土、开荒、修坟立碑等破坏景观、植被、地形地貌的活动;
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3b799e172a21_23 : Rule :=
  ⟨"任何单位和个人不得在风景名胜区内从事下列活动", .includeItem, ["开山、采石、开矿、挖砂、取土、开荒、修坟立碑等破坏景观、植被、地形地貌的活动"]⟩
theorem rule_3b799e172a21_23 (e : Evidence) :
    review check_3b799e172a21_23 1 e = positive check_3b799e172a21_23.mode ↔
    e.scope check_3b799e172a21_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3b799e172a21_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3b799e172a21_23 1 e
set_option maxRecDepth 4096 in
example : tests check_3b799e172a21_23 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3b799e172a21_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
