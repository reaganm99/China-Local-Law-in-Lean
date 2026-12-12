import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
原文节选
第三十条（节选）　在确保安全的前提下，对社会投资的小型低风险新建、改扩建项目，由政务服务单位发布统一的开工条件，
明示承办与办理环节
-/
def check_86e46b5115c1_30 : Rule :=
  ⟨"在确保安全的前提下，对社会投资的小型低风险新建、改扩建项目，", false, .unit, "政务服务单位", .publication, "发布统一的开工条件"⟩
theorem rule_86e46b5115c1_30 (e : Evidence) :
    review check_86e46b5115c1_30 e = .matched ↔ confirmed check_86e46b5115c1_30 e :=
  matched_iff check_86e46b5115c1_30 e
example : tests check_86e46b5115c1_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第七十五条（节选）　老旧小区筹备召开首次业主大会会议所需费用，由所在地县（区）人民政府承担。
明示承办与办理环节
-/
def check_103ab5ba880e_75 : Rule :=
  ⟨"老旧小区筹备召开首次业主大会会议所需费用，", false, .government, "所在地县（区）人民政府", .operation, "承担"⟩
theorem rule_103ab5ba880e_75 (e : Evidence) :
    review check_103ab5ba880e_75 e = .matched ↔ confirmed check_103ab5ba880e_75 e :=
  matched_iff check_103ab5ba880e_75 e
example : tests check_103ab5ba880e_75 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第四十八条（节选）　地方性法规由常务委员会报请省人民代表大会常务委员会批准。
明示承办与办理环节
-/
def check_979ba8366144_48 : Rule :=
  ⟨"地方性法规", false, .standing, "常务委员会", .submission, "报请省人民代表大会常务委员会批准"⟩
theorem rule_979ba8366144_48 (e : Evidence) :
    review check_979ba8366144_48 e = .matched ↔ confirmed check_979ba8366144_48 e :=
  matched_iff check_979ba8366144_48 e
example : tests check_979ba8366144_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文节选
第二十二条（节选）　古淮河饮用水水源一级保护区内已建的与供水设施及保护水源无关的建设项目和设施、饮用水水源二级保护区及准保护区内已建的排放污染物的建设项目和设施，由县（区）人民政府责令拆除、关闭或者搬迁。
明示承办与办理环节
-/
def check_886a0c835495_22 : Rule :=
  ⟨"古淮河饮用水水源一级保护区内已建的与供水设施及保护水源无关的建设项目和设施、饮用水水源二级保护区及准保护区内已建的排放污染物的建设项目和设施，", false, .government, "县（区）人民政府", .order, "责令拆除、关闭或者搬迁"⟩
theorem rule_886a0c835495_22 (e : Evidence) :
    review check_886a0c835495_22 e = .matched ↔ confirmed check_886a0c835495_22 e :=
  matched_iff check_886a0c835495_22 e
example : tests check_886a0c835495_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文节选
第四十九条（节选）　违反本条例第三十四条第二款规定，国有文物收藏单位不具备收藏珍贵文物条件而收藏的，由市文物行政部门责令其限期改善保管条件，
明示承办与办理环节
-/
def check_0cf3cf18efbb_49 : Rule :=
  ⟨"违反本条例第三十四条第二款规定，国有文物收藏单位不具备收藏珍贵文物条件而收藏的，", false, .department, "市文物行政部门", .order, "责令其限期改善保管条件"⟩
theorem rule_0cf3cf18efbb_49 (e : Evidence) :
    review check_0cf3cf18efbb_49 e = .matched ↔ confirmed check_0cf3cf18efbb_49 e :=
  matched_iff check_0cf3cf18efbb_49 e
example : tests check_0cf3cf18efbb_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《淮安市永久性绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084394fc4230d
原文节选
第七条（节选）　市区范围内新增永久性绿地名录由市人民政府提请市人民代表大会常务委员会审议决定并公布。
明示承办与办理环节
-/
def check_9fdb08eda5ed_7 : Rule :=
  ⟨"市区范围内新增永久性绿地名录", false, .government, "市人民政府", .submission, "提请市人民代表大会常务委员会审议决定并公布"⟩
theorem rule_9fdb08eda5ed_7 (e : Evidence) :
    review check_9fdb08eda5ed_7 e = .matched ↔ confirmed check_9fdb08eda5ed_7 e :=
  matched_iff check_9fdb08eda5ed_7 e
example : tests check_9fdb08eda5ed_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
