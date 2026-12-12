import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第十八条（节选）　年度立法计划需要进行调整的，由市人民代表大会常务委员会法制工作机构提出调整意见，
明示承办与办理环节
-/
def check_2a8025cadf57_18 : Rule :=
  ⟨"年度立法计划需要进行调整的，", false, .agency, "市人民代表大会常务委员会法制工作机构", .drafting, "提出调整意见"⟩
theorem rule_2a8025cadf57_18 (e : Evidence) :
    review check_2a8025cadf57_18 e = .matched ↔ confirmed check_2a8025cadf57_18 e :=
  matched_iff check_2a8025cadf57_18 e
example : tests check_2a8025cadf57_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第五十三条（节选）　违反本条例第二十二条第一项的规定，在村庄规划区内未依法取得乡村建设规划许可证进行建设的，由镇人民政府责令停止建设、限期改正；
明示承办与办理环节
-/
def check_598401ebae92_53 : Rule :=
  ⟨"违反本条例第二十二条第一项的规定，在村庄规划区内未依法取得乡村建设规划许可证进行建设的，", false, .government, "镇人民政府", .order, "责令停止建设、限期改正"⟩
theorem rule_598401ebae92_53 (e : Evidence) :
    review check_598401ebae92_53 e = .matched ↔ confirmed check_598401ebae92_53 e :=
  matched_iff check_598401ebae92_53 e
example : tests check_598401ebae92_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
