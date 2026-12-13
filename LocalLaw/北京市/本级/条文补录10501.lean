import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第五十条（节选）　违反本条例的行为，法律、法规已经规定法律责任的，依照其规定追究法律责任。
有外部责任规定时转引
-/
def check_ddf273c16e37_50 : Rule :=
  ⟨"违反本条例的行为", "法律、法规", "已经规定法律责任的", "依照其规定追究法律责任", none⟩
theorem rule_ddf273c16e37_50 (e : Evidence) (action : String) :
    (review check_ddf273c16e37_50 e = .refer check_ddf273c16e37_50.referral ↔
      ready check_ddf273c16e37_50 e ∧ e.provision check_ddf273c16e37_50.sources check_ddf273c16e37_50.criterion = .yes) ∧
    (review check_ddf273c16e37_50 e = .applyLocal action ↔ ready check_ddf273c16e37_50 e ∧
      e.provision check_ddf273c16e37_50.sources check_ddf273c16e37_50.criterion = .no ∧
      ∃ c, check_ddf273c16e37_50.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_ddf273c16e37_50 e action
example : tests check_ddf273c16e37_50 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《北京市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb
原文节选
第三十二条（节选）　违反本条例的行为，法律、行政法规已经规定法律责任的，依照其规定追究法律责任。
有外部责任规定时转引
-/
def check_c045ca4c6261_32 : Rule :=
  ⟨"违反本条例的行为", "法律、行政法规", "已经规定法律责任的", "依照其规定追究法律责任", none⟩
theorem rule_c045ca4c6261_32 (e : Evidence) (action : String) :
    (review check_c045ca4c6261_32 e = .refer check_c045ca4c6261_32.referral ↔
      ready check_c045ca4c6261_32 e ∧ e.provision check_c045ca4c6261_32.sources check_c045ca4c6261_32.criterion = .yes) ∧
    (review check_c045ca4c6261_32 e = .applyLocal action ↔ ready check_c045ca4c6261_32 e ∧
      e.provision check_c045ca4c6261_32.sources check_c045ca4c6261_32.criterion = .no ∧
      ∃ c, check_c045ca4c6261_32.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_c045ca4c6261_32 e action
example : tests check_c045ca4c6261_32 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《北京市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd
原文节选
第三十八条（节选）　违反本条例规定，国务院《法律援助条例》和其他有关法律、法规已规定法律责任的，依照其规定执行。
有外部责任规定时转引
-/
def check_6e07009da71d_38 : Rule :=
  ⟨"违反本条例规定", "国务院《法律援助条例》和其他有关法律、法规", "已规定法律责任的", "依照其规定执行", none⟩
theorem rule_6e07009da71d_38 (e : Evidence) (action : String) :
    (review check_6e07009da71d_38 e = .refer check_6e07009da71d_38.referral ↔
      ready check_6e07009da71d_38 e ∧ e.provision check_6e07009da71d_38.sources check_6e07009da71d_38.criterion = .yes) ∧
    (review check_6e07009da71d_38 e = .applyLocal action ↔ ready check_6e07009da71d_38 e ∧
      e.provision check_6e07009da71d_38.sources check_6e07009da71d_38.criterion = .no ∧
      ∃ c, check_6e07009da71d_38.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_6e07009da71d_38 e action
example : tests check_6e07009da71d_38 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第四十六条（节选）　违反本条例的行为，法律法规已有规定的，依照其规定追究法律责任。
有外部责任规定时转引
-/
def check_c48ba73bd3a9_46 : Rule :=
  ⟨"违反本条例的行为", "法律法规", "已有规定的", "依照其规定追究法律责任", none⟩
theorem rule_c48ba73bd3a9_46 (e : Evidence) (action : String) :
    (review check_c48ba73bd3a9_46 e = .refer check_c48ba73bd3a9_46.referral ↔
      ready check_c48ba73bd3a9_46 e ∧ e.provision check_c48ba73bd3a9_46.sources check_c48ba73bd3a9_46.criterion = .yes) ∧
    (review check_c48ba73bd3a9_46 e = .applyLocal action ↔ ready check_c48ba73bd3a9_46 e ∧
      e.provision check_c48ba73bd3a9_46.sources check_c48ba73bd3a9_46.criterion = .no ∧
      ∃ c, check_c48ba73bd3a9_46.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_c48ba73bd3a9_46 e action
example : tests check_c48ba73bd3a9_46 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《北京市野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
原文节选
第三十四条（节选）　违反本条例的行为，法律、行政法规已经规定法律责任的，依照其规定追究相关单位、个人的法律责任。
有外部责任规定时转引
-/
def check_57c160480a31_34 : Rule :=
  ⟨"违反本条例的行为", "法律、行政法规", "已经规定法律责任的", "依照其规定追究相关单位、个人的法律责任", none⟩
theorem rule_57c160480a31_34 (e : Evidence) (action : String) :
    (review check_57c160480a31_34 e = .refer check_57c160480a31_34.referral ↔
      ready check_57c160480a31_34 e ∧ e.provision check_57c160480a31_34.sources check_57c160480a31_34.criterion = .yes) ∧
    (review check_57c160480a31_34 e = .applyLocal action ↔ ready check_57c160480a31_34 e ∧
      e.provision check_57c160480a31_34.sources check_57c160480a31_34.criterion = .no ∧
      ∃ c, check_57c160480a31_34.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_57c160480a31_34 e action
example : tests check_57c160480a31_34 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第六十条（节选）　违反本条例规定，《中华人民共和国非物质文化遗产法》及其他有关法律、法规已有处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_b5d83e6244aa_60 : Rule :=
  ⟨"违反本条例规定", "《中华人民共和国非物质文化遗产法》及其他有关法律、法规", "已有处罚规定的", "从其规定", none⟩
theorem rule_b5d83e6244aa_60 (e : Evidence) (action : String) :
    (review check_b5d83e6244aa_60 e = .refer check_b5d83e6244aa_60.referral ↔
      ready check_b5d83e6244aa_60 e ∧ e.provision check_b5d83e6244aa_60.sources check_b5d83e6244aa_60.criterion = .yes) ∧
    (review check_b5d83e6244aa_60 e = .applyLocal action ↔ ready check_b5d83e6244aa_60 e ∧
      e.provision check_b5d83e6244aa_60.sources check_b5d83e6244aa_60.criterion = .no ∧
      ∃ c, check_b5d83e6244aa_60.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_b5d83e6244aa_60 e action
example : tests check_b5d83e6244aa_60 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
