import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《来宾市公共文化体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fa0269820706
原文节选
第二条（节选）　本市行政区域内公共文化体育设施的开放、服务和管理，适用本条例。
地域和管理活动扩展核对
-/
def check_95eacf9f6f5d_2 : Rule := ⟨"本市行政区域内", "公共文化体育设施的开放、服务", (some "和管理")⟩
theorem rule_95eacf9f6f5d_2 (e : Evidence) :
    matched (review check_95eacf9f6f5d_2 e) ↔ (e check_95eacf9f6f5d_2).withinArea "本市行政区域内" = .yes ∧
      (e check_95eacf9f6f5d_2).excluded = .no ∧
      ((e check_95eacf9f6f5d_2).primary "公共文化体育设施的开放、服务" = .yes ∨ extensionFact check_95eacf9f6f5d_2 (e check_95eacf9f6f5d_2) = .yes) :=
  review_iff check_95eacf9f6f5d_2 e
example : tests check_95eacf9f6f5d_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第二条（节选）　本市行政区域内北之江流域水资源的保护、节约、开发、利用和管理，适用本条例。
地域和管理活动扩展核对
-/
def check_657404751534_2 : Rule := ⟨"本市行政区域内", "北之江流域水资源的保护、节约、开发、利用", (some "和管理")⟩
theorem rule_657404751534_2 (e : Evidence) :
    matched (review check_657404751534_2 e) ↔ (e check_657404751534_2).withinArea "本市行政区域内" = .yes ∧
      (e check_657404751534_2).excluded = .no ∧
      ((e check_657404751534_2).primary "北之江流域水资源的保护、节约、开发、利用" = .yes ∨ extensionFact check_657404751534_2 (e check_657404751534_2) = .yes) :=
  review_iff check_657404751534_2 e
example : tests check_657404751534_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《来宾市高层建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2
原文节选
第二条（节选）　本条例适用于本市行政区域内已投入使用的高层建筑的日常消防安全管理。
地域与主事项核对
-/
def check_414f7201db68_2 : Rule := ⟨"本市行政区域内", "已投入使用的高层建筑的日常消防安全管理", none⟩
theorem rule_414f7201db68_2 (e : Evidence) :
    matched (review check_414f7201db68_2 e) ↔ (e check_414f7201db68_2).withinArea "本市行政区域内" = .yes ∧
      (e check_414f7201db68_2).excluded = .no ∧
      ((e check_414f7201db68_2).primary "已投入使用的高层建筑的日常消防安全管理" = .yes ∨ extensionFact check_414f7201db68_2 (e check_414f7201db68_2) = .yes) :=
  review_iff check_414f7201db68_2 e
example : tests check_414f7201db68_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
