import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《保定市定窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae561e120b42
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、行政法规和本省地方性法规已有处罚规定的，适用其规定。
有外部责任规定时转引
-/
def check_269d24d62c1c_35 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规和本省地方性法规", "已有处罚规定的", "适用其规定", none⟩
theorem rule_269d24d62c1c_35 (e : Evidence) (action : String) :
    (review check_269d24d62c1c_35 e = .refer check_269d24d62c1c_35.referral ↔
      ready check_269d24d62c1c_35 e ∧ e.provision check_269d24d62c1c_35.sources check_269d24d62c1c_35.criterion = .yes) ∧
    (review check_269d24d62c1c_35 e = .applyLocal action ↔ ready check_269d24d62c1c_35 e ∧
      e.provision check_269d24d62c1c_35.sources check_269d24d62c1c_35.criterion = .no ∧
      ∃ c, check_269d24d62c1c_35.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_269d24d62c1c_35 e action
example : tests check_269d24d62c1c_35 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
