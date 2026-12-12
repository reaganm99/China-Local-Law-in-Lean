import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第十六条（节选）　提出立法规划建议项目的，应当同时提交立法建议书，
文书及材料核对
-/
def check_8f14e4ea4198_16 : Rule := ⟨"提出立法规划建议项目的，", .submit, some "同时", "提交", "立法建议书", []⟩
theorem rule_8f14e4ea4198_16 (e : Evidence) :
    review check_8f14e4ea4198_16 e = .unmet ↔ deficient check_8f14e4ea4198_16 e :=
  gap_iff check_8f14e4ea4198_16 e
example : tests check_8f14e4ea4198_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第十七条（节选）　提出下一年度立法计划建议项目的，提案权人应当同时提交该项目的草案初稿和立法的必要性、可行性、合法性的说明。
文书及材料核对
-/
def check_8f14e4ea4198_17 : Rule := ⟨"提出下一年度立法计划建议项目的，提案权人", .submit, some "同时", "提交", "该项目的草案初稿和立法的必要性、可行性、合法性的说明", []⟩
theorem rule_8f14e4ea4198_17 (e : Evidence) :
    review check_8f14e4ea4198_17 e = .unmet ↔ deficient check_8f14e4ea4198_17 e :=
  gap_iff check_8f14e4ea4198_17 e
example : tests check_8f14e4ea4198_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《湛江市红树林湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e6ad55e0f35
原文节选
第七条（节选）　红树林湿地保护专项规划应当明确红树林湿地保护目标任务、保护范围、保障措施、修复、利用等内容。
明确事项核对
-/
def check_40ff8699c5b7_7 : Rule := ⟨"红树林湿地保护专项规划", .specify, none, "明确", "红树林湿地保护目标任务、保护范围、保障措施、修复、利用等内容", []⟩
theorem rule_40ff8699c5b7_7 (e : Evidence) :
    review check_40ff8699c5b7_7 e = .unmet ↔ deficient check_40ff8699c5b7_7 e :=
  gap_iff check_40ff8699c5b7_7 e
example : tests check_40ff8699c5b7_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
