import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《海口市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198d0db71937b0e
原文节选
第二十八条（节选）　代表提出的建议、批评和意见发挥作用成效显著的，承办单位和人员办理代表建议、批评和意见成绩突出的，由市人大常委会给予表彰。
办理事项与权限核对
-/
def check_d452c2f4128a_28 : Rule :=
  ⟨"代表提出的建议、批评和意见发挥作用成效显著的，承办单位和人员办理代表建议、批评和意见成绩突出的，", "市人大常委会", none, "给予表彰", false⟩
theorem rule_d452c2f4128a_28 (e : Evidence) :
    review check_d452c2f4128a_28 e = seen check_d452c2f4128a_28 ↔
    e.scope check_d452c2f4128a_28.context = .yes ∧ e.linked = .yes ∧
    e.actor check_d452c2f4128a_28.principal = .yes ∧ e.competent check_d452c2f4128a_28.principal check_d452c2f4128a_28.act = .yes ∧
    partnerStatus check_d452c2f4128a_28 e = .yes ∧ e.recorded check_d452c2f4128a_28.act = .yes :=
  seen_iff check_d452c2f4128a_28 e
example : tests check_d452c2f4128a_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第三十八条（节选）　常务委员会组成人员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长的候选人，由市人民代表大会主席团提名或者代表二十人以上书面联名提出。
办理事项与权限核对
-/
def check_7088bbed4a44_38 : Rule :=
  ⟨"常务委员会组成人员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长的候选人，", "市人民代表大会主席团", none, "提名或者代表二十人以上书面联名提出", false⟩
theorem rule_7088bbed4a44_38 (e : Evidence) :
    review check_7088bbed4a44_38 e = seen check_7088bbed4a44_38 ↔
    e.scope check_7088bbed4a44_38.context = .yes ∧ e.linked = .yes ∧
    e.actor check_7088bbed4a44_38.principal = .yes ∧ e.competent check_7088bbed4a44_38.principal check_7088bbed4a44_38.act = .yes ∧
    partnerStatus check_7088bbed4a44_38 e = .yes ∧ e.recorded check_7088bbed4a44_38.act = .yes :=
  seen_iff check_7088bbed4a44_38 e
example : tests check_7088bbed4a44_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第三十三条（节选）　市人大常委会会议第一次审议地方性法规案，由提案人向全体会议作说明。
办理事项与权限核对
-/
def check_8857ef91bd5b_33 : Rule :=
  ⟨"市人大常委会会议第一次审议地方性法规案，", "提案人向全体会议", none, "作说明", false⟩
theorem rule_8857ef91bd5b_33 (e : Evidence) :
    review check_8857ef91bd5b_33 e = seen check_8857ef91bd5b_33 ↔
    e.scope check_8857ef91bd5b_33.context = .yes ∧ e.linked = .yes ∧
    e.actor check_8857ef91bd5b_33.principal = .yes ∧ e.competent check_8857ef91bd5b_33.principal check_8857ef91bd5b_33.act = .yes ∧
    partnerStatus check_8857ef91bd5b_33 e = .yes ∧ e.recorded check_8857ef91bd5b_33.act = .yes :=
  seen_iff check_8857ef91bd5b_33 e
example : tests check_8857ef91bd5b_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
