import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文节选
第二条（节选）　本市行政区域内城市公共交通的规划、建设、运营以及监督管理适用本条例。
地域和管理活动扩展核对
-/
def check_828faf43a59b_2 : Rule := ⟨"本市行政区域内", "城市公共交通的规划、建设、运营", (some "以及监督管理")⟩
theorem rule_828faf43a59b_2 (e : Evidence) :
    matched (review check_828faf43a59b_2 e) ↔ (e check_828faf43a59b_2).withinArea "本市行政区域内" = .yes ∧
      (e check_828faf43a59b_2).excluded = .no ∧
      ((e check_828faf43a59b_2).primary "城市公共交通的规划、建设、运营" = .yes ∨ extensionFact check_828faf43a59b_2 (e check_828faf43a59b_2) = .yes) :=
  review_iff check_828faf43a59b_2 e
example : tests check_828faf43a59b_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《黄冈市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767e8c536da0
原文节选
第二条（节选）　本条例适用于本市行政区域内既有住宅加装电梯工作及其相关活动。
地域与主事项核对
-/
def check_9b64ef0f7cd7_2 : Rule := ⟨"本市行政区域内", "既有住宅加装电梯工作及其相关活动", none⟩
theorem rule_9b64ef0f7cd7_2 (e : Evidence) :
    matched (review check_9b64ef0f7cd7_2 e) ↔ (e check_9b64ef0f7cd7_2).withinArea "本市行政区域内" = .yes ∧
      (e check_9b64ef0f7cd7_2).excluded = .no ∧
      ((e check_9b64ef0f7cd7_2).primary "既有住宅加装电梯工作及其相关活动" = .yes ∨ extensionFact check_9b64ef0f7cd7_2 (e check_9b64ef0f7cd7_2) = .yes) :=
  review_iff check_9b64ef0f7cd7_2 e
example : tests check_9b64ef0f7cd7_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
