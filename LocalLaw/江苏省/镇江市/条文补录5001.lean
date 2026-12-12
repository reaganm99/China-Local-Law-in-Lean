import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第二条（节选）　本市行政区域内历史文化名城的规划、保护、利用和管理，适用本条例。
地域和管理活动扩展核对
-/
def check_cb9e1d1b3a21_2 : Rule := ⟨"本市行政区域内", "历史文化名城的规划、保护、利用", (some "和管理")⟩
theorem rule_cb9e1d1b3a21_2 (e : Evidence) :
    matched (review check_cb9e1d1b3a21_2 e) ↔ (e check_cb9e1d1b3a21_2).withinArea "本市行政区域内" = .yes ∧
      (e check_cb9e1d1b3a21_2).excluded = .no ∧
      ((e check_cb9e1d1b3a21_2).primary "历史文化名城的规划、保护、利用" = .yes ∨ extensionFact check_cb9e1d1b3a21_2 (e check_cb9e1d1b3a21_2) = .yes) :=
  review_iff check_cb9e1d1b3a21_2 e
example : tests check_cb9e1d1b3a21_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文节选
第二条（节选）　本市行政区域内的山体规划、保护、利用、管理等有关活动，适用本条例。
地域与主事项核对
-/
def check_f497d4000a5c_2 : Rule := ⟨"本市行政区域内", "的山体规划、保护、利用、管理等有关活动", none⟩
theorem rule_f497d4000a5c_2 (e : Evidence) :
    matched (review check_f497d4000a5c_2 e) ↔ (e check_f497d4000a5c_2).withinArea "本市行政区域内" = .yes ∧
      (e check_f497d4000a5c_2).excluded = .no ∧
      ((e check_f497d4000a5c_2).primary "的山体规划、保护、利用、管理等有关活动" = .yes ∨ extensionFact check_f497d4000a5c_2 (e check_f497d4000a5c_2) = .yes) :=
  review_iff check_f497d4000a5c_2 e
example : tests check_f497d4000a5c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
