import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文节选
第二条（节选）　本市行政区域内的住宅物业管理活动及其监督管理工作适用本条例。
地域和管理活动扩展核对
-/
def check_a7d2d527fada_2 : Rule := ⟨"本市行政区域内", "的住宅物业管理活动", (some "及其监督管理工作")⟩
theorem rule_a7d2d527fada_2 (e : Evidence) :
    matched (review check_a7d2d527fada_2 e) ↔ (e check_a7d2d527fada_2).withinArea "本市行政区域内" = .yes ∧
      (e check_a7d2d527fada_2).excluded = .no ∧
      ((e check_a7d2d527fada_2).primary "的住宅物业管理活动" = .yes ∨ extensionFact check_a7d2d527fada_2 (e check_a7d2d527fada_2) = .yes) :=
  review_iff check_a7d2d527fada_2 e
example : tests check_a7d2d527fada_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《宜春市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a
原文节选
第二条（节选）　本市行政区域内的城区农贸市场的规划建设、经营规范和监督管理等活动适用本条例。
地域与主事项核对
-/
def check_b3ff1089132b_2 : Rule := ⟨"本市行政区域内", "的城区农贸市场的规划建设、经营规范和监督管理等活动", none⟩
theorem rule_b3ff1089132b_2 (e : Evidence) :
    matched (review check_b3ff1089132b_2 e) ↔ (e check_b3ff1089132b_2).withinArea "本市行政区域内" = .yes ∧
      (e check_b3ff1089132b_2).excluded = .no ∧
      ((e check_b3ff1089132b_2).primary "的城区农贸市场的规划建设、经营规范和监督管理等活动" = .yes ∨ extensionFact check_b3ff1089132b_2 (e check_b3ff1089132b_2) = .yes) :=
  review_iff check_b3ff1089132b_2 e
example : tests check_b3ff1089132b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
