import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《邯郸市传统地方戏剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8ff7a760fcd
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、行政法规、本省省级地方性法规已有处罚规定的，适用其规定。
有外部责任规定时转引
-/
def check_16727c12d46f_28 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规、本省省级地方性法规", "已有处罚规定的", "适用其规定", none⟩
theorem rule_16727c12d46f_28 (e : Evidence) (action : String) :
    (review check_16727c12d46f_28 e = .refer check_16727c12d46f_28.referral ↔
      ready check_16727c12d46f_28 e ∧ e.provision check_16727c12d46f_28.sources check_16727c12d46f_28.criterion = .yes) ∧
    (review check_16727c12d46f_28 e = .applyLocal action ↔ ready check_16727c12d46f_28 e ∧
      e.provision check_16727c12d46f_28.sources check_16727c12d46f_28.criterion = .no ∧
      ∃ c, check_16727c12d46f_28.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_16727c12d46f_28 e action
example : tests check_16727c12d46f_28 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文节选
第四十七条（节选）　违反本条例规定的行为，法律法规和省地方性法规对其法律责任已经有规定的，适用其规定。
有外部责任规定时转引
-/
def check_35a9ae37604f_47 : Rule :=
  ⟨"违反本条例规定的行为", "法律法规和省地方性法规对其法律责任", "已经有规定的", "适用其规定", none⟩
theorem rule_35a9ae37604f_47 (e : Evidence) (action : String) :
    (review check_35a9ae37604f_47 e = .refer check_35a9ae37604f_47.referral ↔
      ready check_35a9ae37604f_47 e ∧ e.provision check_35a9ae37604f_47.sources check_35a9ae37604f_47.criterion = .yes) ∧
    (review check_35a9ae37604f_47 e = .applyLocal action ↔ ready check_35a9ae37604f_47 e ∧
      e.provision check_35a9ae37604f_47.sources check_35a9ae37604f_47.criterion = .no ∧
      ∃ c, check_35a9ae37604f_47.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_35a9ae37604f_47 e action
example : tests check_35a9ae37604f_47 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《邯郸市磁州窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae5d5a396664
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、行政法规和本省地方性法规已有处罚规定的，适用其规定。
有外部责任规定时转引
-/
def check_d3dc80683c58_34 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规和本省地方性法规", "已有处罚规定的", "适用其规定", none⟩
theorem rule_d3dc80683c58_34 (e : Evidence) (action : String) :
    (review check_d3dc80683c58_34 e = .refer check_d3dc80683c58_34.referral ↔
      ready check_d3dc80683c58_34 e ∧ e.provision check_d3dc80683c58_34.sources check_d3dc80683c58_34.criterion = .yes) ∧
    (review check_d3dc80683c58_34 e = .applyLocal action ↔ ready check_d3dc80683c58_34 e ∧
      e.provision check_d3dc80683c58_34.sources check_d3dc80683c58_34.criterion = .no ∧
      ∃ c, check_d3dc80683c58_34.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_d3dc80683c58_34 e action
example : tests check_d3dc80683c58_34 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
