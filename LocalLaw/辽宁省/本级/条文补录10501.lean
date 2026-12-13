import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《辽宁省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
原文节选
第三十九条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，依照其规定。
有外部责任规定时转引
-/
def check_cbdfd8f27e8b_39 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律、法规", "有处罚规定的", "依照其规定", none⟩
theorem rule_cbdfd8f27e8b_39 (e : Evidence) (action : String) :
    (review check_cbdfd8f27e8b_39 e = .refer check_cbdfd8f27e8b_39.referral ↔
      ready check_cbdfd8f27e8b_39 e ∧ e.provision check_cbdfd8f27e8b_39.sources check_cbdfd8f27e8b_39.criterion = .yes) ∧
    (review check_cbdfd8f27e8b_39 e = .applyLocal action ↔ ready check_cbdfd8f27e8b_39 e ∧
      e.provision check_cbdfd8f27e8b_39.sources check_cbdfd8f27e8b_39.criterion = .no ∧
      ∃ c, check_cbdfd8f27e8b_39.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_cbdfd8f27e8b_39 e action
example : tests check_cbdfd8f27e8b_39 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第五十四条（节选）　违反本条例规定，《中华人民共和国老年人权益保障法》以及其他有关法律、法规已有处理规定的，从其规定。
有外部责任规定时转引
-/
def check_02b3454c6206_54 : Rule :=
  ⟨"违反本条例规定", "《中华人民共和国老年人权益保障法》以及其他有关法律、法规", "已有处理规定的", "从其规定", none⟩
theorem rule_02b3454c6206_54 (e : Evidence) (action : String) :
    (review check_02b3454c6206_54 e = .refer check_02b3454c6206_54.referral ↔
      ready check_02b3454c6206_54 e ∧ e.provision check_02b3454c6206_54.sources check_02b3454c6206_54.criterion = .yes) ∧
    (review check_02b3454c6206_54 e = .applyLocal action ↔ ready check_02b3454c6206_54 e ∧
      e.provision check_02b3454c6206_54.sources check_02b3454c6206_54.criterion = .no ∧
      ∃ c, check_02b3454c6206_54.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_02b3454c6206_54 e action
example : tests check_02b3454c6206_54 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
