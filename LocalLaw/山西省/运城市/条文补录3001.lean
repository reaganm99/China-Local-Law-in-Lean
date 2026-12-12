import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第六十五条（节选）　公布法规的公告，应当载明制定机关、通过和施行日期、批准机关和批准日期。
明示记载内容核对
-/
def check_5da7cfe53458_65 : Rule := ⟨"公布法规的公告，", .record, none, "载明", "制定机关、通过和施行日期、批准机关和批准日期", []⟩
theorem rule_5da7cfe53458_65 (e : Evidence) :
    review check_5da7cfe53458_65 e = .unmet ↔ deficient check_5da7cfe53458_65 e :=
  gap_iff check_5da7cfe53458_65 e
example : tests check_5da7cfe53458_65 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《运城市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f62138141099e
原文节选
第十五条（节选）　建设工程和建（构）筑物拆除工程的可行性研究报告、初步设计概算和施工方案等材料，应当包括建筑垃圾产生和减量化处理方案，
明确事项核对
-/
def check_0896c1ab7523_15 : Rule := ⟨"建设工程和建（构）筑物拆除工程的可行性研究报告、初步设计概算和施工方案等材料，", .specify, none, "包括", "建筑垃圾产生和减量化处理方案", []⟩
theorem rule_0896c1ab7523_15 (e : Evidence) :
    review check_0896c1ab7523_15 e = .unmet ↔ deficient check_0896c1ab7523_15 e :=
  gap_iff check_0896c1ab7523_15 e
example : tests check_0896c1ab7523_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
