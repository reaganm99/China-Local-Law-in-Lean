import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《南宁市奖励和保护见义勇为人员规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019052a4294f0ca1
原文节选
第二条（节选）　本规定适用于本市行政区域内见义勇为人员的奖励和保护。
地域与主事项核对
-/
def check_d3a0b07802f0_2 : Rule := ⟨"本市行政区域内", "见义勇为人员的奖励和保护", none⟩
theorem rule_d3a0b07802f0_2 (e : Evidence) :
    matched (review check_d3a0b07802f0_2 e) ↔ (e check_d3a0b07802f0_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d3a0b07802f0_2).excluded = .no ∧
      ((e check_d3a0b07802f0_2).primary "见义勇为人员的奖励和保护" = .yes ∨ extensionFact check_d3a0b07802f0_2 (e check_d3a0b07802f0_2) = .yes) :=
  review_iff check_d3a0b07802f0_2 e
example : tests check_d3a0b07802f0_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《南宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdd3a4390c7e
原文节选
第二条（节选）　本市行政区域内的殡葬活动及其管理适用本条例。
地域和管理活动扩展核对
-/
def check_cb2c1575f409_2 : Rule := ⟨"本市行政区域内", "的殡葬活动", (some "及其管理")⟩
theorem rule_cb2c1575f409_2 (e : Evidence) :
    matched (review check_cb2c1575f409_2 e) ↔ (e check_cb2c1575f409_2).withinArea "本市行政区域内" = .yes ∧
      (e check_cb2c1575f409_2).excluded = .no ∧
      ((e check_cb2c1575f409_2).primary "的殡葬活动" = .yes ∨ extensionFact check_cb2c1575f409_2 (e check_cb2c1575f409_2) = .yes) :=
  review_iff check_cb2c1575f409_2 e
example : tests check_cb2c1575f409_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《南宁市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baef7ce59231d
原文节选
第三条（节选）　本条例适用于本市行政区域内清真食品的生产经营及其监督管理等活动。
地域与主事项核对
-/
def check_5663b490f8fb_3 : Rule := ⟨"本市行政区域内", "清真食品的生产经营及其监督管理等活动", none⟩
theorem rule_5663b490f8fb_3 (e : Evidence) :
    matched (review check_5663b490f8fb_3 e) ↔ (e check_5663b490f8fb_3).withinArea "本市行政区域内" = .yes ∧
      (e check_5663b490f8fb_3).excluded = .no ∧
      ((e check_5663b490f8fb_3).primary "清真食品的生产经营及其监督管理等活动" = .yes ∨ extensionFact check_5663b490f8fb_3 (e check_5663b490f8fb_3) = .yes) :=
  review_iff check_5663b490f8fb_3 e
example : tests check_5663b490f8fb_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
原文节选
第二条（节选）　本条例适用于本市行政区域内郁江流域的水污染防治工作。
地域与主事项核对
-/
def check_04302eb74247_2 : Rule := ⟨"本市行政区域内", "郁江流域的水污染防治工作", none⟩
theorem rule_04302eb74247_2 (e : Evidence) :
    matched (review check_04302eb74247_2 e) ↔ (e check_04302eb74247_2).withinArea "本市行政区域内" = .yes ∧
      (e check_04302eb74247_2).excluded = .no ∧
      ((e check_04302eb74247_2).primary "郁江流域的水污染防治工作" = .yes ∨ extensionFact check_04302eb74247_2 (e check_04302eb74247_2) = .yes) :=
  review_iff check_04302eb74247_2 e
example : tests check_04302eb74247_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文节选
第二条（节选）　本市行政区域内饮用水水源的保护适用本条例。
地域与主事项核对
-/
def check_0c6ee43ad832_2 : Rule := ⟨"本市行政区域内", "饮用水水源的保护", none⟩
theorem rule_0c6ee43ad832_2 (e : Evidence) :
    matched (review check_0c6ee43ad832_2 e) ↔ (e check_0c6ee43ad832_2).withinArea "本市行政区域内" = .yes ∧
      (e check_0c6ee43ad832_2).excluded = .no ∧
      ((e check_0c6ee43ad832_2).primary "饮用水水源的保护" = .yes ∨ extensionFact check_0c6ee43ad832_2 (e check_0c6ee43ad832_2) = .yes) :=
  review_iff check_0c6ee43ad832_2 e
example : tests check_0c6ee43ad832_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
