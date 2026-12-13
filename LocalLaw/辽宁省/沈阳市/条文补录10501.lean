import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第五十四条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，按照其规定予以处罚。
有外部责任规定时转引
-/
def check_0d54bd2d8dd6_54 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已有处罚规定的", "按照其规定予以处罚", none⟩
theorem rule_0d54bd2d8dd6_54 (e : Evidence) (action : String) :
    (review check_0d54bd2d8dd6_54 e = .refer check_0d54bd2d8dd6_54.referral ↔
      ready check_0d54bd2d8dd6_54 e ∧ e.provision check_0d54bd2d8dd6_54.sources check_0d54bd2d8dd6_54.criterion = .yes) ∧
    (review check_0d54bd2d8dd6_54 e = .applyLocal action ↔ ready check_0d54bd2d8dd6_54 e ∧
      e.provision check_0d54bd2d8dd6_54.sources check_0d54bd2d8dd6_54.criterion = .no ∧
      ∃ c, check_0d54bd2d8dd6_54.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_0d54bd2d8dd6_54 e action
example : tests check_0d54bd2d8dd6_54 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文节选
第三十六条（节选）　违反本条例规定，法律、法规有处理规定的，适用有关法律、法规的规定。
有外部责任规定时转引
-/
def check_eb56fef7b0da_36 : Rule :=
  ⟨"违反本条例规定", "法律、法规", "有处理规定的", "适用有关法律、法规的规定", none⟩
theorem rule_eb56fef7b0da_36 (e : Evidence) (action : String) :
    (review check_eb56fef7b0da_36 e = .refer check_eb56fef7b0da_36.referral ↔
      ready check_eb56fef7b0da_36 e ∧ e.provision check_eb56fef7b0da_36.sources check_eb56fef7b0da_36.criterion = .yes) ∧
    (review check_eb56fef7b0da_36 e = .applyLocal action ↔ ready check_eb56fef7b0da_36 e ∧
      e.provision check_eb56fef7b0da_36.sources check_eb56fef7b0da_36.criterion = .no ∧
      ∃ c, check_eb56fef7b0da_36.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_eb56fef7b0da_36 e action
example : tests check_eb56fef7b0da_36 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
