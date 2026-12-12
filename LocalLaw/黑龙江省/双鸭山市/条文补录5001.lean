import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文节选
第二条（节选）　本市行政区域内的住宅物业管理及其相关活动适用本条例。
地域与主事项核对
-/
def check_a18a1f7e6601_2 : Rule := ⟨"本市行政区域内", "的住宅物业管理及其相关活动", none⟩
theorem rule_a18a1f7e6601_2 (e : Evidence) :
    matched (review check_a18a1f7e6601_2 e) ↔ (e check_a18a1f7e6601_2).withinArea "本市行政区域内" = .yes ∧
      (e check_a18a1f7e6601_2).excluded = .no ∧
      ((e check_a18a1f7e6601_2).primary "的住宅物业管理及其相关活动" = .yes ∨ extensionFact check_a18a1f7e6601_2 (e check_a18a1f7e6601_2) = .yes) :=
  review_iff check_a18a1f7e6601_2 e
example : tests check_a18a1f7e6601_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《双鸭山市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9bce5a25a76
原文节选
第二条（节选）　本市行政区域内煤矸石污染环境防治和综合利用适用本条例。
地域与主事项核对
-/
def check_b9de4df9ca9e_2 : Rule := ⟨"本市行政区域内", "煤矸石污染环境防治和综合利用", none⟩
theorem rule_b9de4df9ca9e_2 (e : Evidence) :
    matched (review check_b9de4df9ca9e_2 e) ↔ (e check_b9de4df9ca9e_2).withinArea "本市行政区域内" = .yes ∧
      (e check_b9de4df9ca9e_2).excluded = .no ∧
      ((e check_b9de4df9ca9e_2).primary "煤矸石污染环境防治和综合利用" = .yes ∨ extensionFact check_b9de4df9ca9e_2 (e check_b9de4df9ca9e_2) = .yes) :=
  review_iff check_b9de4df9ca9e_2 e
example : tests check_b9de4df9ca9e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《双鸭山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185852b664116a5
原文节选
第三条（节选）　本市行政区域内城市规划区及其他实行城市化管理的区域的餐厨垃圾产生、投放、收运、处置及监督管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_0a4ac5aa7591_3 : Rule := ⟨"本市行政区域内", "城市规划区及其他实行城市化管理的区域的餐厨垃圾产生、投放、收运、处置", (some "及监督管理活动")⟩
theorem rule_0a4ac5aa7591_3 (e : Evidence) :
    matched (review check_0a4ac5aa7591_3 e) ↔ (e check_0a4ac5aa7591_3).withinArea "本市行政区域内" = .yes ∧
      (e check_0a4ac5aa7591_3).excluded = .no ∧
      ((e check_0a4ac5aa7591_3).primary "城市规划区及其他实行城市化管理的区域的餐厨垃圾产生、投放、收运、处置" = .yes ∨ extensionFact check_0a4ac5aa7591_3 (e check_0a4ac5aa7591_3) = .yes) :=
  review_iff check_0a4ac5aa7591_3 e
example : tests check_0a4ac5aa7591_3 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
