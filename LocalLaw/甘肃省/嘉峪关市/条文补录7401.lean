import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文节选
第六十条（节选）　物业服务人应当按照要求服从政府统一指挥，
明列依据与办理记录核对
-/
def check_7aabbf2f887c_60 : Rule :=
  ⟨"物业服务人", .duty, .requirement, "按照要求", "服从政府统一指挥"⟩
theorem rule_7aabbf2f887c_60 (e : Evidence) :
    review check_7aabbf2f887c_60 e = .matched ↔ confirmed check_7aabbf2f887c_60 e :=
  matched_iff check_7aabbf2f887c_60 e
example : tests check_7aabbf2f887c_60 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第四十二条（节选）　立法后评估可以根据需要，委托具备评估能力的高等院校、科研机构、立法研究咨询机构、中介组织和行业协会等机构或者单位进行。
明列依据与可选行为核对
-/
def check_212ad163d4c3_42 : Rule :=
  ⟨"立法后评估", .option, .need, "根据需要", "委托具备评估能力的高等院校、科研机构、立法研究咨询机构、中介组织和行业协会等机构或者单位进行"⟩
theorem rule_212ad163d4c3_42 (e : Evidence) :
    review check_212ad163d4c3_42 e = .matched ↔ confirmed check_212ad163d4c3_42 e :=
  matched_iff check_212ad163d4c3_42 e
example : tests check_212ad163d4c3_42 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
