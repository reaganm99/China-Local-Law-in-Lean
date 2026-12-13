import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规已经有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_324ff434fc20_39 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经有法律责任规定的", "适用其规定", none⟩
theorem rule_324ff434fc20_39 (e : Evidence) (action : String) :
    (review check_324ff434fc20_39 e = .refer check_324ff434fc20_39.referral ↔
      ready check_324ff434fc20_39 e ∧ e.provision check_324ff434fc20_39.sources check_324ff434fc20_39.criterion = .yes) ∧
    (review check_324ff434fc20_39 e = .applyLocal action ↔ ready check_324ff434fc20_39 e ∧
      e.provision check_324ff434fc20_39.sources check_324ff434fc20_39.criterion = .no ∧
      ∃ c, check_324ff434fc20_39.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_324ff434fc20_39 e action
example : tests check_324ff434fc20_39 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《重庆市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4ac2e73e0669
原文节选
第四十条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，适用其规定。
有外部责任规定时转引
-/
def check_366746c519ba_40 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "有处罚规定的", "适用其规定", none⟩
theorem rule_366746c519ba_40 (e : Evidence) (action : String) :
    (review check_366746c519ba_40 e = .refer check_366746c519ba_40.referral ↔
      ready check_366746c519ba_40 e ∧ e.provision check_366746c519ba_40.sources check_366746c519ba_40.criterion = .yes) ∧
    (review check_366746c519ba_40 e = .applyLocal action ↔ ready check_366746c519ba_40 e ∧
      e.provision check_366746c519ba_40.sources check_366746c519ba_40.criterion = .no ∧
      ∃ c, check_366746c519ba_40.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_366746c519ba_40 e action
example : tests check_366746c519ba_40 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《重庆市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018281be31cd2b57
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_57ba35863e8a_33 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "有法律责任规定的", "适用其规定", none⟩
theorem rule_57ba35863e8a_33 (e : Evidence) (action : String) :
    (review check_57ba35863e8a_33 e = .refer check_57ba35863e8a_33.referral ↔
      ready check_57ba35863e8a_33 e ∧ e.provision check_57ba35863e8a_33.sources check_57ba35863e8a_33.criterion = .yes) ∧
    (review check_57ba35863e8a_33 e = .applyLocal action ↔ ready check_57ba35863e8a_33 e ∧
      e.provision check_57ba35863e8a_33.sources check_57ba35863e8a_33.criterion = .no ∧
      ∃ c, check_57ba35863e8a_33.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_57ba35863e8a_33 e action
example : tests check_57ba35863e8a_33 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第四十六条（节选）　违反本条例规定，法律、行政法规已有处理、处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_81c1be8200d1_46 : Rule :=
  ⟨"违反本条例规定", "法律、行政法规", "已有处理、处罚规定的", "从其规定", none⟩
theorem rule_81c1be8200d1_46 (e : Evidence) (action : String) :
    (review check_81c1be8200d1_46 e = .refer check_81c1be8200d1_46.referral ↔
      ready check_81c1be8200d1_46 e ∧ e.provision check_81c1be8200d1_46.sources check_81c1be8200d1_46.criterion = .yes) ∧
    (review check_81c1be8200d1_46 e = .applyLocal action ↔ ready check_81c1be8200d1_46 e ∧
      e.provision check_81c1be8200d1_46.sources check_81c1be8200d1_46.criterion = .no ∧
      ∃ c, check_81c1be8200d1_46.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_81c1be8200d1_46 e action
example : tests check_81c1be8200d1_46 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《重庆市慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018281baf9452d84
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、行政法规有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_ebebb7db639a_32 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "有法律责任规定的", "适用其规定", none⟩
theorem rule_ebebb7db639a_32 (e : Evidence) (action : String) :
    (review check_ebebb7db639a_32 e = .refer check_ebebb7db639a_32.referral ↔
      ready check_ebebb7db639a_32 e ∧ e.provision check_ebebb7db639a_32.sources check_ebebb7db639a_32.criterion = .yes) ∧
    (review check_ebebb7db639a_32 e = .applyLocal action ↔ ready check_ebebb7db639a_32 e ∧
      e.provision check_ebebb7db639a_32.sources check_ebebb7db639a_32.criterion = .no ∧
      ∃ c, check_ebebb7db639a_32.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_ebebb7db639a_32 e action
example : tests check_ebebb7db639a_32 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第四十八条（节选）　违反本条例规定的行为，《中华人民共和国水法》、《供水条例》等法律、行政法规已有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_c4c5ea623b58_48 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国水法》、《供水条例》等法律、行政法规", "已有法律责任规定的", "适用其规定", none⟩
theorem rule_c4c5ea623b58_48 (e : Evidence) (action : String) :
    (review check_c4c5ea623b58_48 e = .refer check_c4c5ea623b58_48.referral ↔
      ready check_c4c5ea623b58_48 e ∧ e.provision check_c4c5ea623b58_48.sources check_c4c5ea623b58_48.criterion = .yes) ∧
    (review check_c4c5ea623b58_48 e = .applyLocal action ↔ ready check_c4c5ea623b58_48 e ∧
      e.provision check_c4c5ea623b58_48.sources check_c4c5ea623b58_48.criterion = .no ∧
      ∃ c, check_c4c5ea623b58_48.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_c4c5ea623b58_48 e action
example : tests check_c4c5ea623b58_48 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《重庆市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751ed49d5ad5
原文节选
第三十二条（节选）　违反本条例规定的行为，《中华人民共和国种子法》、《中华人民共和国电子商务法》等法律、行政法规已有规定的，适用其规定。
有外部责任规定时转引
-/
def check_a6e075c21a58_32 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国种子法》、《中华人民共和国电子商务法》等法律、行政法规", "已有规定的", "适用其规定", none⟩
theorem rule_a6e075c21a58_32 (e : Evidence) (action : String) :
    (review check_a6e075c21a58_32 e = .refer check_a6e075c21a58_32.referral ↔
      ready check_a6e075c21a58_32 e ∧ e.provision check_a6e075c21a58_32.sources check_a6e075c21a58_32.criterion = .yes) ∧
    (review check_a6e075c21a58_32 e = .applyLocal action ↔ ready check_a6e075c21a58_32 e ∧
      e.provision check_a6e075c21a58_32.sources check_a6e075c21a58_32.criterion = .no ∧
      ∃ c, check_a6e075c21a58_32.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_a6e075c21a58_32 e action
example : tests check_a6e075c21a58_32 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
