import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文节选
第二条（节选）　本条例适用于本市行政区域内城市、县城建成区及其他实行城市化管理的区域。
地域与主事项核对
-/
def check_45e070625b82_2 : Rule := ⟨"本市行政区域内", "城市、县城建成区及其他实行城市化管理的区域", none⟩
theorem rule_45e070625b82_2 (e : Evidence) :
    matched (review check_45e070625b82_2 e) ↔ (e check_45e070625b82_2).withinArea "本市行政区域内" = .yes ∧
      (e check_45e070625b82_2).excluded = .no ∧
      ((e check_45e070625b82_2).primary "城市、县城建成区及其他实行城市化管理的区域" = .yes ∨ extensionFact check_45e070625b82_2 (e check_45e070625b82_2) = .yes) :=
  review_iff check_45e070625b82_2 e
example : tests check_45e070625b82_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《山南市实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb8573baf4339
原文节选
第二条（节选）　在本市行政区域内实施河长制湖长制适用本条例。
地域与主事项核对
-/
def check_cff69a0b8181_2 : Rule := ⟨"本市行政区域内", "实施河长制湖长制", none⟩
theorem rule_cff69a0b8181_2 (e : Evidence) :
    matched (review check_cff69a0b8181_2 e) ↔ (e check_cff69a0b8181_2).withinArea "本市行政区域内" = .yes ∧
      (e check_cff69a0b8181_2).excluded = .no ∧
      ((e check_cff69a0b8181_2).primary "实施河长制湖长制" = .yes ∨ extensionFact check_cff69a0b8181_2 (e check_cff69a0b8181_2) = .yes) :=
  review_iff check_cff69a0b8181_2 e
example : tests check_cff69a0b8181_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
