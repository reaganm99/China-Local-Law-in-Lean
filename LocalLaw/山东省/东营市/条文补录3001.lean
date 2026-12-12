import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文节选
第二十五条（节选）　对实行审批与监管分离的事项，市、县（区）人民政府应当明确行政审批服务部门、行业主管部门、跨领域跨部门综合行政执法部门的职责边界，
明确事项核对
-/
def check_23826127f011_25 : Rule := ⟨"对实行审批与监管分离的事项，市、县（区）人民政府", .specify, none, "明确", "行政审批服务部门、行业主管部门、跨领域跨部门综合行政执法部门的职责边界", []⟩
theorem rule_23826127f011_25 (e : Evidence) :
    review check_23826127f011_25 e = .unmet ↔ deficient check_23826127f011_25 e :=
  gap_iff check_23826127f011_25 e
example : tests check_23826127f011_25 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《东营市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4
原文节选
第十二条（节选）　湿地保护规划应当明确湿地保护和合理利用的总体布局、目标任务、保障措施以及保护、修复、利用方式等内容，
明确事项核对
-/
def check_68bcc2768834_12 : Rule := ⟨"湿地保护规划", .specify, none, "明确", "湿地保护和合理利用的总体布局、目标任务、保障措施以及保护、修复、利用方式等内容", []⟩
theorem rule_68bcc2768834_12 (e : Evidence) :
    review check_68bcc2768834_12 e = .unmet ↔ deficient check_68bcc2768834_12 e :=
  gap_iff check_68bcc2768834_12 e
example : tests check_68bcc2768834_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
