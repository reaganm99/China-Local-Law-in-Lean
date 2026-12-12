import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第四十九条（节选）　暂不交付表决的法规案，经过修改或者协调，法规案中的重大问题得到解决的，由主任会议提请常务委员会会议继续审议。
明示承办与办理环节
-/
def check_1cf7b48db569_49 : Rule :=
  ⟨"暂不交付表决的法规案，经过修改或者协调，法规案中的重大问题得到解决的，", false, .meeting, "主任会议", .submission, "提请常务委员会会议继续审议"⟩
theorem rule_1cf7b48db569_49 (e : Evidence) :
    review check_1cf7b48db569_49 e = .matched ↔ confirmed check_1cf7b48db569_49 e :=
  matched_iff check_1cf7b48db569_49 e
example : tests check_1cf7b48db569_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第五十五条（节选）　地方性法规实施后需要进一步明确具体含义，或者出现新的情况需要明确适用依据的，由常务委员会解释。
明示承办与办理环节
-/
def check_1cf7b48db569_55 : Rule :=
  ⟨"地方性法规实施后需要进一步明确具体含义，或者出现新的情况需要明确适用依据的，", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_1cf7b48db569_55 (e : Evidence) :
    review check_1cf7b48db569_55 e = .matched ↔ confirmed check_1cf7b48db569_55 e :=
  matched_iff check_1cf7b48db569_55 e
example : tests check_1cf7b48db569_55 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《南宁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ade6ac5f50edb
原文节选
第二十九条（节选）　违反本条例第二十条第一款规定，在禁止区域内使用高排放非道路移动机械的，由生态环境主管部门责令非道路移动机械使用人限期改正，
明示承办与办理环节
-/
def check_3e0acf13b01c_29 : Rule :=
  ⟨"违反本条例第二十条第一款规定，在禁止区域内使用高排放非道路移动机械的，", false, .department, "生态环境主管部门", .order, "责令非道路移动机械使用人限期改正"⟩
theorem rule_3e0acf13b01c_29 (e : Evidence) :
    review check_3e0acf13b01c_29 e = .matched ↔ confirmed check_3e0acf13b01c_29 e :=
  matched_iff check_3e0acf13b01c_29 e
example : tests check_3e0acf13b01c_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《南宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d
原文节选
第三十三条（节选）　违反本条例第二十五条规定，临时查封期限届满仍未消除火灾隐患的，由消防救援机构责令停产停业。
明示承办与办理环节
-/
def check_4ce3e9d15f02_33 : Rule :=
  ⟨"违反本条例第二十五条规定，临时查封期限届满仍未消除火灾隐患的，", false, .agency, "消防救援机构", .order, "责令停产停业"⟩
theorem rule_4ce3e9d15f02_33 (e : Evidence) :
    review check_4ce3e9d15f02_33 e = .matched ↔ confirmed check_4ce3e9d15f02_33 e :=
  matched_iff check_4ce3e9d15f02_33 e
example : tests check_4ce3e9d15f02_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《南宁市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baef7ce59231d
原文节选
第二十二条（节选）　已取得清真标识牌的清真食品生产经营者，违反本条例规定，情节严重的，由市民族事务行政主管部门收回其清真标识牌。
明示承办与办理环节
-/
def check_5663b490f8fb_22 : Rule :=
  ⟨"已取得清真标识牌的清真食品生产经营者，违反本条例规定，情节严重的，", false, .department, "市民族事务行政主管部门", .response, "收回其清真标识牌"⟩
theorem rule_5663b490f8fb_22 (e : Evidence) :
    review check_5663b490f8fb_22 e = .matched ↔ confirmed check_5663b490f8fb_22 e :=
  matched_iff check_5663b490f8fb_22 e
example : tests check_5663b490f8fb_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
