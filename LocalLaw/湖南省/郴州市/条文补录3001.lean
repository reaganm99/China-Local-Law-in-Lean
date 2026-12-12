import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《郴州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f96938740390
原文节选
第十四条（节选）　乡镇人民政府、街道办事处，村民委员会应当公开村民住房建设申请条件、申报资料目录、受理机关、审批机关、审批权限、审批程序、审批时限、审批结果、举报投诉电话、村民住房建设年度用地计划以及违法建设查处情况。
公示材料内容核对
-/
def check_52d8074c8eb8_14 : Rule := ⟨"乡镇人民政府、街道办事处，村民委员会", .publish, none, "公开", "村民住房建设申请条件、申报资料目录、受理机关、审批机关、审批权限、审批程序、审批时限、审批结果、举报投诉电话、村民住房建设年度用地计划以及违法建设查处情况", []⟩
theorem rule_52d8074c8eb8_14 (e : Evidence) :
    review check_52d8074c8eb8_14 e = .unmet ↔ deficient check_52d8074c8eb8_14 e :=
  gap_iff check_52d8074c8eb8_14 e
example : tests check_52d8074c8eb8_14 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
