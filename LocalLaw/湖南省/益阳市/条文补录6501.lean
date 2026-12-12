import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第六条（节选）　规定本市特别重大事项的地方性法规，应当由市人民代表大会制定。
明示承办与办理环节
-/
def check_239aa8b2b51d_6 : Rule :=
  ⟨"规定本市特别重大事项的地方性法规，应当", false, .assembly, "市人民代表大会", .drafting, "制定"⟩
theorem rule_239aa8b2b51d_6 (e : Evidence) :
    review check_239aa8b2b51d_6 e = .matched ↔ confirmed check_239aa8b2b51d_6 e :=
  matched_iff check_239aa8b2b51d_6 e
example : tests check_239aa8b2b51d_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《益阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181867dc1c90186810030e9551f
原文节选
第二十七条（节选）　公民、法人及其他组织，违反本条例第十七条、第十八条、第十九条第二款等规定的，由相关行政主管部门依法处理。
明示承办与办理环节
-/
def check_0aa0c0866e5c_27 : Rule :=
  ⟨"公民、法人及其他组织，违反本条例第十七条、第十八条、第十九条第二款等规定的，", false, .department, "相关行政主管部门", .response, "依法处理"⟩
theorem rule_0aa0c0866e5c_27 (e : Evidence) :
    review check_0aa0c0866e5c_27 e = .matched ↔ confirmed check_0aa0c0866e5c_27 e :=
  matched_iff check_0aa0c0866e5c_27 e
example : tests check_0aa0c0866e5c_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第二条（节选）　本条例所称资江流域是指本市境内资江干流、支流和湖泊形成的集水区域，具体范围由市人民政府划定并向社会公布。
明示承办与办理环节
-/
def check_3903067399c5_2 : Rule :=
  ⟨"本条例所称资江流域是指本市境内资江干流、支流和湖泊形成的集水区域，具体范围", false, .government, "市人民政府", .decision, "划定并向社会公布"⟩
theorem rule_3903067399c5_2 (e : Evidence) :
    review check_3903067399c5_2 e = .matched ↔ confirmed check_3903067399c5_2 e :=
  matched_iff check_3903067399c5_2 e
example : tests check_3903067399c5_2 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
