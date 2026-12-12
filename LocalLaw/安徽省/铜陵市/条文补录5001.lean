import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《铜陵市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd069bcd34f0
原文节选
第二条（节选）　本条例适用于本市行政区域内优化营商环境工作。
地域与主事项核对
-/
def check_6de6d2071930_2 : Rule := ⟨"本市行政区域内", "优化营商环境工作", none⟩
theorem rule_6de6d2071930_2 (e : Evidence) :
    matched (review check_6de6d2071930_2 e) ↔ (e check_6de6d2071930_2).withinArea "本市行政区域内" = .yes ∧
      (e check_6de6d2071930_2).excluded = .no ∧
      ((e check_6de6d2071930_2).primary "优化营商环境工作" = .yes ∨ extensionFact check_6de6d2071930_2 (e check_6de6d2071930_2) = .yes) :=
  review_iff check_6de6d2071930_2 e
example : tests check_6de6d2071930_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《铜陵市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f4e4b60ba
原文节选
第二条（节选）　本条例适用于本市行政区域内工业遗产的普查、认定、保护、利用及其监督管理活动。
地域和管理活动扩展核对
-/
def check_6215f8bd69db_2 : Rule := ⟨"本市行政区域内", "工业遗产的普查、认定、保护、利用", (some "及其监督管理活动")⟩
theorem rule_6215f8bd69db_2 (e : Evidence) :
    matched (review check_6215f8bd69db_2 e) ↔ (e check_6215f8bd69db_2).withinArea "本市行政区域内" = .yes ∧
      (e check_6215f8bd69db_2).excluded = .no ∧
      ((e check_6215f8bd69db_2).primary "工业遗产的普查、认定、保护、利用" = .yes ∨ extensionFact check_6215f8bd69db_2 (e check_6215f8bd69db_2) = .yes) :=
  review_iff check_6215f8bd69db_2 e
example : tests check_6215f8bd69db_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
