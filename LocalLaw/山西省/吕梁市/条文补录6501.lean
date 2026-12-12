import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《吕梁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8
原文节选
第四条（节选）　规定本市特别重大事项、规范人民代表大会自身活动、规定代表履行职务等的地方性法规，应当由市人民代表大会通过。
明示承办与办理环节
-/
def check_d5f91d80b5c7_4 : Rule :=
  ⟨"规定本市特别重大事项、规范人民代表大会自身活动、规定代表履行职务等的地方性法规，应当", false, .assembly, "市人民代表大会", .approval, "通过"⟩
theorem rule_d5f91d80b5c7_4 (e : Evidence) :
    review check_d5f91d80b5c7_4 e = .matched ↔ confirmed check_d5f91d80b5c7_4 e :=
  matched_iff check_d5f91d80b5c7_4 e
example : tests check_d5f91d80b5c7_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《吕梁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8
原文节选
第二十九条（节选）　由法制委员会提出表决稿，
明示承办与办理环节
-/
def check_d5f91d80b5c7_29 : Rule :=
  ⟨"", false, .committee, "法制委员会", .drafting, "提出表决稿"⟩
theorem rule_d5f91d80b5c7_29 (e : Evidence) :
    review check_d5f91d80b5c7_29 e = .matched ↔ confirmed check_d5f91d80b5c7_29 e :=
  matched_iff check_d5f91d80b5c7_29 e
example : tests check_d5f91d80b5c7_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吕梁市工业固体废物利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994c3ed9ec259d
原文节选
第二十一条（节选）　工业固体废物利用单位以利用名义从事其他生产经营活动的，由相关部门依法收回已发放的政策奖补资金，
明示承办与办理环节
-/
def check_f4bb120028fc_21 : Rule :=
  ⟨"工业固体废物利用单位以利用名义从事其他生产经营活动的，", false, .department, "相关部门", .response, "依法收回已发放的政策奖补资金"⟩
theorem rule_f4bb120028fc_21 (e : Evidence) :
    review check_f4bb120028fc_21 e = .matched ↔ confirmed check_f4bb120028fc_21 e :=
  matched_iff check_f4bb120028fc_21 e
example : tests check_f4bb120028fc_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吕梁市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ce922143eb5
原文节选
第十六条（节选）　城镇规划区或者城镇开发边界内正在进行的违法建设，由规划主管部门责令停止建设；
明示承办与办理环节
-/
def check_100b8614b602_16 : Rule :=
  ⟨"城镇规划区或者城镇开发边界内正在进行的违法建设，", false, .department, "规划主管部门", .order, "责令停止建设"⟩
theorem rule_100b8614b602_16 (e : Evidence) :
    review check_100b8614b602_16 e = .matched ↔ confirmed check_100b8614b602_16 e :=
  matched_iff check_100b8614b602_16 e
example : tests check_100b8614b602_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第二十五条（节选）　护堤护岸林木，由河道管理单位组织营造和管理，
明示承办与办理环节
-/
def check_18b4a453138b_25 : Rule :=
  ⟨"护堤护岸林木，", false, .unit, "河道管理单位", .operation, "组织营造和管理"⟩
theorem rule_18b4a453138b_25 (e : Evidence) :
    review check_18b4a453138b_25 e = .matched ↔ confirmed check_18b4a453138b_25 e :=
  matched_iff check_18b4a453138b_25 e
example : tests check_18b4a453138b_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《吕梁市禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd3a4833559ad
原文节选
第九条（节选）　本市区域内禁止放养羊只，禁牧期限由市人民政府规定。
明示承办与办理环节
-/
def check_8d38ffc76a67_9 : Rule :=
  ⟨"本市区域内禁止放养羊只，禁牧期限", false, .government, "市人民政府", .decision, "规定"⟩
theorem rule_8d38ffc76a67_9 (e : Evidence) :
    review check_8d38ffc76a67_9 e = .matched ↔ confirmed check_8d38ffc76a67_9 e :=
  matched_iff check_8d38ffc76a67_9 e
example : tests check_8d38ffc76a67_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
