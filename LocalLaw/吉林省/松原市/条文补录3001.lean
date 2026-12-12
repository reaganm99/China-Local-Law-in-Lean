import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第五十三条（节选）　地方性法规标题的题注应当载明制定机关、通过日期，
明示记载内容核对
-/
def check_d308f6e77b95_53 : Rule := ⟨"地方性法规标题的题注", .record, none, "载明", "制定机关、通过日期", []⟩
theorem rule_d308f6e77b95_53 (e : Evidence) :
    review check_d308f6e77b95_53 e = .unmet ↔ deficient check_d308f6e77b95_53 e :=
  gap_iff check_d308f6e77b95_53 e
example : tests check_d308f6e77b95_53 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《松原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b77feb34a3f
原文节选
第十四条（节选）　市民公约、村规民约、业主公约、学生守则、行业服务规范以及单位入职培训、岗位培训内容中应当包含文明行为规范内容。
明确事项核对
-/
def check_6158e2e1cca6_14 : Rule := ⟨"市民公约、村规民约、业主公约、学生守则、行业服务规范以及单位入职培训、岗位培训内容中", .specify, none, "包含", "文明行为规范内容", []⟩
theorem rule_6158e2e1cca6_14 (e : Evidence) :
    review check_6158e2e1cca6_14 e = .unmet ↔ deficient check_6158e2e1cca6_14 e :=
  gap_iff check_6158e2e1cca6_14 e
example : tests check_6158e2e1cca6_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《松原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
原文节选
第十三条（节选）　建设项目的可行性研究报告、初步设计应当明确海绵城市建设内容和指标要求。
明确事项核对
-/
def check_cf90b48eede3_13 : Rule := ⟨"建设项目的可行性研究报告、初步设计", .specify, none, "明确", "海绵城市建设内容和指标要求", []⟩
theorem rule_cf90b48eede3_13 (e : Evidence) :
    review check_cf90b48eede3_13 e = .unmet ↔ deficient check_cf90b48eede3_13 e :=
  gap_iff check_cf90b48eede3_13 e
example : tests check_cf90b48eede3_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《松原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40
原文节选
第十条（节选）　生活垃圾分类专项规划应当包括生活垃圾产生、收集、运输、处置的现状分析；
明确事项核对
-/
def check_ce6447a3e0bb_10 : Rule := ⟨"生活垃圾分类专项规划", .specify, none, "包括", "生活垃圾产生、收集、运输、处置的现状分析", []⟩
theorem rule_ce6447a3e0bb_10 (e : Evidence) :
    review check_ce6447a3e0bb_10 e = .unmet ↔ deficient check_ce6447a3e0bb_10 e :=
  gap_iff check_ce6447a3e0bb_10 e
example : tests check_ce6447a3e0bb_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
