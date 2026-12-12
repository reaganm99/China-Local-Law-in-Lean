import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文节选
第二条（节选）　本市行政区域内住宅小区的物业管理以及相关监督管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_690be2bd64f6_2 : Rule := ⟨"本市行政区域内", "住宅小区的物业管理", (some "以及相关监督管理活动")⟩
theorem rule_690be2bd64f6_2 (e : Evidence) :
    matched (review check_690be2bd64f6_2 e) ↔ (e check_690be2bd64f6_2).withinArea "本市行政区域内" = .yes ∧
      (e check_690be2bd64f6_2).excluded = .no ∧
      ((e check_690be2bd64f6_2).primary "住宅小区的物业管理" = .yes ∨ extensionFact check_690be2bd64f6_2 (e check_690be2bd64f6_2) = .yes) :=
  review_iff check_690be2bd64f6_2 e
example : tests check_690be2bd64f6_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第三条（节选）　本市行政区域内红色文化物质资源的保存与保护、沂蒙精神的传承与弘扬，适用本条例。
地域与主事项核对
-/
def check_8f262eb76525_3 : Rule := ⟨"本市行政区域内", "红色文化物质资源的保存与保护、沂蒙精神的传承与弘扬", none⟩
theorem rule_8f262eb76525_3 (e : Evidence) :
    matched (review check_8f262eb76525_3 e) ↔ (e check_8f262eb76525_3).withinArea "本市行政区域内" = .yes ∧
      (e check_8f262eb76525_3).excluded = .no ∧
      ((e check_8f262eb76525_3).primary "红色文化物质资源的保存与保护、沂蒙精神的传承与弘扬" = .yes ∨ extensionFact check_8f262eb76525_3 (e check_8f262eb76525_3) = .yes) :=
  review_iff check_8f262eb76525_3 e
example : tests check_8f262eb76525_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
