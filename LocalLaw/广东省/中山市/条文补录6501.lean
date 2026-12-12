import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第十四条（节选）　年度立法计划需要进行调整的，由市人民代表大会常务委员会法制工作机构提出调整意见，
明示承办与办理环节
-/
def check_b88b5d80b6ad_14 : Rule :=
  ⟨"年度立法计划需要进行调整的，", false, .agency, "市人民代表大会常务委员会法制工作机构", .drafting, "提出调整意见"⟩
theorem rule_b88b5d80b6ad_14 (e : Evidence) :
    review check_b88b5d80b6ad_14 e = .matched ↔ confirmed check_b88b5d80b6ad_14 e :=
  matched_iff check_b88b5d80b6ad_14 e
example : tests check_b88b5d80b6ad_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第四十三条（节选）　法制委员会根据市人民代表大会常务委员会组成人员、有关的专门委员会的审议意见或者常委会有关的工作机构的初步审查意见和各方面提出的意见进行审议，提出审议结果报告和决定草案表决稿，由主任会议提请常务委员会全体会议表决。
明示承办与办理环节
-/
def check_b88b5d80b6ad_43 : Rule :=
  ⟨"法制委员会根据市人民代表大会常务委员会组成人员、有关的专门委员会的审议意见或者常委会有关的工作机构的初步审查意见和各方面提出的意见进行审议，提出审议结果报告和决定草案表决稿，", false, .meeting, "主任会议", .submission, "提请常务委员会全体会议表决"⟩
theorem rule_b88b5d80b6ad_43 (e : Evidence) :
    review check_b88b5d80b6ad_43 e = .matched ↔ confirmed check_b88b5d80b6ad_43 e :=
  matched_iff check_b88b5d80b6ad_43 e
example : tests check_b88b5d80b6ad_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第六十条（节选）　市人民代表大会及其常务委员会制定的地方性法规，由常务委员会解释。
明示承办与办理环节
-/
def check_b88b5d80b6ad_60 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规，", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_b88b5d80b6ad_60 (e : Evidence) :
    review check_b88b5d80b6ad_60 e = .matched ↔ confirmed check_b88b5d80b6ad_60 e :=
  matched_iff check_b88b5d80b6ad_60 e
example : tests check_b88b5d80b6ad_60 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《中山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f
原文节选
第三十一条（节选）　公共排水设施运营维护单位在日常维护过程中清理出来的通沟余泥，应当进行减量化、无害化、资源化分类处置，具体管理规范由市人民政府制定。
明示承办与办理环节
-/
def check_90f6773ccffc_31 : Rule :=
  ⟨"公共排水设施运营维护单位在日常维护过程中清理出来的通沟余泥，应当进行减量化、无害化、资源化分类处置，具体管理规范", false, .government, "市人民政府", .drafting, "制定"⟩
theorem rule_90f6773ccffc_31 (e : Evidence) :
    review check_90f6773ccffc_31 e = .matched ↔ confirmed check_90f6773ccffc_31 e :=
  matched_iff check_90f6773ccffc_31 e
example : tests check_90f6773ccffc_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《中山市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a78a06d63
原文节选
第二十条（节选）　违反本条例第十条规定，施工作业单位对电力设施造成损害未停止作业的，由市电力主管部门责令停止作业，
明示承办与办理环节
-/
def check_67ee9cf28507_20 : Rule :=
  ⟨"违反本条例第十条规定，施工作业单位对电力设施造成损害未停止作业的，", false, .department, "市电力主管部门", .order, "责令停止作业"⟩
theorem rule_67ee9cf28507_20 (e : Evidence) :
    review check_67ee9cf28507_20 e = .matched ↔ confirmed check_67ee9cf28507_20 e :=
  matched_iff check_67ee9cf28507_20 e
example : tests check_67ee9cf28507_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《中山市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a78a06d63
原文节选
第二十一条（节选）　违反本条例第十一条规定，抢修、抢险作业导致电力设施损坏的，由市电力主管部门责令停止作业，
明示承办与办理环节
-/
def check_67ee9cf28507_21 : Rule :=
  ⟨"违反本条例第十一条规定，抢修、抢险作业导致电力设施损坏的，", false, .department, "市电力主管部门", .order, "责令停止作业"⟩
theorem rule_67ee9cf28507_21 (e : Evidence) :
    review check_67ee9cf28507_21 e = .matched ↔ confirmed check_67ee9cf28507_21 e :=
  matched_iff check_67ee9cf28507_21 e
example : tests check_67ee9cf28507_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
