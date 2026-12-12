import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第二条（节选）　本条例适用于本市行政区域内为促进全域旅游发展而开展的规划、建设、管理等活动。
地域与主事项核对
-/
def check_3511dabcf897_2 : Rule := ⟨"本市行政区域内", "为促进全域旅游发展而开展的规划、建设、管理等活动", none⟩
theorem rule_3511dabcf897_2 (e : Evidence) :
    matched (review check_3511dabcf897_2 e) ↔ (e check_3511dabcf897_2).withinArea "本市行政区域内" = .yes ∧
      (e check_3511dabcf897_2).excluded = .no ∧
      ((e check_3511dabcf897_2).primary "为促进全域旅游发展而开展的规划、建设、管理等活动" = .yes ∨ extensionFact check_3511dabcf897_2 (e check_3511dabcf897_2) = .yes) :=
  review_iff check_3511dabcf897_2 e
example : tests check_3511dabcf897_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《张家界市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9d00c02065b
原文节选
第二条（节选）　本市行政区域内古树名木及古树后续资源的保护管理适用本条例。
地域与主事项核对
-/
def check_2a9fef91f002_2 : Rule := ⟨"本市行政区域内", "古树名木及古树后续资源的保护管理", none⟩
theorem rule_2a9fef91f002_2 (e : Evidence) :
    matched (review check_2a9fef91f002_2 e) ↔ (e check_2a9fef91f002_2).withinArea "本市行政区域内" = .yes ∧
      (e check_2a9fef91f002_2).excluded = .no ∧
      ((e check_2a9fef91f002_2).primary "古树名木及古树后续资源的保护管理" = .yes ∨ extensionFact check_2a9fef91f002_2 (e check_2a9fef91f002_2) = .yes) :=
  review_iff check_2a9fef91f002_2 e
example : tests check_2a9fef91f002_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《张家界市城乡建筑风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed
原文节选
第二条（节选）　本市行政区域内城乡建筑风貌的规划、设计、建设、改造、保护及相关管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_bad13381ab3a_2 : Rule := ⟨"本市行政区域内", "城乡建筑风貌的规划、设计、建设、改造、保护", (some "及相关管理活动")⟩
theorem rule_bad13381ab3a_2 (e : Evidence) :
    matched (review check_bad13381ab3a_2 e) ↔ (e check_bad13381ab3a_2).withinArea "本市行政区域内" = .yes ∧
      (e check_bad13381ab3a_2).excluded = .no ∧
      ((e check_bad13381ab3a_2).primary "城乡建筑风貌的规划、设计、建设、改造、保护" = .yes ∨ extensionFact check_bad13381ab3a_2 (e check_bad13381ab3a_2) = .yes) :=
  review_iff check_bad13381ab3a_2 e
example : tests check_bad13381ab3a_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《张家界市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449147f516f77
原文节选
第一条（节选）　本规定适用于本市行政区域内森林防火区、农业生产区的野外用火监督管理活动。
地域与主事项核对
-/
def check_5ce60a540aba_1 : Rule := ⟨"本市行政区域内", "森林防火区、农业生产区的野外用火监督管理活动", none⟩
theorem rule_5ce60a540aba_1 (e : Evidence) :
    matched (review check_5ce60a540aba_1 e) ↔ (e check_5ce60a540aba_1).withinArea "本市行政区域内" = .yes ∧
      (e check_5ce60a540aba_1).excluded = .no ∧
      ((e check_5ce60a540aba_1).primary "森林防火区、农业生产区的野外用火监督管理活动" = .yes ∨ extensionFact check_5ce60a540aba_1 (e check_5ce60a540aba_1) = .yes) :=
  review_iff check_5ce60a540aba_1 e
example : tests check_5ce60a540aba_1 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
