import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《杭州市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9
原文节选
第三十六条（节选）　违反本条例规定，有关法律、法规已有处罚规定的，按照相关规定处罚。
有外部责任规定时转引
-/
def check_f8c0ebd8656b_36 : Rule :=
  ⟨"违反本条例规定", "有关法律、法规", "已有处罚规定的", "按照相关规定处罚", none⟩
theorem rule_f8c0ebd8656b_36 (e : Evidence) (action : String) :
    (review check_f8c0ebd8656b_36 e = .refer check_f8c0ebd8656b_36.referral ↔
      ready check_f8c0ebd8656b_36 e ∧ e.provision check_f8c0ebd8656b_36.sources check_f8c0ebd8656b_36.criterion = .yes) ∧
    (review check_f8c0ebd8656b_36 e = .applyLocal action ↔ ready check_f8c0ebd8656b_36 e ∧
      e.provision check_f8c0ebd8656b_36.sources check_f8c0ebd8656b_36.criterion = .no ∧
      ∃ c, check_f8c0ebd8656b_36.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_f8c0ebd8656b_36 e action
example : tests check_f8c0ebd8656b_36 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
