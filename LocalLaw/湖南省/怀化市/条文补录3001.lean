import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文节选
第二十九条（节选）　公告中应当注明制定、批准该地方性法规的机关和时间。
明示记载内容核对
-/
def check_11f709295a9f_29 : Rule := ⟨"公告中", .record, none, "注明", "制定", ["批准该地方性法规的机关和时间"]⟩
theorem rule_11f709295a9f_29 (e : Evidence) :
    review check_11f709295a9f_29 e = .unmet ↔ deficient check_11f709295a9f_29 e :=
  gap_iff check_11f709295a9f_29 e
example : tests check_11f709295a9f_29 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
原文节选
第六条（节选）　城市公园名录应当包括名称、类别、位置、面积、范围、保护控制要求和管理单位等内容。
明确事项核对
-/
def check_946653ca0774_6 : Rule := ⟨"城市公园名录", .specify, none, "包括", "名称、类别、位置、面积、范围、保护控制要求和管理单位等内容", []⟩
theorem rule_946653ca0774_6 (e : Evidence) :
    review check_946653ca0774_6 e = .unmet ↔ deficient check_946653ca0774_6 e :=
  gap_iff check_946653ca0774_6 e
example : tests check_946653ca0774_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
