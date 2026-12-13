import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《巴音郭楞蒙古自治州博斯腾湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017699a319d72d11
原文节选
第二十五条（节选）　违反本条例规定，法律法规已规定法律责任的，按照有关法律法规规定执行。
有外部责任规定时转引
-/
def check_a6f8fc744702_25 : Rule :=
  ⟨"违反本条例规定", "法律法规", "已规定法律责任的", "按照有关法律法规规定执行", none⟩
theorem rule_a6f8fc744702_25 (e : Evidence) (action : String) :
    (review check_a6f8fc744702_25 e = .refer check_a6f8fc744702_25.referral ↔
      ready check_a6f8fc744702_25 e ∧ e.provision check_a6f8fc744702_25.sources check_a6f8fc744702_25.criterion = .yes) ∧
    (review check_a6f8fc744702_25 e = .applyLocal action ↔ ready check_a6f8fc744702_25 e ∧
      e.provision check_a6f8fc744702_25.sources check_a6f8fc744702_25.criterion = .no ∧
      ∃ c, check_a6f8fc744702_25.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_a6f8fc744702_25 e action
example : tests check_a6f8fc744702_25 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
