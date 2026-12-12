import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第十四条（节选）　年度立法计划草案应当明确法规草案拟提请市人民代表大会常务委员会会议审议的时间。
明确事项核对
-/
def check_91a94061c1d1_14 : Rule := ⟨"年度立法计划草案", .specify, none, "明确", "法规草案拟提请市人民代表大会常务委员会会议审议的时间", []⟩
theorem rule_91a94061c1d1_14 (e : Evidence) :
    review check_91a94061c1d1_14 e = .unmet ↔ deficient check_91a94061c1d1_14 e :=
  gap_iff check_91a94061c1d1_14 e
example : tests check_91a94061c1d1_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《梅州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71bc5ab0d75
原文节选
第十条（节选）　海绵城市专项规划应当包括海绵城市建设目标和指标、分区建设指引、建设管控要求等内容。
明确事项核对
-/
def check_28e0f18d3994_10 : Rule := ⟨"海绵城市专项规划", .specify, none, "包括", "海绵城市建设目标和指标、分区建设指引、建设管控要求等内容", []⟩
theorem rule_28e0f18d3994_10 (e : Evidence) :
    review check_28e0f18d3994_10 e = .unmet ↔ deficient check_28e0f18d3994_10 e :=
  gap_iff check_28e0f18d3994_10 e
example : tests check_28e0f18d3994_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《梅州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71bc5ab0d75
原文节选
第十七条（节选）　竣工验收报告中应当写明海绵城市建设要求的落实情况。
明示记载内容核对
-/
def check_28e0f18d3994_17 : Rule := ⟨"竣工验收报告中", .record, none, "写明", "海绵城市建设要求的落实情况", []⟩
theorem rule_28e0f18d3994_17 (e : Evidence) :
    review check_28e0f18d3994_17 e = .unmet ↔ deficient check_28e0f18d3994_17 e :=
  gap_iff check_28e0f18d3994_17 e
example : tests check_28e0f18d3994_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
