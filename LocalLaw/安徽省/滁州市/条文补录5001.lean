import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《滁州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a169b8f58f4
原文节选
第二条（节选）　本条例适用于本市行政区域内城市建成区餐厨垃圾的产生、投放、收运、处置及相关监督管理活动。
地域和管理活动扩展核对
-/
def check_c34574dd3030_2 : Rule := ⟨"本市行政区域内", "城市建成区餐厨垃圾的产生、投放、收运、处置", (some "及相关监督管理活动")⟩
theorem rule_c34574dd3030_2 (e : Evidence) :
    matched (review check_c34574dd3030_2 e) ↔ (e check_c34574dd3030_2).withinArea "本市行政区域内" = .yes ∧
      (e check_c34574dd3030_2).excluded = .no ∧
      ((e check_c34574dd3030_2).primary "城市建成区餐厨垃圾的产生、投放、收运、处置" = .yes ∨ extensionFact check_c34574dd3030_2 (e check_c34574dd3030_2) = .yes) :=
  review_iff check_c34574dd3030_2 e
example : tests check_c34574dd3030_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
