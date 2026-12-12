import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第五十四条（节选）　法制委员会根据常务委员会组成人员、有关专门委员会的审议意见、常务委员会有关工作机构的初步审查意见和各方面提出的意见进行修改，提出审议结果报告和草案表决稿，由主任会议提请常务委员会全体会议表决。
明示承办与办理环节
-/
def check_8f14e4ea4198_54 : Rule :=
  ⟨"法制委员会根据常务委员会组成人员、有关专门委员会的审议意见、常务委员会有关工作机构的初步审查意见和各方面提出的意见进行修改，提出审议结果报告和草案表决稿，", false, .meeting, "主任会议", .submission, "提请常务委员会全体会议表决"⟩
theorem rule_8f14e4ea4198_54 (e : Evidence) :
    review check_8f14e4ea4198_54 e = .matched ↔ confirmed check_8f14e4ea4198_54 e :=
  matched_iff check_8f14e4ea4198_54 e
example : tests check_8f14e4ea4198_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第七十四条（节选）　市人民代表大会及其常务委员会制定的地方性法规，由市人民代表大会常务委员会解释。
明示承办与办理环节
-/
def check_8f14e4ea4198_74 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规，", false, .standing, "市人民代表大会常务委员会", .response, "解释"⟩
theorem rule_8f14e4ea4198_74 (e : Evidence) :
    review check_8f14e4ea4198_74 e = .matched ↔ confirmed check_8f14e4ea4198_74 e :=
  matched_iff check_8f14e4ea4198_74 e
example : tests check_8f14e4ea4198_74 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湛江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc1aab75e22fb
原文节选
第三十三条（节选）　违反本条例第二十二条规定，在历史建筑上刻划、涂污的，由自然资源主管部门责令恢复原状或者采取其他补救措施，
明示承办与办理环节
-/
def check_80df0ed8ef3c_33 : Rule :=
  ⟨"违反本条例第二十二条规定，在历史建筑上刻划、涂污的，", false, .department, "自然资源主管部门", .order, "责令恢复原状或者采取其他补救措施"⟩
theorem rule_80df0ed8ef3c_33 (e : Evidence) :
    review check_80df0ed8ef3c_33 e = .matched ↔ confirmed check_80df0ed8ef3c_33 e :=
  matched_iff check_80df0ed8ef3c_33 e
example : tests check_80df0ed8ef3c_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湛江市湖光岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0
原文节选
第三十四条（节选）　违反本条例第九条第二款，第十三条第二款第一项、第二项，第十四条第二款第二项至第四项规定，第十五条第二款第四项、第五项规定的，由景区管理机构责令停止违法行为、恢复原状或者采取其他补救措施，
明示承办与办理环节
-/
def check_d16a7ba4c34c_34 : Rule :=
  ⟨"违反本条例第九条第二款，第十三条第二款第一项、第二项，第十四条第二款第二项至第四项规定，第十五条第二款第四项、第五项规定的，", false, .agency, "景区管理机构", .order, "责令停止违法行为、恢复原状或者采取其他补救措施"⟩
theorem rule_d16a7ba4c34c_34 (e : Evidence) :
    review check_d16a7ba4c34c_34 e = .matched ↔ confirmed check_d16a7ba4c34c_34 e :=
  matched_iff check_d16a7ba4c34c_34 e
example : tests check_d16a7ba4c34c_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湛江市湖光岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0
原文节选
第三十五条（节选）　违反本条例第十三条第二款第三项规定的，由生态环境部门依法处理。
明示承办与办理环节
-/
def check_d16a7ba4c34c_35 : Rule :=
  ⟨"违反本条例第十三条第二款第三项规定的，", false, .department, "生态环境部门", .response, "依法处理"⟩
theorem rule_d16a7ba4c34c_35 (e : Evidence) :
    review check_d16a7ba4c34c_35 e = .matched ↔ confirmed check_d16a7ba4c34c_35 e :=
  matched_iff check_d16a7ba4c34c_35 e
example : tests check_d16a7ba4c34c_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
