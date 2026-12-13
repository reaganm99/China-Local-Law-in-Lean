import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第八条（节选）　市和县（市、区）人民政府对在养老服务工作中做出显著成绩的单位和个人，按照有关规定予以褒扬激励。
明列依据与办理记录核对
-/
def check_2fd93f15a258_8 : Rule :=
  ⟨"市和县（市、区）人民政府对在养老服务工作中做出显著成绩的单位和个人，", .record, .rule, "按照有关规定", "予以褒扬激励"⟩
theorem rule_2fd93f15a258_8 (e : Evidence) :
    review check_2fd93f15a258_8 e = .matched ↔ confirmed check_2fd93f15a258_8 e :=
  matched_iff check_2fd93f15a258_8 e
example : tests check_2fd93f15a258_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《黄冈市白莲河库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04751cb3e32fb
原文节选
第十三条（节选）　河（库）长的设立、职责和工作机制，按照国家和省、市的有关规定执行。
明列依据与办理记录核对
-/
def check_4d5783b3d225_13 : Rule :=
  ⟨"河（库）长的设立、职责和工作机制，", .record, .rule, "按照国家和省、市的有关规定", "执行"⟩
theorem rule_4d5783b3d225_13 (e : Evidence) :
    review check_4d5783b3d225_13 e = .matched ↔ confirmed check_4d5783b3d225_13 e :=
  matched_iff check_4d5783b3d225_13 e
example : tests check_4d5783b3d225_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
