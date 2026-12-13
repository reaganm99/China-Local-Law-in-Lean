import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第十条（节选）　城市市容和环境卫生责任区是指单位或者个人所有、使用或者管理的建筑物、构筑物和其他设施、场所及周边一定范围内的区域，具体范围由市、县级人民政府市容和环境卫生行政主管部门划定并公布。
办理事项与权限核对
-/
def check_85481e54e05b_10 : Rule :=
  ⟨"城市市容和环境卫生责任区是指单位或者个人所有、使用或者管理的建筑物、构筑物和其他设施、场所及周边一定范围内的区域，具体范围", "市、县级人民政府市容和环境卫生行政主管部门", none, "划定并公布", false⟩
theorem rule_85481e54e05b_10 (e : Evidence) :
    review check_85481e54e05b_10 e = seen check_85481e54e05b_10 ↔
    e.scope check_85481e54e05b_10.context = .yes ∧ e.linked = .yes ∧
    e.actor check_85481e54e05b_10.principal = .yes ∧ e.competent check_85481e54e05b_10.principal check_85481e54e05b_10.act = .yes ∧
    partnerStatus check_85481e54e05b_10 e = .yes ∧ e.recorded check_85481e54e05b_10.act = .yes :=
  seen_iff check_85481e54e05b_10 e
example : tests check_85481e54e05b_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《保定市清西陵保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e0ecf163bae
原文节选
第十一条（节选）　在清西陵保护和管理、文化研究利用中成绩突出的单位和个人，由市、县级人民政府给予精神鼓励或者物质奖励。
办理事项与权限核对
-/
def check_4166e0b9b397_11 : Rule :=
  ⟨"在清西陵保护和管理、文化研究利用中成绩突出的单位和个人，", "市、县级人民政府", none, "给予精神鼓励或者物质奖励", false⟩
theorem rule_4166e0b9b397_11 (e : Evidence) :
    review check_4166e0b9b397_11 e = seen check_4166e0b9b397_11 ↔
    e.scope check_4166e0b9b397_11.context = .yes ∧ e.linked = .yes ∧
    e.actor check_4166e0b9b397_11.principal = .yes ∧ e.competent check_4166e0b9b397_11.principal check_4166e0b9b397_11.act = .yes ∧
    partnerStatus check_4166e0b9b397_11 e = .yes ∧ e.recorded check_4166e0b9b397_11.act = .yes :=
  seen_iff check_4166e0b9b397_11 e
example : tests check_4166e0b9b397_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
