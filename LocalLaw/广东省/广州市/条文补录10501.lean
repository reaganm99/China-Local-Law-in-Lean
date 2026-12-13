import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第三十七条（节选）　违反本规定的行为，《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》、《广东省道路交通安全条例》、《广东省道路运输条例》等法律、法规有处理规定的，从其规定。
有外部责任规定时转引
-/
def check_670724c0a563_37 : Rule :=
  ⟨"违反本规定的行为", "《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》、《广东省道路交通安全条例》、《广东省道路运输条例》等法律、法规", "有处理规定的", "从其规定", none⟩
theorem rule_670724c0a563_37 (e : Evidence) (action : String) :
    (review check_670724c0a563_37 e = .refer check_670724c0a563_37.referral ↔
      ready check_670724c0a563_37 e ∧ e.provision check_670724c0a563_37.sources check_670724c0a563_37.criterion = .yes) ∧
    (review check_670724c0a563_37 e = .applyLocal action ↔ ready check_670724c0a563_37 e ∧
      e.provision check_670724c0a563_37.sources check_670724c0a563_37.criterion = .no ∧
      ∃ c, check_670724c0a563_37.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_670724c0a563_37 e action
example : tests check_670724c0a563_37 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
