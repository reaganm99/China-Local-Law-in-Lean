import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文节选
第四条（节选）　乡镇人民代表大会、乡镇人民代表大会主席团和乡镇人民代表大会代表活动等经费，列入本级财政预算。
本级或同级预算列入核对
-/
def check_9b4fa6d2f573_4 : Rule :=
  ⟨"乡镇人民代表大会、乡镇人民代表大会主席团和乡镇人民代表大会代表活动等经费，", "本级财政预算", .local⟩
theorem rule_9b4fa6d2f573_4 (l : Ledger) :
    covered check_9b4fa6d2f573_4 l = true ↔ l.applies check_9b4fa6d2f573_4.expense = true ∧
      l.identified check_9b4fa6d2f573_4.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_9b4fa6d2f573_4.expense) ∈ l.records :=
  covered_iff check_9b4fa6d2f573_4 l
example : tests check_9b4fa6d2f573_4 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《浙江省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
原文节选
第四条（节选）　县级以上人民政府统一领导本行政区域内的土地整治工作，建立健全土地整治工作机制，协调解决土地整治中的重大事项，并将土地整治所需经费纳入本级财政预算。
本级或同级预算列入核对
-/
def check_0c33a0f57465_4 : Rule :=
  ⟨"县级以上人民政府统一领导本行政区域内的土地整治工作，建立健全土地整治工作机制，协调解决土地整治中的重大事项，并将土地整治所需经费", "本级财政预算", .local⟩
theorem rule_0c33a0f57465_4 (l : Ledger) :
    covered check_0c33a0f57465_4 l = true ↔ l.applies check_0c33a0f57465_4.expense = true ∧
      l.identified check_0c33a0f57465_4.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_0c33a0f57465_4.expense) ∈ l.records :=
  covered_iff check_0c33a0f57465_4 l
example : tests check_0c33a0f57465_4 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《浙江省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d8aa02016d
原文节选
第五条（节选）　县级以上人民政府领导本行政区域内违法建筑处置工作，建立健全违法建筑防控和治理工作责任制、行政问责制，并将违法建筑处置工作所需经费纳入本级财政预算。
本级或同级预算列入核对
-/
def check_da4b94333363_5 : Rule :=
  ⟨"县级以上人民政府领导本行政区域内违法建筑处置工作，建立健全违法建筑防控和治理工作责任制、行政问责制，并将违法建筑处置工作所需经费", "本级财政预算", .local⟩
theorem rule_da4b94333363_5 (l : Ledger) :
    covered check_da4b94333363_5 l = true ↔ l.applies check_da4b94333363_5.expense = true ∧
      l.identified check_da4b94333363_5.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_da4b94333363_5.expense) ∈ l.records :=
  covered_iff check_da4b94333363_5 l
example : tests check_da4b94333363_5 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
