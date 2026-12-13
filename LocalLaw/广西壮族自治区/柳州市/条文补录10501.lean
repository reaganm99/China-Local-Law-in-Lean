import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《柳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，依照其规定处理。
有外部责任规定时转引
-/
def check_ee089d6b8452_40 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已有法律责任规定的", "依照其规定处理", none⟩
theorem rule_ee089d6b8452_40 (e : Evidence) (action : String) :
    (review check_ee089d6b8452_40 e = .refer check_ee089d6b8452_40.referral ↔
      ready check_ee089d6b8452_40 e ∧ e.provision check_ee089d6b8452_40.sources check_ee089d6b8452_40.criterion = .yes) ∧
    (review check_ee089d6b8452_40 e = .applyLocal action ↔ ready check_ee089d6b8452_40 e ∧
      e.provision check_ee089d6b8452_40.sources check_ee089d6b8452_40.criterion = .no ∧
      ∃ c, check_ee089d6b8452_40.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_ee089d6b8452_40 e action
example : tests check_ee089d6b8452_40 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《柳州市天然水域垂钓管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a7cfe604440
原文节选
第十六条（节选）　违反本规定的行为，法律法规已有法律责任的，从其规定。
有外部责任规定时转引
-/
def check_c07b507d3d43_16 : Rule :=
  ⟨"违反本规定的行为", "法律法规", "已有法律责任的", "从其规定", none⟩
theorem rule_c07b507d3d43_16 (e : Evidence) (action : String) :
    (review check_c07b507d3d43_16 e = .refer check_c07b507d3d43_16.referral ↔
      ready check_c07b507d3d43_16 e ∧ e.provision check_c07b507d3d43_16.sources check_c07b507d3d43_16.criterion = .yes) ∧
    (review check_c07b507d3d43_16 e = .applyLocal action ↔ ready check_c07b507d3d43_16 e ∧
      e.provision check_c07b507d3d43_16.sources check_c07b507d3d43_16.criterion = .no ∧
      ∃ c, check_c07b507d3d43_16.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_c07b507d3d43_16 e action
example : tests check_c07b507d3d43_16 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《柳州市莲花山保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，依照其规定处理。
有外部责任规定时转引
-/
def check_eea38aadb2d2_30 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已有法律责任规定的", "依照其规定处理", none⟩
theorem rule_eea38aadb2d2_30 (e : Evidence) (action : String) :
    (review check_eea38aadb2d2_30 e = .refer check_eea38aadb2d2_30.referral ↔
      ready check_eea38aadb2d2_30 e ∧ e.provision check_eea38aadb2d2_30.sources check_eea38aadb2d2_30.criterion = .yes) ∧
    (review check_eea38aadb2d2_30 e = .applyLocal action ↔ ready check_eea38aadb2d2_30 e ∧
      e.provision check_eea38aadb2d2_30.sources check_eea38aadb2d2_30.criterion = .no ∧
      ∃ c, check_eea38aadb2d2_30.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_eea38aadb2d2_30 e action
example : tests check_eea38aadb2d2_30 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
