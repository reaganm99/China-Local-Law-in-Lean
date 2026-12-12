import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《三亚市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101722fe57b4652dd
原文节选
第七条（节选）　公园名录应当包括公园名称、类别、位置、面积、四至范围和管护单位等内容。
明确事项核对
-/
def check_e0227a6c11db_7 : Rule := ⟨"公园名录", .specify, none, "包括", "公园名称、类别、位置、面积、四至范围和管护单位等内容", []⟩
theorem rule_e0227a6c11db_7 (e : Evidence) :
    review check_e0227a6c11db_7 e = .unmet ↔ deficient check_e0227a6c11db_7 e :=
  gap_iff check_e0227a6c11db_7 e
example : tests check_e0227a6c11db_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第十五条（节选）　审议项目应当明确起草单位、提案人和提出地方性法规案的时间；
明确事项核对
-/
def check_f499fe853f4c_15 : Rule := ⟨"审议项目", .specify, none, "明确", "起草单位、提案人和提出地方性法规案的时间", []⟩
theorem rule_f499fe853f4c_15 (e : Evidence) :
    review check_f499fe853f4c_15 e = .unmet ↔ deficient check_f499fe853f4c_15 e :=
  gap_iff check_f499fe853f4c_15 e
example : tests check_f499fe853f4c_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《三亚市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e965f2a304ac3
原文节选
第十三条（节选）　商住一体建设项目应当明确配建、增建的住宅停车泊位数量。
明确事项核对
-/
def check_1c2267857186_13 : Rule := ⟨"商住一体建设项目", .specify, none, "明确", "配建、增建的住宅停车泊位数量", []⟩
theorem rule_1c2267857186_13 (e : Evidence) :
    review check_1c2267857186_13 e = .unmet ↔ deficient check_1c2267857186_13 e :=
  gap_iff check_1c2267857186_13 e
example : tests check_1c2267857186_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《三亚市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf8f80c55187
原文节选
第二十三条（节选）　河道限制垂钓区域应当明确限制垂钓的时间、饵料、钓具等内容。
明确事项核对
-/
def check_6dc159cc91c3_23 : Rule := ⟨"河道限制垂钓区域", .specify, none, "明确", "限制垂钓的时间、饵料、钓具等内容", []⟩
theorem rule_6dc159cc91c3_23 (e : Evidence) :
    review check_6dc159cc91c3_23 e = .unmet ↔ deficient check_6dc159cc91c3_23 e :=
  gap_iff check_6dc159cc91c3_23 e
example : tests check_6dc159cc91c3_23 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第三十二条（节选）　质询案必须写明质询的对象、质询的问题和内容。
明示记载内容核对
-/
def check_5c7e6830570b_32 : Rule := ⟨"质询案", .record, none, "写明", "质询的对象、质询的问题和内容", []⟩
theorem rule_5c7e6830570b_32 (e : Evidence) :
    review check_5c7e6830570b_32 e = .unmet ↔ deficient check_5c7e6830570b_32 e :=
  gap_iff check_5c7e6830570b_32 e
example : tests check_5c7e6830570b_32 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
