import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文节选
第三十九条（节选）　违反本条例规定，其他法律法规已有规定的，适用其规定。
有外部责任规定时转引
-/
def check_29d50d881d55_39 : Rule :=
  ⟨"违反本条例规定", "其他法律法规", "已有规定的", "适用其规定", none⟩
theorem rule_29d50d881d55_39 (e : Evidence) (action : String) :
    (review check_29d50d881d55_39 e = .refer check_29d50d881d55_39.referral ↔
      ready check_29d50d881d55_39 e ∧ e.provision check_29d50d881d55_39.sources check_29d50d881d55_39.criterion = .yes) ∧
    (review check_29d50d881d55_39 e = .applyLocal action ↔ ready check_29d50d881d55_39 e ∧
      e.provision check_29d50d881d55_39.sources check_29d50d881d55_39.criterion = .no ∧
      ∃ c, check_29d50d881d55_39.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_29d50d881d55_39 e action
example : tests check_29d50d881d55_39 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
