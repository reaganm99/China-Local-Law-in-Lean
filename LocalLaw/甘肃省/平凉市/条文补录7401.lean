import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第四条（节选）　市人民政府规章的制定、修改、废止和解释，依照法律法规和本条例的有关规定执行。
明列依据与办理记录核对
-/
def check_3b295c1678ae_4 : Rule :=
  ⟨"市人民政府规章的制定、修改、废止和解释，", .record, .rule, "依照法律法规和本条例的有关规定", "执行"⟩
theorem rule_3b295c1678ae_4 (e : Evidence) :
    review check_3b295c1678ae_4 e = .matched ↔ confirmed check_3b295c1678ae_4 e :=
  matched_iff check_3b295c1678ae_4 e
example : tests check_3b295c1678ae_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《平凉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7c9526073db6
原文节选
第五条（节选）　城市街道办事处（社区管理委员会）和基层群众性自治组织按照有关规定做好扬尘污染防治工作。
明列依据与办理记录核对
-/
def check_73e2ce57868f_5 : Rule :=
  ⟨"城市街道办事处（社区管理委员会）和基层群众性自治组织", .record, .rule, "按照有关规定", "做好扬尘污染防治工作"⟩
theorem rule_73e2ce57868f_5 (e : Evidence) :
    review check_73e2ce57868f_5 e = .matched ↔ confirmed check_73e2ce57868f_5 e :=
  matched_iff check_73e2ce57868f_5 e
example : tests check_73e2ce57868f_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《平凉市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666
原文节选
第十八条（节选）　施工单位应当按照工程设计图纸和施工技术标准进行施工，
明列依据与办理记录核对
-/
def check_472b7fc01d59_18 : Rule :=
  ⟨"施工单位", .duty, .standard, "按照工程设计图纸和施工技术标准", "进行施工"⟩
theorem rule_472b7fc01d59_18 (e : Evidence) :
    review check_472b7fc01d59_18 e = .matched ↔ confirmed check_472b7fc01d59_18 e :=
  matched_iff check_472b7fc01d59_18 e
example : tests check_472b7fc01d59_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
