import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第二条（节选）　本条例适用于本市行政区域内促进国际一流旅游城市建设相关工作。
地域与主事项核对
-/
def check_c2c9a1e27bee_2 : Rule := ⟨"本市行政区域内", "促进国际一流旅游城市建设相关工作", none⟩
theorem rule_c2c9a1e27bee_2 (e : Evidence) :
    matched (review check_c2c9a1e27bee_2 e) ↔ (e check_c2c9a1e27bee_2).withinArea "本市行政区域内" = .yes ∧
      (e check_c2c9a1e27bee_2).excluded = .no ∧
      ((e check_c2c9a1e27bee_2).primary "促进国际一流旅游城市建设相关工作" = .yes ∨ extensionFact check_c2c9a1e27bee_2 (e check_c2c9a1e27bee_2) = .yes) :=
  review_iff check_c2c9a1e27bee_2 e
example : tests check_c2c9a1e27bee_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第二条（节选）　本市行政区域内的住宅物业管理活动及其监督管理适用本条例。
地域和管理活动扩展核对
-/
def check_a896823fe225_2 : Rule := ⟨"本市行政区域内", "的住宅物业管理活动", (some "及其监督管理")⟩
theorem rule_a896823fe225_2 (e : Evidence) :
    matched (review check_a896823fe225_2 e) ↔ (e check_a896823fe225_2).withinArea "本市行政区域内" = .yes ∧
      (e check_a896823fe225_2).excluded = .no ∧
      ((e check_a896823fe225_2).primary "的住宅物业管理活动" = .yes ∨ extensionFact check_a896823fe225_2 (e check_a896823fe225_2) = .yes) :=
  review_iff check_a896823fe225_2 e
example : tests check_a896823fe225_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
