import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《哈密市历史文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994bb4eb451b82
原文节选
第十二条（节选）　文物保护单位保护范围和建设控制地带内从事工程建设等活动，应当按照《中华人民共和国文物保护法》等有关法律、法规的规定执行。
明列依据与办理记录核对
-/
def check_982e49a788dd_12 : Rule :=
  ⟨"文物保护单位保护范围和建设控制地带内从事工程建设等活动，", .duty, .rule, "按照《中华人民共和国文物保护法》等有关法律、法规的规定", "执行"⟩
theorem rule_982e49a788dd_12 (e : Evidence) :
    review check_982e49a788dd_12 e = .matched ↔ confirmed check_982e49a788dd_12 e :=
  matched_iff check_982e49a788dd_12 e
example : tests check_982e49a788dd_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《哈密市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9
原文节选
第二十七条（节选）　对居家养老服务机构有关的行政事业性收费，按照国家和自治区、本市的有关规定予以减免。
明列依据与办理记录核对
-/
def check_794d13e6434f_27 : Rule :=
  ⟨"对居家养老服务机构有关的行政事业性收费，", .record, .rule, "按照国家和自治区、本市的有关规定", "予以减免"⟩
theorem rule_794d13e6434f_27 (e : Evidence) :
    review check_794d13e6434f_27 e = .matched ↔ confirmed check_794d13e6434f_27 e :=
  matched_iff check_794d13e6434f_27 e
example : tests check_794d13e6434f_27 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
