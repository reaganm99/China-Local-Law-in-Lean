import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《邢台市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3366a73e98
原文节选
第二十条（节选）　古树名木移植，属于本规定第十九条第一款规定情形的，移植费用和移植后5年内的养护费用由建设单位承担；
明示承办与办理环节
-/
def check_5a1d8e80f35b_20 : Rule :=
  ⟨"古树名木移植，属于本规定第十九条第一款规定情形的，移植费用和移植后5年内的养护费用", false, .unit, "建设单位", .operation, "承担"⟩
theorem rule_5a1d8e80f35b_20 (e : Evidence) :
    review check_5a1d8e80f35b_20 e = .matched ↔ confirmed check_5a1d8e80f35b_20 e :=
  matched_iff check_5a1d8e80f35b_20 e
example : tests check_5a1d8e80f35b_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第四十六条（节选）　市人民代表大会及其常务委员会制定的地方性法规，由市人民代表大会常务委员会解释。
明示承办与办理环节
-/
def check_fa1053320658_46 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规，", false, .standing, "市人民代表大会常务委员会", .response, "解释"⟩
theorem rule_fa1053320658_46 (e : Evidence) :
    review check_fa1053320658_46 e = .matched ↔ confirmed check_fa1053320658_46 e :=
  matched_iff check_fa1053320658_46 e
example : tests check_fa1053320658_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第十五条（节选）　城市道路、桥梁上设置的隔离墩、防护栏、防护墙、隔音板、路缘石、便道砖等设施和其他公共场所设置的交通、通讯、邮政、电力、互联网、有线电视、市政公用、环境卫生、生活服务、文体休闲等公共设施，由其维护管理单位负责定期维护、保洁，
明示承办与办理环节
-/
def check_b29cbe1416e3_15 : Rule :=
  ⟨"城市道路、桥梁上设置的隔离墩、防护栏、防护墙、隔音板、路缘石、便道砖等设施和其他公共场所设置的交通、通讯、邮政、电力、互联网、有线电视、市政公用、环境卫生、生活服务、文体休闲等公共设施，", false, .unit, "其维护管理单位", .operation, "负责定期维护、保洁"⟩
theorem rule_b29cbe1416e3_15 (e : Evidence) :
    review check_b29cbe1416e3_15 e = .matched ↔ confirmed check_b29cbe1416e3_15 e :=
  matched_iff check_b29cbe1416e3_15 e
example : tests check_b29cbe1416e3_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文节选
第三十六条（节选）　二次供水设施设计、建设、改造、管理、维护专业化的具体办法由人民政府制定。
明示承办与办理环节
-/
def check_70730fdfe497_36 : Rule :=
  ⟨"二次供水设施设计、建设、改造、管理、维护专业化的具体办法", false, .government, "人民政府", .drafting, "制定"⟩
theorem rule_70730fdfe497_36 (e : Evidence) :
    review check_70730fdfe497_36 e = .matched ↔ confirmed check_70730fdfe497_36 e :=
  matched_iff check_70730fdfe497_36 e
example : tests check_70730fdfe497_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
