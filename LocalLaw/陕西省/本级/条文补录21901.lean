import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文节选
第三十条（节选）　见义勇为奖励和保护资金、见义勇为基金收益应当用于：（一）见义勇为人员的表彰奖励；
原列首项的适用要件与按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4ca281ff9f8d_30 : Rule :=
  ⟨"见义勇为奖励和保护资金、见义勇为基金收益应当用于", .duty, ["见义勇为人员的表彰奖励"]⟩
theorem rule_4ca281ff9f8d_30 (e : Evidence) :
    review check_4ca281ff9f8d_30 1 e = positive check_4ca281ff9f8d_30.mode ↔
    e.scope check_4ca281ff9f8d_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4ca281ff9f8d_30 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4ca281ff9f8d_30 1 e
set_option maxRecDepth 4096 in
example : tests check_4ca281ff9f8d_30 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4ca281ff9f8d_30 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《陕西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970f7d5d2478
原文节选
第二十八条（节选）　县级以上人民政府应当完善气象灾害监测体系：（一）在气象灾害监测盲区、气象灾害易发区域和气象灾害防御重点区域，增设气象灾害监测站点；
原列首项的适用要件与按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_12e4d23439a2_28 : Rule :=
  ⟨"县级以上人民政府应当完善气象灾害监测体系", .duty, ["在气象灾害监测盲区、气象灾害易发区域和气象灾害防御重点区域，增设气象灾害监测站点"]⟩
theorem rule_12e4d23439a2_28 (e : Evidence) :
    review check_12e4d23439a2_28 1 e = positive check_12e4d23439a2_28.mode ↔
    e.scope check_12e4d23439a2_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_12e4d23439a2_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_12e4d23439a2_28 1 e
set_option maxRecDepth 4096 in
example : tests check_12e4d23439a2_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_12e4d23439a2_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《陕西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1e9563112e5
原文节选
第十九条（节选）　禁止下列破坏和扰乱水工程管理秩序的行为：（一）毁损、破坏水工程及其观测、水文、通讯、输变电、照明、道路等附属设施；
原列首项的适用要件与按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7b5cea3799a4_19 : Rule :=
  ⟨"禁止下列破坏和扰乱水工程管理秩序的行为", .ban, ["毁损、破坏水工程及其观测、水文、通讯、输变电、照明、道路等附属设施"]⟩
theorem rule_7b5cea3799a4_19 (e : Evidence) :
    review check_7b5cea3799a4_19 1 e = positive check_7b5cea3799a4_19.mode ↔
    e.scope check_7b5cea3799a4_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7b5cea3799a4_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7b5cea3799a4_19 1 e
set_option maxRecDepth 4096 in
example : tests check_7b5cea3799a4_19 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7b5cea3799a4_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
