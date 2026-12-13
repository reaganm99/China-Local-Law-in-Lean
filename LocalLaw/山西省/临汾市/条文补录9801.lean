import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第六十四条（节选）　市人民代表大会选举产生的市人大常委会组成人员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长，通过的市人民代表大会专门委员会组成人员，由市人民代表大会公告予以公布。
办理事项与权限核对
-/
def check_b6a7b4277352_64 : Rule :=
  ⟨"市人民代表大会选举产生的市人大常委会组成人员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长，通过的市人民代表大会专门委员会组成人员，", "市人民代表大会", none, "公告予以公布", false⟩
theorem rule_b6a7b4277352_64 (e : Evidence) :
    review check_b6a7b4277352_64 e = seen check_b6a7b4277352_64 ↔
    e.scope check_b6a7b4277352_64.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b6a7b4277352_64.principal = .yes ∧ e.competent check_b6a7b4277352_64.principal check_b6a7b4277352_64.act = .yes ∧
    partnerStatus check_b6a7b4277352_64 e = .yes ∧ e.recorded check_b6a7b4277352_64.act = .yes :=
  seen_iff check_b6a7b4277352_64 e
example : tests check_b6a7b4277352_64 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第三十二条（节选）　审议结果的报告和草案修改稿经主席团会议审议通过后印发会议，由各代表团进行审议。
办理事项与权限核对
-/
def check_832ca0ef4d41_32 : Rule :=
  ⟨"审议结果的报告和草案修改稿经主席团会议审议通过后印发会议，", "各代表团", none, "进行审议", false⟩
theorem rule_832ca0ef4d41_32 (e : Evidence) :
    review check_832ca0ef4d41_32 e = seen check_832ca0ef4d41_32 ↔
    e.scope check_832ca0ef4d41_32.context = .yes ∧ e.linked = .yes ∧
    e.actor check_832ca0ef4d41_32.principal = .yes ∧ e.competent check_832ca0ef4d41_32.principal check_832ca0ef4d41_32.act = .yes ∧
    partnerStatus check_832ca0ef4d41_32 e = .yes ∧ e.recorded check_832ca0ef4d41_32.act = .yes :=
  seen_iff check_832ca0ef4d41_32 e
example : tests check_832ca0ef4d41_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第四十三条（节选）　常务委员会会议第一次审议法规案时，在全体会议上听取提案人的说明、有关专门委员会审议意见的报告或者常务委员会有关工作机构研究意见的报告后，由分组会议进行审议。
办理事项与权限核对
-/
def check_832ca0ef4d41_43 : Rule :=
  ⟨"常务委员会会议第一次审议法规案时，在全体会议上听取提案人的说明、有关专门委员会审议意见的报告或者常务委员会有关工作机构研究意见的报告后，", "分组会议", none, "进行审议", false⟩
theorem rule_832ca0ef4d41_43 (e : Evidence) :
    review check_832ca0ef4d41_43 e = seen check_832ca0ef4d41_43 ↔
    e.scope check_832ca0ef4d41_43.context = .yes ∧ e.linked = .yes ∧
    e.actor check_832ca0ef4d41_43.principal = .yes ∧ e.competent check_832ca0ef4d41_43.principal check_832ca0ef4d41_43.act = .yes ∧
    partnerStatus check_832ca0ef4d41_43 e = .yes ∧ e.recorded check_832ca0ef4d41_43.act = .yes :=
  seen_iff check_832ca0ef4d41_43 e
example : tests check_832ca0ef4d41_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第四十七条（节选）　需要经常务委员会会议第三次审议的法规案，常务委员会会议第三次审议时，在全体会议上听取法制委员会审议结果的报告后，由分组会议、联组会议进行审议。
办理事项与权限核对
-/
def check_832ca0ef4d41_47 : Rule :=
  ⟨"需要经常务委员会会议第三次审议的法规案，常务委员会会议第三次审议时，在全体会议上听取法制委员会审议结果的报告后，", "分组会议、联组会议", none, "进行审议", false⟩
theorem rule_832ca0ef4d41_47 (e : Evidence) :
    review check_832ca0ef4d41_47 e = seen check_832ca0ef4d41_47 ↔
    e.scope check_832ca0ef4d41_47.context = .yes ∧ e.linked = .yes ∧
    e.actor check_832ca0ef4d41_47.principal = .yes ∧ e.competent check_832ca0ef4d41_47.principal check_832ca0ef4d41_47.act = .yes ∧
    partnerStatus check_832ca0ef4d41_47 e = .yes ∧ e.recorded check_832ca0ef4d41_47.act = .yes :=
  seen_iff check_832ca0ef4d41_47 e
example : tests check_832ca0ef4d41_47 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第六十八条（节选）　市人民代表大会及其常务委员会制定的法规，由常务委员会进行立法解释。
办理事项与权限核对
-/
def check_832ca0ef4d41_68 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的法规，", "常务委员会", none, "进行立法解释", false⟩
theorem rule_832ca0ef4d41_68 (e : Evidence) :
    review check_832ca0ef4d41_68 e = seen check_832ca0ef4d41_68 ↔
    e.scope check_832ca0ef4d41_68.context = .yes ∧ e.linked = .yes ∧
    e.actor check_832ca0ef4d41_68.principal = .yes ∧ e.competent check_832ca0ef4d41_68.principal check_832ca0ef4d41_68.act = .yes ∧
    partnerStatus check_832ca0ef4d41_68 e = .yes ∧ e.recorded check_832ca0ef4d41_68.act = .yes :=
  seen_iff check_832ca0ef4d41_68 e
example : tests check_832ca0ef4d41_68 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
