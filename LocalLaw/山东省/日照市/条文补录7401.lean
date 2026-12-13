import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文节选
第十三条（节选）　人民团体、基层群众性自治组织和其他社会组织，按照各自职责做好相关热线工作。
明列依据与办理记录核对
-/
def check_7cec47f9997d_13 : Rule :=
  ⟨"人民团体、基层群众性自治组织和其他社会组织，", .record, .division, "按照各自职责", "做好相关热线工作"⟩
theorem rule_7cec47f9997d_13 (e : Evidence) :
    review check_7cec47f9997d_13 e = .matched ↔ confirmed check_7cec47f9997d_13 e :=
  matched_iff check_7cec47f9997d_13 e
example : tests check_7cec47f9997d_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《日照市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b
原文节选
第三十一条（节选）　养老服务收费应当按照国家、省价格管理的有关规定执行，
明列依据与办理记录核对
-/
def check_3d1a6aedcaf1_31 : Rule :=
  ⟨"养老服务收费", .duty, .rule, "按照国家、省价格管理的有关规定", "执行"⟩
theorem rule_3d1a6aedcaf1_31 (e : Evidence) :
    review check_3d1a6aedcaf1_31 e = .matched ↔ confirmed check_3d1a6aedcaf1_31 e :=
  matched_iff check_3d1a6aedcaf1_31 e
example : tests check_3d1a6aedcaf1_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
