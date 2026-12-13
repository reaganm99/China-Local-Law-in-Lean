import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《歙县徽州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，依照其规定处罚。
有外部责任规定时转引
-/
def check_e00c3f7fa86a_36 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已有法律责任规定的", "依照其规定处罚", none⟩
theorem rule_e00c3f7fa86a_36 (e : Evidence) (action : String) :
    (review check_e00c3f7fa86a_36 e = .refer check_e00c3f7fa86a_36.referral ↔
      ready check_e00c3f7fa86a_36 e ∧ e.provision check_e00c3f7fa86a_36.sources check_e00c3f7fa86a_36.criterion = .yes) ∧
    (review check_e00c3f7fa86a_36 e = .applyLocal action ↔ ready check_e00c3f7fa86a_36 e ∧
      e.provision check_e00c3f7fa86a_36.sources check_e00c3f7fa86a_36.criterion = .no ∧
      ∃ c, check_e00c3f7fa86a_36.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_e00c3f7fa86a_36 e action
example : tests check_e00c3f7fa86a_36 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《黄山市徽州古建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb613c838d0161462eff8f0031
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，依照其规定处罚。
有外部责任规定时转引
-/
def check_3fbcb742542d_27 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已有法律责任规定的", "依照其规定处罚", none⟩
theorem rule_3fbcb742542d_27 (e : Evidence) (action : String) :
    (review check_3fbcb742542d_27 e = .refer check_3fbcb742542d_27.referral ↔
      ready check_3fbcb742542d_27 e ∧ e.provision check_3fbcb742542d_27.sources check_3fbcb742542d_27.criterion = .yes) ∧
    (review check_3fbcb742542d_27 e = .applyLocal action ↔ ready check_3fbcb742542d_27 e ∧
      e.provision check_3fbcb742542d_27.sources check_3fbcb742542d_27.criterion = .no ∧
      ∃ c, check_3fbcb742542d_27.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_3fbcb742542d_27 e action
example : tests check_3fbcb742542d_27 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《齐云山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a6cc4bf3a59
原文节选
第二十七条（节选）　违反本条例规定的其他行为，法律、法规已有行政处罚规定的，依照其规定处罚。
有外部责任规定时转引
-/
def check_cd4986b2bce7_27 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律、法规", "已有行政处罚规定的", "依照其规定处罚", none⟩
theorem rule_cd4986b2bce7_27 (e : Evidence) (action : String) :
    (review check_cd4986b2bce7_27 e = .refer check_cd4986b2bce7_27.referral ↔
      ready check_cd4986b2bce7_27 e ∧ e.provision check_cd4986b2bce7_27.sources check_cd4986b2bce7_27.criterion = .yes) ∧
    (review check_cd4986b2bce7_27 e = .applyLocal action ↔ ready check_cd4986b2bce7_27 e ∧
      e.provision check_cd4986b2bce7_27.sources check_cd4986b2bce7_27.criterion = .no ∧
      ∃ c, check_cd4986b2bce7_27.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_cd4986b2bce7_27 e action
example : tests check_cd4986b2bce7_27 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
