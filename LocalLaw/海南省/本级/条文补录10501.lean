import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第五十六条（节选）　违反本办法的行为，《中华人民共和国义务教育法》和其他法律、法规有处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_ad1ec645f7f7_56 : Rule :=
  ⟨"违反本办法的行为", "《中华人民共和国义务教育法》和其他法律、法规", "有处罚规定的", "从其规定", none⟩
theorem rule_ad1ec645f7f7_56 (e : Evidence) (action : String) :
    (review check_ad1ec645f7f7_56 e = .refer check_ad1ec645f7f7_56.referral ↔
      ready check_ad1ec645f7f7_56 e ∧ e.provision check_ad1ec645f7f7_56.sources check_ad1ec645f7f7_56.criterion = .yes) ∧
    (review check_ad1ec645f7f7_56 e = .applyLocal action ↔ ready check_ad1ec645f7f7_56 e ∧
      e.provision check_ad1ec645f7f7_56.sources check_ad1ec645f7f7_56.criterion = .no ∧
      ∃ c, check_ad1ec645f7f7_56.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_ad1ec645f7f7_56 e action
example : tests check_ad1ec645f7f7_56 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
