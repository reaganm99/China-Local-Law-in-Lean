import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文节选
第五十三条（节选）　法规标题的题注应当载明制定机关、通过日期。
明示记载内容核对
-/
def check_14fac2b78656_53 : Rule := ⟨"法规标题的题注", .record, none, "载明", "制定机关、通过日期", []⟩
theorem rule_14fac2b78656_53 (e : Evidence) :
    review check_14fac2b78656_53 e = .unmet ↔ deficient check_14fac2b78656_53 e :=
  gap_iff check_14fac2b78656_53 e
example : tests check_14fac2b78656_53 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《中卫市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c81516d4330aa
原文节选
第十四条（节选）　湿地名录应当明确湿地的名称、类型、面积、斑块、土地权属、保护范围、主管部门、管理单位等内容。
明确事项核对
-/
def check_cbccb66906a4_14 : Rule := ⟨"湿地名录", .specify, none, "明确", "湿地的名称、类型、面积、斑块、土地权属、保护范围、主管部门、管理单位等内容", []⟩
theorem rule_cbccb66906a4_14 (e : Evidence) :
    review check_cbccb66906a4_14 e = .unmet ↔ deficient check_cbccb66906a4_14 e :=
  gap_iff check_cbccb66906a4_14 e
example : tests check_cbccb66906a4_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
