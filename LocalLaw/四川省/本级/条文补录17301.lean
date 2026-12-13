import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《四川省《中华人民共和国农业技术推广法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128130e655398
原文节选
第三条（节选）　本实施办法所称农业技术推广，是指通过试验、示范、培训、指导以及咨询服务等，把农业技术普及应用于农业产前、产中、产后全过程的活动。
地方用语在完整释义下的个案归类
-/
def check_ad07597c7608_3 : Rule :=
  ⟨"农业技术推广", "通过试验、示范、培训、指导以及咨询服务等，把农业技术普及应用于农业产前、产中、产后全过程的活动"⟩
theorem rule_ad07597c7608_3 (e : Review) :
    assess check_ad07597c7608_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ad07597c7608_3.term = .yes ∧
      ((e.description check_ad07597c7608_3.meaning = .yes ∧ e.usage check_ad07597c7608_3.term = .no) ∨
       (e.description check_ad07597c7608_3.meaning = .no ∧ e.usage check_ad07597c7608_3.term = .yes)) :=
  conflict_iff check_ad07597c7608_3 e
example : tests check_ad07597c7608_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《四川省保护和奖励见义勇为条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74bd177105e6
原文节选
第二条（节选）　本条例所称见义勇为，是指公民在履行特定义务以外，为保护国家、集体利益或他人人身、财产安全，不顾个人安危，同各种违法犯罪作斗争或者抢险救灾的行为。
地方用语在完整释义下的个案归类
-/
def check_4596a561c399_2 : Rule :=
  ⟨"见义勇为", "公民在履行特定义务以外，为保护国家、集体利益或他人人身、财产安全，不顾个人安危，同各种违法犯罪作斗争或者抢险救灾的行为"⟩
theorem rule_4596a561c399_2 (e : Review) :
    assess check_4596a561c399_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4596a561c399_2.term = .yes ∧
      ((e.description check_4596a561c399_2.meaning = .yes ∧ e.usage check_4596a561c399_2.term = .no) ∨
       (e.description check_4596a561c399_2.meaning = .no ∧ e.usage check_4596a561c399_2.term = .yes)) :=
  conflict_iff check_4596a561c399_2 e
example : tests check_4596a561c399_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《四川省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b326554275b2
原文节选
第二条（节选）　本条例所称社会保障卡一卡通，是指以社会保障卡为载体，在社会保障、医疗卫生、交通出行、旅游观光、文化体验、金融服务等领域实现一卡通用。
地方用语在完整释义下的个案归类
-/
def check_8b2d32049fc0_2 : Rule :=
  ⟨"社会保障卡一卡通", "以社会保障卡为载体，在社会保障、医疗卫生、交通出行、旅游观光、文化体验、金融服务等领域实现一卡通用"⟩
theorem rule_8b2d32049fc0_2 (e : Review) :
    assess check_8b2d32049fc0_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8b2d32049fc0_2.term = .yes ∧
      ((e.description check_8b2d32049fc0_2.meaning = .yes ∧ e.usage check_8b2d32049fc0_2.term = .no) ∨
       (e.description check_8b2d32049fc0_2.meaning = .no ∧ e.usage check_8b2d32049fc0_2.term = .yes)) :=
  conflict_iff check_8b2d32049fc0_2 e
example : tests check_8b2d32049fc0_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
