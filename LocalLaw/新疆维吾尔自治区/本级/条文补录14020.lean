import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第八条（节选）　县级以上人民政府落实国家安全工作责任制，依法管理本地区国家安全工作，并将国家安全工作经费列入本级政府预算予以保障。
本级或同级预算列入核对
-/
def check_3eae60db6476_8 : Rule :=
  ⟨"县级以上人民政府落实国家安全工作责任制，依法管理本地区国家安全工作，并将国家安全工作经费", "本级政府预算", .local⟩
theorem rule_3eae60db6476_8 (l : Ledger) :
    covered check_3eae60db6476_8 l = true ↔ l.applies check_3eae60db6476_8.expense = true ∧
      l.identified check_3eae60db6476_8.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_3eae60db6476_8.expense) ∈ l.records :=
  covered_iff check_3eae60db6476_8 l
example : tests check_3eae60db6476_8 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
