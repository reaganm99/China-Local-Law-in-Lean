import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第五条（节选）　在维护公平竞争、平等发展的前提下，针对种子期、初创期、成长期创新创业主体，在生产场地供给、租金减免、展销资源分配、融资服务等方面实行个性化支持，具体措施由市有关部门制定实施。
明示承办与办理环节
-/
def check_ca920355f6b8_5 : Rule :=
  ⟨"在维护公平竞争、平等发展的前提下，针对种子期、初创期、成长期创新创业主体，在生产场地供给、租金减免、展销资源分配、融资服务等方面实行个性化支持，具体措施", false, .department, "市有关部门", .drafting, "制定实施"⟩
theorem rule_ca920355f6b8_5 (e : Evidence) :
    review check_ca920355f6b8_5 e = .matched ↔ confirmed check_ca920355f6b8_5 e :=
  matched_iff check_ca920355f6b8_5 e
example : tests check_ca920355f6b8_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第四十七条（节选）　法制委员会根据常务委员会组成人员、有关的专门委员会的审议意见或者常务委员会有关工作机构的初步审查意见和各方面提出的意见进行修改，提出审议结果报告和决定草案表决稿，由主任会议提请常务委员会全体会议表决。
明示承办与办理环节
-/
def check_91a94061c1d1_47 : Rule :=
  ⟨"法制委员会根据常务委员会组成人员、有关的专门委员会的审议意见或者常务委员会有关工作机构的初步审查意见和各方面提出的意见进行修改，提出审议结果报告和决定草案表决稿，", false, .meeting, "主任会议", .submission, "提请常务委员会全体会议表决"⟩
theorem rule_91a94061c1d1_47 (e : Evidence) :
    review check_91a94061c1d1_47 e = .matched ↔ confirmed check_91a94061c1d1_47 e :=
  matched_iff check_91a94061c1d1_47 e
example : tests check_91a94061c1d1_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第六十六条（节选）　市人民代表大会及其常务委员会制定的地方性法规，由市人民代表大会常务委员会解释。
明示承办与办理环节
-/
def check_91a94061c1d1_66 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规，", false, .standing, "市人民代表大会常务委员会", .response, "解释"⟩
theorem rule_91a94061c1d1_66 (e : Evidence) :
    review check_91a94061c1d1_66 e = .matched ↔ confirmed check_91a94061c1d1_66 e :=
  matched_iff check_91a94061c1d1_66 e
example : tests check_91a94061c1d1_66 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
