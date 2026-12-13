import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第五十二条（节选）　建设工程竣工后一个月内（地下管网工程在覆土前），建设单位或者个人应当向市、县（市）城乡规划主管部门申请规划核实，并提供下列材料:（一）建设工程规划核实申请；（二）建设工程许可证及其附件；（三）具有相应资质的测绘单位测绘的现状竣工图及成果报告；（四）法律、法规规定的其他材料。
逐项履行和适用性核对
-/
def check_9bed9089730c_52 : Rule :=
  ⟨"建设工程竣工后一个月内（地下管网工程在覆土前），建设单位或者个人应当向市、县（市）城乡规划主管部门申请规划核实，并提供下列材料:", .joint, "建设工程规划核实申请", "建设工程许可证及其附件", ["具有相应资质的测绘单位测绘的现状竣工图及成果报告",
   "法律、法规规定的其他材料"]⟩
theorem rule_9bed9089730c_52 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_9bed9089730c_52 s xs = hit check_9bed9089730c_52.mode ↔
      s = .yes ∧ xs.length = count check_9bed9089730c_52 ∧ witness check_9bed9089730c_52.mode ∈ xs :=
  hit_iff check_9bed9089730c_52 s xs
example : tests check_9bed9089730c_52 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
