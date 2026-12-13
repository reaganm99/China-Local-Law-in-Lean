import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《南昌市城市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a67ac5b61
原文节选
第二十七条（节选）　违反本条例规定，开办建设项目造成水土流失，不进行治理的，由水行政主管部门报请本级人民政府责令限期治理，
明示承办与办理环节
-/
def check_57e9a59c4355_27 : Rule :=
  ⟨"违反本条例规定，开办建设项目造成水土流失，不进行治理的，", false, .department, "水行政主管部门", .submission, "报请本级人民政府责令限期治理"⟩
theorem rule_57e9a59c4355_27 (e : Evidence) :
    review check_57e9a59c4355_27 e = .matched ↔ confirmed check_57e9a59c4355_27 e :=
  matched_iff check_57e9a59c4355_27 e
example : tests check_57e9a59c4355_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第九条（节选）　市城市绿化规划由市人民政府组织市城乡规划主管部门、市城市绿化主管部门编制，
明示承办与办理环节
-/
def check_a6ecceefda9d_9 : Rule :=
  ⟨"市城市绿化规划", false, .government, "市人民政府", .operation, "组织市城乡规划主管部门、市城市绿化主管部门编制"⟩
theorem rule_a6ecceefda9d_9 (e : Evidence) :
    review check_a6ecceefda9d_9 e = .matched ↔ confirmed check_a6ecceefda9d_9 e :=
  matched_iff check_a6ecceefda9d_9 e
example : tests check_a6ecceefda9d_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第十四条（节选）　河道、湖泊管理范围内已建的妨碍行洪的建筑物、构筑物，由水主管部门提出方案，
明示承办与办理环节
-/
def check_0baf3510cd0c_14 : Rule :=
  ⟨"河道、湖泊管理范围内已建的妨碍行洪的建筑物、构筑物，", false, .department, "水主管部门", .drafting, "提出方案"⟩
theorem rule_0baf3510cd0c_14 (e : Evidence) :
    review check_0baf3510cd0c_14 e = .matched ↔ confirmed check_0baf3510cd0c_14 e :=
  matched_iff check_0baf3510cd0c_14 e
example : tests check_0baf3510cd0c_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
