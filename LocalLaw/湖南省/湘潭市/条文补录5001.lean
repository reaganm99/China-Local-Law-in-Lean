import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《湘潭市韶山灌区工程管护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed6a30817848
原文节选
第二条（节选）　本市行政区域内韶山灌区工程的规划、建设、管理、保护、供水和用水适用本条例。
地域与主事项核对
-/
def check_21aae30947d7_2 : Rule := ⟨"本市行政区域内", "韶山灌区工程的规划、建设、管理、保护、供水和用水", none⟩
theorem rule_21aae30947d7_2 (e : Evidence) :
    matched (review check_21aae30947d7_2 e) ↔ (e check_21aae30947d7_2).withinArea "本市行政区域内" = .yes ∧
      (e check_21aae30947d7_2).excluded = .no ∧
      ((e check_21aae30947d7_2).primary "韶山灌区工程的规划、建设、管理、保护、供水和用水" = .yes ∨ extensionFact check_21aae30947d7_2 (e check_21aae30947d7_2) = .yes) :=
  review_iff check_21aae30947d7_2 e
example : tests check_21aae30947d7_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
