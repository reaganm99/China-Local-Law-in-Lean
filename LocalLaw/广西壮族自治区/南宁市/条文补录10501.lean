import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文节选
第三十八条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，依照其规定进行处罚。
有外部责任规定时转引
-/
def check_858182c09009_38 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律、法规", "已有处罚规定的", "依照其规定进行处罚", none⟩
theorem rule_858182c09009_38 (e : Evidence) (action : String) :
    (review check_858182c09009_38 e = .refer check_858182c09009_38.referral ↔
      ready check_858182c09009_38 e ∧ e.provision check_858182c09009_38.sources check_858182c09009_38.criterion = .yes) ∧
    (review check_858182c09009_38 e = .applyLocal action ↔ ready check_858182c09009_38 e ∧
      e.provision check_858182c09009_38.sources check_858182c09009_38.criterion = .no ∧
      ∃ c, check_858182c09009_38.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_858182c09009_38 e action
example : tests check_858182c09009_38 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《南宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规有处理规定的，从其规定。
有外部责任规定时转引
-/
def check_4ce3e9d15f02_30 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "有处理规定的", "从其规定", none⟩
theorem rule_4ce3e9d15f02_30 (e : Evidence) (action : String) :
    (review check_4ce3e9d15f02_30 e = .refer check_4ce3e9d15f02_30.referral ↔
      ready check_4ce3e9d15f02_30 e ∧ e.provision check_4ce3e9d15f02_30.sources check_4ce3e9d15f02_30.criterion = .yes) ∧
    (review check_4ce3e9d15f02_30 e = .applyLocal action ↔ ready check_4ce3e9d15f02_30 e ∧
      e.provision check_4ce3e9d15f02_30.sources check_4ce3e9d15f02_30.criterion = .no ∧
      ∃ c, check_4ce3e9d15f02_30.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_4ce3e9d15f02_30 e action
example : tests check_4ce3e9d15f02_30 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
