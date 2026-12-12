import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第十三条（节选）　立法规划和年度立法计划由常务委员会主任会议通过，
明示承办与办理环节
-/
def check_35f278c2ae71_13 : Rule :=
  ⟨"立法规划和年度立法计划", false, .meeting, "常务委员会主任会议", .approval, "通过"⟩
theorem rule_35f278c2ae71_13 (e : Evidence) :
    review check_35f278c2ae71_13 e = .matched ↔ confirmed check_35f278c2ae71_13 e :=
  matched_iff check_35f278c2ae71_13 e
example : tests check_35f278c2ae71_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第三十三条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，
明示承办与办理环节
-/
def check_35f278c2ae71_33 : Rule :=
  ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，", false, .meeting, "大会全体会议", .decision, "决定"⟩
theorem rule_35f278c2ae71_33 (e : Evidence) :
    review check_35f278c2ae71_33 e = .matched ↔ confirmed check_35f278c2ae71_33 e :=
  matched_iff check_35f278c2ae71_33 e
example : tests check_35f278c2ae71_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《常州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b
原文节选
第三十五条（节选）　违反本条例第二十条第二款规定，具备补建绿地条件但未补建的，由城市绿化主管部门责令限期改正；
明示承办与办理环节
-/
def check_262b98132db9_35 : Rule :=
  ⟨"违反本条例第二十条第二款规定，具备补建绿地条件但未补建的，", false, .department, "城市绿化主管部门", .order, "责令限期改正"⟩
theorem rule_262b98132db9_35 (e : Evidence) :
    review check_262b98132db9_35 e = .matched ↔ confirmed check_262b98132db9_35 e :=
  matched_iff check_262b98132db9_35 e
example : tests check_262b98132db9_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文节选
第十三条（节选）　河道生态蓝线管理办法由市人民政府组织水行政、自然资源和规划、生态环境等部门制定。
明示承办与办理环节
-/
def check_9009cfd5370c_13 : Rule :=
  ⟨"河道生态蓝线管理办法", false, .government, "市人民政府", .operation, "组织水行政、自然资源和规划、生态环境等部门制定"⟩
theorem rule_9009cfd5370c_13 (e : Evidence) :
    review check_9009cfd5370c_13 e = .matched ↔ confirmed check_9009cfd5370c_13 e :=
  matched_iff check_9009cfd5370c_13 e
example : tests check_9009cfd5370c_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
