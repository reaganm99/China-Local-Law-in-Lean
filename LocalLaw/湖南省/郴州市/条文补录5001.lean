import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
原文节选
第二条（节选）　本市行政区域内历史文化名城、名镇、名村的申报与预保护、规划与保护、管理与利用等活动，适用本条例。
地域与主事项核对
-/
def check_4b5aa0d8d87f_2 : Rule := ⟨"本市行政区域内", "历史文化名城、名镇、名村的申报与预保护、规划与保护、管理与利用等活动", none⟩
theorem rule_4b5aa0d8d87f_2 (e : Evidence) :
    matched (review check_4b5aa0d8d87f_2 e) ↔ (e check_4b5aa0d8d87f_2).withinArea "本市行政区域内" = .yes ∧
      (e check_4b5aa0d8d87f_2).excluded = .no ∧
      ((e check_4b5aa0d8d87f_2).primary "历史文化名城、名镇、名村的申报与预保护、规划与保护、管理与利用等活动" = .yes ∨ extensionFact check_4b5aa0d8d87f_2 (e check_4b5aa0d8d87f_2) = .yes) :=
  review_iff check_4b5aa0d8d87f_2 e
example : tests check_4b5aa0d8d87f_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《郴州野外用火管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4b00a0620808
原文节选
第一条（节选）　本规定适用于本市行政区域内森林防火区、农业生产生活区的野外用火监督管理活动。
地域与主事项核对
-/
def check_195b8d762a95_1 : Rule := ⟨"本市行政区域内", "森林防火区、农业生产生活区的野外用火监督管理活动", none⟩
theorem rule_195b8d762a95_1 (e : Evidence) :
    matched (review check_195b8d762a95_1 e) ↔ (e check_195b8d762a95_1).withinArea "本市行政区域内" = .yes ∧
      (e check_195b8d762a95_1).excluded = .no ∧
      ((e check_195b8d762a95_1).primary "森林防火区、农业生产生活区的野外用火监督管理活动" = .yes ∨ extensionFact check_195b8d762a95_1 (e check_195b8d762a95_1) = .yes) :=
  review_iff check_195b8d762a95_1 e
example : tests check_195b8d762a95_1 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
