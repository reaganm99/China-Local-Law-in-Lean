import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第二条（节选）　自治区行政区域内与铁路安全相关的活动及其监督管理适用本条例。
地域和管理活动扩展核对
-/
def check_4dbc59060259_2 : Rule := ⟨"自治区行政区域内", "与铁路安全相关的活动", (some "及其监督管理")⟩
theorem rule_4dbc59060259_2 (e : Evidence) :
    matched (review check_4dbc59060259_2 e) ↔ (e check_4dbc59060259_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_4dbc59060259_2).excluded = .no ∧
      ((e check_4dbc59060259_2).primary "与铁路安全相关的活动" = .yes ∨ extensionFact check_4dbc59060259_2 (e check_4dbc59060259_2) = .yes) :=
  review_iff check_4dbc59060259_2 e
example : tests check_4dbc59060259_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第二条（节选）　在自治区行政区域内开展预防未成年人犯罪工作，适用本条例。
地域与主事项核对
-/
def check_6ebf0ceac28a_2 : Rule := ⟨"自治区行政区域内", "开展预防未成年人犯罪工作", none⟩
theorem rule_6ebf0ceac28a_2 (e : Evidence) :
    matched (review check_6ebf0ceac28a_2 e) ↔ (e check_6ebf0ceac28a_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_6ebf0ceac28a_2).excluded = .no ∧
      ((e check_6ebf0ceac28a_2).primary "开展预防未成年人犯罪工作" = .yes ∨ extensionFact check_6ebf0ceac28a_2 (e check_6ebf0ceac28a_2) = .yes) :=
  review_iff check_6ebf0ceac28a_2 e
example : tests check_6ebf0ceac28a_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
