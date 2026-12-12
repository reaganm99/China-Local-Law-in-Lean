import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第二十条（节选）　提请和审议任免案，提请任免机关应当提交书面任免议案，
文书及材料核对
-/
def check_07f4f70e32f7_20 : Rule := ⟨"提请和审议任免案，提请任免机关", .submit, none, "提交", "书面任免议案", []⟩
theorem rule_07f4f70e32f7_20 (e : Evidence) :
    review check_07f4f70e32f7_20 e = .unmet ↔ deficient check_07f4f70e32f7_20 e :=
  gap_iff check_07f4f70e32f7_20 e
example : tests check_07f4f70e32f7_20 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第三十三条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_07f4f70e32f7_33 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_07f4f70e32f7_33 (e : Evidence) :
    review check_07f4f70e32f7_33 e = .unmet ↔ deficient check_07f4f70e32f7_33 e :=
  gap_iff check_07f4f70e32f7_33 e
example : tests check_07f4f70e32f7_33 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
原文节选
第十条（节选）　乡（镇）人民政府、街道办事处设立的爱国卫生组织应当明确专人负责本辖区的爱国卫生工作。
明确事项核对
-/
def check_467c592e8ec3_10 : Rule := ⟨"乡（镇）人民政府、街道办事处设立的爱国卫生组织", .specify, none, "明确", "专人负责本辖区的爱国卫生工作", []⟩
theorem rule_467c592e8ec3_10 (e : Evidence) :
    review check_467c592e8ec3_10 e = .unmet ↔ deficient check_467c592e8ec3_10 e :=
  gap_iff check_467c592e8ec3_10 e
example : tests check_467c592e8ec3_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
