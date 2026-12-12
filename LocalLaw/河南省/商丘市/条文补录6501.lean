import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《商丘古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
原文节选
第三十七条（节选）　违反本条例第九条第三项，第十一条，第十二条第一款，第十八条规定，由自然资源和规划主管部门责令停止建设；
明示承办与办理环节
-/
def check_a385226236e7_37 : Rule :=
  ⟨"违反本条例第九条第三项，第十一条，第十二条第一款，第十八条规定，", false, .department, "自然资源和规划主管部门", .order, "责令停止建设"⟩
theorem rule_a385226236e7_37 (e : Evidence) :
    review check_a385226236e7_37 e = .matched ↔ confirmed check_a385226236e7_37 e :=
  matched_iff check_a385226236e7_37 e
example : tests check_a385226236e7_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
原文节选
第十七条（节选）　因城市建设确需改装、拆除或者迁移城市公共供水设施的，建设单位应当报经城市规划行政主管部门和城市供水行政主管部门批准，并采取相应的补救措施，所需费用由建设单位承担，
明示承办与办理环节
-/
def check_ec39fe8976c3_17 : Rule :=
  ⟨"因城市建设确需改装、拆除或者迁移城市公共供水设施的，建设单位应当报经城市规划行政主管部门和城市供水行政主管部门批准，并采取相应的补救措施，所需费用", false, .unit, "建设单位", .operation, "承担"⟩
theorem rule_ec39fe8976c3_17 (e : Evidence) :
    review check_ec39fe8976c3_17 e = .matched ↔ confirmed check_ec39fe8976c3_17 e :=
  matched_iff check_ec39fe8976c3_17 e
example : tests check_ec39fe8976c3_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
原文节选
第三十六条（节选）　推行二次供水设施设计、建设、改造、管理、维护专业化，具体办法由市人民政府制定。
明示承办与办理环节
-/
def check_ec39fe8976c3_36 : Rule :=
  ⟨"推行二次供水设施设计、建设、改造、管理、维护专业化，具体办法", false, .government, "市人民政府", .drafting, "制定"⟩
theorem rule_ec39fe8976c3_36 (e : Evidence) :
    review check_ec39fe8976c3_36 e = .matched ↔ confirmed check_ec39fe8976c3_36 e :=
  matched_iff check_ec39fe8976c3_36 e
example : tests check_ec39fe8976c3_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
