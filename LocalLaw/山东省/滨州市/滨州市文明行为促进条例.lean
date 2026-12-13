import Std

/- 《滨州市文明行为促进条例》
滨州市人民代表大会常务委员会 · 索引公布日 2017-07-31，施行日 2017-10-01
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
-/

namespace LocalLaw.«山东省».«滨州市».«滨州市文明行为促进条例»

/- 原文
第三十五条　工商、食品药品监管、质量监督、物价、商务、旅游等部门应当各负其责，加强工作协调配合，加强合法、诚信经营宣传，依法高效处理纠纷，制止不文明经营行为，依法查处欺诈消费者等违法经营行为。
-/

/- 部门职责。有关部门按职责分工依法处理纠纷，制止不文明经营行为并依法查处违法经营行为。 -/
structure BusinessResponse where
  handleDispute : Bool
  stopUncivilConduct : Bool
  investigateViolation : Bool
  deriving DecidableEq

def businessResponse (inRemit dispute uncivil violation : Bool) : BusinessResponse :=
  ⟨inRemit && dispute, inRemit && uncivil, inRemit && violation⟩

theorem businessViolationInvestigationIndependentOfDispute (dispute uncivil : Bool) :
    (businessResponse true dispute uncivil true).investigateViolation = true := rfl

example : businessResponse true true false true = ⟨true, false, true⟩ := by decide
example : businessResponse false true true true = ⟨false, false, false⟩ := by decide

/- 原文
第四十九条　行政执法部门应当将违反本条例规定、情节恶劣、社会影响较大、拒不执行行政处罚决定的行为，作为当事人个人信用信息录入公共信用信息平台。
-/

/- 法律责任。违反本条例且情节恶劣、社会影响较大、拒不执行行政处罚决定的，行政执法部门应当录入个人信用信息。 -/
def mustRecordCreditInformation (violation serious substantialImpact refusedExecution : Bool) : Bool :=
  violation && serious && substantialImpact && refusedExecution

theorem creditEntryRequiresRefusal (violation serious substantialImpact : Bool) :
    mustRecordCreditInformation violation serious substantialImpact false = false := by
  simp [mustRecordCreditInformation]

example : mustRecordCreditInformation true true true true = true := by decide
example : mustRecordCreditInformation true true false true = false := by decide

end LocalLaw.«山东省».«滨州市».«滨州市文明行为促进条例»


/- 《滨州市文明行为促进条例》
滨州市人民代表大会常务委员会 · 索引公布日 2017-07-31，施行日 2017-10-01
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
-/

namespace LocalLaw.«山东省».«滨州市».«滨州市文明行为促进条例».Extra12

/- 原文
第十二条　文明上网，不以发帖、评论的方式侮辱或诽谤他人，不利用网络散布虚假信息和淫秽暴力信息，不通过网络煽动民族仇恨、宣扬邪教迷信思想。
-/

/- 网络文明。规范发帖、评论中的侮辱、诽谤及条文所列其他网络活动。 -/
inductive OnlineMedium where | post | comment | other
inductive OnlineAct where
  | insult | defame | spreadFalse | spreadObscene | spreadViolent
  | inciteEthnicHatred | promoteCult | promoteSuperstition | ordinary

def prohibitedOnline (medium : OnlineMedium) (act : OnlineAct) : Bool :=
  match medium, act with
  | .post, .insult | .post, .defame | .comment, .insult | .comment, .defame => true
  | _, .spreadFalse | _, .spreadObscene | _, .spreadViolent
  | _, .inciteEthnicHatred | _, .promoteCult | _, .promoteSuperstition => true
  | _, _ => false

theorem defamationInCommentIsProhibited : prohibitedOnline .comment .defame = true := rfl

example : prohibitedOnline .other .spreadFalse = true := rfl
example : prohibitedOnline .post .ordinary = false := rfl

/- 原文
第十五条　邻里之间和睦相处、团结互助，不干扰他人正常生活。不私拉乱扯电线，不在家中存放易燃易爆危险化学品。爱护公共设施设备，不在楼道、过道堆放个人物品和垃圾。
-/

/- 邻里文明及公用空间（节选）。覆盖邻里和睦互助、正常生活、公共设施设备以及楼道、过道堆物；暂缓用电与危险化学品条款。 -/
inductive CommonLocation where | corridor | passage | other
inductive StoredMatter where | personalItems | rubbish | none

def neighborConduct (harmonious united helpful interferes protectsPublic : Bool)
    (place : CommonLocation) (matter : StoredMatter) : Bool :=
  let obstruction := match place, matter with
    | .corridor, .personalItems | .corridor, .rubbish
    | .passage, .personalItems | .passage, .rubbish => true
    | _, _ => false
  harmonious && united && helpful && !interferes && protectsPublic && !obstruction

theorem personalItemsInPassageFail :
    neighborConduct true true true false true .passage .personalItems = false := rfl

example : neighborConduct true true true false true .corridor .none = true := rfl
example : neighborConduct true true true true true .other .none = false := rfl

/- 原文
第十八条　军民应当积极参加"双拥"和军（警）民共建活动，公民应当自觉履行保护军事设施的义务，尊重并保护驻地部队军事利益，共同营造拥军优属、拥政爱民的社会氛围。
-/

/- 双拥和军（警）民共建活动（节选）。覆盖军民积极参加双拥和共建活动的要求。 -/
def meetsListedParticipation (activeInMutualSupport activeInJointActivities : Bool) : Bool :=
  activeInMutualSupport && activeInJointActivities

theorem supportAloneDoesNotMeetParticipationRequirement :
    meetsListedParticipation true false = false := rfl

example : meetsListedParticipation true true = true := rfl
example : meetsListedParticipation false true = false := rfl

end LocalLaw.«山东省».«滨州市».«滨州市文明行为促进条例».Extra12


/- 《滨州市文明行为促进条例》
滨州市人民代表大会常务委员会 · 索引公布日 2017-07-31，施行日 2017-10-01
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
-/

namespace LocalLaw.«山东省».«滨州市».«滨州市文明行为促进条例».Extra36

/- 原文
第三十六条　公安机关应当依法制止和查处违反社会治安管理、网络安全、扰乱公共秩序的违法行为和不文明行为。
-/

/- 公安机关的行政职责。公安机关依法制止和查处社会治安管理、网络安全和公共秩序领域属于该条调整范围的违法及不文明行为。模型以依法认定属于该条适用范围为前提。 -/
inductive CivilConductMatter where
  | publicSecurityAdministration | networkSecurity | publicOrder | other

def policeCivilConductDuties
    (matter : CivilConductMatter) (qualifiesUnderArticle lawfullyStopped lawfullyHandled : Bool) : Bool :=
  match matter with
  | .publicSecurityAdministration | .networkSecurity | .publicOrder =>
    !qualifiesUnderArticle || (lawfullyStopped && lawfullyHandled)
  | .other => true

theorem policeCivilConductDutiesIff (lawfullyStopped lawfullyHandled : Bool) :
    policeCivilConductDuties .publicOrder true lawfullyStopped lawfullyHandled = true ↔
      lawfullyStopped = true ∧ lawfullyHandled = true := by
  simp [policeCivilConductDuties, Bool.and_eq_true]

example : policeCivilConductDuties .networkSecurity true true true = true := by decide
example : policeCivilConductDuties .publicSecurityAdministration true true false = false := by decide
example : policeCivilConductDuties .publicOrder false false false = true := by decide

end LocalLaw.«山东省».«滨州市».«滨州市文明行为促进条例».Extra36
