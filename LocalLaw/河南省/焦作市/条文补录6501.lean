import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《焦作市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f
原文节选
第三十四条（节选）　违反本条例第二十二条第二款规定的，由自然资源和规划主管部门责令停止建设、限期拆除；
明示承办与办理环节
-/
def check_ac034c418a84_34 : Rule :=
  ⟨"违反本条例第二十二条第二款规定的，", false, .department, "自然资源和规划主管部门", .order, "责令停止建设、限期拆除"⟩
theorem rule_ac034c418a84_34 (e : Evidence) :
    review check_ac034c418a84_34 e = .matched ↔ confirmed check_ac034c418a84_34 e :=
  matched_iff check_ac034c418a84_34 e
example : tests check_ac034c418a84_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第四十三条（节选）　违反本条例规定，在村庄规划范围内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，由乡镇人民政府责令停止建设、限期改正；
明示承办与办理环节
-/
def check_ad3f4c51018f_43 : Rule :=
  ⟨"违反本条例规定，在村庄规划范围内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，", false, .government, "乡镇人民政府", .order, "责令停止建设、限期改正"⟩
theorem rule_ad3f4c51018f_43 (e : Evidence) :
    review check_ad3f4c51018f_43 e = .matched ↔ confirmed check_ad3f4c51018f_43 e :=
  matched_iff check_ad3f4c51018f_43 e
example : tests check_ad3f4c51018f_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第六十三条（节选）　市人民代表大会常务委员会通过的地方性法规解释，报请省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_2171a2ca3155_63 : Rule :=
  ⟨"市人民代表大会常务委员会通过的地方性法规解释，报请省人民代表大会常务委员会批准后，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_2171a2ca3155_63 (e : Evidence) :
    review check_2171a2ca3155_63 e = .matched ↔ confirmed check_2171a2ca3155_63 e :=
  matched_iff check_2171a2ca3155_63 e
example : tests check_2171a2ca3155_63 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

end LocalLaw.Supplement
