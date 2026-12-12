import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《滁州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e421a52326
原文节选
第十九条（节选）　部分修改的法规案和废止法规案，审议意见比较一致的，由法制委员会提请主任会议决定，
明示承办与办理环节
-/
def check_9138bc4f11fe_19 : Rule :=
  ⟨"部分修改的法规案和废止法规案，审议意见比较一致的，", false, .committee, "法制委员会", .submission, "提请主任会议决定"⟩
theorem rule_9138bc4f11fe_19 (e : Evidence) :
    review check_9138bc4f11fe_19 e = .matched ↔ confirmed check_9138bc4f11fe_19 e :=
  matched_iff check_9138bc4f11fe_19 e
example : tests check_9138bc4f11fe_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文节选
第十八条（节选）　单位和居住区内的空地以及其他适宜绿化的城市空闲土地应当实施绿化，具体实施办法由城市绿化行政主管部门负责制定。
明示承办与办理环节
-/
def check_49cd2bc0ffd3_18 : Rule :=
  ⟨"单位和居住区内的空地以及其他适宜绿化的城市空闲土地应当实施绿化，具体实施办法", false, .department, "城市绿化行政主管部门", .drafting, "负责制定"⟩
theorem rule_49cd2bc0ffd3_18 (e : Evidence) :
    review check_49cd2bc0ffd3_18 e = .matched ↔ confirmed check_49cd2bc0ffd3_18 e :=
  matched_iff check_49cd2bc0ffd3_18 e
example : tests check_49cd2bc0ffd3_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文节选
第三十四条（节选）　违反本条例第十二条规定，建设项目竣工后未达到规定的绿地率标准的，由城市绿化行政主管部门责令限期改正或者采取其他补救措施，
明示承办与办理环节
-/
def check_49cd2bc0ffd3_34 : Rule :=
  ⟨"违反本条例第十二条规定，建设项目竣工后未达到规定的绿地率标准的，", false, .department, "城市绿化行政主管部门", .order, "责令限期改正或者采取其他补救措施"⟩
theorem rule_49cd2bc0ffd3_34 (e : Evidence) :
    review check_49cd2bc0ffd3_34 e = .matched ↔ confirmed check_49cd2bc0ffd3_34 e :=
  matched_iff check_49cd2bc0ffd3_34 e
example : tests check_49cd2bc0ffd3_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文节选
第三十六条（节选）　违反本条例第二十条规定，建设单位未按照规定时间完成配套绿化工程建设的，由城市绿化行政主管部门责令限期完成。
明示承办与办理环节
-/
def check_49cd2bc0ffd3_36 : Rule :=
  ⟨"违反本条例第二十条规定，建设单位未按照规定时间完成配套绿化工程建设的，", false, .department, "城市绿化行政主管部门", .order, "责令限期完成"⟩
theorem rule_49cd2bc0ffd3_36 (e : Evidence) :
    review check_49cd2bc0ffd3_36 e = .matched ↔ confirmed check_49cd2bc0ffd3_36 e :=
  matched_iff check_49cd2bc0ffd3_36 e
example : tests check_49cd2bc0ffd3_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《滁州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f435060b2
原文节选
第二十九条（节选）　公民、法人和其他组织违反相关规定，在申报代表性项目、代表性传承人的过程中弄虚作假的，由认定机关撤销已认定的代表性项目、代表性传承人的资格，
明示承办与办理环节
-/
def check_a13211c19c37_29 : Rule :=
  ⟨"公民、法人和其他组织违反相关规定，在申报代表性项目、代表性传承人的过程中弄虚作假的，", false, .body, "认定机关", .response, "撤销已认定的代表性项目、代表性传承人的资格"⟩
theorem rule_a13211c19c37_29 (e : Evidence) :
    review check_a13211c19c37_29 e = .matched ↔ confirmed check_a13211c19c37_29 e :=
  matched_iff check_a13211c19c37_29 e
example : tests check_a13211c19c37_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《滁州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f435060b2
原文节选
第三十条（节选）　违反本条例第二十七条规定，由文化主管部门责令限期改正；
明示承办与办理环节
-/
def check_a13211c19c37_30 : Rule :=
  ⟨"违反本条例第二十七条规定，", false, .department, "文化主管部门", .order, "责令限期改正"⟩
theorem rule_a13211c19c37_30 (e : Evidence) :
    review check_a13211c19c37_30 e = .matched ↔ confirmed check_a13211c19c37_30 e :=
  matched_iff check_a13211c19c37_30 e
example : tests check_a13211c19c37_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
