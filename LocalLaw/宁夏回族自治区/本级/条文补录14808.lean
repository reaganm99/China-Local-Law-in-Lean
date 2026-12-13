import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《宁夏回族自治区人民代表大会常务委员会公示地方性法规草案规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c539a2ee77e0
原文节选
第六条（节选）　常委会一审后需要公示的地方性法规草案，由自治区人大常委会法制工作委员会负责办理相关公示工作。
明示承办与办理环节
-/
def check_400a51e4ba9e_6 : Rule :=
  ⟨"常委会一审后需要公示的地方性法规草案，", false, .committee, "自治区人大常委会法制工作委员会", .operation, "负责办理相关公示工作"⟩
theorem rule_400a51e4ba9e_6 (e : Evidence) :
    review check_400a51e4ba9e_6 e = .matched ↔ confirmed check_400a51e4ba9e_6 e :=
  matched_iff check_400a51e4ba9e_6 e
example : tests check_400a51e4ba9e_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c53d4c3c7834
原文节选
第八条（节选）　法制委员会举行立法听证会，具体组织工作由自治区人大常委会法制工作委员会负责；
明示承办与办理环节
-/
def check_56df9d197ce4_8 : Rule :=
  ⟨"法制委员会举行立法听证会，具体组织工作", false, .committee, "自治区人大常委会法制工作委员会", .operation, "负责"⟩
theorem rule_56df9d197ce4_8 (e : Evidence) :
    review check_56df9d197ce4_8 e = .matched ↔ confirmed check_56df9d197ce4_8 e :=
  matched_iff check_56df9d197ce4_8 e
example : tests check_56df9d197ce4_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第三十四条（节选）　违反本条例规定，应当将耕地划入基本农田保护区而不划入的，由上一级人民政府责令限期改正；
明示承办与办理环节
-/
def check_8cc958491582_34 : Rule :=
  ⟨"违反本条例规定，应当将耕地划入基本农田保护区而不划入的，", false, .government, "上一级人民政府", .order, "责令限期改正"⟩
theorem rule_8cc958491582_34 (e : Evidence) :
    review check_8cc958491582_34 e = .matched ↔ confirmed check_8cc958491582_34 e :=
  matched_iff check_8cc958491582_34 e
example : tests check_8cc958491582_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第五条（节选）　对新兴行业、领域的安全生产监督管理职责不明确的，由县级以上人民政府安全生产委员会建立部门协调机制，
明示承办与办理环节
-/
def check_8f7023be3ad0_5 : Rule :=
  ⟨"对新兴行业、领域的安全生产监督管理职责不明确的，", false, .department, "县级以上人民政府安全生产委员会建立部门", .response, "协调机制"⟩
theorem rule_8f7023be3ad0_5 (e : Evidence) :
    review check_8f7023be3ad0_5 e = .matched ↔ confirmed check_8f7023be3ad0_5 e :=
  matched_iff check_8f7023be3ad0_5 e
example : tests check_8f7023be3ad0_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
