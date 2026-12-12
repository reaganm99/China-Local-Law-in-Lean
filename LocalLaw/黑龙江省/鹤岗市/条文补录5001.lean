import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《鹤岗市嘟噜河湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bf09e8e8b7dae
原文节选
第二条（节选）　本条例适用于本市行政区域内嘟噜河湿地保护、利用、修复及相关管理活动。
地域和管理活动扩展核对
-/
def check_8b0888674abe_2 : Rule := ⟨"本市行政区域内", "嘟噜河湿地保护、利用、修复", (some "及相关管理活动")⟩
theorem rule_8b0888674abe_2 (e : Evidence) :
    matched (review check_8b0888674abe_2 e) ↔ (e check_8b0888674abe_2).withinArea "本市行政区域内" = .yes ∧
      (e check_8b0888674abe_2).excluded = .no ∧
      ((e check_8b0888674abe_2).primary "嘟噜河湿地保护、利用、修复" = .yes ∨ extensionFact check_8b0888674abe_2 (e check_8b0888674abe_2) = .yes) :=
  review_iff check_8b0888674abe_2 e
example : tests check_8b0888674abe_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《鹤岗市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9c912774e29
原文节选
第二条（节选）　本市行政区域内建筑垃圾的产生、收集、贮存、运输、处置、利用及其监督管理等活动适用本条例。
地域与主事项核对
-/
def check_2c926536c027_2 : Rule := ⟨"本市行政区域内", "建筑垃圾的产生、收集、贮存、运输、处置、利用及其监督管理等活动", none⟩
theorem rule_2c926536c027_2 (e : Evidence) :
    matched (review check_2c926536c027_2 e) ↔ (e check_2c926536c027_2).withinArea "本市行政区域内" = .yes ∧
      (e check_2c926536c027_2).excluded = .no ∧
      ((e check_2c926536c027_2).primary "建筑垃圾的产生、收集、贮存、运输、处置、利用及其监督管理等活动" = .yes ∨ extensionFact check_2c926536c027_2 (e check_2c926536c027_2) = .yes) :=
  review_iff check_2c926536c027_2 e
example : tests check_2c926536c027_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《鹤岗市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9478e6484
原文节选
第二条（节选）　本市行政区域内制造、销售、使用祭祀用品及文明祭祀等活动适用本条例。
地域与主事项核对
-/
def check_c876273e193c_2 : Rule := ⟨"本市行政区域内", "制造、销售、使用祭祀用品及文明祭祀等活动", none⟩
theorem rule_c876273e193c_2 (e : Evidence) :
    matched (review check_c876273e193c_2 e) ↔ (e check_c876273e193c_2).withinArea "本市行政区域内" = .yes ∧
      (e check_c876273e193c_2).excluded = .no ∧
      ((e check_c876273e193c_2).primary "制造、销售、使用祭祀用品及文明祭祀等活动" = .yes ∨ extensionFact check_c876273e193c_2 (e check_c876273e193c_2) = .yes) :=
  review_iff check_c876273e193c_2 e
example : tests check_c876273e193c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《鹤岗市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9df0e6491
原文节选
第二条（节选）　本市行政区域内城市规划区及其他实行城市化管理区域的餐厨垃圾产生、投放、收集、运输、处置及监督管理适用本条例。
地域和管理活动扩展核对
-/
def check_98797d239613_2 : Rule := ⟨"本市行政区域内", "城市规划区及其他实行城市化管理区域的餐厨垃圾产生、投放、收集、运输、处置", (some "及监督管理")⟩
theorem rule_98797d239613_2 (e : Evidence) :
    matched (review check_98797d239613_2 e) ↔ (e check_98797d239613_2).withinArea "本市行政区域内" = .yes ∧
      (e check_98797d239613_2).excluded = .no ∧
      ((e check_98797d239613_2).primary "城市规划区及其他实行城市化管理区域的餐厨垃圾产生、投放、收集、运输、处置" = .yes ∨ extensionFact check_98797d239613_2 (e check_98797d239613_2) = .yes) :=
  review_iff check_98797d239613_2 e
example : tests check_98797d239613_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
