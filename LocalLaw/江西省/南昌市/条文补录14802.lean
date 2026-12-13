import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第五十四条（节选）　城市道路占用费和挖掘修复费按照省建设、财政、物价主管部门核定的标准执行；
明列依据与办理记录核对
-/
def check_40c423ded152_54 : Rule :=
  ⟨"城市道路占用费和挖掘修复费", .record, .standard, "按照省建设、财政、物价主管部门核定的标准", "执行"⟩
theorem rule_40c423ded152_54 (e : Evidence) :
    review check_40c423ded152_54 e = .matched ↔ confirmed check_40c423ded152_54 e :=
  matched_iff check_40c423ded152_54 e
example : tests check_40c423ded152_54 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第四十六条（节选）　城市道路占用费按照省价格、财政主管部门核定的标准执行；
明列依据与办理记录核对
-/
def check_626236e74fa5_46 : Rule :=
  ⟨"城市道路占用费", .record, .standard, "按照省价格、财政主管部门核定的标准", "执行"⟩
theorem rule_626236e74fa5_46 (e : Evidence) :
    review check_626236e74fa5_46 e = .matched ↔ confirmed check_626236e74fa5_46 e :=
  matched_iff check_626236e74fa5_46 e
example : tests check_626236e74fa5_46 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《南昌市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a796d5b74
原文节选
第七条（节选）　森林公园的设立，按国家有关规定办理。
明列依据与办理记录核对
-/
def check_edc15a268f3c_7 : Rule :=
  ⟨"森林公园的设立，", .record, .rule, "按国家有关规定", "办理"⟩
theorem rule_edc15a268f3c_7 (e : Evidence) :
    review check_edc15a268f3c_7 e = .matched ↔ confirmed check_edc15a268f3c_7 e :=
  matched_iff check_edc15a268f3c_7 e
example : tests check_edc15a268f3c_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
