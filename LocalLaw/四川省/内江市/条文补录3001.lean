import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第三十九条（节选）　有关的专门委员会的审议意见应当包括制定该法规的必要性，
明确事项核对
-/
def check_0ce8f41ab7e1_39 : Rule := ⟨"有关的专门委员会的审议意见", .specify, none, "包括", "制定该法规的必要性", []⟩
theorem rule_0ce8f41ab7e1_39 (e : Evidence) :
    review check_0ce8f41ab7e1_39 e = .unmet ↔ deficient check_0ce8f41ab7e1_39 e :=
  gap_iff check_0ce8f41ab7e1_39 e
example : tests check_0ce8f41ab7e1_39 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第五十七条（节选）　报送备案的文件，应当包括备案报告、规章正式文本和说明等文件，
明确事项核对
-/
def check_0ce8f41ab7e1_57 : Rule := ⟨"报送备案的文件，", .specify, none, "包括", "备案报告、规章正式文本和说明等文件", []⟩
theorem rule_0ce8f41ab7e1_57 (e : Evidence) :
    review check_0ce8f41ab7e1_57 e = .unmet ↔ deficient check_0ce8f41ab7e1_57 e :=
  gap_iff check_0ce8f41ab7e1_57 e
example : tests check_0ce8f41ab7e1_57 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《内江市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b941e896b42
原文节选
第九条（节选）　编制国土空间总体规划、详细规划以及道路、绿地、排水防涝、城市更新等专项规划时，应当包括海绵城市建设的要求和内容，
明确事项核对
-/
def check_d9e259300634_9 : Rule := ⟨"编制国土空间总体规划、详细规划以及道路、绿地、排水防涝、城市更新等专项规划时，", .specify, none, "包括", "海绵城市建设的要求和内容", []⟩
theorem rule_d9e259300634_9 (e : Evidence) :
    review check_d9e259300634_9 e = .unmet ↔ deficient check_d9e259300634_9 e :=
  gap_iff check_d9e259300634_9 e
example : tests check_d9e259300634_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
