import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第二条（节选）　本条例适用于本市行政区域内湘江的水资源保护、河湖岸线管理、水污染防治等活动。
地域与主事项核对
-/
def check_1c72648fcff6_2 : Rule := ⟨"本市行政区域内", "湘江的水资源保护、河湖岸线管理、水污染防治等活动", none⟩
theorem rule_1c72648fcff6_2 (e : Evidence) :
    matched (review check_1c72648fcff6_2 e) ↔ (e check_1c72648fcff6_2).withinArea "本市行政区域内" = .yes ∧
      (e check_1c72648fcff6_2).excluded = .no ∧
      ((e check_1c72648fcff6_2).primary "湘江的水资源保护、河湖岸线管理、水污染防治等活动" = .yes ∨ extensionFact check_1c72648fcff6_2 (e check_1c72648fcff6_2) = .yes) :=
  review_iff check_1c72648fcff6_2 e
example : tests check_1c72648fcff6_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
