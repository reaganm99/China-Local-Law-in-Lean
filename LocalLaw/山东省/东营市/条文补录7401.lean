import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第六十三条（节选）　市人民代表大会有关专门委员会、常务委员会工作机构可以根据工作需要，对立法建议、地方性法规草案或者地方性法规组织立法前、立法中和立法后评估。
明列依据与可选行为核对
-/
def check_797c8ad1598d_63 : Rule :=
  ⟨"市人民代表大会有关专门委员会、常务委员会工作机构", .option, .need, "根据工作需要", "对立法建议、地方性法规草案或者地方性法规组织立法前、立法中和立法后评估"⟩
theorem rule_797c8ad1598d_63 (e : Evidence) :
    review check_797c8ad1598d_63 e = .matched ↔ confirmed check_797c8ad1598d_63 e :=
  matched_iff check_797c8ad1598d_63 e
example : tests check_797c8ad1598d_63 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第二十一条（节选）　城镇容貌和环境卫生主管部门可以根据需要，在不影响交通通行、居民生活和城镇容貌的前提下，
明列依据与可选行为核对
-/
def check_3d281de1720f_21 : Rule :=
  ⟨"城镇容貌和环境卫生主管部门", .option, .need, "根据需要", "在不影响交通通行、居民生活和城镇容貌的前提下"⟩
theorem rule_3d281de1720f_21 (e : Evidence) :
    review check_3d281de1720f_21 e = .matched ↔ confirmed check_3d281de1720f_21 e :=
  matched_iff check_3d281de1720f_21 e
example : tests check_3d281de1720f_21 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《东营市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4
原文节选
第六条（节选）　市、县（区）发展改革、财政、自然资源和规划、生态环境、住房城乡建设、城市管理、交通运输、水务（利）、农业农村、文化和旅游、海洋发展和渔业等主管部门以及海事管理机构和黄河河务等部门，按照职责分工做好湿地保护的相关工作。
明列依据与办理记录核对
-/
def check_68bcc2768834_6 : Rule :=
  ⟨"市、县（区）发展改革、财政、自然资源和规划、生态环境、住房城乡建设、城市管理、交通运输、水务（利）、农业农村、文化和旅游、海洋发展和渔业等主管部门以及海事管理机构和黄河河务等部门，", .record, .division, "按照职责分工", "做好湿地保护的相关工作"⟩
theorem rule_68bcc2768834_6 (e : Evidence) :
    review check_68bcc2768834_6 e = .matched ↔ confirmed check_68bcc2768834_6 e :=
  matched_iff check_68bcc2768834_6 e
example : tests check_68bcc2768834_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《东营市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf65b28c2854
原文节选
第十条（节选）　市、县（区）爱卫会实行成员单位分工负责制，按照各自职责做好爱国卫生工作。
明列依据与办理记录核对
-/
def check_43baf589ed49_10 : Rule :=
  ⟨"市、县（区）爱卫会实行成员单位分工负责制，", .record, .division, "按照各自职责", "做好爱国卫生工作"⟩
theorem rule_43baf589ed49_10 (e : Evidence) :
    review check_43baf589ed49_10 e = .matched ↔ confirmed check_43baf589ed49_10 e :=
  matched_iff check_43baf589ed49_10 e
example : tests check_43baf589ed49_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

end LocalLaw.Supplement
