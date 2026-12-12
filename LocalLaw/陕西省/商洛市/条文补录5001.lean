import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《商洛市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ab208994bb0
原文节选
第二条（节选）　本市行政区域内陕南民歌的保护传承、创新发展、传播交流等适用本条例。
地域与主事项核对
-/
def check_b5ce8fb7e257_2 : Rule := ⟨"本市行政区域内", "陕南民歌的保护传承、创新发展、传播交流等", none⟩
theorem rule_b5ce8fb7e257_2 (e : Evidence) :
    matched (review check_b5ce8fb7e257_2 e) ↔ (e check_b5ce8fb7e257_2).withinArea "本市行政区域内" = .yes ∧
      (e check_b5ce8fb7e257_2).excluded = .no ∧
      ((e check_b5ce8fb7e257_2).primary "陕南民歌的保护传承、创新发展、传播交流等" = .yes ∨ extensionFact check_b5ce8fb7e257_2 (e check_b5ce8fb7e257_2) = .yes) :=
  review_iff check_b5ce8fb7e257_2 e
example : tests check_b5ce8fb7e257_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《商洛市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ab670144ffc
原文节选
第二条（节选）　本市行政区域内非物质文化遗产的保护、保存、传承、利用和管理适用本条例。
地域和管理活动扩展核对
-/
def check_3a9cfdb4771e_2 : Rule := ⟨"本市行政区域内", "非物质文化遗产的保护、保存、传承、利用", (some "和管理")⟩
theorem rule_3a9cfdb4771e_2 (e : Evidence) :
    matched (review check_3a9cfdb4771e_2 e) ↔ (e check_3a9cfdb4771e_2).withinArea "本市行政区域内" = .yes ∧
      (e check_3a9cfdb4771e_2).excluded = .no ∧
      ((e check_3a9cfdb4771e_2).primary "非物质文化遗产的保护、保存、传承、利用" = .yes ∨ extensionFact check_3a9cfdb4771e_2 (e check_3a9cfdb4771e_2) = .yes) :=
  review_iff check_3a9cfdb4771e_2 e
example : tests check_3a9cfdb4771e_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
