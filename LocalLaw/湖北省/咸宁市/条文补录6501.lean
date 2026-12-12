import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第五十条（节选）　市人民代表大会及其常务委员会通过的法规由常务委员会解释。
明示承办与办理环节
-/
def check_e2c60e2ae236_50 : Rule :=
  ⟨"市人民代表大会及其常务委员会通过的法规", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_e2c60e2ae236_50 (e : Evidence) :
    review check_e2c60e2ae236_50 e = .matched ↔ confirmed check_e2c60e2ae236_50 e :=
  matched_iff check_e2c60e2ae236_50 e
example : tests check_e2c60e2ae236_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文节选
第二十四条（节选）　对已建的危害古桂花树正常生长的生产、生活设施，由古桂花树主管部门责令有关单位或者个人限期采取措施，
明示承办与办理环节
-/
def check_1d395759dc42_24 : Rule :=
  ⟨"对已建的危害古桂花树正常生长的生产、生活设施，", false, .department, "古桂花树主管部门", .order, "责令有关单位或者个人限期采取措施"⟩
theorem rule_1d395759dc42_24 (e : Evidence) :
    review check_1d395759dc42_24 e = .matched ↔ confirmed check_1d395759dc42_24 e :=
  matched_iff check_1d395759dc42_24 e
example : tests check_1d395759dc42_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文节选
第二十四条（节选）　古民居的迁移与复建工作应当同步进行，由市人民政府文物行政主管部门组织验收。
明示承办与办理环节
-/
def check_d2cb3a6c9dc7_24 : Rule :=
  ⟨"古民居的迁移与复建工作应当同步进行，", false, .department, "市人民政府文物行政主管部门", .operation, "组织验收"⟩
theorem rule_d2cb3a6c9dc7_24 (e : Evidence) :
    review check_d2cb3a6c9dc7_24 e = .matched ↔ confirmed check_d2cb3a6c9dc7_24 e :=
  matched_iff check_d2cb3a6c9dc7_24 e
example : tests check_d2cb3a6c9dc7_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文节选
第二十五条（节选）　古民居的修缮、迁移与复建应当由取得相应工程建设资质证书的单位承担，
明示承办与办理环节
-/
def check_d2cb3a6c9dc7_25 : Rule :=
  ⟨"古民居的修缮、迁移与复建应当", false, .unit, "取得相应工程建设资质证书的单位", .operation, "承担"⟩
theorem rule_d2cb3a6c9dc7_25 (e : Evidence) :
    review check_d2cb3a6c9dc7_25 e = .matched ↔ confirmed check_d2cb3a6c9dc7_25 e :=
  matched_iff check_d2cb3a6c9dc7_25 e
example : tests check_d2cb3a6c9dc7_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《咸宁市城区山体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed
原文节选
第十六条（节选）　因城市总体规划、土地利用总体规划和环境保护规划变更等需要修改的，由原编制机关提出修改方案，
明示承办与办理环节
-/
def check_a8a6ce332521_16 : Rule :=
  ⟨"因城市总体规划、土地利用总体规划和环境保护规划变更等需要修改的，", false, .body, "原编制机关", .drafting, "提出修改方案"⟩
theorem rule_a8a6ce332521_16 (e : Evidence) :
    review check_a8a6ce332521_16 e = .matched ↔ confirmed check_a8a6ce332521_16 e :=
  matched_iff check_a8a6ce332521_16 e
example : tests check_a8a6ce332521_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
