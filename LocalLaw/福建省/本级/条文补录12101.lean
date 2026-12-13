import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《福建省促进闽台农业合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802852d4420
原文节选
第十八条（节选）　闽台农业合作专项资金列入同级财政预算。
本级或同级预算列入核对
-/
def check_ef0f175013c2_18 : Rule :=
  ⟨"闽台农业合作专项资金", "同级财政预算", .local⟩
theorem rule_ef0f175013c2_18 (l : Ledger) :
    covered check_ef0f175013c2_18 l = true ↔ l.applies check_ef0f175013c2_18.expense = true ∧
      l.identified check_ef0f175013c2_18.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_ef0f175013c2_18.expense) ∈ l.records :=
  covered_iff check_ef0f175013c2_18 l
example : tests check_ef0f175013c2_18 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《福建省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702c68b19146dc
原文节选
第六条（节选）　县级以上地方人民政府革命老区工作主管部门负责本行政区域促进革命老区发展工作的协调指导，其工作经费列入本级财政预算。
本级或同级预算列入核对
-/
def check_c2f246ebaae2_6 : Rule :=
  ⟨"县级以上地方人民政府革命老区工作主管部门负责本行政区域促进革命老区发展工作的协调指导，其工作经费", "本级财政预算", .local⟩
theorem rule_c2f246ebaae2_6 (l : Ledger) :
    covered check_c2f246ebaae2_6 l = true ↔ l.applies check_c2f246ebaae2_6.expense = true ∧
      l.identified check_c2f246ebaae2_6.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_c2f246ebaae2_6.expense) ∈ l.records :=
  covered_iff check_c2f246ebaae2_6 l
example : tests check_c2f246ebaae2_6 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《福建省违法建设处置若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dec785f38
原文节选
第五条（节选）　市、县人民政府统一领导和组织本行政区域内违法建设处置工作，建立健全违法建设处置工作责任制、部门联动机制和行政问责制，并将违法建设处置工作所需经费纳入本级财政预算。
本级或同级预算列入核对
-/
def check_bb9214469b24_5 : Rule :=
  ⟨"市、县人民政府统一领导和组织本行政区域内违法建设处置工作，建立健全违法建设处置工作责任制、部门联动机制和行政问责制，并将违法建设处置工作所需经费", "本级财政预算", .local⟩
theorem rule_bb9214469b24_5 (l : Ledger) :
    covered check_bb9214469b24_5 l = true ↔ l.applies check_bb9214469b24_5.expense = true ∧
      l.identified check_bb9214469b24_5.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_bb9214469b24_5.expense) ∈ l.records :=
  covered_iff check_bb9214469b24_5 l
set_option maxRecDepth 4096 in
example : tests check_bb9214469b24_5 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
