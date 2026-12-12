import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第二条（节选）　本市行政区域内平安建设活动适用本条例。
地域与主事项核对
-/
def check_0031ec4127a1_2 : Rule := ⟨"本市行政区域内", "平安建设活动", none⟩
theorem rule_0031ec4127a1_2 (e : Evidence) :
    matched (review check_0031ec4127a1_2 e) ↔ (e check_0031ec4127a1_2).withinArea "本市行政区域内" = .yes ∧
      (e check_0031ec4127a1_2).excluded = .no ∧
      ((e check_0031ec4127a1_2).primary "平安建设活动" = .yes ∨ extensionFact check_0031ec4127a1_2 (e check_0031ec4127a1_2) = .yes) :=
  review_iff check_0031ec4127a1_2 e
example : tests check_0031ec4127a1_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第二条（节选）　本市行政区域内水资源开发、利用、节约、保护中的管理活动适用本条例。
地域与主事项核对
-/
def check_93c037c72ffe_2 : Rule := ⟨"本市行政区域内", "水资源开发、利用、节约、保护中的管理活动", none⟩
theorem rule_93c037c72ffe_2 (e : Evidence) :
    matched (review check_93c037c72ffe_2 e) ↔ (e check_93c037c72ffe_2).withinArea "本市行政区域内" = .yes ∧
      (e check_93c037c72ffe_2).excluded = .no ∧
      ((e check_93c037c72ffe_2).primary "水资源开发、利用、节约、保护中的管理活动" = .yes ∨ extensionFact check_93c037c72ffe_2 (e check_93c037c72ffe_2) = .yes) :=
  review_iff check_93c037c72ffe_2 e
example : tests check_93c037c72ffe_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第二条（节选）　本市行政区域内轨道交通的规划、建设、运营及其有关管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_22e2bec29548_2 : Rule := ⟨"本市行政区域内", "轨道交通的规划、建设、运营", (some "及其有关管理活动")⟩
theorem rule_22e2bec29548_2 (e : Evidence) :
    matched (review check_22e2bec29548_2 e) ↔ (e check_22e2bec29548_2).withinArea "本市行政区域内" = .yes ∧
      (e check_22e2bec29548_2).excluded = .no ∧
      ((e check_22e2bec29548_2).primary "轨道交通的规划、建设、运营" = .yes ∨ extensionFact check_22e2bec29548_2 (e check_22e2bec29548_2) = .yes) :=
  review_iff check_22e2bec29548_2 e
example : tests check_22e2bec29548_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《长沙市餐饮业油烟污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec3a5f5e
原文节选
第二条（节选）　本市行政区域内的餐饮业油烟污染防治及其监督管理活动适用本规定。
地域和管理活动扩展核对
-/
def check_50fd231f0d79_2 : Rule := ⟨"本市行政区域内", "的餐饮业油烟污染防治", (some "及其监督管理活动")⟩
theorem rule_50fd231f0d79_2 (e : Evidence) :
    matched (review check_50fd231f0d79_2 e) ↔ (e check_50fd231f0d79_2).withinArea "本市行政区域内" = .yes ∧
      (e check_50fd231f0d79_2).excluded = .no ∧
      ((e check_50fd231f0d79_2).primary "的餐饮业油烟污染防治" = .yes ∨ extensionFact check_50fd231f0d79_2 (e check_50fd231f0d79_2) = .yes) :=
  review_iff check_50fd231f0d79_2 e
example : tests check_50fd231f0d79_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
