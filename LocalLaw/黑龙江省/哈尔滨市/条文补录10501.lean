import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《哈尔滨市民营企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c20fa656a1797
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、法规已有规定的，按照有关规定予以处罚。
有外部责任规定时转引
-/
def check_afde33c0db01_43 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已有规定的", "按照有关规定予以处罚", none⟩
theorem rule_afde33c0db01_43 (e : Evidence) (action : String) :
    (review check_afde33c0db01_43 e = .refer check_afde33c0db01_43.referral ↔
      ready check_afde33c0db01_43 e ∧ e.provision check_afde33c0db01_43.sources check_afde33c0db01_43.criterion = .yes) ∧
    (review check_afde33c0db01_43 e = .applyLocal action ↔ ready check_afde33c0db01_43 e ∧
      e.provision check_afde33c0db01_43.sources check_afde33c0db01_43.criterion = .no ∧
      ∃ c, check_afde33c0db01_43.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_afde33c0db01_43 e action
example : tests check_afde33c0db01_43 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《哈尔滨市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3f313d45bde
原文节选
第三十条（节选）　违反本条例规定的行为，有关法律、法规已规定行政处罚的，按照有关法律、法规规定执行。
有外部责任规定时转引
-/
def check_c24cfc0948b1_30 : Rule :=
  ⟨"违反本条例规定的行为", "有关法律、法规", "已规定行政处罚的", "按照有关法律、法规规定执行", none⟩
theorem rule_c24cfc0948b1_30 (e : Evidence) (action : String) :
    (review check_c24cfc0948b1_30 e = .refer check_c24cfc0948b1_30.referral ↔
      ready check_c24cfc0948b1_30 e ∧ e.provision check_c24cfc0948b1_30.sources check_c24cfc0948b1_30.criterion = .yes) ∧
    (review check_c24cfc0948b1_30 e = .applyLocal action ↔ ready check_c24cfc0948b1_30 e ∧
      e.provision check_c24cfc0948b1_30.sources check_c24cfc0948b1_30.criterion = .no ∧
      ∃ c, check_c24cfc0948b1_30.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_c24cfc0948b1_30 e action
example : tests check_c24cfc0948b1_30 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
