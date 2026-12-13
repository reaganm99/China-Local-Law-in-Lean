import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第五十四条（节选）　违反本条例，法律、法规有处理规定的，从其规定。
有外部责任规定时转引
-/
def check_91bbf04d9f30_54 : Rule :=
  ⟨"违反本条例", "法律、法规", "有处理规定的", "从其规定", none⟩
theorem rule_91bbf04d9f30_54 (e : Evidence) (action : String) :
    (review check_91bbf04d9f30_54 e = .refer check_91bbf04d9f30_54.referral ↔
      ready check_91bbf04d9f30_54 e ∧ e.provision check_91bbf04d9f30_54.sources check_91bbf04d9f30_54.criterion = .yes) ∧
    (review check_91bbf04d9f30_54 e = .applyLocal action ↔ ready check_91bbf04d9f30_54 e ∧
      e.provision check_91bbf04d9f30_54.sources check_91bbf04d9f30_54.criterion = .no ∧
      ∃ c, check_91bbf04d9f30_54.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_91bbf04d9f30_54 e action
example : tests check_91bbf04d9f30_54 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《武汉市农业机械化促进办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286afdcc2981
原文节选
第二十三条（节选）　违反本办法规定，相关法律、法规已有处理规定的，从其规定。
有外部责任规定时转引
-/
def check_e964c7842c5b_23 : Rule :=
  ⟨"违反本办法规定", "相关法律、法规", "已有处理规定的", "从其规定", none⟩
theorem rule_e964c7842c5b_23 (e : Evidence) (action : String) :
    (review check_e964c7842c5b_23 e = .refer check_e964c7842c5b_23.referral ↔
      ready check_e964c7842c5b_23 e ∧ e.provision check_e964c7842c5b_23.sources check_e964c7842c5b_23.criterion = .yes) ∧
    (review check_e964c7842c5b_23 e = .applyLocal action ↔ ready check_e964c7842c5b_23 e ∧
      e.provision check_e964c7842c5b_23.sources check_e964c7842c5b_23.criterion = .no ∧
      ∃ c, check_e964c7842c5b_23.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_e964c7842c5b_23 e action
example : tests check_e964c7842c5b_23 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《武汉市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886a41eb2e0122
原文节选
第三十三条（节选）　违反本条例，法律、法规有处理规定的，从其规定。
有外部责任规定时转引
-/
def check_6e3473c9354e_33 : Rule :=
  ⟨"违反本条例", "法律、法规", "有处理规定的", "从其规定", none⟩
theorem rule_6e3473c9354e_33 (e : Evidence) (action : String) :
    (review check_6e3473c9354e_33 e = .refer check_6e3473c9354e_33.referral ↔
      ready check_6e3473c9354e_33 e ∧ e.provision check_6e3473c9354e_33.sources check_6e3473c9354e_33.criterion = .yes) ∧
    (review check_6e3473c9354e_33 e = .applyLocal action ↔ ready check_6e3473c9354e_33 e ∧
      e.provision check_6e3473c9354e_33.sources check_6e3473c9354e_33.criterion = .no ∧
      ∃ c, check_6e3473c9354e_33.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_6e3473c9354e_33 e action
example : tests check_6e3473c9354e_33 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《武汉市蔬菜农药残留监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862415bec09f6
原文节选
第十九条（节选）　违反本条例，相关法律法规已有处理规定的，从其规定。
有外部责任规定时转引
-/
def check_640f15fe7b1d_19 : Rule :=
  ⟨"违反本条例", "相关法律法规", "已有处理规定的", "从其规定", none⟩
theorem rule_640f15fe7b1d_19 (e : Evidence) (action : String) :
    (review check_640f15fe7b1d_19 e = .refer check_640f15fe7b1d_19.referral ↔
      ready check_640f15fe7b1d_19 e ∧ e.provision check_640f15fe7b1d_19.sources check_640f15fe7b1d_19.criterion = .yes) ∧
    (review check_640f15fe7b1d_19 e = .applyLocal action ↔ ready check_640f15fe7b1d_19 e ∧
      e.provision check_640f15fe7b1d_19.sources check_640f15fe7b1d_19.criterion = .no ∧
      ∃ c, check_640f15fe7b1d_19.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_640f15fe7b1d_19 e action
example : tests check_640f15fe7b1d_19 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
