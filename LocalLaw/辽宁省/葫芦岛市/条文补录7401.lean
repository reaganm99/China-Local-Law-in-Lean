import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《葫芦岛市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
原文节选
第十二条（节选）　市、县（市）区生态环境主管部门（机构）会同农业农村、自然资源、水利等主管部门按照法律、法规和有关技术规范的规定，划定或者调整辖区内畜禽养殖禁养区、限养区，
明列依据与办理记录核对
-/
def check_52fbd9d273eb_12 : Rule :=
  ⟨"市、县（市）区生态环境主管部门（机构）会同农业农村、自然资源、水利等主管部门", .record, .rule, "按照法律、法规和有关技术规范的规定", "划定或者调整辖区内畜禽养殖禁养区、限养区"⟩
theorem rule_52fbd9d273eb_12 (e : Evidence) :
    review check_52fbd9d273eb_12 e = .matched ↔ confirmed check_52fbd9d273eb_12 e :=
  matched_iff check_52fbd9d273eb_12 e
example : tests check_52fbd9d273eb_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
