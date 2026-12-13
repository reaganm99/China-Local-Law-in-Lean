import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第五十条（节选）　市人民代表大会有关专门委员会、常务委员会工作机构可以根据工作需要，对立法建议、地方性法规草案或者地方性法规组织立法前、立法中和立法后评估。
明列依据与可选行为核对
-/
def check_8dabf71afec6_50 : Rule :=
  ⟨"市人民代表大会有关专门委员会、常务委员会工作机构", .option, .need, "根据工作需要", "对立法建议、地方性法规草案或者地方性法规组织立法前、立法中和立法后评估"⟩
theorem rule_8dabf71afec6_50 (e : Evidence) :
    review check_8dabf71afec6_50 e = .matched ↔ confirmed check_8dabf71afec6_50 e :=
  matched_iff check_8dabf71afec6_50 e
example : tests check_8dabf71afec6_50 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第七十二条（节选）　市、区（县级市）人民政府应当根据各自职责，通过立法、制定规范性文件、设立标准等措施，
明列依据与办理记录核对
-/
def check_a351da003a05_72 : Rule :=
  ⟨"市、区（县级市）人民政府", .duty, .division, "根据各自职责", "通过立法、制定规范性文件、设立标准等措施"⟩
theorem rule_a351da003a05_72 (e : Evidence) :
    review check_a351da003a05_72 e = .matched ↔ confirmed check_a351da003a05_72 e :=
  matched_iff check_a351da003a05_72 e
example : tests check_a351da003a05_72 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

end LocalLaw.Supplement
