import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《珠海市服务业环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740a96264e51aa
原文节选
第三条（节选）　本条例适用于本市行政区域内从事服务业的企业和个体经营者。
地域与主事项核对
-/
def check_6fe909cd165b_3 : Rule := ⟨"本市行政区域内", "从事服务业的企业和个体经营者", none⟩
theorem rule_6fe909cd165b_3 (e : Evidence) :
    matched (review check_6fe909cd165b_3 e) ↔ (e check_6fe909cd165b_3).withinArea "本市行政区域内" = .yes ∧
      (e check_6fe909cd165b_3).excluded = .no ∧
      ((e check_6fe909cd165b_3).primary "从事服务业的企业和个体经营者" = .yes ∨ extensionFact check_6fe909cd165b_3 (e check_6fe909cd165b_3) = .yes) :=
  review_iff check_6fe909cd165b_3 e
example : tests check_6fe909cd165b_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
