import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《延安市安塞腰鼓保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec03d0490ed6
原文节选
第二条（节选）　本市行政区域内安塞腰鼓的保护传承、创新发展、科学利用适用本条例。
地域与主事项核对
-/
def check_dc808ef86621_2 : Rule := ⟨"本市行政区域内", "安塞腰鼓的保护传承、创新发展、科学利用", none⟩
theorem rule_dc808ef86621_2 (e : Evidence) :
    matched (review check_dc808ef86621_2 e) ↔ (e check_dc808ef86621_2).withinArea "本市行政区域内" = .yes ∧
      (e check_dc808ef86621_2).excluded = .no ∧
      ((e check_dc808ef86621_2).primary "安塞腰鼓的保护传承、创新发展、科学利用" = .yes ∨ extensionFact check_dc808ef86621_2 (e check_dc808ef86621_2) = .yes) :=
  review_iff check_dc808ef86621_2 e
example : tests check_dc808ef86621_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《延安市行政审批中介服务规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342651284118
原文节选
第二条（节选）　在本市行政区域内开展行政审批中介服务适用本规定。
地域与主事项核对
-/
def check_46148f3ee559_2 : Rule := ⟨"本市行政区域内", "开展行政审批中介服务", none⟩
theorem rule_46148f3ee559_2 (e : Evidence) :
    matched (review check_46148f3ee559_2 e) ↔ (e check_46148f3ee559_2).withinArea "本市行政区域内" = .yes ∧
      (e check_46148f3ee559_2).excluded = .no ∧
      ((e check_46148f3ee559_2).primary "开展行政审批中介服务" = .yes ∨ extensionFact check_46148f3ee559_2 (e check_46148f3ee559_2) = .yes) :=
  review_iff check_46148f3ee559_2 e
example : tests check_46148f3ee559_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文节选
第二条（节选）　本市行政区域内非物质文化遗产的保护、保存和管理适用本条例。
地域和管理活动扩展核对
-/
def check_1a8d9de1585a_2 : Rule := ⟨"本市行政区域内", "非物质文化遗产的保护、保存", (some "和管理")⟩
theorem rule_1a8d9de1585a_2 (e : Evidence) :
    matched (review check_1a8d9de1585a_2 e) ↔ (e check_1a8d9de1585a_2).withinArea "本市行政区域内" = .yes ∧
      (e check_1a8d9de1585a_2).excluded = .no ∧
      ((e check_1a8d9de1585a_2).primary "非物质文化遗产的保护、保存" = .yes ∨ extensionFact check_1a8d9de1585a_2 (e check_1a8d9de1585a_2) = .yes) :=
  review_iff check_1a8d9de1585a_2 e
example : tests check_1a8d9de1585a_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
