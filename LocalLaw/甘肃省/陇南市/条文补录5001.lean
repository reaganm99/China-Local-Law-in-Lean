import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《陇南市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2a216d2e2663
原文节选
第二条（节选）　本市行政区域内农村留守儿童（以下简称留守儿童）的关爱保护，适用本条例。
地域与主事项核对
-/
def check_6181c52bb955_2 : Rule := ⟨"本市行政区域内", "农村留守儿童（以下简称留守儿童）的关爱保护", none⟩
theorem rule_6181c52bb955_2 (e : Evidence) :
    matched (review check_6181c52bb955_2 e) ↔ (e check_6181c52bb955_2).withinArea "本市行政区域内" = .yes ∧
      (e check_6181c52bb955_2).excluded = .no ∧
      ((e check_6181c52bb955_2).primary "农村留守儿童（以下简称留守儿童）的关爱保护" = .yes ∨ extensionFact check_6181c52bb955_2 (e check_6181c52bb955_2) = .yes) :=
  review_iff check_6181c52bb955_2 e
example : tests check_6181c52bb955_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文节选
第二条（节选）　本市行政区域内的物业管理及其监督管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_7c74d41aef51_2 : Rule := ⟨"本市行政区域内", "的物业管理", (some "及其监督管理活动")⟩
theorem rule_7c74d41aef51_2 (e : Evidence) :
    matched (review check_7c74d41aef51_2 e) ↔ (e check_7c74d41aef51_2).withinArea "本市行政区域内" = .yes ∧
      (e check_7c74d41aef51_2).excluded = .no ∧
      ((e check_7c74d41aef51_2).primary "的物业管理" = .yes ∨ extensionFact check_7c74d41aef51_2 (e check_7c74d41aef51_2) = .yes) :=
  review_iff check_7c74d41aef51_2 e
example : tests check_7c74d41aef51_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
