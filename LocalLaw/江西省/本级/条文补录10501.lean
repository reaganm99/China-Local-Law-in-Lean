import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《江西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc123f493418
原文节选
第五十五条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，适用其规定。
有外部责任规定时转引
-/
def check_6d8b49744c72_55 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "有处罚规定的", "适用其规定", none⟩
theorem rule_6d8b49744c72_55 (e : Evidence) (action : String) :
    (review check_6d8b49744c72_55 e = .refer check_6d8b49744c72_55.referral ↔
      ready check_6d8b49744c72_55 e ∧ e.provision check_6d8b49744c72_55.sources check_6d8b49744c72_55.criterion = .yes) ∧
    (review check_6d8b49744c72_55 e = .applyLocal action ↔ ready check_6d8b49744c72_55 e ∧
      e.provision check_6d8b49744c72_55.sources check_6d8b49744c72_55.criterion = .no ∧
      ∃ c, check_6d8b49744c72_55.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_6d8b49744c72_55 e action
example : tests check_6d8b49744c72_55 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《江西省井冈山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d4763d0b1d
原文节选
第四十条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，依照其规定。
有外部责任规定时转引
-/
def check_764ab554921e_40 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律、法规", "有处罚规定的", "依照其规定", none⟩
theorem rule_764ab554921e_40 (e : Evidence) (action : String) :
    (review check_764ab554921e_40 e = .refer check_764ab554921e_40.referral ↔
      ready check_764ab554921e_40 e ∧ e.provision check_764ab554921e_40.sources check_764ab554921e_40.criterion = .yes) ∧
    (review check_764ab554921e_40 e = .applyLocal action ↔ ready check_764ab554921e_40 e ∧
      e.provision check_764ab554921e_40.sources check_764ab554921e_40.criterion = .no ∧
      ∃ c, check_764ab554921e_40.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_764ab554921e_40 e action
example : tests check_764ab554921e_40 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《江西省农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd08e63e0b
原文节选
第三十条（节选）　违反本条例规定的其他行为，《江西省水利工程条例》已有处罚规定的，适用其规定。
有外部责任规定时转引
-/
def check_be3134af0827_30 : Rule :=
  ⟨"违反本条例规定的其他行为", "《江西省水利工程条例》", "已有处罚规定的", "适用其规定", none⟩
theorem rule_be3134af0827_30 (e : Evidence) (action : String) :
    (review check_be3134af0827_30 e = .refer check_be3134af0827_30.referral ↔
      ready check_be3134af0827_30 e ∧ e.provision check_be3134af0827_30.sources check_be3134af0827_30.criterion = .yes) ∧
    (review check_be3134af0827_30 e = .applyLocal action ↔ ready check_be3134af0827_30 e ∧
      e.provision check_be3134af0827_30.sources check_be3134af0827_30.criterion = .no ∧
      ∃ c, check_be3134af0827_30.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_be3134af0827_30 e action
example : tests check_be3134af0827_30 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第七十六条（节选）　违反本条例规定的其他行为，《中华人民共和国城乡规划法》以及其他有关法律、行政法规已有行政处罚规定的，适用其规定。
有外部责任规定时转引
-/
def check_e1b3cf9d3cad_76 : Rule :=
  ⟨"违反本条例规定的其他行为", "《中华人民共和国城乡规划法》以及其他有关法律、行政法规", "已有行政处罚规定的", "适用其规定", none⟩
theorem rule_e1b3cf9d3cad_76 (e : Evidence) (action : String) :
    (review check_e1b3cf9d3cad_76 e = .refer check_e1b3cf9d3cad_76.referral ↔
      ready check_e1b3cf9d3cad_76 e ∧ e.provision check_e1b3cf9d3cad_76.sources check_e1b3cf9d3cad_76.criterion = .yes) ∧
    (review check_e1b3cf9d3cad_76 e = .applyLocal action ↔ ready check_e1b3cf9d3cad_76 e ∧
      e.provision check_e1b3cf9d3cad_76.sources check_e1b3cf9d3cad_76.criterion = .no ∧
      ∃ c, check_e1b3cf9d3cad_76.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_e1b3cf9d3cad_76 e action
example : tests check_e1b3cf9d3cad_76 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文节选
第四十七条（节选）　违反本条例的其他行为，法律、法规有处罚规定的，适用其规定。
有外部责任规定时转引
-/
def check_71cb889bf1d7_47 : Rule :=
  ⟨"违反本条例的其他行为", "法律、法规", "有处罚规定的", "适用其规定", none⟩
theorem rule_71cb889bf1d7_47 (e : Evidence) (action : String) :
    (review check_71cb889bf1d7_47 e = .refer check_71cb889bf1d7_47.referral ↔
      ready check_71cb889bf1d7_47 e ∧ e.provision check_71cb889bf1d7_47.sources check_71cb889bf1d7_47.criterion = .yes) ∧
    (review check_71cb889bf1d7_47 e = .applyLocal action ↔ ready check_71cb889bf1d7_47 e ∧
      e.provision check_71cb889bf1d7_47.sources check_71cb889bf1d7_47.criterion = .no ∧
      ∃ c, check_71cb889bf1d7_47.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_71cb889bf1d7_47 e action
example : tests check_71cb889bf1d7_47 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第五十七条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_b111b306bc3f_57 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已规定法律责任的", "适用其规定", none⟩
theorem rule_b111b306bc3f_57 (e : Evidence) (action : String) :
    (review check_b111b306bc3f_57 e = .refer check_b111b306bc3f_57.referral ↔
      ready check_b111b306bc3f_57 e ∧ e.provision check_b111b306bc3f_57.sources check_b111b306bc3f_57.criterion = .yes) ∧
    (review check_b111b306bc3f_57 e = .applyLocal action ↔ ready check_b111b306bc3f_57 e ∧
      e.provision check_b111b306bc3f_57.sources check_b111b306bc3f_57.criterion = .no ∧
      ∃ c, check_b111b306bc3f_57.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_b111b306bc3f_57 e action
example : tests check_b111b306bc3f_57 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第五十五条（节选）　违反本条例规定的其他行为，法律、法规有处理规定的，依照其规定处理。
有外部责任规定时转引
-/
def check_3bed69c150c6_55 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律、法规", "有处理规定的", "依照其规定处理", none⟩
theorem rule_3bed69c150c6_55 (e : Evidence) (action : String) :
    (review check_3bed69c150c6_55 e = .refer check_3bed69c150c6_55.referral ↔
      ready check_3bed69c150c6_55 e ∧ e.provision check_3bed69c150c6_55.sources check_3bed69c150c6_55.criterion = .yes) ∧
    (review check_3bed69c150c6_55 e = .applyLocal action ↔ ready check_3bed69c150c6_55 e ∧
      e.provision check_3bed69c150c6_55.sources check_3bed69c150c6_55.criterion = .no ∧
      ∃ c, check_3bed69c150c6_55.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_3bed69c150c6_55 e action
example : tests check_3bed69c150c6_55 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
