import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第十六条（节选）　立法计划应当明确起草单位、初审机构和提交常务委员会审议的时间。
明确事项核对
-/
def check_ef6133525b40_16 : Rule := ⟨"立法计划", .specify, none, "明确", "起草单位、初审机构和提交常务委员会审议的时间", []⟩
theorem rule_ef6133525b40_16 (e : Evidence) :
    review check_ef6133525b40_16 e = .unmet ↔ deficient check_ef6133525b40_16 e :=
  gap_iff check_ef6133525b40_16 e
example : tests check_ef6133525b40_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文节选
第十条（节选）　生活垃圾处理专项规划应当明确生活垃圾处理体系，
明确事项核对
-/
def check_c7d9b1925f80_10 : Rule := ⟨"生活垃圾处理专项规划", .specify, none, "明确", "生活垃圾处理体系", []⟩
theorem rule_c7d9b1925f80_10 (e : Evidence) :
    review check_c7d9b1925f80_10 e = .unmet ↔ deficient check_c7d9b1925f80_10 e :=
  gap_iff check_c7d9b1925f80_10 e
example : tests check_c7d9b1925f80_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
