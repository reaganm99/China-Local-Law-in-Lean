import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《龙岩市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff
原文节选
第八条（节选）　机关、学校、工厂及其他企业事业单位和居住小区，应当明确扬尘污染防治责任，
明确事项核对
-/
def check_87d2ab12bcb9_8 : Rule := ⟨"机关、学校、工厂及其他企业事业单位和居住小区，", .specify, none, "明确", "扬尘污染防治责任", []⟩
theorem rule_87d2ab12bcb9_8 (e : Evidence) :
    review check_87d2ab12bcb9_8 e = .unmet ↔ deficient check_87d2ab12bcb9_8 e :=
  gap_iff check_87d2ab12bcb9_8 e
example : tests check_87d2ab12bcb9_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《龙岩市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b425562295fc9
原文节选
第十二条（节选）　建设项目的项目建议书、可行性研究报告、规划设计方案应当明确海绵城市建设内容和指标要求。
明确事项核对
-/
def check_3b8c7ecd69cf_12 : Rule := ⟨"建设项目的项目建议书、可行性研究报告、规划设计方案", .specify, none, "明确", "海绵城市建设内容和指标要求", []⟩
theorem rule_3b8c7ecd69cf_12 (e : Evidence) :
    review check_3b8c7ecd69cf_12 e = .unmet ↔ deficient check_3b8c7ecd69cf_12 e :=
  gap_iff check_3b8c7ecd69cf_12 e
example : tests check_3b8c7ecd69cf_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
