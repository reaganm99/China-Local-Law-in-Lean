import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《山东省乡镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818181809294018193a3d0e50dc7
原文节选
第三十一条（节选）　乡镇人民代表大会及代表活动所需经费，纳入本级预算。
本级或同级预算列入核对
-/
def check_f76d631a3164_31 : Rule :=
  ⟨"乡镇人民代表大会及代表活动所需经费，", "本级预算", .local⟩
theorem rule_f76d631a3164_31 (l : Ledger) :
    covered check_f76d631a3164_31 l = true ↔ l.applies check_f76d631a3164_31.expense = true ∧
      l.identified check_f76d631a3164_31.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_f76d631a3164_31.expense) ∈ l.records :=
  covered_iff check_f76d631a3164_31 l
example : tests check_f76d631a3164_31 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《山东省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5b9810687
原文节选
第二十四条（节选）　国家设立的农业技术推广机构的事业费和农业新技术区域试验经费列入同级财政预算，并根据财政收入情况，不断增加农业技术推广事业经费。
本级或同级预算列入核对
-/
def check_207bebde888f_24 : Rule :=
  ⟨"国家设立的农业技术推广机构的事业费和农业新技术区域试验经费", "同级财政预算", .local⟩
theorem rule_207bebde888f_24 (l : Ledger) :
    covered check_207bebde888f_24 l = true ↔ l.applies check_207bebde888f_24.expense = true ∧
      l.identified check_207bebde888f_24.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_207bebde888f_24.expense) ∈ l.records :=
  covered_iff check_207bebde888f_24 l
example : tests check_207bebde888f_24 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
