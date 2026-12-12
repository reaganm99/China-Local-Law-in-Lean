import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《德阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7607120bf5
原文节选
第九条（节选）　编制国土空间详细规划以及道路、绿地、排水防涝等相关专项规划，应当明确雨水年径流总量控制率等海绵城市建设主要指标，
明确事项核对
-/
def check_6807aac419f3_9 : Rule := ⟨"编制国土空间详细规划以及道路、绿地、排水防涝等相关专项规划，", .specify, none, "明确", "雨水年径流总量控制率等海绵城市建设主要指标", []⟩
theorem rule_6807aac419f3_9 (e : Evidence) :
    review check_6807aac419f3_9 e = .unmet ↔ deficient check_6807aac419f3_9 e :=
  gap_iff check_6807aac419f3_9 e
example : tests check_6807aac419f3_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《德阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7607120bf5
原文节选
第十一条（节选）　政府投资建设项目的可行性研究报告、初步设计应当明确海绵城市建设相关要求和内容。
明确事项核对
-/
def check_6807aac419f3_11 : Rule := ⟨"政府投资建设项目的可行性研究报告、初步设计", .specify, none, "明确", "海绵城市建设相关要求和内容", []⟩
theorem rule_6807aac419f3_11 (e : Evidence) :
    review check_6807aac419f3_11 e = .unmet ↔ deficient check_6807aac419f3_11 e :=
  gap_iff check_6807aac419f3_11 e
example : tests check_6807aac419f3_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
