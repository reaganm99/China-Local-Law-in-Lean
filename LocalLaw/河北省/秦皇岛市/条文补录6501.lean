import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第十二条（节选）　立法规划和年度立法计划由常务委员会法制工作机构提请主任会议通过，
明示承办与办理环节
-/
def check_cc8a510eee99_12 : Rule :=
  ⟨"立法规划和年度立法计划", false, .agency, "常务委员会法制工作机构", .submission, "提请主任会议通过"⟩
theorem rule_cc8a510eee99_12 (e : Evidence) :
    review check_cc8a510eee99_12 e = .matched ↔ confirmed check_cc8a510eee99_12 e :=
  matched_iff check_cc8a510eee99_12 e
example : tests check_cc8a510eee99_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第七十八条（节选）　本条例规定的临时管理规约、管理规约、业主大会议事规则、前期物业服务合同、物业服务合同和装饰装修管理服务协议的示范文本，由市住建主管部门制定。
明示承办与办理环节
-/
def check_a896823fe225_78 : Rule :=
  ⟨"本条例规定的临时管理规约、管理规约、业主大会议事规则、前期物业服务合同、物业服务合同和装饰装修管理服务协议的示范文本，", false, .department, "市住建主管部门", .drafting, "制定"⟩
theorem rule_a896823fe225_78 (e : Evidence) :
    review check_a896823fe225_78 e = .matched ↔ confirmed check_a896823fe225_78 e :=
  matched_iff check_a896823fe225_78 e
example : tests check_a896823fe225_78 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
