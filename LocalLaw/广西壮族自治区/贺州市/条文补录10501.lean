import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《贺州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436c34445fd6
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，依照其规定处理。
有外部责任规定时转引
-/
def check_0905b5692c5c_33 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已有法律责任规定的", "依照其规定处理", none⟩
theorem rule_0905b5692c5c_33 (e : Evidence) (action : String) :
    (review check_0905b5692c5c_33 e = .refer check_0905b5692c5c_33.referral ↔
      ready check_0905b5692c5c_33 e ∧ e.provision check_0905b5692c5c_33.sources check_0905b5692c5c_33.criterion = .yes) ∧
    (review check_0905b5692c5c_33 e = .applyLocal action ↔ ready check_0905b5692c5c_33 e ∧
      e.provision check_0905b5692c5c_33.sources check_0905b5692c5c_33.criterion = .no ∧
      ∃ c, check_0905b5692c5c_33.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_0905b5692c5c_33 e action
example : tests check_0905b5692c5c_33 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
