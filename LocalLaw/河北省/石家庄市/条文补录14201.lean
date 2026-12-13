import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第八条（节选）　根据城乡发展需要，鼓励开展城市发展战略规划、县（市）域城乡总体规划、项目概念咨询规划以及行动规划等规划研究工作。
实际情况和需要核对
-/
def check_c9f8eb2faa87_8 : Rule :=
  ⟨"", .record, .need, "根据城乡发展需要", "鼓励开展城市发展战略规划、县（市）域城乡总体规划、项目概念咨询规划以及行动规划等规划研究工作"⟩
theorem rule_c9f8eb2faa87_8 (e : Evidence) :
    review check_c9f8eb2faa87_8 e = .matched ↔ confirmed check_c9f8eb2faa87_8 e :=
  matched_iff check_c9f8eb2faa87_8 e
example : tests check_c9f8eb2faa87_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
