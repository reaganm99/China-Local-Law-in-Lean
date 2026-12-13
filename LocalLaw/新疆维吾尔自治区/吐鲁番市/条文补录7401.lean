import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《吐鲁番市林木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de1547a64fa
原文节选
第十一条（节选）　林木资源管护区域的划分、管理办法、林木抚育技术和管护标准按照市林业主管部门有关规定执行。
明列依据与办理记录核对
-/
def check_25ff0a544b86_11 : Rule :=
  ⟨"林木资源管护区域的划分、管理办法、林木抚育技术和管护标准", .record, .rule, "按照市林业主管部门有关规定", "执行"⟩
theorem rule_25ff0a544b86_11 (e : Evidence) :
    review check_25ff0a544b86_11 e = .matched ↔ confirmed check_25ff0a544b86_11 e :=
  matched_iff check_25ff0a544b86_11 e
example : tests check_25ff0a544b86_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
