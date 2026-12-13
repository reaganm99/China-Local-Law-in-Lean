import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《宜宾市翠屏山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047541a9774b2
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，依照其规定处理。
有外部责任规定时转引
-/
def check_17c773133541_31 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已有法律责任规定的", "依照其规定处理", none⟩
theorem rule_17c773133541_31 (e : Evidence) (action : String) :
    (review check_17c773133541_31 e = .refer check_17c773133541_31.referral ↔
      ready check_17c773133541_31 e ∧ e.provision check_17c773133541_31.sources check_17c773133541_31.criterion = .yes) ∧
    (review check_17c773133541_31 e = .applyLocal action ↔ ready check_17c773133541_31 e ∧
      e.provision check_17c773133541_31.sources check_17c773133541_31.criterion = .no ∧
      ∃ c, check_17c773133541_31.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_17c773133541_31 e action
example : tests check_17c773133541_31 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
