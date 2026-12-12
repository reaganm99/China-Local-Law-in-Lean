import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第二十四条（节选）　市人民政府、镇人民政府（街道办事处、园区管理委员会）应当明确负责水岸保洁的单位和责任范围，
明确事项核对
-/
def check_01c1ef5b7e52_24 : Rule := ⟨"市人民政府、镇人民政府（街道办事处、园区管理委员会）", .specify, none, "明确", "负责水岸保洁的单位和责任范围", []⟩
theorem rule_01c1ef5b7e52_24 (e : Evidence) :
    review check_01c1ef5b7e52_24 e = .unmet ↔ deficient check_01c1ef5b7e52_24 e :=
  gap_iff check_01c1ef5b7e52_24 e
example : tests check_01c1ef5b7e52_24 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
