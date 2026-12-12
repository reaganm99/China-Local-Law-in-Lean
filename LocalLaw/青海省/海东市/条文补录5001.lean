import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
原文节选
第二条（节选）　本市行政区域内乡村旅游的规划建设、产业发展、服务保障和监督管理等活动，适用本条例。
地域与主事项核对
-/
def check_63da0db82e1a_2 : Rule := ⟨"本市行政区域内", "乡村旅游的规划建设、产业发展、服务保障和监督管理等活动", none⟩
theorem rule_63da0db82e1a_2 (e : Evidence) :
    matched (review check_63da0db82e1a_2 e) ↔ (e check_63da0db82e1a_2).withinArea "本市行政区域内" = .yes ∧
      (e check_63da0db82e1a_2).excluded = .no ∧
      ((e check_63da0db82e1a_2).primary "乡村旅游的规划建设、产业发展、服务保障和监督管理等活动" = .yes ∨ extensionFact check_63da0db82e1a_2 (e check_63da0db82e1a_2) = .yes) :=
  review_iff check_63da0db82e1a_2 e
example : tests check_63da0db82e1a_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
