import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《吉林省中医药发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738c2ca3258b1
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，依照其规定执行。
有外部责任规定时转引
-/
def check_e13ee705a9d1_48 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已规定法律责任的", "依照其规定执行", none⟩
theorem rule_e13ee705a9d1_48 (e : Evidence) (action : String) :
    (review check_e13ee705a9d1_48 e = .refer check_e13ee705a9d1_48.referral ↔
      ready check_e13ee705a9d1_48 e ∧ e.provision check_e13ee705a9d1_48.sources check_e13ee705a9d1_48.criterion = .yes) ∧
    (review check_e13ee705a9d1_48 e = .applyLocal action ↔ ready check_e13ee705a9d1_48 e ∧
      e.provision check_e13ee705a9d1_48.sources check_e13ee705a9d1_48.criterion = .no ∧
      ∃ c, check_e13ee705a9d1_48.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_e13ee705a9d1_48 e action
example : tests check_e13ee705a9d1_48 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第九十条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，依照其规定执行。
有外部责任规定时转引
-/
def check_d64efb7df639_90 : Rule :=
  ⟨"违反本条例规定的行为", "法律法规", "已规定法律责任的", "依照其规定执行", none⟩
theorem rule_d64efb7df639_90 (e : Evidence) (action : String) :
    (review check_d64efb7df639_90 e = .refer check_d64efb7df639_90.referral ↔
      ready check_d64efb7df639_90 e ∧ e.provision check_d64efb7df639_90.sources check_d64efb7df639_90.criterion = .yes) ∧
    (review check_d64efb7df639_90 e = .applyLocal action ↔ ready check_d64efb7df639_90 e ∧
      e.provision check_d64efb7df639_90.sources check_d64efb7df639_90.criterion = .no ∧
      ∃ c, check_d64efb7df639_90.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_d64efb7df639_90 e action
example : tests check_d64efb7df639_90 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第七十九条（节选）　违反本条例规定，法律法规已规定法律责任的，按照有关法律法规规定执行。
有外部责任规定时转引
-/
def check_219ff7648ca9_79 : Rule :=
  ⟨"违反本条例规定", "法律法规", "已规定法律责任的", "按照有关法律法规规定执行", none⟩
theorem rule_219ff7648ca9_79 (e : Evidence) (action : String) :
    (review check_219ff7648ca9_79 e = .refer check_219ff7648ca9_79.referral ↔
      ready check_219ff7648ca9_79 e ∧ e.provision check_219ff7648ca9_79.sources check_219ff7648ca9_79.criterion = .yes) ∧
    (review check_219ff7648ca9_79 e = .applyLocal action ↔ ready check_219ff7648ca9_79 e ∧
      e.provision check_219ff7648ca9_79.sources check_219ff7648ca9_79.criterion = .no ∧
      ∃ c, check_219ff7648ca9_79.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_219ff7648ca9_79 e action
example : tests check_219ff7648ca9_79 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文节选
第四十条（节选）　违反本条例规定的行为，现行法律法规对法律责任已有具体规定的，依照相关规定处理。
有外部责任规定时转引
-/
def check_9c86af92abd7_40 : Rule :=
  ⟨"违反本条例规定的行为", "现行法律法规对法律责任", "已有具体规定的", "依照相关规定处理", none⟩
theorem rule_9c86af92abd7_40 (e : Evidence) (action : String) :
    (review check_9c86af92abd7_40 e = .refer check_9c86af92abd7_40.referral ↔
      ready check_9c86af92abd7_40 e ∧ e.provision check_9c86af92abd7_40.sources check_9c86af92abd7_40.criterion = .yes) ∧
    (review check_9c86af92abd7_40 e = .applyLocal action ↔ ready check_9c86af92abd7_40 e ∧
      e.provision check_9c86af92abd7_40.sources check_9c86af92abd7_40.criterion = .no ∧
      ∃ c, check_9c86af92abd7_40.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_9c86af92abd7_40 e action
example : tests check_9c86af92abd7_40 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
