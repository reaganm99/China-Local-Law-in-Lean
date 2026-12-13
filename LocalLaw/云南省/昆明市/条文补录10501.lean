import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第五十四条（节选）　违反本条例规定的行为，《中华人民共和国老年人权益保障法》《云南省老年人权益保障条例》以及其他有关法律、法规已有处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_5e3c948f57b0_54 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国老年人权益保障法》《云南省老年人权益保障条例》以及其他有关法律、法规", "已有处罚规定的", "从其规定", none⟩
theorem rule_5e3c948f57b0_54 (e : Evidence) (action : String) :
    (review check_5e3c948f57b0_54 e = .refer check_5e3c948f57b0_54.referral ↔
      ready check_5e3c948f57b0_54 e ∧ e.provision check_5e3c948f57b0_54.sources check_5e3c948f57b0_54.criterion = .yes) ∧
    (review check_5e3c948f57b0_54 e = .applyLocal action ↔ ready check_5e3c948f57b0_54 e ∧
      e.provision check_5e3c948f57b0_54.sources check_5e3c948f57b0_54.criterion = .no ∧
      ∃ c, check_5e3c948f57b0_54.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_5e3c948f57b0_54 e action
example : tests check_5e3c948f57b0_54 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
