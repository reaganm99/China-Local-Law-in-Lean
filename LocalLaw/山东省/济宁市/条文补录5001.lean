import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《济宁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0
原文节选
第二条（节选）　本市行政区域内古树名木的保护和管理适用本条例。
地域和管理活动扩展核对
-/
def check_e692d64eda79_2 : Rule := ⟨"本市行政区域内", "古树名木的保护", (some "和管理")⟩
theorem rule_e692d64eda79_2 (e : Evidence) :
    matched (review check_e692d64eda79_2 e) ↔ (e check_e692d64eda79_2).withinArea "本市行政区域内" = .yes ∧
      (e check_e692d64eda79_2).excluded = .no ∧
      ((e check_e692d64eda79_2).primary "古树名木的保护" = .yes ∨ extensionFact check_e692d64eda79_2 (e check_e692d64eda79_2) = .yes) :=
  review_iff check_e692d64eda79_2 e
example : tests check_e692d64eda79_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第二条（节选）　本市行政区域内智慧城市的建设、管理及促进活动适用本条例。
地域与主事项核对
-/
def check_9749cb09df81_2 : Rule := ⟨"本市行政区域内", "智慧城市的建设、管理及促进活动", none⟩
theorem rule_9749cb09df81_2 (e : Evidence) :
    matched (review check_9749cb09df81_2 e) ↔ (e check_9749cb09df81_2).withinArea "本市行政区域内" = .yes ∧
      (e check_9749cb09df81_2).excluded = .no ∧
      ((e check_9749cb09df81_2).primary "智慧城市的建设、管理及促进活动" = .yes ∨ extensionFact check_9749cb09df81_2 (e check_9749cb09df81_2) = .yes) :=
  review_iff check_9749cb09df81_2 e
example : tests check_9749cb09df81_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第二条（节选）　本市行政区域内泗河保护管理、防洪安全、开发利用适用本条例。
地域与主事项核对
-/
def check_e4bb4907277a_2 : Rule := ⟨"本市行政区域内", "泗河保护管理、防洪安全、开发利用", none⟩
theorem rule_e4bb4907277a_2 (e : Evidence) :
    matched (review check_e4bb4907277a_2 e) ↔ (e check_e4bb4907277a_2).withinArea "本市行政区域内" = .yes ∧
      (e check_e4bb4907277a_2).excluded = .no ∧
      ((e check_e4bb4907277a_2).primary "泗河保护管理、防洪安全、开发利用" = .yes ∨ extensionFact check_e4bb4907277a_2 (e check_e4bb4907277a_2) = .yes) :=
  review_iff check_e4bb4907277a_2 e
example : tests check_e4bb4907277a_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《济宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f795ed435dd4
原文节选
第二条（节选）　本市行政区域内的消防工作适用本条例。
地域与主事项核对
-/
def check_63a70e1be7d2_2 : Rule := ⟨"本市行政区域内", "的消防工作", none⟩
theorem rule_63a70e1be7d2_2 (e : Evidence) :
    matched (review check_63a70e1be7d2_2 e) ↔ (e check_63a70e1be7d2_2).withinArea "本市行政区域内" = .yes ∧
      (e check_63a70e1be7d2_2).excluded = .no ∧
      ((e check_63a70e1be7d2_2).primary "的消防工作" = .yes ∨ extensionFact check_63a70e1be7d2_2 (e check_63a70e1be7d2_2) = .yes) :=
  review_iff check_63a70e1be7d2_2 e
example : tests check_63a70e1be7d2_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
