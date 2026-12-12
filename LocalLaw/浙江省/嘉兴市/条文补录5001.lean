import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《嘉兴市智能网联车辆道路测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce0118552f83
原文节选
第二条（节选）　本市行政区域内智能网联车辆开展道路测试、应用活动以及相关监督管理工作适用本条例。
地域和管理活动扩展核对
-/
def check_2a059e1b9798_2 : Rule := ⟨"本市行政区域内", "智能网联车辆开展道路测试、应用活动", (some "以及相关监督管理工作")⟩
theorem rule_2a059e1b9798_2 (e : Evidence) :
    matched (review check_2a059e1b9798_2 e) ↔ (e check_2a059e1b9798_2).withinArea "本市行政区域内" = .yes ∧
      (e check_2a059e1b9798_2).excluded = .no ∧
      ((e check_2a059e1b9798_2).primary "智能网联车辆开展道路测试、应用活动" = .yes ∨ extensionFact check_2a059e1b9798_2 (e check_2a059e1b9798_2) = .yes) :=
  review_iff check_2a059e1b9798_2 e
example : tests check_2a059e1b9798_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《嘉兴市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d00b84d7c
原文节选
第二条（节选）　本市行政区域内的秸秆露天禁烧和综合利用工作适用本条例。
地域与主事项核对
-/
def check_29dd184984ab_2 : Rule := ⟨"本市行政区域内", "的秸秆露天禁烧和综合利用工作", none⟩
theorem rule_29dd184984ab_2 (e : Evidence) :
    matched (review check_29dd184984ab_2 e) ↔ (e check_29dd184984ab_2).withinArea "本市行政区域内" = .yes ∧
      (e check_29dd184984ab_2).excluded = .no ∧
      ((e check_29dd184984ab_2).primary "的秸秆露天禁烧和综合利用工作" = .yes ∨ extensionFact check_29dd184984ab_2 (e check_29dd184984ab_2) = .yes) :=
  review_iff check_29dd184984ab_2 e
example : tests check_29dd184984ab_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
