import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第四十四条（节选）　市地方性法规的规定需要进一步明确具体含义的或者法规制定后出现新的情况需要明确适用法规规定的，由市人民代表大会常务委员会解释。
明示承办与办理环节
-/
def check_3ecba978946f_44 : Rule :=
  ⟨"市地方性法规的规定需要进一步明确具体含义的或者法规制定后出现新的情况需要明确适用法规规定的，", false, .standing, "市人民代表大会常务委员会", .response, "解释"⟩
theorem rule_3ecba978946f_44 (e : Evidence) :
    review check_3ecba978946f_44 e = .matched ↔ confirmed check_3ecba978946f_44 e :=
  matched_iff check_3ecba978946f_44 e
example : tests check_3ecba978946f_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文节选
第十四条（节选）　新建、改建、扩建城市排水与污水处理设施，应当按照城市排水与污水处理规划、相关建设施工技术标准和规范依法设计、施工、监理，由具备相应资质的单位承担，
明示承办与办理环节
-/
def check_9aef9bf942a0_14 : Rule :=
  ⟨"新建、改建、扩建城市排水与污水处理设施，应当按照城市排水与污水处理规划、相关建设施工技术标准和规范依法设计、施工、监理，", false, .unit, "具备相应资质的单位", .operation, "承担"⟩
theorem rule_9aef9bf942a0_14 (e : Evidence) :
    review check_9aef9bf942a0_14 e = .matched ↔ confirmed check_9aef9bf942a0_14 e :=
  matched_iff check_9aef9bf942a0_14 e
example : tests check_9aef9bf942a0_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
