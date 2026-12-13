import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文节选
第七条（节选）　市、县（市、区）人民政府有关部门按照国家规定实行统一的市场准入负面清单，
明列依据与办理记录核对
-/
def check_fa8180bf238a_7 : Rule :=
  ⟨"市、县（市、区）人民政府有关部门", .record, .rule, "按照国家规定", "实行统一的市场准入负面清单"⟩
theorem rule_fa8180bf238a_7 (e : Evidence) :
    review check_fa8180bf238a_7 e = .matched ↔ confirmed check_fa8180bf238a_7 e :=
  matched_iff check_fa8180bf238a_7 e
example : tests check_fa8180bf238a_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第七十八条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以根据工作需要，对立法建议、地方性法规草案或者地方性法规组织立法前、立法中和立法后评估。
明列依据与可选行为核对
-/
def check_de3dc0281809_78 : Rule :=
  ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .option, .need, "根据工作需要", "对立法建议、地方性法规草案或者地方性法规组织立法前、立法中和立法后评估"⟩
theorem rule_de3dc0281809_78 (e : Evidence) :
    review check_de3dc0281809_78 e = .matched ↔ confirmed check_de3dc0281809_78 e :=
  matched_iff check_de3dc0281809_78 e
example : tests check_de3dc0281809_78 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第八十二条（节选）　市人民政府规章的制定、修改和废止，依照《中华人民共和国立法法》和国务院的有关规定执行。
明列依据与办理记录核对
-/
def check_de3dc0281809_82 : Rule :=
  ⟨"市人民政府规章的制定、修改和废止，", .record, .rule, "依照《中华人民共和国立法法》和国务院的有关规定", "执行"⟩
theorem rule_de3dc0281809_82 (e : Evidence) :
    review check_de3dc0281809_82 e = .matched ↔ confirmed check_de3dc0281809_82 e :=
  matched_iff check_de3dc0281809_82 e
example : tests check_de3dc0281809_82 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
