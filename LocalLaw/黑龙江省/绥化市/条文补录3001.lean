import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第十七条（节选）　年度立法计划应当明确责任单位、完成时限、送审和安排审议的时间。
明确事项核对
-/
def check_6afa2c987780_17 : Rule := ⟨"年度立法计划", .specify, none, "明确", "责任单位、完成时限、送审和安排审议的时间", []⟩
theorem rule_6afa2c987780_17 (e : Evidence) :
    review check_6afa2c987780_17 e = .unmet ↔ deficient check_6afa2c987780_17 e :=
  gap_iff check_6afa2c987780_17 e
example : tests check_6afa2c987780_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《绥化市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
原文节选
第十一条（节选）　商住一体建设项目应当明确配建、增建的住宅停车位数量。
明确事项核对
-/
def check_ccd3b0747a7a_11 : Rule := ⟨"商住一体建设项目", .specify, none, "明确", "配建、增建的住宅停车位数量", []⟩
theorem rule_ccd3b0747a7a_11 (e : Evidence) :
    review check_ccd3b0747a7a_11 e = .unmet ↔ deficient check_ccd3b0747a7a_11 e :=
  gap_iff check_ccd3b0747a7a_11 e
example : tests check_ccd3b0747a7a_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
