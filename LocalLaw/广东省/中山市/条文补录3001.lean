import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文节选
第十三条（节选）　管理责任牌内容应当包含责任人、责任区范围、责任内容、监督单位和监督电话。
明确事项核对
-/
def check_1efbe0267573_13 : Rule := ⟨"管理责任牌内容", .specify, none, "包含", "责任人、责任区范围、责任内容、监督单位和监督电话", []⟩
theorem rule_1efbe0267573_13 (e : Evidence) :
    review check_1efbe0267573_13 e = .unmet ↔ deficient check_1efbe0267573_13 e :=
  gap_iff check_1efbe0267573_13 e
example : tests check_1efbe0267573_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《中山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f
原文节选
第十五条（节选）　国土空间详细规划应当包含排水规划中的空间布局和用地需求的内容，
明确事项核对
-/
def check_90f6773ccffc_15 : Rule := ⟨"国土空间详细规划", .specify, none, "包含", "排水规划中的空间布局和用地需求的内容", []⟩
theorem rule_90f6773ccffc_15 (e : Evidence) :
    review check_90f6773ccffc_15 e = .unmet ↔ deficient check_90f6773ccffc_15 e :=
  gap_iff check_90f6773ccffc_15 e
example : tests check_90f6773ccffc_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
