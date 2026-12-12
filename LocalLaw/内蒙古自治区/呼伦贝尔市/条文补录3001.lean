import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第五十条（节选）　地方性法规标题的题注应当载明制定机关、批准机关和通过日期。
明示记载内容核对
-/
def check_84393de6381b_50 : Rule := ⟨"地方性法规标题的题注", .record, none, "载明", "制定机关", ["批准机关和通过日期"]⟩
theorem rule_84393de6381b_50 (e : Evidence) :
    review check_84393de6381b_50 e = .unmet ↔ deficient check_84393de6381b_50 e :=
  gap_iff check_84393de6381b_50 e
example : tests check_84393de6381b_50 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《呼伦贝尔市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
原文节选
第二十一条（节选）　市、旗（市、区）人民政府住房和城乡建设主管部门应当明确历史建筑的保护责任人和保护责任。
明确事项核对
-/
def check_52afc730ab25_21 : Rule := ⟨"市、旗（市、区）人民政府住房和城乡建设主管部门", .specify, none, "明确", "历史建筑的保护责任人和保护责任", []⟩
theorem rule_52afc730ab25_21 (e : Evidence) :
    review check_52afc730ab25_21 e = .unmet ↔ deficient check_52afc730ab25_21 e :=
  gap_iff check_52afc730ab25_21 e
example : tests check_52afc730ab25_21 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
