import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《广东省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409eae6305139
原文节选
第十八条（节选）　人大街道工委的工作经费，列入财政预算予以保障。
明示预算列入核对
-/
def check_7fc7232fd51f_18 : Rule :=
  ⟨"人大街道工委的工作经费，", "财政预算", .named⟩
theorem rule_7fc7232fd51f_18 (l : Ledger) :
    covered check_7fc7232fd51f_18 l = true ↔ l.applies check_7fc7232fd51f_18.expense = true ∧
      l.identified check_7fc7232fd51f_18.budget .named = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_7fc7232fd51f_18.expense) ∈ l.records :=
  covered_iff check_7fc7232fd51f_18 l
example : tests check_7fc7232fd51f_18 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第六条（节选）　地方各级人民代表大会的选举经费，列入财政预算。
明示预算列入核对
-/
def check_de57a38d7235_6 : Rule :=
  ⟨"地方各级人民代表大会的选举经费，", "财政预算", .named⟩
theorem rule_de57a38d7235_6 (l : Ledger) :
    covered check_de57a38d7235_6 l = true ↔ l.applies check_de57a38d7235_6.expense = true ∧
      l.identified check_de57a38d7235_6.budget .named = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_de57a38d7235_6.expense) ∈ l.records :=
  covered_iff check_de57a38d7235_6 l
example : tests check_de57a38d7235_6 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第三十三条（节选）　公益林的建设、保护和管理所需经费列入各级财政预算。
各级预算列入核对
-/
def check_3dc273cf44ae_33 : Rule :=
  ⟨"公益林的建设、保护和管理所需经费", "各级财政预算", .levels⟩
theorem rule_3dc273cf44ae_33 (l : Ledger) :
    covered check_3dc273cf44ae_33 l = true ↔ l.applies check_3dc273cf44ae_33.expense = true ∧
      l.identified check_3dc273cf44ae_33.budget .levels = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_3dc273cf44ae_33.expense) ∈ l.records :=
  covered_iff check_3dc273cf44ae_33 l
example : tests check_3dc273cf44ae_33 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
