import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第二条（节选）　本条例适用于本市行政区域内的残疾人保障工作。
地域与主事项核对
-/
def check_7040f54ed273_2 : Rule := ⟨"本市行政区域内", "的残疾人保障工作", none⟩
theorem rule_7040f54ed273_2 (e : Evidence) :
    matched (review check_7040f54ed273_2 e) ↔ (e check_7040f54ed273_2).withinArea "本市行政区域内" = .yes ∧
      (e check_7040f54ed273_2).excluded = .no ∧
      ((e check_7040f54ed273_2).primary "的残疾人保障工作" = .yes ∨ extensionFact check_7040f54ed273_2 (e check_7040f54ed273_2) = .yes) :=
  review_iff check_7040f54ed273_2 e
example : tests check_7040f54ed273_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第二条（节选）　本市行政区域内的火灾预防、扑救工作以及相关应急救援工作，适用本条例。
地域与主事项核对
-/
def check_e341f0e8bb79_2 : Rule := ⟨"本市行政区域内", "的火灾预防、扑救工作以及相关应急救援工作", none⟩
theorem rule_e341f0e8bb79_2 (e : Evidence) :
    matched (review check_e341f0e8bb79_2 e) ↔ (e check_e341f0e8bb79_2).withinArea "本市行政区域内" = .yes ∧
      (e check_e341f0e8bb79_2).excluded = .no ∧
      ((e check_e341f0e8bb79_2).primary "的火灾预防、扑救工作以及相关应急救援工作" = .yes ∨ extensionFact check_e341f0e8bb79_2 (e check_e341f0e8bb79_2) = .yes) :=
  review_iff check_e341f0e8bb79_2 e
example : tests check_e341f0e8bb79_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
