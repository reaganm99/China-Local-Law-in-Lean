import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第五十七条（节选）　违反本条例规定的行为，《中华人民共和国老年人权益保障法》以及其他有关法律、行政法规已有规定的，从其规定。
有外部责任规定时转引
-/
def check_7f478852bd49_57 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国老年人权益保障法》以及其他有关法律、行政法规", "已有规定的", "从其规定", none⟩
theorem rule_7f478852bd49_57 (e : Evidence) (action : String) :
    (review check_7f478852bd49_57 e = .refer check_7f478852bd49_57.referral ↔
      ready check_7f478852bd49_57 e ∧ e.provision check_7f478852bd49_57.sources check_7f478852bd49_57.criterion = .yes) ∧
    (review check_7f478852bd49_57 e = .applyLocal action ↔ ready check_7f478852bd49_57 e ∧
      e.provision check_7f478852bd49_57.sources check_7f478852bd49_57.criterion = .no ∧
      ∃ c, check_7f478852bd49_57.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_7f478852bd49_57 e action
example : tests check_7f478852bd49_57 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
