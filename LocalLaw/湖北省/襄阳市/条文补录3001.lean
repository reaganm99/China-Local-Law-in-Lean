import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《襄阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bef03497f9a
原文节选
第十一条（节选）　实行备案制的建设项目，在申报备案信息中应当明确海绵城市建设相关内容和指标要求。
明确事项核对
-/
def check_bc82e1c760da_11 : Rule := ⟨"实行备案制的建设项目，在申报备案信息中", .specify, none, "明确", "海绵城市建设相关内容和指标要求", []⟩
theorem rule_bc82e1c760da_11 (e : Evidence) :
    review check_bc82e1c760da_11 e = .unmet ↔ deficient check_bc82e1c760da_11 e :=
  gap_iff check_bc82e1c760da_11 e
example : tests check_bc82e1c760da_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
