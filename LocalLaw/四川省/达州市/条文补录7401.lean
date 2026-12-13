import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
原文节选
第十条（节选）　按照节能减排的相关要求，配建供新能源车辆使用的充电设施或者预留规定比例充电设施建设安装条件。
明列依据与办理记录核对
-/
def check_845971afebf1_10 : Rule :=
  ⟨"", .record, .requirement, "按照节能减排的相关要求", "配建供新能源车辆使用的充电设施或者预留规定比例充电设施建设安装条件"⟩
theorem rule_845971afebf1_10 (e : Evidence) :
    review check_845971afebf1_10 e = .matched ↔ confirmed check_845971afebf1_10 e :=
  matched_iff check_845971afebf1_10 e
example : tests check_845971afebf1_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文节选
第六条（节选）　其他有关部门、单位、乡镇人民政府和街道办事处按照各自职责做好集中式饮用水水源保护管理工作。
明列依据与办理记录核对
-/
def check_2e4ec1da35e5_6 : Rule :=
  ⟨"其他有关部门、单位、乡镇人民政府和街道办事处", .record, .division, "按照各自职责", "做好集中式饮用水水源保护管理工作"⟩
theorem rule_2e4ec1da35e5_6 (e : Evidence) :
    review check_2e4ec1da35e5_6 e = .matched ↔ confirmed check_2e4ec1da35e5_6 e :=
  matched_iff check_2e4ec1da35e5_6 e
example : tests check_2e4ec1da35e5_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

end LocalLaw.Supplement
