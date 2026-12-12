import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《毕节市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a0164a0287c
原文节选
第二条（节选）　本市行政区域内城市规划区及其他实行城市规划控制的区域的餐厨垃圾产生、收运、处置及监督管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_b7b60aeb3e06_2 : Rule := ⟨"本市行政区域内", "城市规划区及其他实行城市规划控制的区域的餐厨垃圾产生、收运、处置", (some "及监督管理活动")⟩
theorem rule_b7b60aeb3e06_2 (e : Evidence) :
    matched (review check_b7b60aeb3e06_2 e) ↔ (e check_b7b60aeb3e06_2).withinArea "本市行政区域内" = .yes ∧
      (e check_b7b60aeb3e06_2).excluded = .no ∧
      ((e check_b7b60aeb3e06_2).primary "城市规划区及其他实行城市规划控制的区域的餐厨垃圾产生、收运、处置" = .yes ∨ extensionFact check_b7b60aeb3e06_2 (e check_b7b60aeb3e06_2) = .yes) :=
  review_iff check_b7b60aeb3e06_2 e
example : tests check_b7b60aeb3e06_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
