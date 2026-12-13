import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文节选
第四十五条（节选）　违反本条例规定的行为，有关法律、法规已有处罚规定的，按照有关规定进行处罚。
有外部责任规定时转引
-/
def check_e47db444bd04_45 : Rule :=
  ⟨"违反本条例规定的行为", "有关法律、法规", "已有处罚规定的", "按照有关规定进行处罚", none⟩
theorem rule_e47db444bd04_45 (e : Evidence) (action : String) :
    (review check_e47db444bd04_45 e = .refer check_e47db444bd04_45.referral ↔
      ready check_e47db444bd04_45 e ∧ e.provision check_e47db444bd04_45.sources check_e47db444bd04_45.criterion = .yes) ∧
    (review check_e47db444bd04_45 e = .applyLocal action ↔ ready check_e47db444bd04_45 e ∧
      e.provision check_e47db444bd04_45.sources check_e47db444bd04_45.criterion = .no ∧
      ∃ c, check_e47db444bd04_45.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_e47db444bd04_45 e action
example : tests check_e47db444bd04_45 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第五十二条（节选）　违反本条例规定，《中华人民共和国广告法》等法律、行政法规已有处罚规定的，按照其规定执行。
有外部责任规定时转引
-/
def check_48cf6f57df5d_52 : Rule :=
  ⟨"违反本条例规定", "《中华人民共和国广告法》等法律、行政法规", "已有处罚规定的", "按照其规定执行", none⟩
theorem rule_48cf6f57df5d_52 (e : Evidence) (action : String) :
    (review check_48cf6f57df5d_52 e = .refer check_48cf6f57df5d_52.referral ↔
      ready check_48cf6f57df5d_52 e ∧ e.provision check_48cf6f57df5d_52.sources check_48cf6f57df5d_52.criterion = .yes) ∧
    (review check_48cf6f57df5d_52 e = .applyLocal action ↔ ready check_48cf6f57df5d_52 e ∧
      e.provision check_48cf6f57df5d_52.sources check_48cf6f57df5d_52.criterion = .no ∧
      ∃ c, check_48cf6f57df5d_52.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_48cf6f57df5d_52 e action
example : tests check_48cf6f57df5d_52 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第六十二条（节选）　违反本条例规定的其他行为，有关法律、法规已有处罚规定的，按照有关法律、法规的规定进行处罚。
有外部责任规定时转引
-/
def check_f19cabe5c762_62 : Rule :=
  ⟨"违反本条例规定的其他行为", "有关法律、法规", "已有处罚规定的", "按照有关法律、法规的规定进行处罚", none⟩
theorem rule_f19cabe5c762_62 (e : Evidence) (action : String) :
    (review check_f19cabe5c762_62 e = .refer check_f19cabe5c762_62.referral ↔
      ready check_f19cabe5c762_62 e ∧ e.provision check_f19cabe5c762_62.sources check_f19cabe5c762_62.criterion = .yes) ∧
    (review check_f19cabe5c762_62 e = .applyLocal action ↔ ready check_f19cabe5c762_62 e ∧
      e.provision check_f19cabe5c762_62.sources check_f19cabe5c762_62.criterion = .no ∧
      ∃ c, check_f19cabe5c762_62.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_f19cabe5c762_62 e action
example : tests check_f19cabe5c762_62 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第六十八条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_1e7b9c7ee0a1_68 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_1e7b9c7ee0a1_68 (e : Evidence) (action : String) :
    (review check_1e7b9c7ee0a1_68 e = .refer check_1e7b9c7ee0a1_68.referral ↔
      ready check_1e7b9c7ee0a1_68 e ∧ e.provision check_1e7b9c7ee0a1_68.sources check_1e7b9c7ee0a1_68.criterion = .yes) ∧
    (review check_1e7b9c7ee0a1_68 e = .applyLocal action ↔ ready check_1e7b9c7ee0a1_68 e ∧
      e.provision check_1e7b9c7ee0a1_68.sources check_1e7b9c7ee0a1_68.criterion = .no ∧
      ∃ c, check_1e7b9c7ee0a1_68.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_1e7b9c7ee0a1_68 e action
example : tests check_1e7b9c7ee0a1_68 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
