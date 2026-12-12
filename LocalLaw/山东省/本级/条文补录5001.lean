import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《山东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c465610541
原文节选
第二条（节选）　本省行政区域内的企业、事业、民办非企业单位和社会团体(以下统称用人单位)专业技术人员的继续教育适用本条例。
地域与主事项核对
-/
def check_b2caf5d37421_2 : Rule := ⟨"本省行政区域内", "的企业、事业、民办非企业单位和社会团体(以下统称用人单位)专业技术人员的继续教育", none⟩
theorem rule_b2caf5d37421_2 (e : Evidence) :
    matched (review check_b2caf5d37421_2 e) ↔ (e check_b2caf5d37421_2).withinArea "本省行政区域内" = .yes ∧
      (e check_b2caf5d37421_2).excluded = .no ∧
      ((e check_b2caf5d37421_2).primary "的企业、事业、民办非企业单位和社会团体(以下统称用人单位)专业技术人员的继续教育" = .yes ∨ extensionFact check_b2caf5d37421_2 (e check_b2caf5d37421_2) = .yes) :=
  review_iff check_b2caf5d37421_2 e
example : tests check_b2caf5d37421_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《山东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe289282922
原文节选
第二条（节选）　本条例适用于本省行政区域内专利创造、运用、保护、服务、管理以及相关活动。
地域与主事项核对
-/
def check_e0c05f06098e_2 : Rule := ⟨"本省行政区域内", "专利创造、运用、保护、服务、管理以及相关活动", none⟩
theorem rule_e0c05f06098e_2 (e : Evidence) :
    matched (review check_e0c05f06098e_2 e) ↔ (e check_e0c05f06098e_2).withinArea "本省行政区域内" = .yes ∧
      (e check_e0c05f06098e_2).excluded = .no ∧
      ((e check_e0c05f06098e_2).primary "专利创造、运用、保护、服务、管理以及相关活动" = .yes ∨ extensionFact check_e0c05f06098e_2 (e check_e0c05f06098e_2) = .yes) :=
  review_iff check_e0c05f06098e_2 e
example : tests check_e0c05f06098e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《山东省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9f8bb10d99
原文节选
第二条（节选）　本省行政区域内的中小企业促进工作适用本条例。
地域与主事项核对
-/
def check_6e5a65df1ffb_2 : Rule := ⟨"本省行政区域内", "的中小企业促进工作", none⟩
theorem rule_6e5a65df1ffb_2 (e : Evidence) :
    matched (review check_6e5a65df1ffb_2 e) ↔ (e check_6e5a65df1ffb_2).withinArea "本省行政区域内" = .yes ∧
      (e check_6e5a65df1ffb_2).excluded = .no ∧
      ((e check_6e5a65df1ffb_2).primary "的中小企业促进工作" = .yes ∨ extensionFact check_6e5a65df1ffb_2 (e check_6e5a65df1ffb_2) = .yes) :=
  review_iff check_6e5a65df1ffb_2 e
example : tests check_6e5a65df1ffb_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《山东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f8533291237
原文节选
第二条（节选）　在本省行政区域内从事农村供水以及相关活动，适用本条例。
地域与主事项核对
-/
def check_dc4831d2befc_2 : Rule := ⟨"本省行政区域内", "从事农村供水以及相关活动", none⟩
theorem rule_dc4831d2befc_2 (e : Evidence) :
    matched (review check_dc4831d2befc_2 e) ↔ (e check_dc4831d2befc_2).withinArea "本省行政区域内" = .yes ∧
      (e check_dc4831d2befc_2).excluded = .no ∧
      ((e check_dc4831d2befc_2).primary "从事农村供水以及相关活动" = .yes ∨ extensionFact check_dc4831d2befc_2 (e check_dc4831d2befc_2) = .yes) :=
  review_iff check_dc4831d2befc_2 e
example : tests check_dc4831d2befc_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第二条（节选）　本省行政区域内促进民营经济发展工作适用本条例。
地域与主事项核对
-/
def check_84990a8038d7_2 : Rule := ⟨"本省行政区域内", "促进民营经济发展工作", none⟩
theorem rule_84990a8038d7_2 (e : Evidence) :
    matched (review check_84990a8038d7_2 e) ↔ (e check_84990a8038d7_2).withinArea "本省行政区域内" = .yes ∧
      (e check_84990a8038d7_2).excluded = .no ∧
      ((e check_84990a8038d7_2).primary "促进民营经济发展工作" = .yes ∨ extensionFact check_84990a8038d7_2 (e check_84990a8038d7_2) = .yes) :=
  review_iff check_84990a8038d7_2 e
example : tests check_84990a8038d7_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第二条（节选）　本条例适用于本省行政区域内的河流、湖泊、水库、运河、渠道等地表水体和地下水体的污染防治。
地域与主事项核对
-/
def check_8979e7549857_2 : Rule := ⟨"本省行政区域内", "的河流、湖泊、水库、运河、渠道等地表水体和地下水体的污染防治", none⟩
theorem rule_8979e7549857_2 (e : Evidence) :
    matched (review check_8979e7549857_2 e) ↔ (e check_8979e7549857_2).withinArea "本省行政区域内" = .yes ∧
      (e check_8979e7549857_2).excluded = .no ∧
      ((e check_8979e7549857_2).primary "的河流、湖泊、水库、运河、渠道等地表水体和地下水体的污染防治" = .yes ∨ extensionFact check_8979e7549857_2 (e check_8979e7549857_2) = .yes) :=
  review_iff check_8979e7549857_2 e
example : tests check_8979e7549857_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
原文节选
第二条（节选）　本省行政区域内输送石油、天然气的管道（以下简称管道）的规划建设、运行保护、监督管理等活动，适用本条例。
地域与主事项核对
-/
def check_f8adb0b432aa_2 : Rule := ⟨"本省行政区域内", "输送石油、天然气的管道（以下简称管道）的规划建设、运行保护、监督管理等活动", none⟩
theorem rule_f8adb0b432aa_2 (e : Evidence) :
    matched (review check_f8adb0b432aa_2 e) ↔ (e check_f8adb0b432aa_2).withinArea "本省行政区域内" = .yes ∧
      (e check_f8adb0b432aa_2).excluded = .no ∧
      ((e check_f8adb0b432aa_2).primary "输送石油、天然气的管道（以下简称管道）的规划建设、运行保护、监督管理等活动" = .yes ∨ extensionFact check_f8adb0b432aa_2 (e check_f8adb0b432aa_2) = .yes) :=
  review_iff check_f8adb0b432aa_2 e
example : tests check_f8adb0b432aa_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《山东省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8185d890658
原文节选
第二条（节选）　在本省行政区域内从事职业教育及其保障监督等活动，适用本条例。
地域与主事项核对
-/
def check_e10d17b81038_2 : Rule := ⟨"本省行政区域内", "从事职业教育及其保障监督等活动", none⟩
theorem rule_e10d17b81038_2 (e : Evidence) :
    matched (review check_e10d17b81038_2 e) ↔ (e check_e10d17b81038_2).withinArea "本省行政区域内" = .yes ∧
      (e check_e10d17b81038_2).excluded = .no ∧
      ((e check_e10d17b81038_2).primary "从事职业教育及其保障监督等活动" = .yes ∨ extensionFact check_e10d17b81038_2 (e check_e10d17b81038_2) = .yes) :=
  review_iff check_e10d17b81038_2 e
example : tests check_e10d17b81038_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第二条（节选）　本省行政区域内黄河流域生态保护和高质量发展各类活动，适用本条例。
地域与主事项核对
-/
def check_74cfe4940d55_2 : Rule := ⟨"本省行政区域内", "黄河流域生态保护和高质量发展各类活动", none⟩
theorem rule_74cfe4940d55_2 (e : Evidence) :
    matched (review check_74cfe4940d55_2 e) ↔ (e check_74cfe4940d55_2).withinArea "本省行政区域内" = .yes ∧
      (e check_74cfe4940d55_2).excluded = .no ∧
      ((e check_74cfe4940d55_2).primary "黄河流域生态保护和高质量发展各类活动" = .yes ∨ extensionFact check_74cfe4940d55_2 (e check_74cfe4940d55_2) = .yes) :=
  review_iff check_74cfe4940d55_2 e
example : tests check_74cfe4940d55_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《山东省齐长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea13c3580fd3
原文节选
第二条（节选）　本省行政区域内齐长城的保护、研究、利用和监督管理等活动，适用本条例。
地域与主事项核对
-/
def check_9b110b0239be_2 : Rule := ⟨"本省行政区域内", "齐长城的保护、研究、利用和监督管理等活动", none⟩
theorem rule_9b110b0239be_2 (e : Evidence) :
    matched (review check_9b110b0239be_2 e) ↔ (e check_9b110b0239be_2).withinArea "本省行政区域内" = .yes ∧
      (e check_9b110b0239be_2).excluded = .no ∧
      ((e check_9b110b0239be_2).primary "齐长城的保护、研究、利用和监督管理等活动" = .yes ∨ extensionFact check_9b110b0239be_2 (e check_9b110b0239be_2) = .yes) :=
  review_iff check_9b110b0239be_2 e
example : tests check_9b110b0239be_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
