import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第六十三条（节选）　市人民代表大会有关专门委员会、常务委员会工作机构可以根据工作需要，对立法建议、地方性法规草案或者地方性法规组织立法前、立法中和立法后评估。
明列依据与可选行为核对
-/
def check_fa0e2ee84748_63 : Rule :=
  ⟨"市人民代表大会有关专门委员会、常务委员会工作机构", .option, .need, "根据工作需要", "对立法建议、地方性法规草案或者地方性法规组织立法前、立法中和立法后评估"⟩
theorem rule_fa0e2ee84748_63 (e : Evidence) :
    review check_fa0e2ee84748_63 e = .matched ↔ confirmed check_fa0e2ee84748_63 e :=
  matched_iff check_fa0e2ee84748_63 e
example : tests check_fa0e2ee84748_63 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
