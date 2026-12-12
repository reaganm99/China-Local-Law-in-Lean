import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《天水市伏羲文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bef6b7d59695d
原文节选
第十三条（节选）　伏羲文化文物保护单位的标志说明应当包括文物保护单位的级别、名称、公布机关、公布日期、立标机关、立标日期等内容。
明确事项核对
-/
def check_ca3df2e419b8_13 : Rule := ⟨"伏羲文化文物保护单位的标志说明", .specify, none, "包括", "文物保护单位的级别、名称、公布机关、公布日期、立标机关、立标日期等内容", []⟩
theorem rule_ca3df2e419b8_13 (e : Evidence) :
    review check_ca3df2e419b8_13 e = .unmet ↔ deficient check_ca3df2e419b8_13 e :=
  gap_iff check_ca3df2e419b8_13 e
example : tests check_ca3df2e419b8_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《天水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0667d377b190e
原文节选
第十一条（节选）　建设项目的项目建议书、可行性研究报告、规划设计方案应当明确海绵城市建设内容和指标要求。
明确事项核对
-/
def check_3391d8373615_11 : Rule := ⟨"建设项目的项目建议书、可行性研究报告、规划设计方案", .specify, none, "明确", "海绵城市建设内容和指标要求", []⟩
theorem rule_3391d8373615_11 (e : Evidence) :
    review check_3391d8373615_11 e = .unmet ↔ deficient check_3391d8373615_11 e :=
  gap_iff check_3391d8373615_11 e
example : tests check_3391d8373615_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
