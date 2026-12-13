import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第二十六条（节选）　发布后按照规定执行。
明列依据与办理记录核对
-/
def check_b8255bb92e67_26 : Rule :=
  ⟨"发布后", .record, .rule, "按照规定", "执行"⟩
theorem rule_b8255bb92e67_26 (e : Evidence) :
    review check_b8255bb92e67_26 e = .matched ↔ confirmed check_b8255bb92e67_26 e :=
  matched_iff check_b8255bb92e67_26 e
example : tests check_b8255bb92e67_26 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文节选
第五条（节选）　根据有关规定，建立健全见义勇为、慈善公益、志愿服务活动的权益保障和激励机制，
明列依据与办理记录核对
-/
def check_d3719e2a9378_5 : Rule :=
  ⟨"", .record, .rule, "根据有关规定", "建立健全见义勇为、慈善公益、志愿服务活动的权益保障和激励机制"⟩
theorem rule_d3719e2a9378_5 (e : Evidence) :
    review check_d3719e2a9378_5 e = .matched ↔ confirmed check_d3719e2a9378_5 e :=
  matched_iff check_d3719e2a9378_5 e
example : tests check_d3719e2a9378_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
