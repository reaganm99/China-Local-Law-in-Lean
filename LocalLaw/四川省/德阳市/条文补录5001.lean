import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《德阳市社区治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24a6af02564d
原文节选
第二条（节选）　本市行政区域内的社区治理活动适用本条例。
地域与主事项核对
-/
def check_62f0ed91e0b8_2 : Rule := ⟨"本市行政区域内", "的社区治理活动", none⟩
theorem rule_62f0ed91e0b8_2 (e : Evidence) :
    matched (review check_62f0ed91e0b8_2 e) ↔ (e check_62f0ed91e0b8_2).withinArea "本市行政区域内" = .yes ∧
      (e check_62f0ed91e0b8_2).excluded = .no ∧
      ((e check_62f0ed91e0b8_2).primary "的社区治理活动" = .yes ∨ extensionFact check_62f0ed91e0b8_2 (e check_62f0ed91e0b8_2) = .yes) :=
  review_iff check_62f0ed91e0b8_2 e
example : tests check_62f0ed91e0b8_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
