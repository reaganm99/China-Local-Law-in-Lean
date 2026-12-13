import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《榆林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186151f99037bc7
原文节选
第三十四条（节选）　违反本条例规定，法律、法规有处罚规定的，适用其规定。
有外部责任规定时转引
-/
def check_e047652abb26_34 : Rule :=
  ⟨"违反本条例规定", "法律、法规", "有处罚规定的", "适用其规定", none⟩
theorem rule_e047652abb26_34 (e : Evidence) (action : String) :
    (review check_e047652abb26_34 e = .refer check_e047652abb26_34.referral ↔
      ready check_e047652abb26_34 e ∧ e.provision check_e047652abb26_34.sources check_e047652abb26_34.criterion = .yes) ∧
    (review check_e047652abb26_34 e = .applyLocal action ↔ ready check_e047652abb26_34 e ∧
      e.provision check_e047652abb26_34.sources check_e047652abb26_34.criterion = .no ∧
      ∃ c, check_e047652abb26_34.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_e047652abb26_34 e action
example : tests check_e047652abb26_34 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《榆林市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e
原文节选
第三十八条（节选）　违反本条例规定的其他行为，法律、法规有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_1e93dbdc540a_38 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律、法规", "有法律责任规定的", "适用其规定", none⟩
theorem rule_1e93dbdc540a_38 (e : Evidence) (action : String) :
    (review check_1e93dbdc540a_38 e = .refer check_1e93dbdc540a_38.referral ↔
      ready check_1e93dbdc540a_38 e ∧ e.provision check_1e93dbdc540a_38.sources check_1e93dbdc540a_38.criterion = .yes) ∧
    (review check_1e93dbdc540a_38 e = .applyLocal action ↔ ready check_1e93dbdc540a_38 e ∧
      e.provision check_1e93dbdc540a_38.sources check_1e93dbdc540a_38.criterion = .no ∧
      ∃ c, check_1e93dbdc540a_38.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_1e93dbdc540a_38 e action
example : tests check_1e93dbdc540a_38 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
