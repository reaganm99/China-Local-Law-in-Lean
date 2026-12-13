import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《河南省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975ddbe25a7154
原文节选
第二十五条（节选）　违反本条例的行为，法律、法规有处罚规定的，按照法律、法规的规定予以处罚。
有外部责任规定时转引
-/
def check_8d38401746cb_25 : Rule :=
  ⟨"违反本条例的行为", "法律、法规", "有处罚规定的", "按照法律、法规的规定予以处罚", none⟩
theorem rule_8d38401746cb_25 (e : Evidence) (action : String) :
    (review check_8d38401746cb_25 e = .refer check_8d38401746cb_25.referral ↔
      ready check_8d38401746cb_25 e ∧ e.provision check_8d38401746cb_25.sources check_8d38401746cb_25.criterion = .yes) ∧
    (review check_8d38401746cb_25 e = .applyLocal action ↔ ready check_8d38401746cb_25 e ∧
      e.provision check_8d38401746cb_25.sources check_8d38401746cb_25.criterion = .no ∧
      ∃ c, check_8d38401746cb_25.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_8d38401746cb_25 e action
example : tests check_8d38401746cb_25 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《河南省历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850cf2e108e
原文节选
第二十五条（节选）　违反本条例规定，城市规划、文物保护及其他有关法律、法规有行政处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_053fc9e6f8cb_25 : Rule :=
  ⟨"违反本条例规定", "城市规划、文物保护及其他有关法律、法规", "有行政处罚规定的", "从其规定", none⟩
theorem rule_053fc9e6f8cb_25 (e : Evidence) (action : String) :
    (review check_053fc9e6f8cb_25 e = .refer check_053fc9e6f8cb_25.referral ↔
      ready check_053fc9e6f8cb_25 e ∧ e.provision check_053fc9e6f8cb_25.sources check_053fc9e6f8cb_25.criterion = .yes) ∧
    (review check_053fc9e6f8cb_25 e = .applyLocal action ↔ ready check_053fc9e6f8cb_25 e ∧
      e.provision check_053fc9e6f8cb_25.sources check_053fc9e6f8cb_25.criterion = .no ∧
      ∃ c, check_053fc9e6f8cb_25.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_053fc9e6f8cb_25 e action
example : tests check_053fc9e6f8cb_25 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第六十九条（节选）　违反本办法规定的行为，《城乡规划法》等法律、法规已作出处理规定的，从其规定。
有外部责任规定时转引
-/
def check_dfa23be1148e_69 : Rule :=
  ⟨"违反本办法规定的行为", "《城乡规划法》等法律、法规", "已作出处理规定的", "从其规定", none⟩
theorem rule_dfa23be1148e_69 (e : Evidence) (action : String) :
    (review check_dfa23be1148e_69 e = .refer check_dfa23be1148e_69.referral ↔
      ready check_dfa23be1148e_69 e ∧ e.provision check_dfa23be1148e_69.sources check_dfa23be1148e_69.criterion = .yes) ∧
    (review check_dfa23be1148e_69 e = .applyLocal action ↔ ready check_dfa23be1148e_69 e ∧
      e.provision check_dfa23be1148e_69.sources check_dfa23be1148e_69.criterion = .no ∧
      ∃ c, check_dfa23be1148e_69.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_dfa23be1148e_69 e action
example : tests check_dfa23be1148e_69 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《河南省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e0f340cc3
原文节选
第二十四条（节选）　违反本办法规定，《种子法》和有关法律、法规已有处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_58f859f8a158_24 : Rule :=
  ⟨"违反本办法规定", "《种子法》和有关法律、法规", "已有处罚规定的", "从其规定", none⟩
theorem rule_58f859f8a158_24 (e : Evidence) (action : String) :
    (review check_58f859f8a158_24 e = .refer check_58f859f8a158_24.referral ↔
      ready check_58f859f8a158_24 e ∧ e.provision check_58f859f8a158_24.sources check_58f859f8a158_24.criterion = .yes) ∧
    (review check_58f859f8a158_24 e = .applyLocal action ↔ ready check_58f859f8a158_24 e ∧
      e.provision check_58f859f8a158_24.sources check_58f859f8a158_24.criterion = .no ∧
      ∃ c, check_58f859f8a158_24.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_58f859f8a158_24 e action
example : tests check_58f859f8a158_24 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规已有处罚、处理规定的，依照其规定执行。
有外部责任规定时转引
-/
def check_f9862573d194_39 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已有处罚、处理规定的", "依照其规定执行", none⟩
theorem rule_f9862573d194_39 (e : Evidence) (action : String) :
    (review check_f9862573d194_39 e = .refer check_f9862573d194_39.referral ↔
      ready check_f9862573d194_39 e ∧ e.provision check_f9862573d194_39.sources check_f9862573d194_39.criterion = .yes) ∧
    (review check_f9862573d194_39 e = .applyLocal action ↔ ready check_f9862573d194_39 e ∧
      e.provision check_f9862573d194_39.sources check_f9862573d194_39.criterion = .no ∧
      ∃ c, check_f9862573d194_39.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_f9862573d194_39 e action
example : tests check_f9862573d194_39 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第四十二条（节选）　违反本条例规定，国家有关法律、法规已有处理、处罚规定的，依照其规定执行。
有外部责任规定时转引
-/
def check_af5eaa2da33e_42 : Rule :=
  ⟨"违反本条例规定", "国家有关法律、法规", "已有处理、处罚规定的", "依照其规定执行", none⟩
theorem rule_af5eaa2da33e_42 (e : Evidence) (action : String) :
    (review check_af5eaa2da33e_42 e = .refer check_af5eaa2da33e_42.referral ↔
      ready check_af5eaa2da33e_42 e ∧ e.provision check_af5eaa2da33e_42.sources check_af5eaa2da33e_42.criterion = .yes) ∧
    (review check_af5eaa2da33e_42 e = .applyLocal action ↔ ready check_af5eaa2da33e_42 e ∧
      e.provision check_af5eaa2da33e_42.sources check_af5eaa2da33e_42.criterion = .no ∧
      ∃ c, check_af5eaa2da33e_42.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_af5eaa2da33e_42 e action
example : tests check_af5eaa2da33e_42 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第三十六条（节选）　违反本办法的行为，有关法律、行政法规已作出处罚规定的，依照其规定处罚。
有外部责任规定时转引
-/
def check_64bafba1d763_36 : Rule :=
  ⟨"违反本办法的行为", "有关法律、行政法规", "已作出处罚规定的", "依照其规定处罚", none⟩
theorem rule_64bafba1d763_36 (e : Evidence) (action : String) :
    (review check_64bafba1d763_36 e = .refer check_64bafba1d763_36.referral ↔
      ready check_64bafba1d763_36 e ∧ e.provision check_64bafba1d763_36.sources check_64bafba1d763_36.criterion = .yes) ∧
    (review check_64bafba1d763_36 e = .applyLocal action ↔ ready check_64bafba1d763_36 e ∧
      e.provision check_64bafba1d763_36.sources check_64bafba1d763_36.criterion = .no ∧
      ∃ c, check_64bafba1d763_36.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_64bafba1d763_36 e action
example : tests check_64bafba1d763_36 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文节选
第四十条（节选）　违反本条例规定的行为，法律、行政法规已有处罚、处理规定的，从其规定。
有外部责任规定时转引
-/
def check_13b32714f667_40 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已有处罚、处理规定的", "从其规定", none⟩
theorem rule_13b32714f667_40 (e : Evidence) (action : String) :
    (review check_13b32714f667_40 e = .refer check_13b32714f667_40.referral ↔
      ready check_13b32714f667_40 e ∧ e.provision check_13b32714f667_40.sources check_13b32714f667_40.criterion = .yes) ∧
    (review check_13b32714f667_40 e = .applyLocal action ↔ ready check_13b32714f667_40 e ∧
      e.provision check_13b32714f667_40.sources check_13b32714f667_40.criterion = .no ∧
      ∃ c, check_13b32714f667_40.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_13b32714f667_40 e action
example : tests check_13b32714f667_40 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
