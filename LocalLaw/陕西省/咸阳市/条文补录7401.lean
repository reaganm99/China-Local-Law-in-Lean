import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第七条（节选）　本市按照国家、省营商环境评价体系的要求，以企业等市场经营主体和社会公众满意度为导向，
明列依据与办理记录核对
-/
def check_5ba6611f49a4_7 : Rule :=
  ⟨"本市", .record, .requirement, "按照国家、省营商环境评价体系的要求", "以企业等市场经营主体和社会公众满意度为导向"⟩
theorem rule_5ba6611f49a4_7 (e : Evidence) :
    review check_5ba6611f49a4_7 e = .matched ↔ confirmed check_5ba6611f49a4_7 e :=
  matched_iff check_5ba6611f49a4_7 e
example : tests check_5ba6611f49a4_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第二条（节选）　市人民政府规章的制定、修改、废止和解释，依照有关法律、法规和本条例的相关规定执行。
明列依据与办理记录核对
-/
def check_6cb0dcf265d9_2 : Rule :=
  ⟨"市人民政府规章的制定、修改、废止和解释，", .record, .rule, "依照有关法律、法规和本条例的相关规定", "执行"⟩
theorem rule_6cb0dcf265d9_2 (e : Evidence) :
    review check_6cb0dcf265d9_2 e = .matched ↔ confirmed check_6cb0dcf265d9_2 e :=
  matched_iff check_6cb0dcf265d9_2 e
example : tests check_6cb0dcf265d9_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《咸阳市彬州大佛寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e531dc40db1
原文节选
第八条（节选）　大佛寺石窟保护规划依照法律法规和国家有关规定编制和审批。
明列依据与办理记录核对
-/
def check_09534db470f8_8 : Rule :=
  ⟨"大佛寺石窟保护规划", .record, .rule, "依照法律法规和国家有关规定", "编制和审批"⟩
theorem rule_09534db470f8_8 (e : Evidence) :
    review check_09534db470f8_8 e = .matched ↔ confirmed check_09534db470f8_8 e :=
  matched_iff check_09534db470f8_8 e
example : tests check_09534db470f8_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
