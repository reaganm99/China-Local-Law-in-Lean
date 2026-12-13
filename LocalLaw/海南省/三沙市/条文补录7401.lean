import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第五十五条（节选）　地方性法规解释草案的表决和公布，依照地方性法规草案的表决和公布的有关规定办理。
明列依据与办理记录核对
-/
def check_31c058ae6067_55 : Rule :=
  ⟨"地方性法规解释草案的表决和公布，", .record, .rule, "依照地方性法规草案的表决和公布的有关规定", "办理"⟩
theorem rule_31c058ae6067_55 (e : Evidence) :
    review check_31c058ae6067_55 e = .matched ↔ confirmed check_31c058ae6067_55 e :=
  matched_iff check_31c058ae6067_55 e
example : tests check_31c058ae6067_55 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《三沙市西沙群岛生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c82f5a331e53
原文节选
第二条（节选）　生活垃圾释义及分类标准，按照《海南省生活垃圾管理条例》有关规定执行。
明列依据与办理记录核对
-/
def check_1ce80707bce2_2 : Rule :=
  ⟨"生活垃圾释义及分类标准，", .record, .rule, "按照《海南省生活垃圾管理条例》有关规定", "执行"⟩
theorem rule_1ce80707bce2_2 (e : Evidence) :
    review check_1ce80707bce2_2 e = .matched ↔ confirmed check_1ce80707bce2_2 e :=
  matched_iff check_1ce80707bce2_2 e
example : tests check_1ce80707bce2_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
