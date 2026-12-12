import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《儋州市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ab844b212f4
原文节选
第十条（节选）　具体涉企行为规范由市人民政府制定。
制定编制主体
-/
def check_ad6a04e1e67a_10 : Rule := ⟨"具体涉企行为规范", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_ad6a04e1e67a_10 (e : Evidence) :
    review check_ad6a04e1e67a_10 e = .missing ↔ gap check_ad6a04e1e67a_10 e :=
  gap_iff check_ad6a04e1e67a_10 e
example : tests check_ad6a04e1e67a_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第十五条（节选）　立法规划和立法计划在执行过程中需要作部分调整的，由市人大常委会法制工作机构提出调整意见，
制定编制主体
-/
def check_739ad2d3b121_15 : Rule := ⟨"立法规划和立法计划在执行过程中需要作部分调整的，", "市人大常委会法制工作机构", .prepare, "提出调整意见", false, false⟩
theorem rule_739ad2d3b121_15 (e : Evidence) :
    review check_739ad2d3b121_15 e = .missing ↔ gap check_739ad2d3b121_15 e :=
  gap_iff check_739ad2d3b121_15 e
example : tests check_739ad2d3b121_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第三十一条（节选）　主任会议向市人大常委会提出的地方性法规案，由市人大常委会会议审议。
决定审批主体
-/
def check_739ad2d3b121_31 : Rule := ⟨"主任会议向市人大常委会提出的地方性法规案，", "市人大常委会会议", .decide, "审议", false, false⟩
theorem rule_739ad2d3b121_31 (e : Evidence) :
    review check_739ad2d3b121_31 e = .missing ↔ gap check_739ad2d3b121_31 e :=
  gap_iff check_739ad2d3b121_31 e
example : tests check_739ad2d3b121_31 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
