import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第二条（节选）　本省行政区域内各类企业开展工资集体协商适用本条例。
地域与主事项核对
-/
def check_872e9c994410_2 : Rule := ⟨"本省行政区域内", "各类企业开展工资集体协商", none⟩
theorem rule_872e9c994410_2 (e : Evidence) :
    matched (review check_872e9c994410_2 e) ↔ (e check_872e9c994410_2).withinArea "本省行政区域内" = .yes ∧
      (e check_872e9c994410_2).excluded = .no ∧
      ((e check_872e9c994410_2).primary "各类企业开展工资集体协商" = .yes ∨ extensionFact check_872e9c994410_2 (e check_872e9c994410_2) = .yes) :=
  review_iff check_872e9c994410_2 e
example : tests check_872e9c994410_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《辽宁省地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b299e541d1f44
原文节选
第二条（节选）　本省行政区域内地方储备粮的计划、收购、储存、轮换、销售、动用和监督管理等活动适用本条例。
地域与主事项核对
-/
def check_65ef02f4cd23_2 : Rule := ⟨"本省行政区域内", "地方储备粮的计划、收购、储存、轮换、销售、动用和监督管理等活动", none⟩
theorem rule_65ef02f4cd23_2 (e : Evidence) :
    matched (review check_65ef02f4cd23_2 e) ↔ (e check_65ef02f4cd23_2).withinArea "本省行政区域内" = .yes ∧
      (e check_65ef02f4cd23_2).excluded = .no ∧
      ((e check_65ef02f4cd23_2).primary "地方储备粮的计划、收购、储存、轮换、销售、动用和监督管理等活动" = .yes ∨ extensionFact check_65ef02f4cd23_2 (e check_65ef02f4cd23_2) = .yes) :=
  review_iff check_65ef02f4cd23_2 e
example : tests check_65ef02f4cd23_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《辽宁省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e09876830209e
原文节选
第二条（节选）　本省行政区域内的城市更新活动及其监督管理适用本条例。
地域和管理活动扩展核对
-/
def check_5989b6e871b5_2 : Rule := ⟨"本省行政区域内", "的城市更新活动", (some "及其监督管理")⟩
theorem rule_5989b6e871b5_2 (e : Evidence) :
    matched (review check_5989b6e871b5_2 e) ↔ (e check_5989b6e871b5_2).withinArea "本省行政区域内" = .yes ∧
      (e check_5989b6e871b5_2).excluded = .no ∧
      ((e check_5989b6e871b5_2).primary "的城市更新活动" = .yes ∨ extensionFact check_5989b6e871b5_2 (e check_5989b6e871b5_2) = .yes) :=
  review_iff check_5989b6e871b5_2 e
example : tests check_5989b6e871b5_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60
原文节选
第二条（节选）　本省行政区域内的残疾人保障工作，适用本办法。
地域与主事项核对
-/
def check_2bc7a145b9b5_2 : Rule := ⟨"本省行政区域内", "的残疾人保障工作", none⟩
theorem rule_2bc7a145b9b5_2 (e : Evidence) :
    matched (review check_2bc7a145b9b5_2 e) ↔ (e check_2bc7a145b9b5_2).withinArea "本省行政区域内" = .yes ∧
      (e check_2bc7a145b9b5_2).excluded = .no ∧
      ((e check_2bc7a145b9b5_2).primary "的残疾人保障工作" = .yes ∨ extensionFact check_2bc7a145b9b5_2 (e check_2bc7a145b9b5_2) = .yes) :=
  review_iff check_2bc7a145b9b5_2 e
example : tests check_2bc7a145b9b5_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第二条（节选）　本条例适用于本省行政区域内的江河、湖泊、水库、渠道等地表水体和地下水体的污染防治。
地域与主事项核对
-/
def check_759fe2726129_2 : Rule := ⟨"本省行政区域内", "的江河、湖泊、水库、渠道等地表水体和地下水体的污染防治", none⟩
theorem rule_759fe2726129_2 (e : Evidence) :
    matched (review check_759fe2726129_2 e) ↔ (e check_759fe2726129_2).withinArea "本省行政区域内" = .yes ∧
      (e check_759fe2726129_2).excluded = .no ∧
      ((e check_759fe2726129_2).primary "的江河、湖泊、水库、渠道等地表水体和地下水体的污染防治" = .yes ∨ extensionFact check_759fe2726129_2 (e check_759fe2726129_2) = .yes) :=
  review_iff check_759fe2726129_2 e
example : tests check_759fe2726129_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《辽宁省河长湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8359ac1e3029
原文节选
第二条（节选）　在本省行政区域内实施河长湖长制适用本条例。
地域与主事项核对
-/
def check_a4039624d036_2 : Rule := ⟨"本省行政区域内", "实施河长湖长制", none⟩
theorem rule_a4039624d036_2 (e : Evidence) :
    matched (review check_a4039624d036_2 e) ↔ (e check_a4039624d036_2).withinArea "本省行政区域内" = .yes ∧
      (e check_a4039624d036_2).excluded = .no ∧
      ((e check_a4039624d036_2).primary "实施河长湖长制" = .yes ∨ extensionFact check_a4039624d036_2 (e check_a4039624d036_2) = .yes) :=
  review_iff check_a4039624d036_2 e
example : tests check_a4039624d036_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《辽宁省牛河梁遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b341cc2086fa9
原文节选
第二条（节选）　本省行政区域内牛河梁遗址的保护、管理、研究和利用等活动，适用本条例。
地域与主事项核对
-/
def check_0d324779ffc9_2 : Rule := ⟨"本省行政区域内", "牛河梁遗址的保护、管理、研究和利用等活动", none⟩
theorem rule_0d324779ffc9_2 (e : Evidence) :
    matched (review check_0d324779ffc9_2 e) ↔ (e check_0d324779ffc9_2).withinArea "本省行政区域内" = .yes ∧
      (e check_0d324779ffc9_2).excluded = .no ∧
      ((e check_0d324779ffc9_2).primary "牛河梁遗址的保护、管理、研究和利用等活动" = .yes ∨ extensionFact check_0d324779ffc9_2 (e check_0d324779ffc9_2) = .yes) :=
  review_iff check_0d324779ffc9_2 e
example : tests check_0d324779ffc9_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第二条（节选）　本省行政区域内职业学校教育、职业培训及其相关管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_b0b24fbeb586_2 : Rule := ⟨"本省行政区域内", "职业学校教育、职业培训", (some "及其相关管理活动")⟩
theorem rule_b0b24fbeb586_2 (e : Evidence) :
    matched (review check_b0b24fbeb586_2 e) ↔ (e check_b0b24fbeb586_2).withinArea "本省行政区域内" = .yes ∧
      (e check_b0b24fbeb586_2).excluded = .no ∧
      ((e check_b0b24fbeb586_2).primary "职业学校教育、职业培训" = .yes ∨ extensionFact check_b0b24fbeb586_2 (e check_b0b24fbeb586_2) = .yes) :=
  review_iff check_b0b24fbeb586_2 e
example : tests check_b0b24fbeb586_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
原文节选
第二条（节选）　本省行政区域内的节约用水及其监督管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_cb89febb3c18_2 : Rule := ⟨"本省行政区域内", "的节约用水", (some "及其监督管理活动")⟩
theorem rule_cb89febb3c18_2 (e : Evidence) :
    matched (review check_cb89febb3c18_2 e) ↔ (e check_cb89febb3c18_2).withinArea "本省行政区域内" = .yes ∧
      (e check_cb89febb3c18_2).excluded = .no ∧
      ((e check_cb89febb3c18_2).primary "的节约用水" = .yes ∨ extensionFact check_cb89febb3c18_2 (e check_cb89febb3c18_2) = .yes) :=
  review_iff check_cb89febb3c18_2 e
example : tests check_cb89febb3c18_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《辽宁省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192660718095757
原文节选
第二条（节选）　本省行政区域内从事黑土地保护、利用和相关治理、修复等活动，适用本条例。
地域与主事项核对
-/
def check_84b33b841b09_2 : Rule := ⟨"本省行政区域内", "从事黑土地保护、利用和相关治理、修复等活动", none⟩
theorem rule_84b33b841b09_2 (e : Evidence) :
    matched (review check_84b33b841b09_2 e) ↔ (e check_84b33b841b09_2).withinArea "本省行政区域内" = .yes ∧
      (e check_84b33b841b09_2).excluded = .no ∧
      ((e check_84b33b841b09_2).primary "从事黑土地保护、利用和相关治理、修复等活动" = .yes ∨ extensionFact check_84b33b841b09_2 (e check_84b33b841b09_2) = .yes) :=
  review_iff check_84b33b841b09_2 e
example : tests check_84b33b841b09_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
