import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《漳州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，按照其规定予以执行。
有外部责任规定时转引
-/
def check_ee2e672cd247_31 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已有法律责任规定的", "按照其规定予以执行", none⟩
theorem rule_ee2e672cd247_31 (e : Evidence) (action : String) :
    (review check_ee2e672cd247_31 e = .refer check_ee2e672cd247_31.referral ↔
      ready check_ee2e672cd247_31 e ∧ e.provision check_ee2e672cd247_31.sources check_ee2e672cd247_31.criterion = .yes) ∧
    (review check_ee2e672cd247_31 e = .applyLocal action ↔ ready check_ee2e672cd247_31 e ∧
      e.provision check_ee2e672cd247_31.sources check_ee2e672cd247_31.criterion = .no ∧
      ∃ c, check_ee2e672cd247_31.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_ee2e672cd247_31 e action
example : tests check_ee2e672cd247_31 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《漳州水仙花保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08cae76a1cef
原文节选
第二十一条（节选）　违反本办法规定的行为，法律、法规已有法律责任规定的，按照其规定予以执行。
有外部责任规定时转引
-/
def check_711183634ab7_21 : Rule :=
  ⟨"违反本办法规定的行为", "法律、法规", "已有法律责任规定的", "按照其规定予以执行", none⟩
theorem rule_711183634ab7_21 (e : Evidence) (action : String) :
    (review check_711183634ab7_21 e = .refer check_711183634ab7_21.referral ↔
      ready check_711183634ab7_21 e ∧ e.provision check_711183634ab7_21.sources check_711183634ab7_21.criterion = .yes) ∧
    (review check_711183634ab7_21 e = .applyLocal action ↔ ready check_711183634ab7_21 e ∧
      e.provision check_711183634ab7_21.sources check_711183634ab7_21.criterion = .no ∧
      ∃ c, check_711183634ab7_21.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_711183634ab7_21 e action
example : tests check_711183634ab7_21 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
