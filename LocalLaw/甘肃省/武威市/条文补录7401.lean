import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第八十一条（节选）　立法后评估可以根据需要，委托具备评估能力的高等院校、科研机构、立法研究咨询机构、中介组织和行业协会等机构或者单位进行。
明列依据与可选行为核对
-/
def check_2655412843ea_81 : Rule :=
  ⟨"立法后评估", .option, .need, "根据需要", "委托具备评估能力的高等院校、科研机构、立法研究咨询机构、中介组织和行业协会等机构或者单位进行"⟩
theorem rule_2655412843ea_81 (e : Evidence) :
    review check_2655412843ea_81 e = .matched ↔ confirmed check_2655412843ea_81 e :=
  matched_iff check_2655412843ea_81 e
example : tests check_2655412843ea_81 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
