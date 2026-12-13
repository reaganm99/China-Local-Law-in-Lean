import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第八条（节选）　工会、共产主义青年团、妇女联合会等人民团体，按照各自职责做好文明行为促进工作。
明列依据与办理记录核对
-/
def check_b4325cb4e769_8 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会等人民团体，", .record, .division, "按照各自职责", "做好文明行为促进工作"⟩
theorem rule_b4325cb4e769_8 (e : Evidence) :
    review check_b4325cb4e769_8 e = .matched ↔ confirmed check_b4325cb4e769_8 e :=
  matched_iff check_b4325cb4e769_8 e
example : tests check_b4325cb4e769_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《烟台市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f6e0fdd0d81
原文节选
第五条（节选）　发展改革、财政、自然资源和规划、生态环境、城管、交通运输、水利、行政审批、气象等部门和单位按照职责分工做好海绵城市建设管理相关工作。
明列依据与办理记录核对
-/
def check_dc5d019adc77_5 : Rule :=
  ⟨"发展改革、财政、自然资源和规划、生态环境、城管、交通运输、水利、行政审批、气象等部门和单位", .record, .division, "按照职责分工", "做好海绵城市建设管理相关工作"⟩
theorem rule_dc5d019adc77_5 (e : Evidence) :
    review check_dc5d019adc77_5 e = .matched ↔ confirmed check_dc5d019adc77_5 e :=
  matched_iff check_dc5d019adc77_5 e
example : tests check_dc5d019adc77_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

end LocalLaw.Supplement
