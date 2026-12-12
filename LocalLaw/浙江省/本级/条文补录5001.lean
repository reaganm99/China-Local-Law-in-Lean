import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《浙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a6383b80ff5
原文节选
第二条（节选）　本省行政区域内乡村振兴促进工作适用本条例。
地域与主事项核对
-/
def check_5ed8b659626d_2 : Rule := ⟨"本省行政区域内", "乡村振兴促进工作", none⟩
theorem rule_5ed8b659626d_2 (e : Evidence) :
    matched (review check_5ed8b659626d_2 e) ↔ (e check_5ed8b659626d_2).withinArea "本省行政区域内" = .yes ∧
      (e check_5ed8b659626d_2).excluded = .no ∧
      ((e check_5ed8b659626d_2).primary "乡村振兴促进工作" = .yes ∨ extensionFact check_5ed8b659626d_2 (e check_5ed8b659626d_2) = .yes) :=
  review_iff check_5ed8b659626d_2 e
example : tests check_5ed8b659626d_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《浙江省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476
原文节选
第二条（节选）　本省行政区域内的企业民主管理活动适用本条例。
地域与主事项核对
-/
def check_4bce3ffa604a_2 : Rule := ⟨"本省行政区域内", "的企业民主管理活动", none⟩
theorem rule_4bce3ffa604a_2 (e : Evidence) :
    matched (review check_4bce3ffa604a_2 e) ↔ (e check_4bce3ffa604a_2).withinArea "本省行政区域内" = .yes ∧
      (e check_4bce3ffa604a_2).excluded = .no ∧
      ((e check_4bce3ffa604a_2).primary "的企业民主管理活动" = .yes ∨ extensionFact check_4bce3ffa604a_2 (e check_4bce3ffa604a_2) = .yes) :=
  review_iff check_4bce3ffa604a_2 e
example : tests check_4bce3ffa604a_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《浙江省促进中小微企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7
原文节选
第二条（节选）　本省行政区域内中小微企业发展促进工作适用本条例。
地域与主事项核对
-/
def check_11feac31dc92_2 : Rule := ⟨"本省行政区域内", "中小微企业发展促进工作", none⟩
theorem rule_11feac31dc92_2 (e : Evidence) :
    matched (review check_11feac31dc92_2 e) ↔ (e check_11feac31dc92_2).withinArea "本省行政区域内" = .yes ∧
      (e check_11feac31dc92_2).excluded = .no ∧
      ((e check_11feac31dc92_2).primary "中小微企业发展促进工作" = .yes ∨ extensionFact check_11feac31dc92_2 (e check_11feac31dc92_2) = .yes) :=
  review_iff check_11feac31dc92_2 e
example : tests check_11feac31dc92_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文节选
第二条（节选）　本省行政区域内公共数据收集、归集、存储、加工、传输、共享、开放、利用等数据处理活动，以及公共数据安全等管理活动，适用本条例。
地域与主事项核对
-/
def check_45e0a4ea979f_2 : Rule := ⟨"本省行政区域内", "公共数据收集、归集、存储、加工、传输、共享、开放、利用等数据处理活动，以及公共数据安全等管理活动", none⟩
theorem rule_45e0a4ea979f_2 (e : Evidence) :
    matched (review check_45e0a4ea979f_2 e) ↔ (e check_45e0a4ea979f_2).withinArea "本省行政区域内" = .yes ∧
      (e check_45e0a4ea979f_2).excluded = .no ∧
      ((e check_45e0a4ea979f_2).primary "公共数据收集、归集、存储、加工、传输、共享、开放、利用等数据处理活动，以及公共数据安全等管理活动" = .yes ∨ extensionFact check_45e0a4ea979f_2 (e check_45e0a4ea979f_2) = .yes) :=
  review_iff check_45e0a4ea979f_2 e
example : tests check_45e0a4ea979f_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《浙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863b09d22b6
原文节选
第二条（节选）　在本省行政区域内设立、分立、合并、终止农民专业合作社等活动适用本条例。
地域与主事项核对
-/
def check_8f538e7242cf_2 : Rule := ⟨"本省行政区域内", "设立、分立、合并、终止农民专业合作社等活动", none⟩
theorem rule_8f538e7242cf_2 (e : Evidence) :
    matched (review check_8f538e7242cf_2 e) ↔ (e check_8f538e7242cf_2).withinArea "本省行政区域内" = .yes ∧
      (e check_8f538e7242cf_2).excluded = .no ∧
      ((e check_8f538e7242cf_2).primary "设立、分立、合并、终止农民专业合作社等活动" = .yes ∨ extensionFact check_8f538e7242cf_2 (e check_8f538e7242cf_2) = .yes) :=
  review_iff check_8f538e7242cf_2 e
example : tests check_8f538e7242cf_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第二条（节选）　本省行政区域内历史文化名城、街区、名镇、名村的保护与管理，适用本条例。
地域与主事项核对
-/
def check_40b7dda35bc5_2 : Rule := ⟨"本省行政区域内", "历史文化名城、街区、名镇、名村的保护与管理", none⟩
theorem rule_40b7dda35bc5_2 (e : Evidence) :
    matched (review check_40b7dda35bc5_2 e) ↔ (e check_40b7dda35bc5_2).withinArea "本省行政区域内" = .yes ∧
      (e check_40b7dda35bc5_2).excluded = .no ∧
      ((e check_40b7dda35bc5_2).primary "历史文化名城、街区、名镇、名村的保护与管理" = .yes ∨ extensionFact check_40b7dda35bc5_2 (e check_40b7dda35bc5_2) = .yes) :=
  review_iff check_40b7dda35bc5_2 e
example : tests check_40b7dda35bc5_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第二条（节选）　本省行政区域内土地的保护、开发、利用及相关监督管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_e17812b3f9ad_2 : Rule := ⟨"本省行政区域内", "土地的保护、开发、利用", (some "及相关监督管理活动")⟩
theorem rule_e17812b3f9ad_2 (e : Evidence) :
    matched (review check_e17812b3f9ad_2 e) ↔ (e check_e17812b3f9ad_2).withinArea "本省行政区域内" = .yes ∧
      (e check_e17812b3f9ad_2).excluded = .no ∧
      ((e check_e17812b3f9ad_2).primary "土地的保护、开发、利用" = .yes ∨ extensionFact check_e17812b3f9ad_2 (e check_e17812b3f9ad_2) = .yes) :=
  review_iff check_e17812b3f9ad_2 e
example : tests check_e17812b3f9ad_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《浙江省大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529bdab010116
原文节选
第二条（节选）　本省行政区域内的大运河遗产保护适用本条例。
地域与主事项核对
-/
def check_eba578d8fae2_2 : Rule := ⟨"本省行政区域内", "的大运河遗产保护", none⟩
theorem rule_eba578d8fae2_2 (e : Evidence) :
    matched (review check_eba578d8fae2_2 e) ↔ (e check_eba578d8fae2_2).withinArea "本省行政区域内" = .yes ∧
      (e check_eba578d8fae2_2).excluded = .no ∧
      ((e check_eba578d8fae2_2).primary "的大运河遗产保护" = .yes ∨ extensionFact check_eba578d8fae2_2 (e check_eba578d8fae2_2) = .yes) :=
  review_iff check_eba578d8fae2_2 e
example : tests check_eba578d8fae2_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《浙江省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d8aa02016d
原文节选
第二条（节选）　本省行政区域内处置违反国土空间规划法律、法规的违法建筑，适用本规定。
地域与主事项核对
-/
def check_da4b94333363_2 : Rule := ⟨"本省行政区域内", "处置违反国土空间规划法律、法规的违法建筑", none⟩
theorem rule_da4b94333363_2 (e : Evidence) :
    matched (review check_da4b94333363_2 e) ↔ (e check_da4b94333363_2).withinArea "本省行政区域内" = .yes ∧
      (e check_da4b94333363_2).excluded = .no ∧
      ((e check_da4b94333363_2).primary "处置违反国土空间规划法律、法规的违法建筑" = .yes ∨ extensionFact check_da4b94333363_2 (e check_da4b94333363_2) = .yes) :=
  review_iff check_da4b94333363_2 e
example : tests check_da4b94333363_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《浙江省钱塘江管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893ce83809f9
原文节选
第二条（节选）　在本省行政区域内从事钱塘江河道水资源开发、利用、保护、管理和水害防治及相关的活动，适用本条例。
地域与主事项核对
-/
def check_8361e885f9b8_2 : Rule := ⟨"本省行政区域内", "从事钱塘江河道水资源开发、利用、保护、管理和水害防治及相关的活动", none⟩
theorem rule_8361e885f9b8_2 (e : Evidence) :
    matched (review check_8361e885f9b8_2 e) ↔ (e check_8361e885f9b8_2).withinArea "本省行政区域内" = .yes ∧
      (e check_8361e885f9b8_2).excluded = .no ∧
      ((e check_8361e885f9b8_2).primary "从事钱塘江河道水资源开发、利用、保护、管理和水害防治及相关的活动" = .yes ∨ extensionFact check_8361e885f9b8_2 (e check_8361e885f9b8_2) = .yes) :=
  review_iff check_8361e885f9b8_2 e
example : tests check_8361e885f9b8_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
