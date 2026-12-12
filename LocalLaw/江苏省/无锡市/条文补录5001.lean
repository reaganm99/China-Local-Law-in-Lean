import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第二条（节选）　本市行政区域内的不动产登记，适用本条例。
地域与主事项核对
-/
def check_adf5ac18c003_2 : Rule := ⟨"本市行政区域内", "的不动产登记", none⟩
theorem rule_adf5ac18c003_2 (e : Evidence) :
    matched (review check_adf5ac18c003_2 e) ↔ (e check_adf5ac18c003_2).withinArea "本市行政区域内" = .yes ∧
      (e check_adf5ac18c003_2).excluded = .no ∧
      ((e check_adf5ac18c003_2).primary "的不动产登记" = .yes ∨ extensionFact check_adf5ac18c003_2 (e check_adf5ac18c003_2) = .yes) :=
  review_iff check_adf5ac18c003_2 e
example : tests check_adf5ac18c003_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文节选
第二条（节选）　本市行政区域内的企业与职工双方依法开展工资集体协商、签订工资协议，适用本条例。
地域与主事项核对
-/
def check_6678eb062d16_2 : Rule := ⟨"本市行政区域内", "的企业与职工双方依法开展工资集体协商、签订工资协议", none⟩
theorem rule_6678eb062d16_2 (e : Evidence) :
    matched (review check_6678eb062d16_2 e) ↔ (e check_6678eb062d16_2).withinArea "本市行政区域内" = .yes ∧
      (e check_6678eb062d16_2).excluded = .no ∧
      ((e check_6678eb062d16_2).primary "的企业与职工双方依法开展工资集体协商、签订工资协议" = .yes ∨ extensionFact check_6678eb062d16_2 (e check_6678eb062d16_2) = .yes) :=
  review_iff check_6678eb062d16_2 e
example : tests check_6678eb062d16_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第二条（节选）　本市行政区域内地名的命名、更名、销名、使用、标志设置及其相关管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_38bfce2b8504_2 : Rule := ⟨"本市行政区域内", "地名的命名、更名、销名、使用、标志设置", (some "及其相关管理活动")⟩
theorem rule_38bfce2b8504_2 (e : Evidence) :
    matched (review check_38bfce2b8504_2 e) ↔ (e check_38bfce2b8504_2).withinArea "本市行政区域内" = .yes ∧
      (e check_38bfce2b8504_2).excluded = .no ∧
      ((e check_38bfce2b8504_2).primary "地名的命名、更名、销名、使用、标志设置" = .yes ∨ extensionFact check_38bfce2b8504_2 (e check_38bfce2b8504_2) = .yes) :=
  review_iff check_38bfce2b8504_2 e
example : tests check_38bfce2b8504_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文节选
第二条（节选）　本市行政区域内城市照明的规划、建设、维护及其相关管理等活动适用本条例。
地域与主事项核对
-/
def check_40e31bcb6950_2 : Rule := ⟨"本市行政区域内", "城市照明的规划、建设、维护及其相关管理等活动", none⟩
theorem rule_40e31bcb6950_2 (e : Evidence) :
    matched (review check_40e31bcb6950_2 e) ↔ (e check_40e31bcb6950_2).withinArea "本市行政区域内" = .yes ∧
      (e check_40e31bcb6950_2).excluded = .no ∧
      ((e check_40e31bcb6950_2).primary "城市照明的规划、建设、维护及其相关管理等活动" = .yes ∨ extensionFact check_40e31bcb6950_2 (e check_40e31bcb6950_2) = .yes) :=
  review_iff check_40e31bcb6950_2 e
example : tests check_40e31bcb6950_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《无锡市开发区人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6168a35df4
原文节选
第二条（节选）　本市行政区域内的开发区人大工作适用本条例。
地域与主事项核对
-/
def check_c940665d0840_2 : Rule := ⟨"本市行政区域内", "的开发区人大工作", none⟩
theorem rule_c940665d0840_2 (e : Evidence) :
    matched (review check_c940665d0840_2 e) ↔ (e check_c940665d0840_2).withinArea "本市行政区域内" = .yes ∧
      (e check_c940665d0840_2).excluded = .no ∧
      ((e check_c940665d0840_2).primary "的开发区人大工作" = .yes ∨ extensionFact check_c940665d0840_2 (e check_c940665d0840_2) = .yes) :=
  review_iff check_c940665d0840_2 e
example : tests check_c940665d0840_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第二条（节选）　本市行政区域内促进数字化转型，以及为数字化转型提供支撑保障等相关活动，适用本条例。
地域与主事项核对
-/
def check_0274cc242b2c_2 : Rule := ⟨"本市行政区域内", "促进数字化转型，以及为数字化转型提供支撑保障等相关活动", none⟩
theorem rule_0274cc242b2c_2 (e : Evidence) :
    matched (review check_0274cc242b2c_2 e) ↔ (e check_0274cc242b2c_2).withinArea "本市行政区域内" = .yes ∧
      (e check_0274cc242b2c_2).excluded = .no ∧
      ((e check_0274cc242b2c_2).primary "促进数字化转型，以及为数字化转型提供支撑保障等相关活动" = .yes ∨ extensionFact check_0274cc242b2c_2 (e check_0274cc242b2c_2) = .yes) :=
  review_iff check_0274cc242b2c_2 e
example : tests check_0274cc242b2c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《无锡市水土保持规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b722cbad449d1
原文节选
第二条（节选）　在本市行政区域内开办可能造成水土流失的生产建设项目和开展相关水土保持工作，适用本规定。
地域与主事项核对
-/
def check_75a4bf7afca4_2 : Rule := ⟨"本市行政区域内", "开办可能造成水土流失的生产建设项目和开展相关水土保持工作", none⟩
theorem rule_75a4bf7afca4_2 (e : Evidence) :
    matched (review check_75a4bf7afca4_2 e) ↔ (e check_75a4bf7afca4_2).withinArea "本市行政区域内" = .yes ∧
      (e check_75a4bf7afca4_2).excluded = .no ∧
      ((e check_75a4bf7afca4_2).primary "开办可能造成水土流失的生产建设项目和开展相关水土保持工作" = .yes ∨ extensionFact check_75a4bf7afca4_2 (e check_75a4bf7afca4_2) = .yes) :=
  review_iff check_75a4bf7afca4_2 e
example : tests check_75a4bf7afca4_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第二条（节选）　本市行政区域内职业学校教育、职业培训及其相关活动，适用本条例。
地域与主事项核对
-/
def check_1b9d89d6a25f_2 : Rule := ⟨"本市行政区域内", "职业学校教育、职业培训及其相关活动", none⟩
theorem rule_1b9d89d6a25f_2 (e : Evidence) :
    matched (review check_1b9d89d6a25f_2 e) ↔ (e check_1b9d89d6a25f_2).withinArea "本市行政区域内" = .yes ∧
      (e check_1b9d89d6a25f_2).excluded = .no ∧
      ((e check_1b9d89d6a25f_2).primary "职业学校教育、职业培训及其相关活动" = .yes ∨ extensionFact check_1b9d89d6a25f_2 (e check_1b9d89d6a25f_2) = .yes) :=
  review_iff check_1b9d89d6a25f_2 e
example : tests check_1b9d89d6a25f_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《无锡市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c68ce80758
原文节选
第二条（节选）　本市行政区域内的预防职务犯罪工作适用本条例。
地域与主事项核对
-/
def check_5aa3f0165e47_2 : Rule := ⟨"本市行政区域内", "的预防职务犯罪工作", none⟩
theorem rule_5aa3f0165e47_2 (e : Evidence) :
    matched (review check_5aa3f0165e47_2 e) ↔ (e check_5aa3f0165e47_2).withinArea "本市行政区域内" = .yes ∧
      (e check_5aa3f0165e47_2).excluded = .no ∧
      ((e check_5aa3f0165e47_2).primary "的预防职务犯罪工作" = .yes ∨ extensionFact check_5aa3f0165e47_2 (e check_5aa3f0165e47_2) = .yes) :=
  review_iff check_5aa3f0165e47_2 e
example : tests check_5aa3f0165e47_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
