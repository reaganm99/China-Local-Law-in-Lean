import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《大同市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9413daf5037
原文节选
第三十一条（节选）　违反本条例规定，法律、法规已有相关法律责任规定的，从其规定。
有外部责任规定时转引
-/
def check_6937638dab03_31 : Rule :=
  ⟨"违反本条例规定", "法律、法规", "已有相关法律责任规定的", "从其规定", none⟩
theorem rule_6937638dab03_31 (e : Evidence) (action : String) :
    (review check_6937638dab03_31 e = .refer check_6937638dab03_31.referral ↔
      ready check_6937638dab03_31 e ∧ e.provision check_6937638dab03_31.sources check_6937638dab03_31.criterion = .yes) ∧
    (review check_6937638dab03_31 e = .applyLocal action ↔ ready check_6937638dab03_31 e ∧
      e.provision check_6937638dab03_31.sources check_6937638dab03_31.criterion = .no ∧
      ∃ c, check_6937638dab03_31.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_6937638dab03_31 e action
example : tests check_6937638dab03_31 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《恒山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee
原文节选
第三十三条（节选）　违反本条例规定，国务院《风景名胜区条例》《山西省风景名胜区条例》和其他有关法律、法规已作出处罚规定的，依照其规定处罚。
有外部责任规定时转引
-/
def check_3c85cd6c83a1_33 : Rule :=
  ⟨"违反本条例规定", "国务院《风景名胜区条例》《山西省风景名胜区条例》和其他有关法律、法规", "已作出处罚规定的", "依照其规定处罚", none⟩
theorem rule_3c85cd6c83a1_33 (e : Evidence) (action : String) :
    (review check_3c85cd6c83a1_33 e = .refer check_3c85cd6c83a1_33.referral ↔
      ready check_3c85cd6c83a1_33 e ∧ e.provision check_3c85cd6c83a1_33.sources check_3c85cd6c83a1_33.criterion = .yes) ∧
    (review check_3c85cd6c83a1_33 e = .applyLocal action ↔ ready check_3c85cd6c83a1_33 e ∧
      e.provision check_3c85cd6c83a1_33.sources check_3c85cd6c83a1_33.criterion = .no ∧
      ∃ c, check_3c85cd6c83a1_33.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_3c85cd6c83a1_33 e action
example : tests check_3c85cd6c83a1_33 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
