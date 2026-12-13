import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第八条（节选）　管委会在核定编制内享有选人用人自主权，按照有关规定决定高新区所属行政和事业单位工作人员的调配、管理、福利待遇、任免和奖惩。
明列依据与办理记录核对
-/
def check_06886133f445_8 : Rule :=
  ⟨"管委会在核定编制内享有选人用人自主权，", .record, .rule, "按照有关规定", "决定高新区所属行政和事业单位工作人员的调配、管理、福利待遇、任免和奖惩"⟩
theorem rule_06886133f445_8 (e : Evidence) :
    review check_06886133f445_8 e = .matched ↔ confirmed check_06886133f445_8 e :=
  matched_iff check_06886133f445_8 e
example : tests check_06886133f445_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第十六条（节选）　城市公共汽车客运企业根据市、县级人民政府交通运输主管部门的要求，对城市公共汽车客运服务设施进行统一管理和使用，
明列依据与办理记录核对
-/
def check_5d78b5f33c4b_16 : Rule :=
  ⟨"城市公共汽车客运企业", .record, .requirement, "根据市、县级人民政府交通运输主管部门的要求", "对城市公共汽车客运服务设施进行统一管理和使用"⟩
theorem rule_5d78b5f33c4b_16 (e : Evidence) :
    review check_5d78b5f33c4b_16 e = .matched ↔ confirmed check_5d78b5f33c4b_16 e :=
  matched_iff check_5d78b5f33c4b_16 e
example : tests check_5d78b5f33c4b_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《保定市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117cee767d5e
原文节选
第十五条（节选）　市发展改革、教育等有关部门按照有关规定，培育一批产教融合型企业，
明列依据与办理记录核对
-/
def check_47a37fefe171_15 : Rule :=
  ⟨"市发展改革、教育等有关部门", .record, .rule, "按照有关规定", "培育一批产教融合型企业"⟩
theorem rule_47a37fefe171_15 (e : Evidence) :
    review check_47a37fefe171_15 e = .matched ↔ confirmed check_47a37fefe171_15 e :=
  matched_iff check_47a37fefe171_15 e
example : tests check_47a37fefe171_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
