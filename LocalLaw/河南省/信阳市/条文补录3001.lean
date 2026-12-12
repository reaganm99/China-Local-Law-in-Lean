import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《信阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f
原文节选
第八条（节选）　排水规划应当包括现状分析、排水量预测、排水模式、排水设施布局与规模、排水设施更新改造、污水与雨水利用、污泥处理处置等内容。
明确事项核对
-/
def check_667813961dc9_8 : Rule := ⟨"排水规划", .specify, none, "包括", "现状分析、排水量预测、排水模式、排水设施布局与规模、排水设施更新改造、污水与雨水利用、污泥处理处置等内容", []⟩
theorem rule_667813961dc9_8 (e : Evidence) :
    review check_667813961dc9_8 e = .unmet ↔ deficient check_667813961dc9_8 e :=
  gap_iff check_667813961dc9_8 e
example : tests check_667813961dc9_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《信阳市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9
原文节选
第十七条（节选）　保护标志的内容应当包括不可移动红色资源的名称、级别、史实说明、公布机关、公布日期、保护范围和建设控制地带。
明确事项核对
-/
def check_9d14e8868137_17 : Rule := ⟨"保护标志的内容", .specify, none, "包括", "不可移动红色资源的名称、级别、史实说明、公布机关、公布日期、保护范围和建设控制地带", []⟩
theorem rule_9d14e8868137_17 (e : Evidence) :
    review check_9d14e8868137_17 e = .unmet ↔ deficient check_9d14e8868137_17 e :=
  gap_iff check_9d14e8868137_17 e
example : tests check_9d14e8868137_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
