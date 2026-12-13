import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《山东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe289282922
原文节选
第三十条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_e0c05f06098e_30 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_e0c05f06098e_30 (e : Evidence) (action : String) :
    (review check_e0c05f06098e_30 e = .refer check_e0c05f06098e_30.referral ↔
      ready check_e0c05f06098e_30 e ∧ e.provision check_e0c05f06098e_30.sources check_e0c05f06098e_30.criterion = .yes) ∧
    (review check_e0c05f06098e_30 e = .applyLocal action ↔ ready check_e0c05f06098e_30 e ∧
      e.provision check_e0c05f06098e_30.sources check_e0c05f06098e_30.criterion = .no ∧
      ∃ c, check_e0c05f06098e_30.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_e0c05f06098e_30 e action
example : tests check_e0c05f06098e_30 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c43b98761450
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_15bfaf706842_34 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_15bfaf706842_34 (e : Evidence) (action : String) :
    (review check_15bfaf706842_34 e = .refer check_15bfaf706842_34.referral ↔
      ready check_15bfaf706842_34 e ∧ e.provision check_15bfaf706842_34.sources check_15bfaf706842_34.criterion = .yes) ∧
    (review check_15bfaf706842_34 e = .applyLocal action ↔ ready check_15bfaf706842_34 e ∧
      e.provision check_15bfaf706842_34.sources check_15bfaf706842_34.criterion = .no ∧
      ∃ c, check_15bfaf706842_34.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_15bfaf706842_34 e action
example : tests check_15bfaf706842_34 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，依照其规定执行；法律、行政法规未规定法律责任的，依照本条例规定执行。
转引和本地补充规定
-/
def check_a01acc47c94e_41 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已规定法律责任的", "依照其规定执行", some ("法律、行政法规未规定法律责任的", "依照本条例规定执行")⟩
theorem rule_a01acc47c94e_41 (e : Evidence) (action : String) :
    (review check_a01acc47c94e_41 e = .refer check_a01acc47c94e_41.referral ↔
      ready check_a01acc47c94e_41 e ∧ e.provision check_a01acc47c94e_41.sources check_a01acc47c94e_41.criterion = .yes) ∧
    (review check_a01acc47c94e_41 e = .applyLocal action ↔ ready check_a01acc47c94e_41 e ∧
      e.provision check_a01acc47c94e_41.sources check_a01acc47c94e_41.criterion = .no ∧
      ∃ c, check_a01acc47c94e_41.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_a01acc47c94e_41 e action
example : tests check_a01acc47c94e_41 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .localApplied, .notMet, .pending] := by rfl

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_ff516fa19743_42 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_ff516fa19743_42 (e : Evidence) (action : String) :
    (review check_ff516fa19743_42 e = .refer check_ff516fa19743_42.referral ↔
      ready check_ff516fa19743_42 e ∧ e.provision check_ff516fa19743_42.sources check_ff516fa19743_42.criterion = .yes) ∧
    (review check_ff516fa19743_42 e = .applyLocal action ↔ ready check_ff516fa19743_42 e ∧
      e.provision check_ff516fa19743_42.sources check_ff516fa19743_42.criterion = .no ∧
      ∃ c, check_ff516fa19743_42.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_ff516fa19743_42 e action
example : tests check_ff516fa19743_42 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c345700a101d
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_0ee12b4ac75d_36 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_0ee12b4ac75d_36 (e : Evidence) (action : String) :
    (review check_0ee12b4ac75d_36 e = .refer check_0ee12b4ac75d_36.referral ↔
      ready check_0ee12b4ac75d_36 e ∧ e.provision check_0ee12b4ac75d_36.sources check_0ee12b4ac75d_36.criterion = .yes) ∧
    (review check_0ee12b4ac75d_36 e = .applyLocal action ↔ ready check_0ee12b4ac75d_36 e ∧
      e.provision check_0ee12b4ac75d_36.sources check_0ee12b4ac75d_36.criterion = .no ∧
      ∃ c, check_0ee12b4ac75d_36.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_0ee12b4ac75d_36 e action
example : tests check_0ee12b4ac75d_36 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，依照其规定执行；法律、行政法规未规定法律责任的，按照本条例规定执行。
转引和本地补充规定
-/
def check_2dc39b38b2df_39 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已规定法律责任的", "依照其规定执行", some ("法律、行政法规未规定法律责任的", "按照本条例规定执行")⟩
theorem rule_2dc39b38b2df_39 (e : Evidence) (action : String) :
    (review check_2dc39b38b2df_39 e = .refer check_2dc39b38b2df_39.referral ↔
      ready check_2dc39b38b2df_39 e ∧ e.provision check_2dc39b38b2df_39.sources check_2dc39b38b2df_39.criterion = .yes) ∧
    (review check_2dc39b38b2df_39 e = .applyLocal action ↔ ready check_2dc39b38b2df_39 e ∧
      e.provision check_2dc39b38b2df_39.sources check_2dc39b38b2df_39.criterion = .no ∧
      ∃ c, check_2dc39b38b2df_39.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_2dc39b38b2df_39 e action
example : tests check_2dc39b38b2df_39 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .localApplied, .notMet, .pending] := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第六十六条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_04240c5e77a3_66 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_04240c5e77a3_66 (e : Evidence) (action : String) :
    (review check_04240c5e77a3_66 e = .refer check_04240c5e77a3_66.referral ↔
      ready check_04240c5e77a3_66 e ∧ e.provision check_04240c5e77a3_66.sources check_04240c5e77a3_66.criterion = .yes) ∧
    (review check_04240c5e77a3_66 e = .applyLocal action ↔ ready check_04240c5e77a3_66 e ∧
      e.provision check_04240c5e77a3_66.sources check_04240c5e77a3_66.criterion = .no ∧
      ∃ c, check_04240c5e77a3_66.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_04240c5e77a3_66 e action
example : tests check_04240c5e77a3_66 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第六十四条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_f1aa2e44d4e4_64 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_f1aa2e44d4e4_64 (e : Evidence) (action : String) :
    (review check_f1aa2e44d4e4_64 e = .refer check_f1aa2e44d4e4_64.referral ↔
      ready check_f1aa2e44d4e4_64 e ∧ e.provision check_f1aa2e44d4e4_64.sources check_f1aa2e44d4e4_64.criterion = .yes) ∧
    (review check_f1aa2e44d4e4_64 e = .applyLocal action ↔ ready check_f1aa2e44d4e4_64 e ∧
      e.provision check_f1aa2e44d4e4_64.sources check_f1aa2e44d4e4_64.criterion = .no ∧
      ∃ c, check_f1aa2e44d4e4_64.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_f1aa2e44d4e4_64 e action
example : tests check_f1aa2e44d4e4_64 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f8533291237
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_dc4831d2befc_42 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_dc4831d2befc_42 (e : Evidence) (action : String) :
    (review check_dc4831d2befc_42 e = .refer check_dc4831d2befc_42.referral ↔
      ready check_dc4831d2befc_42 e ∧ e.provision check_dc4831d2befc_42.sources check_dc4831d2befc_42.criterion = .yes) ∧
    (review check_dc4831d2befc_42 e = .applyLocal action ↔ ready check_dc4831d2befc_42 e ∧
      e.provision check_dc4831d2befc_42.sources check_dc4831d2befc_42.criterion = .no ∧
      ∃ c, check_dc4831d2befc_42.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_dc4831d2befc_42 e action
example : tests check_dc4831d2befc_42 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第五十二条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_c8ff79c0c7bf_52 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_c8ff79c0c7bf_52 (e : Evidence) (action : String) :
    (review check_c8ff79c0c7bf_52 e = .refer check_c8ff79c0c7bf_52.referral ↔
      ready check_c8ff79c0c7bf_52 e ∧ e.provision check_c8ff79c0c7bf_52.sources check_c8ff79c0c7bf_52.criterion = .yes) ∧
    (review check_c8ff79c0c7bf_52 e = .applyLocal action ↔ ready check_c8ff79c0c7bf_52 e ∧
      e.provision check_c8ff79c0c7bf_52.sources check_c8ff79c0c7bf_52.criterion = .no ∧
      ∃ c, check_c8ff79c0c7bf_52.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_c8ff79c0c7bf_52 e action
example : tests check_c8ff79c0c7bf_52 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b835f2ba3cd8
原文节选
第二十条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_87fc29f19990_20 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_87fc29f19990_20 (e : Evidence) (action : String) :
    (review check_87fc29f19990_20 e = .refer check_87fc29f19990_20.referral ↔
      ready check_87fc29f19990_20 e ∧ e.provision check_87fc29f19990_20.sources check_87fc29f19990_20.criterion = .yes) ∧
    (review check_87fc29f19990_20 e = .applyLocal action ↔ ready check_87fc29f19990_20 e ∧
      e.provision check_87fc29f19990_20.sources check_87fc29f19990_20.criterion = .no ∧
      ∃ c, check_87fc29f19990_20.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_87fc29f19990_20 e action
example : tests check_87fc29f19990_20 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文节选
第五十条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，依照其规定执行。
有外部责任规定时转引
-/
def check_fc34e37477a7_50 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已规定法律责任的", "依照其规定执行", none⟩
theorem rule_fc34e37477a7_50 (e : Evidence) (action : String) :
    (review check_fc34e37477a7_50 e = .refer check_fc34e37477a7_50.referral ↔
      ready check_fc34e37477a7_50 e ∧ e.provision check_fc34e37477a7_50.sources check_fc34e37477a7_50.criterion = .yes) ∧
    (review check_fc34e37477a7_50 e = .applyLocal action ↔ ready check_fc34e37477a7_50 e ∧
      e.provision check_fc34e37477a7_50.sources check_fc34e37477a7_50.criterion = .no ∧
      ∃ c, check_fc34e37477a7_50.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_fc34e37477a7_50 e action
example : tests check_fc34e37477a7_50 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_0655d78b77ae_45 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_0655d78b77ae_45 (e : Evidence) (action : String) :
    (review check_0655d78b77ae_45 e = .refer check_0655d78b77ae_45.referral ↔
      ready check_0655d78b77ae_45 e ∧ e.provision check_0655d78b77ae_45.sources check_0655d78b77ae_45.criterion = .yes) ∧
    (review check_0655d78b77ae_45 e = .applyLocal action ↔ ready check_0655d78b77ae_45 e ∧
      e.provision check_0655d78b77ae_45.sources check_0655d78b77ae_45.criterion = .no ∧
      ∃ c, check_0655d78b77ae_45.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_0655d78b77ae_45 e action
example : tests check_0655d78b77ae_45 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，依照其规定执行；法律、行政法规未规定法律责任的，依照本条例规定执行。
转引和本地补充规定
-/
def check_344b89e5164a_44 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已规定法律责任的", "依照其规定执行", some ("法律、行政法规未规定法律责任的", "依照本条例规定执行")⟩
theorem rule_344b89e5164a_44 (e : Evidence) (action : String) :
    (review check_344b89e5164a_44 e = .refer check_344b89e5164a_44.referral ↔
      ready check_344b89e5164a_44 e ∧ e.provision check_344b89e5164a_44.sources check_344b89e5164a_44.criterion = .yes) ∧
    (review check_344b89e5164a_44 e = .applyLocal action ↔ ready check_344b89e5164a_44 e ∧
      e.provision check_344b89e5164a_44.sources check_344b89e5164a_44.criterion = .no ∧
      ∃ c, check_344b89e5164a_44.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_344b89e5164a_44 e action
example : tests check_344b89e5164a_44 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .localApplied, .notMet, .pending] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第七十一条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_3bab600ae07f_71 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_3bab600ae07f_71 (e : Evidence) (action : String) :
    (review check_3bab600ae07f_71 e = .refer check_3bab600ae07f_71.referral ↔
      ready check_3bab600ae07f_71 e ∧ e.provision check_3bab600ae07f_71.sources check_3bab600ae07f_71.criterion = .yes) ∧
    (review check_3bab600ae07f_71 e = .applyLocal action ↔ ready check_3bab600ae07f_71 e ∧
      e.provision check_3bab600ae07f_71.sources check_3bab600ae07f_71.criterion = .no ∧
      ∃ c, check_3bab600ae07f_71.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_3bab600ae07f_71 e action
example : tests check_3bab600ae07f_71 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb02060e4e72
原文节选
第四十九条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_039a7bf182e0_49 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_039a7bf182e0_49 (e : Evidence) (action : String) :
    (review check_039a7bf182e0_49 e = .refer check_039a7bf182e0_49.referral ↔
      ready check_039a7bf182e0_49 e ∧ e.provision check_039a7bf182e0_49.sources check_039a7bf182e0_49.criterion = .yes) ∧
    (review check_039a7bf182e0_49 e = .applyLocal action ↔ ready check_039a7bf182e0_49 e ∧
      e.provision check_039a7bf182e0_49.sources check_039a7bf182e0_49.criterion = .no ∧
      ∃ c, check_039a7bf182e0_49.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_039a7bf182e0_49 e action
example : tests check_039a7bf182e0_49 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_3a96df763123_45 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_3a96df763123_45 (e : Evidence) (action : String) :
    (review check_3a96df763123_45 e = .refer check_3a96df763123_45.referral ↔
      ready check_3a96df763123_45 e ∧ e.provision check_3a96df763123_45.sources check_3a96df763123_45.criterion = .yes) ∧
    (review check_3a96df763123_45 e = .applyLocal action ↔ ready check_3a96df763123_45 e ∧
      e.provision check_3a96df763123_45.sources check_3a96df763123_45.criterion = .no ∧
      ∃ c, check_3a96df763123_45.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_3a96df763123_45 e action
example : tests check_3a96df763123_45 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第六十五条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_4a21d4f72ac0_65 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_4a21d4f72ac0_65 (e : Evidence) (action : String) :
    (review check_4a21d4f72ac0_65 e = .refer check_4a21d4f72ac0_65.referral ↔
      ready check_4a21d4f72ac0_65 e ∧ e.provision check_4a21d4f72ac0_65.sources check_4a21d4f72ac0_65.criterion = .yes) ∧
    (review check_4a21d4f72ac0_65 e = .applyLocal action ↔ ready check_4a21d4f72ac0_65 e ∧
      e.provision check_4a21d4f72ac0_65.sources check_4a21d4f72ac0_65.criterion = .no ∧
      ∃ c, check_4a21d4f72ac0_65.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_4a21d4f72ac0_65 e action
example : tests check_4a21d4f72ac0_65 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第七十条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_f2944509df6c_70 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_f2944509df6c_70 (e : Evidence) (action : String) :
    (review check_f2944509df6c_70 e = .refer check_f2944509df6c_70.referral ↔
      ready check_f2944509df6c_70 e ∧ e.provision check_f2944509df6c_70.sources check_f2944509df6c_70.criterion = .yes) ∧
    (review check_f2944509df6c_70 e = .applyLocal action ↔ ready check_f2944509df6c_70 e ∧
      e.provision check_f2944509df6c_70.sources check_f2944509df6c_70.criterion = .no ∧
      ∃ c, check_f2944509df6c_70.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_f2944509df6c_70 e action
example : tests check_f2944509df6c_70 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第四十条（节选）　违反本办法规定，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_b99f33e7e036_40 : Rule :=
  ⟨"违反本办法规定", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_b99f33e7e036_40 (e : Evidence) (action : String) :
    (review check_b99f33e7e036_40 e = .refer check_b99f33e7e036_40.referral ↔
      ready check_b99f33e7e036_40 e ∧ e.provision check_b99f33e7e036_40.sources check_b99f33e7e036_40.criterion = .yes) ∧
    (review check_b99f33e7e036_40 e = .applyLocal action ↔ ready check_b99f33e7e036_40 e ∧
      e.provision check_b99f33e7e036_40.sources check_b99f33e7e036_40.criterion = .no ∧
      ∃ c, check_b99f33e7e036_40.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_b99f33e7e036_40 e action
example : tests check_b99f33e7e036_40 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed55b133c9e
原文节选
第三十九条（节选）　违反本办法规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_765f52c60101_39 : Rule :=
  ⟨"违反本办法规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_765f52c60101_39 (e : Evidence) (action : String) :
    (review check_765f52c60101_39 e = .refer check_765f52c60101_39.referral ↔
      ready check_765f52c60101_39 e ∧ e.provision check_765f52c60101_39.sources check_765f52c60101_39.criterion = .yes) ∧
    (review check_765f52c60101_39 e = .applyLocal action ↔ ready check_765f52c60101_39 e ∧
      e.provision check_765f52c60101_39.sources check_765f52c60101_39.criterion = .no ∧
      ∃ c, check_765f52c60101_39.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_765f52c60101_39 e action
example : tests check_765f52c60101_39 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第四十九条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_472da91e071c_49 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_472da91e071c_49 (e : Evidence) (action : String) :
    (review check_472da91e071c_49 e = .refer check_472da91e071c_49.referral ↔
      ready check_472da91e071c_49 e ∧ e.provision check_472da91e071c_49.sources check_472da91e071c_49.criterion = .yes) ∧
    (review check_472da91e071c_49 e = .applyLocal action ↔ ready check_472da91e071c_49 e ∧
      e.provision check_472da91e071c_49.sources check_472da91e071c_49.criterion = .no ∧
      ∃ c, check_472da91e071c_49.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_472da91e071c_49 e action
example : tests check_472da91e071c_49 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6178817c03f9
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_6d6846166020_25 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_6d6846166020_25 (e : Evidence) (action : String) :
    (review check_6d6846166020_25 e = .refer check_6d6846166020_25.referral ↔
      ready check_6d6846166020_25 e ∧ e.provision check_6d6846166020_25.sources check_6d6846166020_25.criterion = .yes) ∧
    (review check_6d6846166020_25 e = .applyLocal action ↔ ready check_6d6846166020_25 e ∧
      e.provision check_6d6846166020_25.sources check_6d6846166020_25.criterion = .no ∧
      ∃ c, check_6d6846166020_25.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_6d6846166020_25 e action
example : tests check_6d6846166020_25 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文节选
第四十五条（节选）　违反本条例规定的其他行为，法律、行政法规已经规定法律责任的，依照其规定执行。
有外部责任规定时转引
-/
def check_6d8e39b17234_45 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律、行政法规", "已经规定法律责任的", "依照其规定执行", none⟩
theorem rule_6d8e39b17234_45 (e : Evidence) (action : String) :
    (review check_6d8e39b17234_45 e = .refer check_6d8e39b17234_45.referral ↔
      ready check_6d8e39b17234_45 e ∧ e.provision check_6d8e39b17234_45.sources check_6d8e39b17234_45.criterion = .yes) ∧
    (review check_6d8e39b17234_45 e = .applyLocal action ↔ ready check_6d8e39b17234_45 e ∧
      e.provision check_6d8e39b17234_45.sources check_6d8e39b17234_45.criterion = .no ∧
      ∃ c, check_6d8e39b17234_45.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_6d8e39b17234_45 e action
example : tests check_6d8e39b17234_45 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第四十条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_bc1e5508ad48_40 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_bc1e5508ad48_40 (e : Evidence) (action : String) :
    (review check_bc1e5508ad48_40 e = .refer check_bc1e5508ad48_40.referral ↔
      ready check_bc1e5508ad48_40 e ∧ e.provision check_bc1e5508ad48_40.sources check_bc1e5508ad48_40.criterion = .yes) ∧
    (review check_bc1e5508ad48_40 e = .applyLocal action ↔ ready check_bc1e5508ad48_40 e ∧
      e.provision check_bc1e5508ad48_40.sources check_bc1e5508ad48_40.criterion = .no ∧
      ∃ c, check_bc1e5508ad48_40.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_bc1e5508ad48_40 e action
example : tests check_bc1e5508ad48_40 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文节选
第四十六条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_95a1acd2776b_46 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_95a1acd2776b_46 (e : Evidence) (action : String) :
    (review check_95a1acd2776b_46 e = .refer check_95a1acd2776b_46.referral ↔
      ready check_95a1acd2776b_46 e ∧ e.provision check_95a1acd2776b_46.sources check_95a1acd2776b_46.criterion = .yes) ∧
    (review check_95a1acd2776b_46 e = .applyLocal action ↔ ready check_95a1acd2776b_46 e ∧
      e.provision check_95a1acd2776b_46.sources check_95a1acd2776b_46.criterion = .no ∧
      ∃ c, check_95a1acd2776b_46.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_95a1acd2776b_46 e action
example : tests check_95a1acd2776b_46 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第六十六条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_5f75e283cdf8_66 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_5f75e283cdf8_66 (e : Evidence) (action : String) :
    (review check_5f75e283cdf8_66 e = .refer check_5f75e283cdf8_66.referral ↔
      ready check_5f75e283cdf8_66 e ∧ e.provision check_5f75e283cdf8_66.sources check_5f75e283cdf8_66.criterion = .yes) ∧
    (review check_5f75e283cdf8_66 e = .applyLocal action ↔ ready check_5f75e283cdf8_66 e ∧
      e.provision check_5f75e283cdf8_66.sources check_5f75e283cdf8_66.criterion = .no ∧
      ∃ c, check_5f75e283cdf8_66.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_5f75e283cdf8_66 e action
example : tests check_5f75e283cdf8_66 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第六十五条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_bf4fbe9dcf81_65 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_bf4fbe9dcf81_65 (e : Evidence) (action : String) :
    (review check_bf4fbe9dcf81_65 e = .refer check_bf4fbe9dcf81_65.referral ↔
      ready check_bf4fbe9dcf81_65 e ∧ e.provision check_bf4fbe9dcf81_65.sources check_bf4fbe9dcf81_65.criterion = .yes) ∧
    (review check_bf4fbe9dcf81_65 e = .applyLocal action ↔ ready check_bf4fbe9dcf81_65 e ∧
      e.provision check_bf4fbe9dcf81_65.sources check_bf4fbe9dcf81_65.criterion = .no ∧
      ∃ c, check_bf4fbe9dcf81_65.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_bf4fbe9dcf81_65 e action
example : tests check_bf4fbe9dcf81_65 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第七十三条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_bb709dcc5de3_73 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_bb709dcc5de3_73 (e : Evidence) (action : String) :
    (review check_bb709dcc5de3_73 e = .refer check_bb709dcc5de3_73.referral ↔
      ready check_bb709dcc5de3_73 e ∧ e.provision check_bb709dcc5de3_73.sources check_bb709dcc5de3_73.criterion = .yes) ∧
    (review check_bb709dcc5de3_73 e = .applyLocal action ↔ ready check_bb709dcc5de3_73 e ∧
      e.provision check_bb709dcc5de3_73.sources check_bb709dcc5de3_73.criterion = .no ∧
      ∃ c, check_bb709dcc5de3_73.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_bb709dcc5de3_73 e action
example : tests check_bb709dcc5de3_73 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ecdc91640cb
原文节选
第三十条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_8020718a9deb_30 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_8020718a9deb_30 (e : Evidence) (action : String) :
    (review check_8020718a9deb_30 e = .refer check_8020718a9deb_30.referral ↔
      ready check_8020718a9deb_30 e ∧ e.provision check_8020718a9deb_30.sources check_8020718a9deb_30.criterion = .yes) ∧
    (review check_8020718a9deb_30 e = .applyLocal action ↔ ready check_8020718a9deb_30 e ∧
      e.provision check_8020718a9deb_30.sources check_8020718a9deb_30.criterion = .no ∧
      ∃ c, check_8020718a9deb_30.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_8020718a9deb_30 e action
example : tests check_8020718a9deb_30 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文节选
第六十三条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_3fb46c567450_63 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_3fb46c567450_63 (e : Evidence) (action : String) :
    (review check_3fb46c567450_63 e = .refer check_3fb46c567450_63.referral ↔
      ready check_3fb46c567450_63 e ∧ e.provision check_3fb46c567450_63.sources check_3fb46c567450_63.criterion = .yes) ∧
    (review check_3fb46c567450_63 e = .applyLocal action ↔ ready check_3fb46c567450_63 e ∧
      e.provision check_3fb46c567450_63.sources check_3fb46c567450_63.criterion = .no ∧
      ∃ c, check_3fb46c567450_63.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_3fb46c567450_63 e action
example : tests check_3fb46c567450_63 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第五十条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，按照其规定执行；法律、行政法规未规定法律责任的，依照本条例规定执行。
转引和本地补充规定
-/
def check_0962f592862f_50 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已规定法律责任的", "按照其规定执行", some ("法律、行政法规未规定法律责任的", "依照本条例规定执行")⟩
theorem rule_0962f592862f_50 (e : Evidence) (action : String) :
    (review check_0962f592862f_50 e = .refer check_0962f592862f_50.referral ↔
      ready check_0962f592862f_50 e ∧ e.provision check_0962f592862f_50.sources check_0962f592862f_50.criterion = .yes) ∧
    (review check_0962f592862f_50 e = .applyLocal action ↔ ready check_0962f592862f_50 e ∧
      e.provision check_0962f592862f_50.sources check_0962f592862f_50.criterion = .no ∧
      ∃ c, check_0962f592862f_50.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_0962f592862f_50 e action
example : tests check_0962f592862f_50 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .localApplied, .notMet, .pending] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第七十八条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_8979e7549857_78 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_8979e7549857_78 (e : Evidence) (action : String) :
    (review check_8979e7549857_78 e = .refer check_8979e7549857_78.referral ↔
      ready check_8979e7549857_78 e ∧ e.provision check_8979e7549857_78.sources check_8979e7549857_78.criterion = .yes) ∧
    (review check_8979e7549857_78 e = .applyLocal action ↔ ready check_8979e7549857_78 e ∧
      e.provision check_8979e7549857_78.sources check_8979e7549857_78.criterion = .no ∧
      ∃ c, check_8979e7549857_78.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_8979e7549857_78 e action
example : tests check_8979e7549857_78 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_c2914e3a6f34_44 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_c2914e3a6f34_44 (e : Evidence) (action : String) :
    (review check_c2914e3a6f34_44 e = .refer check_c2914e3a6f34_44.referral ↔
      ready check_c2914e3a6f34_44 e ∧ e.provision check_c2914e3a6f34_44.sources check_c2914e3a6f34_44.criterion = .yes) ∧
    (review check_c2914e3a6f34_44 e = .applyLocal action ↔ ready check_c2914e3a6f34_44 e ∧
      e.provision check_c2914e3a6f34_44.sources check_c2914e3a6f34_44.criterion = .no ∧
      ∃ c, check_c2914e3a6f34_44.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_c2914e3a6f34_44 e action
example : tests check_c2914e3a6f34_44 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第五十条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_be691cf34257_50 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_be691cf34257_50 (e : Evidence) (action : String) :
    (review check_be691cf34257_50 e = .refer check_be691cf34257_50.referral ↔
      ready check_be691cf34257_50 e ∧ e.provision check_be691cf34257_50.sources check_be691cf34257_50.criterion = .yes) ∧
    (review check_be691cf34257_50 e = .applyLocal action ↔ ready check_be691cf34257_50 e ∧
      e.provision check_be691cf34257_50.sources check_be691cf34257_50.criterion = .no ∧
      ∃ c, check_be691cf34257_50.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_be691cf34257_50 e action
example : tests check_be691cf34257_50 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_766ff4c17d8e_37 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_766ff4c17d8e_37 (e : Evidence) (action : String) :
    (review check_766ff4c17d8e_37 e = .refer check_766ff4c17d8e_37.referral ↔
      ready check_766ff4c17d8e_37 e ∧ e.provision check_766ff4c17d8e_37.sources check_766ff4c17d8e_37.criterion = .yes) ∧
    (review check_766ff4c17d8e_37 e = .applyLocal action ↔ ready check_766ff4c17d8e_37 e ∧
      e.provision check_766ff4c17d8e_37.sources check_766ff4c17d8e_37.criterion = .no ∧
      ∃ c, check_766ff4c17d8e_37.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_766ff4c17d8e_37 e action
example : tests check_766ff4c17d8e_37 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省海上牧场条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fe5284d3401
原文节选
第二十二条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_76ff1c197754_22 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_76ff1c197754_22 (e : Evidence) (action : String) :
    (review check_76ff1c197754_22 e = .refer check_76ff1c197754_22.referral ↔
      ready check_76ff1c197754_22 e ∧ e.provision check_76ff1c197754_22.sources check_76ff1c197754_22.criterion = .yes) ∧
    (review check_76ff1c197754_22 e = .applyLocal action ↔ ready check_76ff1c197754_22 e ∧
      e.provision check_76ff1c197754_22.sources check_76ff1c197754_22.criterion = .no ∧
      ∃ c, check_76ff1c197754_22.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_76ff1c197754_22 e action
example : tests check_76ff1c197754_22 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第六十九条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_ca9dd422bfcd_69 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_ca9dd422bfcd_69 (e : Evidence) (action : String) :
    (review check_ca9dd422bfcd_69 e = .refer check_ca9dd422bfcd_69.referral ↔
      ready check_ca9dd422bfcd_69 e ∧ e.provision check_ca9dd422bfcd_69.sources check_ca9dd422bfcd_69.criterion = .yes) ∧
    (review check_ca9dd422bfcd_69 e = .applyLocal action ↔ ready check_ca9dd422bfcd_69 e ∧
      e.provision check_ca9dd422bfcd_69.sources check_ca9dd422bfcd_69.criterion = .no ∧
      ∃ c, check_ca9dd422bfcd_69.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_ca9dd422bfcd_69 e action
example : tests check_ca9dd422bfcd_69 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ebc87b257b5
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_b88a6d440bb4_28 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_b88a6d440bb4_28 (e : Evidence) (action : String) :
    (review check_b88a6d440bb4_28 e = .refer check_b88a6d440bb4_28.referral ↔
      ready check_b88a6d440bb4_28 e ∧ e.provision check_b88a6d440bb4_28.sources check_b88a6d440bb4_28.criterion = .yes) ∧
    (review check_b88a6d440bb4_28 e = .applyLocal action ↔ ready check_b88a6d440bb4_28 e ∧
      e.provision check_b88a6d440bb4_28.sources check_b88a6d440bb4_28.criterion = .no ∧
      ∃ c, check_b88a6d440bb4_28.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_b88a6d440bb4_28 e action
example : tests check_b88a6d440bb4_28 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed3cb5c57ff
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_e416b85a7b66_48 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_e416b85a7b66_48 (e : Evidence) (action : String) :
    (review check_e416b85a7b66_48 e = .refer check_e416b85a7b66_48.referral ↔
      ready check_e416b85a7b66_48 e ∧ e.provision check_e416b85a7b66_48.sources check_e416b85a7b66_48.criterion = .yes) ∧
    (review check_e416b85a7b66_48 e = .applyLocal action ↔ ready check_e416b85a7b66_48 e ∧
      e.provision check_e416b85a7b66_48.sources check_e416b85a7b66_48.criterion = .no ∧
      ∃ c, check_e416b85a7b66_48.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_e416b85a7b66_48 e action
example : tests check_e416b85a7b66_48 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_ed4cfe40233d_41 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_ed4cfe40233d_41 (e : Evidence) (action : String) :
    (review check_ed4cfe40233d_41 e = .refer check_ed4cfe40233d_41.referral ↔
      ready check_ed4cfe40233d_41 e ∧ e.provision check_ed4cfe40233d_41.sources check_ed4cfe40233d_41.criterion = .yes) ∧
    (review check_ed4cfe40233d_41 e = .applyLocal action ↔ ready check_ed4cfe40233d_41 e ∧
      e.provision check_ed4cfe40233d_41.sources check_ed4cfe40233d_41.criterion = .no ∧
      ∃ c, check_ed4cfe40233d_41.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_ed4cfe40233d_41 e action
example : tests check_ed4cfe40233d_41 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_199caf521fb5_41 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_199caf521fb5_41 (e : Evidence) (action : String) :
    (review check_199caf521fb5_41 e = .refer check_199caf521fb5_41.referral ↔
      ready check_199caf521fb5_41 e ∧ e.provision check_199caf521fb5_41.sources check_199caf521fb5_41.criterion = .yes) ∧
    (review check_199caf521fb5_41 e = .applyLocal action ↔ ready check_199caf521fb5_41 e ∧
      e.provision check_199caf521fb5_41.sources check_199caf521fb5_41.criterion = .no ∧
      ∃ c, check_199caf521fb5_41.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_199caf521fb5_41 e action
example : tests check_199caf521fb5_41 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10423de63e6
原文节选
第四十六条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_b7e696fad17c_46 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_b7e696fad17c_46 (e : Evidence) (action : String) :
    (review check_b7e696fad17c_46 e = .refer check_b7e696fad17c_46.referral ↔
      ready check_b7e696fad17c_46 e ∧ e.provision check_b7e696fad17c_46.sources check_b7e696fad17c_46.criterion = .yes) ∧
    (review check_b7e696fad17c_46 e = .applyLocal action ↔ ready check_b7e696fad17c_46 e ∧
      e.provision check_b7e696fad17c_46.sources check_b7e696fad17c_46.criterion = .no ∧
      ∃ c, check_b7e696fad17c_46.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_b7e696fad17c_46 e action
example : tests check_b7e696fad17c_46 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，依照其规定执行；法律、行政法规未规定法律责任的，依照本条例的规定执行。
转引和本地补充规定
-/
def check_f8adb0b432aa_42 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已规定法律责任的", "依照其规定执行", some ("法律、行政法规未规定法律责任的", "依照本条例的规定执行")⟩
theorem rule_f8adb0b432aa_42 (e : Evidence) (action : String) :
    (review check_f8adb0b432aa_42 e = .refer check_f8adb0b432aa_42.referral ↔
      ready check_f8adb0b432aa_42 e ∧ e.provision check_f8adb0b432aa_42.sources check_f8adb0b432aa_42.criterion = .yes) ∧
    (review check_f8adb0b432aa_42 e = .applyLocal action ↔ ready check_f8adb0b432aa_42 e ∧
      e.provision check_f8adb0b432aa_42.sources check_f8adb0b432aa_42.criterion = .no ∧
      ∃ c, check_f8adb0b432aa_42.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_f8adb0b432aa_42 e action
example : tests check_f8adb0b432aa_42 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .localApplied, .notMet, .pending] := by rfl

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文节选
第五十四条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_f9a29fdd18d4_54 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_f9a29fdd18d4_54 (e : Evidence) (action : String) :
    (review check_f9a29fdd18d4_54 e = .refer check_f9a29fdd18d4_54.referral ↔
      ready check_f9a29fdd18d4_54 e ∧ e.provision check_f9a29fdd18d4_54.sources check_f9a29fdd18d4_54.criterion = .yes) ∧
    (review check_f9a29fdd18d4_54 e = .applyLocal action ↔ ready check_f9a29fdd18d4_54 e ∧
      e.provision check_f9a29fdd18d4_54.sources check_f9a29fdd18d4_54.criterion = .no ∧
      ∃ c, check_f9a29fdd18d4_54.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_f9a29fdd18d4_54 e action
example : tests check_f9a29fdd18d4_54 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第四十七条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_510e976a94a3_47 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_510e976a94a3_47 (e : Evidence) (action : String) :
    (review check_510e976a94a3_47 e = .refer check_510e976a94a3_47.referral ↔
      ready check_510e976a94a3_47 e ∧ e.provision check_510e976a94a3_47.sources check_510e976a94a3_47.criterion = .yes) ∧
    (review check_510e976a94a3_47 e = .applyLocal action ↔ ready check_510e976a94a3_47 e ∧
      e.provision check_510e976a94a3_47.sources check_510e976a94a3_47.criterion = .no ∧
      ∃ c, check_510e976a94a3_47.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_510e976a94a3_47 e action
example : tests check_510e976a94a3_47 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a2250181938c320608b1
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_cdb8732df41e_28 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_cdb8732df41e_28 (e : Evidence) (action : String) :
    (review check_cdb8732df41e_28 e = .refer check_cdb8732df41e_28.referral ↔
      ready check_cdb8732df41e_28 e ∧ e.provision check_cdb8732df41e_28.sources check_cdb8732df41e_28.criterion = .yes) ∧
    (review check_cdb8732df41e_28 e = .applyLocal action ↔ ready check_cdb8732df41e_28 e ∧
      e.provision check_cdb8732df41e_28.sources check_cdb8732df41e_28.criterion = .no ∧
      ∃ c, check_cdb8732df41e_28.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_cdb8732df41e_28 e action
example : tests check_cdb8732df41e_28 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f048d30f052f2
原文节选
第六十三条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_4b91f803c4ce_63 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_4b91f803c4ce_63 (e : Evidence) (action : String) :
    (review check_4b91f803c4ce_63 e = .refer check_4b91f803c4ce_63.referral ↔
      ready check_4b91f803c4ce_63 e ∧ e.provision check_4b91f803c4ce_63.sources check_4b91f803c4ce_63.criterion = .yes) ∧
    (review check_4b91f803c4ce_63 e = .applyLocal action ↔ ready check_4b91f803c4ce_63 e ∧
      e.provision check_4b91f803c4ce_63.sources check_4b91f803c4ce_63.criterion = .no ∧
      ∃ c, check_4b91f803c4ce_63.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_4b91f803c4ce_63 e action
example : tests check_4b91f803c4ce_63 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d10096786cab
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_9dc624140249_36 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_9dc624140249_36 (e : Evidence) (action : String) :
    (review check_9dc624140249_36 e = .refer check_9dc624140249_36.referral ↔
      ready check_9dc624140249_36 e ∧ e.provision check_9dc624140249_36.sources check_9dc624140249_36.criterion = .yes) ∧
    (review check_9dc624140249_36 e = .applyLocal action ↔ ready check_9dc624140249_36 e ∧
      e.provision check_9dc624140249_36.sources check_9dc624140249_36.criterion = .no ∧
      ∃ c, check_9dc624140249_36.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_9dc624140249_36 e action
example : tests check_9dc624140249_36 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第八十九条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_b3e14f148fa0_89 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_b3e14f148fa0_89 (e : Evidence) (action : String) :
    (review check_b3e14f148fa0_89 e = .refer check_b3e14f148fa0_89.referral ↔
      ready check_b3e14f148fa0_89 e ∧ e.provision check_b3e14f148fa0_89.sources check_b3e14f148fa0_89.criterion = .yes) ∧
    (review check_b3e14f148fa0_89 e = .applyLocal action ↔ ready check_b3e14f148fa0_89 e ∧
      e.provision check_b3e14f148fa0_89.sources check_b3e14f148fa0_89.criterion = .no ∧
      ∃ c, check_b3e14f148fa0_89.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_b3e14f148fa0_89 e action
example : tests check_b3e14f148fa0_89 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f4d5b22323c5
原文节选
第五十九条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_3d89f5a2f877_59 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_3d89f5a2f877_59 (e : Evidence) (action : String) :
    (review check_3d89f5a2f877_59 e = .refer check_3d89f5a2f877_59.referral ↔
      ready check_3d89f5a2f877_59 e ∧ e.provision check_3d89f5a2f877_59.sources check_3d89f5a2f877_59.criterion = .yes) ∧
    (review check_3d89f5a2f877_59 e = .applyLocal action ↔ ready check_3d89f5a2f877_59 e ∧
      e.provision check_3d89f5a2f877_59.sources check_3d89f5a2f877_59.criterion = .no ∧
      ∃ c, check_3d89f5a2f877_59.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_3d89f5a2f877_59 e action
example : tests check_3d89f5a2f877_59 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_4a2b9f1a077d_43 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_4a2b9f1a077d_43 (e : Evidence) (action : String) :
    (review check_4a2b9f1a077d_43 e = .refer check_4a2b9f1a077d_43.referral ↔
      ready check_4a2b9f1a077d_43 e ∧ e.provision check_4a2b9f1a077d_43.sources check_4a2b9f1a077d_43.criterion = .yes) ∧
    (review check_4a2b9f1a077d_43 e = .applyLocal action ↔ ready check_4a2b9f1a077d_43 e ∧
      e.provision check_4a2b9f1a077d_43.sources check_4a2b9f1a077d_43.criterion = .no ∧
      ∃ c, check_4a2b9f1a077d_43.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_4a2b9f1a077d_43 e action
example : tests check_4a2b9f1a077d_43 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb104cb34f9a
原文节选
第四十条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_eee2441a15a0_40 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_eee2441a15a0_40 (e : Evidence) (action : String) :
    (review check_eee2441a15a0_40 e = .refer check_eee2441a15a0_40.referral ↔
      ready check_eee2441a15a0_40 e ∧ e.provision check_eee2441a15a0_40.sources check_eee2441a15a0_40.criterion = .yes) ∧
    (review check_eee2441a15a0_40 e = .applyLocal action ↔ ready check_eee2441a15a0_40 e ∧
      e.provision check_eee2441a15a0_40.sources check_eee2441a15a0_40.criterion = .no ∧
      ∃ c, check_eee2441a15a0_40.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_eee2441a15a0_40 e action
example : tests check_eee2441a15a0_40 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8185d890658
原文节选
第五十五条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_e10d17b81038_55 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_e10d17b81038_55 (e : Evidence) (action : String) :
    (review check_e10d17b81038_55 e = .refer check_e10d17b81038_55.referral ↔
      ready check_e10d17b81038_55 e ∧ e.provision check_e10d17b81038_55.sources check_e10d17b81038_55.criterion = .yes) ∧
    (review check_e10d17b81038_55 e = .applyLocal action ↔ ready check_e10d17b81038_55 e ∧
      e.provision check_e10d17b81038_55.sources check_e10d17b81038_55.criterion = .no ∧
      ∃ c, check_e10d17b81038_55.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_e10d17b81038_55 e action
example : tests check_e10d17b81038_55 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省胶东调水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01eceb7283c74
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_9575b7730ced_34 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_9575b7730ced_34 (e : Evidence) (action : String) :
    (review check_9575b7730ced_34 e = .refer check_9575b7730ced_34.referral ↔
      ready check_9575b7730ced_34 e ∧ e.provision check_9575b7730ced_34.sources check_9575b7730ced_34.criterion = .yes) ∧
    (review check_9575b7730ced_34 e = .applyLocal action ↔ ready check_9575b7730ced_34 e ∧
      e.provision check_9575b7730ced_34.sources check_9575b7730ced_34.criterion = .no ∧
      ∃ c, check_9575b7730ced_34.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_9575b7730ced_34 e action
example : tests check_9575b7730ced_34 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed0614040df
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_227739402b9a_44 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_227739402b9a_44 (e : Evidence) (action : String) :
    (review check_227739402b9a_44 e = .refer check_227739402b9a_44.referral ↔
      ready check_227739402b9a_44 e ∧ e.provision check_227739402b9a_44.sources check_227739402b9a_44.criterion = .yes) ∧
    (review check_227739402b9a_44 e = .applyLocal action ↔ ready check_227739402b9a_44 e ∧
      e.provision check_227739402b9a_44.sources check_227739402b9a_44.criterion = .no ∧
      ∃ c, check_227739402b9a_44.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_227739402b9a_44 e action
example : tests check_227739402b9a_44 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ecf972f3c77
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_62624f09fc8b_42 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_62624f09fc8b_42 (e : Evidence) (action : String) :
    (review check_62624f09fc8b_42 e = .refer check_62624f09fc8b_42.referral ↔
      ready check_62624f09fc8b_42 e ∧ e.provision check_62624f09fc8b_42.sources check_62624f09fc8b_42.criterion = .yes) ∧
    (review check_62624f09fc8b_42 e = .applyLocal action ↔ ready check_62624f09fc8b_42 e ∧
      e.provision check_62624f09fc8b_42.sources check_62624f09fc8b_42.criterion = .no ∧
      ∃ c, check_62624f09fc8b_42.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_62624f09fc8b_42 e action
example : tests check_62624f09fc8b_42 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文节选
第三十三条（节选）　违反本条例规定，法律、行政法规已经规定法律责任的，依照其规定执行。
有外部责任规定时转引
-/
def check_db26ec271489_33 : Rule :=
  ⟨"违反本条例规定", "法律、行政法规", "已经规定法律责任的", "依照其规定执行", none⟩
theorem rule_db26ec271489_33 (e : Evidence) (action : String) :
    (review check_db26ec271489_33 e = .refer check_db26ec271489_33.referral ↔
      ready check_db26ec271489_33 e ∧ e.provision check_db26ec271489_33.sources check_db26ec271489_33.criterion = .yes) ∧
    (review check_db26ec271489_33 e = .applyLocal action ↔ ready check_db26ec271489_33 e ∧
      e.provision check_db26ec271489_33.sources check_db26ec271489_33.criterion = .no ∧
      ∃ c, check_db26ec271489_33.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_db26ec271489_33 e action
example : tests check_db26ec271489_33 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省规划生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ec849cf57d4
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_93c4d81f64b3_32 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_93c4d81f64b3_32 (e : Evidence) (action : String) :
    (review check_93c4d81f64b3_32 e = .refer check_93c4d81f64b3_32.referral ↔
      ready check_93c4d81f64b3_32 e ∧ e.provision check_93c4d81f64b3_32.sources check_93c4d81f64b3_32.criterion = .yes) ∧
    (review check_93c4d81f64b3_32 e = .applyLocal action ↔ ready check_93c4d81f64b3_32 e ∧
      e.provision check_93c4d81f64b3_32.sources check_93c4d81f64b3_32.criterion = .no ∧
      ∃ c, check_93c4d81f64b3_32.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_93c4d81f64b3_32 e action
example : tests check_93c4d81f64b3_32 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第五十七条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_264d51e8f2ad_57 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_264d51e8f2ad_57 (e : Evidence) (action : String) :
    (review check_264d51e8f2ad_57 e = .refer check_264d51e8f2ad_57.referral ↔
      ready check_264d51e8f2ad_57 e ∧ e.provision check_264d51e8f2ad_57.sources check_264d51e8f2ad_57.criterion = .yes) ∧
    (review check_264d51e8f2ad_57 e = .applyLocal action ↔ ready check_264d51e8f2ad_57 e ∧
      e.provision check_264d51e8f2ad_57.sources check_264d51e8f2ad_57.criterion = .no ∧
      ∃ c, check_264d51e8f2ad_57.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_264d51e8f2ad_57 e action
example : tests check_264d51e8f2ad_57 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第五十八条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_643007594580_58 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_643007594580_58 (e : Evidence) (action : String) :
    (review check_643007594580_58 e = .refer check_643007594580_58.referral ↔
      ready check_643007594580_58 e ∧ e.provision check_643007594580_58.sources check_643007594580_58.criterion = .yes) ∧
    (review check_643007594580_58 e = .applyLocal action ↔ ready check_643007594580_58 e ∧
      e.provision check_643007594580_58.sources check_643007594580_58.criterion = .no ∧
      ∃ c, check_643007594580_58.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_643007594580_58 e action
example : tests check_643007594580_58 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第五十八条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_0384efc776c0_58 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_0384efc776c0_58 (e : Evidence) (action : String) :
    (review check_0384efc776c0_58 e = .refer check_0384efc776c0_58.referral ↔
      ready check_0384efc776c0_58 e ∧ e.provision check_0384efc776c0_58.sources check_0384efc776c0_58.criterion = .yes) ∧
    (review check_0384efc776c0_58 e = .applyLocal action ↔ ready check_0384efc776c0_58 e ∧
      e.provision check_0384efc776c0_58.sources check_0384efc776c0_58.criterion = .no ∧
      ∃ c, check_0384efc776c0_58.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_0384efc776c0_58 e action
example : tests check_0384efc776c0_58 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第六十二条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_715ec9a2c2e1_62 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_715ec9a2c2e1_62 (e : Evidence) (action : String) :
    (review check_715ec9a2c2e1_62 e = .refer check_715ec9a2c2e1_62.referral ↔
      ready check_715ec9a2c2e1_62 e ∧ e.provision check_715ec9a2c2e1_62.sources check_715ec9a2c2e1_62.criterion = .yes) ∧
    (review check_715ec9a2c2e1_62 e = .applyLocal action ↔ ready check_715ec9a2c2e1_62 e ∧
      e.provision check_715ec9a2c2e1_62.sources check_715ec9a2c2e1_62.criterion = .no ∧
      ∃ c, check_715ec9a2c2e1_62.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_715ec9a2c2e1_62 e action
example : tests check_715ec9a2c2e1_62 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省黄河三角洲生态保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9cc6320d7c
原文节选
第四十九条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_f5922f2417db_49 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_f5922f2417db_49 (e : Evidence) (action : String) :
    (review check_f5922f2417db_49 e = .refer check_f5922f2417db_49.referral ↔
      ready check_f5922f2417db_49 e ∧ e.provision check_f5922f2417db_49.sources check_f5922f2417db_49.criterion = .yes) ∧
    (review check_f5922f2417db_49 e = .applyLocal action ↔ ready check_f5922f2417db_49 e ∧
      e.provision check_f5922f2417db_49.sources check_f5922f2417db_49.criterion = .no ∧
      ∃ c, check_f5922f2417db_49.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_f5922f2417db_49 e action
example : tests check_f5922f2417db_49 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第八十七条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_74cfe4940d55_87 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_74cfe4940d55_87 (e : Evidence) (action : String) :
    (review check_74cfe4940d55_87 e = .refer check_74cfe4940d55_87.referral ↔
      ready check_74cfe4940d55_87 e ∧ e.provision check_74cfe4940d55_87.sources check_74cfe4940d55_87.criterion = .yes) ∧
    (review check_74cfe4940d55_87 e = .applyLocal action ↔ ready check_74cfe4940d55_87 e ∧
      e.provision check_74cfe4940d55_87.sources check_74cfe4940d55_87.criterion = .no ∧
      ∃ c, check_74cfe4940d55_87.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_74cfe4940d55_87 e action
example : tests check_74cfe4940d55_87 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_538932b88f87_44 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_538932b88f87_44 (e : Evidence) (action : String) :
    (review check_538932b88f87_44 e = .refer check_538932b88f87_44.referral ↔
      ready check_538932b88f87_44 e ∧ e.provision check_538932b88f87_44.sources check_538932b88f87_44.criterion = .yes) ∧
    (review check_538932b88f87_44 e = .applyLocal action ↔ ready check_538932b88f87_44 e ∧
      e.provision check_538932b88f87_44.sources check_538932b88f87_44.criterion = .no ∧
      ∃ c, check_538932b88f87_44.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_538932b88f87_44 e action
example : tests check_538932b88f87_44 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山东省齐长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea13c3580fd3
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_9b110b0239be_44 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_9b110b0239be_44 (e : Evidence) (action : String) :
    (review check_9b110b0239be_44 e = .refer check_9b110b0239be_44.referral ↔
      ready check_9b110b0239be_44 e ∧ e.provision check_9b110b0239be_44.sources check_9b110b0239be_44.criterion = .yes) ∧
    (review check_9b110b0239be_44 e = .applyLocal action ↔ ready check_9b110b0239be_44 e ∧
      e.provision check_9b110b0239be_44.sources check_9b110b0239be_44.criterion = .no ∧
      ∃ c, check_9b110b0239be_44.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_9b110b0239be_44 e action
example : tests check_9b110b0239be_44 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
