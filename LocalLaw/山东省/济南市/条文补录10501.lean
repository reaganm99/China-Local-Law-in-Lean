import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《济南市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1666f8c8321ca
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_d69e5555fb81_26 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已规定法律责任的", "适用其规定", none⟩
theorem rule_d69e5555fb81_26 (e : Evidence) (action : String) :
    (review check_d69e5555fb81_26 e = .refer check_d69e5555fb81_26.referral ↔
      ready check_d69e5555fb81_26 e ∧ e.provision check_d69e5555fb81_26.sources check_d69e5555fb81_26.criterion = .yes) ∧
    (review check_d69e5555fb81_26 e = .applyLocal action ↔ ready check_d69e5555fb81_26 e ∧
      e.provision check_d69e5555fb81_26.sources check_d69e5555fb81_26.criterion = .no ∧
      ∃ c, check_d69e5555fb81_26.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_d69e5555fb81_26 e action
example : tests check_d69e5555fb81_26 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《济南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，依照其规定执行。
有外部责任规定时转引
-/
def check_c779bbecc27a_40 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已规定法律责任的", "依照其规定执行", none⟩
theorem rule_c779bbecc27a_40 (e : Evidence) (action : String) :
    (review check_c779bbecc27a_40 e = .refer check_c779bbecc27a_40.referral ↔
      ready check_c779bbecc27a_40 e ∧ e.provision check_c779bbecc27a_40.sources check_c779bbecc27a_40.criterion = .yes) ∧
    (review check_c779bbecc27a_40 e = .applyLocal action ↔ ready check_c779bbecc27a_40 e ∧
      e.provision check_c779bbecc27a_40.sources check_c779bbecc27a_40.criterion = .no ∧
      ∃ c, check_c779bbecc27a_40.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_c779bbecc27a_40 e action
example : tests check_c779bbecc27a_40 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第六十一条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_ea6bed7598ef_61 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_ea6bed7598ef_61 (e : Evidence) (action : String) :
    (review check_ea6bed7598ef_61 e = .refer check_ea6bed7598ef_61.referral ↔
      ready check_ea6bed7598ef_61 e ∧ e.provision check_ea6bed7598ef_61.sources check_ea6bed7598ef_61.criterion = .yes) ∧
    (review check_ea6bed7598ef_61 e = .applyLocal action ↔ ready check_ea6bed7598ef_61 e ∧
      e.provision check_ea6bed7598ef_61.sources check_ea6bed7598ef_61.criterion = .no ∧
      ∃ c, check_ea6bed7598ef_61.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_ea6bed7598ef_61 e action
example : tests check_ea6bed7598ef_61 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《济南市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_556720ee47d8_41 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_556720ee47d8_41 (e : Evidence) (action : String) :
    (review check_556720ee47d8_41 e = .refer check_556720ee47d8_41.referral ↔
      ready check_556720ee47d8_41 e ∧ e.provision check_556720ee47d8_41.sources check_556720ee47d8_41.criterion = .yes) ∧
    (review check_556720ee47d8_41 e = .applyLocal action ↔ ready check_556720ee47d8_41 e ∧
      e.provision check_556720ee47d8_41.sources check_556720ee47d8_41.criterion = .no ∧
      ∃ c, check_556720ee47d8_41.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_556720ee47d8_41 e action
example : tests check_556720ee47d8_41 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
