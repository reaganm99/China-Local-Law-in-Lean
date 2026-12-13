import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《四川省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164361906ef75bd
原文节选
第三十七条（节选）　违反本条例规定的行为，《中华人民共和国种子法》等法律、法规已有处罚规定的，按照其规定给予处罚。
有外部责任规定时转引
-/
def check_8eec834cef52_37 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国种子法》等法律、法规", "已有处罚规定的", "按照其规定给予处罚", none⟩
theorem rule_8eec834cef52_37 (e : Evidence) (action : String) :
    (review check_8eec834cef52_37 e = .refer check_8eec834cef52_37.referral ↔
      ready check_8eec834cef52_37 e ∧ e.provision check_8eec834cef52_37.sources check_8eec834cef52_37.criterion = .yes) ∧
    (review check_8eec834cef52_37 e = .applyLocal action ↔ ready check_8eec834cef52_37 e ∧
      e.provision check_8eec834cef52_37.sources check_8eec834cef52_37.criterion = .no ∧
      ∃ c, check_8eec834cef52_37.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_8eec834cef52_37 e action
example : tests check_8eec834cef52_37 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第八十二条（节选）　违反本条例规定，《中华人民共和国安全生产法》及其他有关法律、行政法规已有处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_57de30009e03_82 : Rule :=
  ⟨"违反本条例规定", "《中华人民共和国安全生产法》及其他有关法律、行政法规", "已有处罚规定的", "从其规定", none⟩
theorem rule_57de30009e03_82 (e : Evidence) (action : String) :
    (review check_57de30009e03_82 e = .refer check_57de30009e03_82.referral ↔
      ready check_57de30009e03_82 e ∧ e.provision check_57de30009e03_82.sources check_57de30009e03_82.criterion = .yes) ∧
    (review check_57de30009e03_82 e = .applyLocal action ↔ ready check_57de30009e03_82 e ∧
      e.provision check_57de30009e03_82.sources check_57de30009e03_82.criterion = .no ∧
      ∃ c, check_57de30009e03_82.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_57de30009e03_82 e action
example : tests check_57de30009e03_82 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_0896c3aaf8a9_48 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_0896c3aaf8a9_48 (e : Evidence) (action : String) :
    (review check_0896c3aaf8a9_48 e = .refer check_0896c3aaf8a9_48.referral ↔
      ready check_0896c3aaf8a9_48 e ∧ e.provision check_0896c3aaf8a9_48.sources check_0896c3aaf8a9_48.criterion = .yes) ∧
    (review check_0896c3aaf8a9_48 e = .applyLocal action ↔ ready check_0896c3aaf8a9_48 e ∧
      e.provision check_0896c3aaf8a9_48.sources check_0896c3aaf8a9_48.criterion = .no ∧
      ∃ c, check_0896c3aaf8a9_48.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_0896c3aaf8a9_48 e action
example : tests check_0896c3aaf8a9_48 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第五十八条（节选）　违反本条例规定，《中华人民共和国道路运输条例》及其他有关法律、行政法规已有处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_64d4165d6897_58 : Rule :=
  ⟨"违反本条例规定", "《中华人民共和国道路运输条例》及其他有关法律、行政法规", "已有处罚规定的", "从其规定", none⟩
theorem rule_64d4165d6897_58 (e : Evidence) (action : String) :
    (review check_64d4165d6897_58 e = .refer check_64d4165d6897_58.referral ↔
      ready check_64d4165d6897_58 e ∧ e.provision check_64d4165d6897_58.sources check_64d4165d6897_58.criterion = .yes) ∧
    (review check_64d4165d6897_58 e = .applyLocal action ↔ ready check_64d4165d6897_58 e ∧
      e.provision check_64d4165d6897_58.sources check_64d4165d6897_58.criterion = .no ∧
      ∃ c, check_64d4165d6897_58.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_64d4165d6897_58 e action
example : tests check_64d4165d6897_58 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《四川省长江水源涵养保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880061339e7
原文节选
第二十四条（节选）　违反本条例规定，国家法律、法规对处罚有明确规定的，按国家法律、法规的规定进行处罚。
有外部责任规定时转引
-/
def check_7a3dcbde77b3_24 : Rule :=
  ⟨"违反本条例规定", "国家法律、法规对处罚", "有明确规定的", "按国家法律、法规的规定进行处罚", none⟩
theorem rule_7a3dcbde77b3_24 (e : Evidence) (action : String) :
    (review check_7a3dcbde77b3_24 e = .refer check_7a3dcbde77b3_24.referral ↔
      ready check_7a3dcbde77b3_24 e ∧ e.provision check_7a3dcbde77b3_24.sources check_7a3dcbde77b3_24.criterion = .yes) ∧
    (review check_7a3dcbde77b3_24 e = .applyLocal action ↔ ready check_7a3dcbde77b3_24 e ∧
      e.provision check_7a3dcbde77b3_24.sources check_7a3dcbde77b3_24.criterion = .no ∧
      ∃ c, check_7a3dcbde77b3_24.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_7a3dcbde77b3_24 e action
example : tests check_7a3dcbde77b3_24 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第六十八条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，依照其规定处理。
有外部责任规定时转引
-/
def check_e6dde9287e30_68 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已有处罚规定的", "依照其规定处理", none⟩
theorem rule_e6dde9287e30_68 (e : Evidence) (action : String) :
    (review check_e6dde9287e30_68 e = .refer check_e6dde9287e30_68.referral ↔
      ready check_e6dde9287e30_68 e ∧ e.provision check_e6dde9287e30_68.sources check_e6dde9287e30_68.criterion = .yes) ∧
    (review check_e6dde9287e30_68 e = .applyLocal action ↔ ready check_e6dde9287e30_68 e ∧
      e.provision check_e6dde9287e30_68.sources check_e6dde9287e30_68.criterion = .no ∧
      ∃ c, check_e6dde9287e30_68.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_e6dde9287e30_68 e action
example : tests check_e6dde9287e30_68 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第四十七条（节选）　违反本条例的行为，国务院《风景名胜区条例》和其他有关法律法规有处罚规定的，按照其规定处罚。
有外部责任规定时转引
-/
def check_176ca4b79cef_47 : Rule :=
  ⟨"违反本条例的行为", "国务院《风景名胜区条例》和其他有关法律法规", "有处罚规定的", "按照其规定处罚", none⟩
theorem rule_176ca4b79cef_47 (e : Evidence) (action : String) :
    (review check_176ca4b79cef_47 e = .refer check_176ca4b79cef_47.referral ↔
      ready check_176ca4b79cef_47 e ∧ e.provision check_176ca4b79cef_47.sources check_176ca4b79cef_47.criterion = .yes) ∧
    (review check_176ca4b79cef_47 e = .applyLocal action ↔ ready check_176ca4b79cef_47 e ∧
      e.provision check_176ca4b79cef_47.sources check_176ca4b79cef_47.criterion = .no ∧
      ∃ c, check_176ca4b79cef_47.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_176ca4b79cef_47 e action
example : tests check_176ca4b79cef_47 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
