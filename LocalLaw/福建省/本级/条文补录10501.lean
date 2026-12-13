import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第四十三条（节选）　违反本条例规定的行为，食品安全以及其他相关法律、法规已有法律责任规定的，从其规定。
有外部责任规定时转引
-/
def check_7638779670e2_43 : Rule :=
  ⟨"违反本条例规定的行为", "食品安全以及其他相关法律、法规", "已有法律责任规定的", "从其规定", none⟩
theorem rule_7638779670e2_43 (e : Evidence) (action : String) :
    (review check_7638779670e2_43 e = .refer check_7638779670e2_43.referral ↔
      ready check_7638779670e2_43 e ∧ e.provision check_7638779670e2_43.sources check_7638779670e2_43.criterion = .yes) ∧
    (review check_7638779670e2_43 e = .applyLocal action ↔ ready check_7638779670e2_43 e ∧
      e.provision check_7638779670e2_43.sources check_7638779670e2_43.criterion = .no ∧
      ∃ c, check_7638779670e2_43.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_7638779670e2_43 e action
example : tests check_7638779670e2_43 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《福建省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bda2b8785d
原文节选
第七十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，依照有关法律、法规的规定处罚。
有外部责任规定时转引
-/
def check_a6d04900bfbf_71 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已有处罚规定的", "依照有关法律、法规的规定处罚", none⟩
theorem rule_a6d04900bfbf_71 (e : Evidence) (action : String) :
    (review check_a6d04900bfbf_71 e = .refer check_a6d04900bfbf_71.referral ↔
      ready check_a6d04900bfbf_71 e ∧ e.provision check_a6d04900bfbf_71.sources check_a6d04900bfbf_71.criterion = .yes) ∧
    (review check_a6d04900bfbf_71 e = .applyLocal action ↔ ready check_a6d04900bfbf_71 e ∧
      e.provision check_a6d04900bfbf_71.sources check_a6d04900bfbf_71.criterion = .no ∧
      ∃ c, check_a6d04900bfbf_71.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_a6d04900bfbf_71 e action
example : tests check_a6d04900bfbf_71 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
