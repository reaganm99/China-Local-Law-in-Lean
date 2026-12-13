import Std

/- 《延边朝鲜族自治州文明行为促进条例》
延边朝鲜族自治州人民代表大会常务委员会 · 索引公布日 2021-12-10，施行日 2021-12-10
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
-/

namespace LocalLaw.«吉林省».«延边朝鲜族自治州».«延边朝鲜族自治州文明行为促进条例»

/- 原文
第十五条　公民应当保护生态环境，自觉遵守下列规定：
（一）不违反规定焚烧垃圾、秸秆、杂草；
（二）不违反规定燃放烟花爆竹；
（三）不在禁止区域内露天烧烤；
（四）不破坏野生动植物资源，不随意进入野生动物栖息地和各类自然保护区；
（五）不向江河、湖泊、水库、池塘等水体倾倒污染物；
（六）其他相关规定。
-/

/- 禁止区域露天烧烤。在禁止区域露天烧烤触发本条第三项禁止，禁止区域的认定作为外部事实 -/
def outdoorBarbecueProhibited (barbecue outdoors prohibitedArea : Bool) : Bool :=
  barbecue && outdoors && prohibitedArea

theorem indoorBarbecueOutsideClause (barbecue prohibitedArea : Bool) :
    outdoorBarbecueProhibited barbecue false prohibitedArea = false := by
  simp [outdoorBarbecueProhibited]

example : outdoorBarbecueProhibited true true true = true := by decide
example : outdoorBarbecueProhibited true true false = false := by decide

/- 原文
第十六条　公民应当维护社区文明，自觉遵守下列规定：
（一）不挤占公共空间、应急出口、消防通道和无障碍设施；
（二）不私搭乱建；
（三）从事娱乐、健身、装修等活动时，符合国家规定的环境噪声排放标准，不干扰他人的正常生活；
（四）不乱停乱放车辆，不违反规定为电动车充电；
（五）不违反规定饲养畜禽、宠物、大型或者烈性犬只，携犬出户采取犬绳牵犬等安全措施，即时清除犬只粪便；
（六）不在小区公共区域种植农作物；
（七）其他相关规定。
-/

/- 社区娱乐、健身和装修等活动的噪声要求。从事所列活动须同时符合国家环境噪声排放标准且不干扰他人正常生活，标准符合情况作为外部事实 -/
def communityNoiseRuleSatisfied
    (coveredActivity meetsNationalStandard disruptsNormalLife : Bool) : Bool :=
  !coveredActivity || (meetsNationalStandard && !disruptsNormalLife)

theorem disturbanceViolatesNoiseRule (meetsNationalStandard : Bool) :
    communityNoiseRuleSatisfied true meetsNationalStandard true = false := by
  simp [communityNoiseRuleSatisfied]

example : communityNoiseRuleSatisfied true true false = true := by decide
example : communityNoiseRuleSatisfied true false false = false := by decide

/- 原文
第四十五条　任何单位和个人有权劝阻和制止不文明行为，有权举报、投诉不文明行为和不履行文明行为促进工作职责的单位及工作人员，对文明行为促进工作提出意见和建议。
机关、社会团体、企事业单位应当对其工作场所、营业场所或者服务区域内发生的不文明行为进行劝阻。属于违法行为的，应当及时制止，通知有关行政执法部门并协助取证。
有关行政主管部门应当向社会公布受理举报、投诉的方式和途径。接到举报、投诉和意见建议的部门，应当依法及时调查处理，并将处理结果告知有关单位和个人。对举报人、投诉人的身份信息等应当予以保密。
-/

/- 场所内违法的不文明行为。机关、社会团体、企事业单位对规定场所内的不文明行为负劝阻义务，属于违法行为时另负及时制止、通知执法部门和协助取证义务 -/
def venueResponseSatisfied
    (coveredOrganization coveredSite uncivil unlawful dissuaded stoppedPromptly notified
      assistedEvidence : Bool) : Bool :=
  !(coveredOrganization && coveredSite && uncivil) ||
    (dissuaded && (!unlawful || (stoppedPromptly && notified && assistedEvidence)))

theorem unlawfulConductRequiresEvidenceAssistance :
    venueResponseSatisfied true true true true true true true false = false := by decide

example : venueResponseSatisfied true true true true true true true true = true := by decide
example : venueResponseSatisfied true true true false true false false false = true := by decide
example : venueResponseSatisfied true true true true true false true true = false := by decide

/- 原文
第四十七条　对社会反响强烈、群众反映集中的不文明行为，有关部门应当重点监管。
对造成恶劣社会影响的不文明行为，除涉及国家秘密、商业秘密、未成年人个人信息、个人隐私及其它不应曝光的情形外，相关行政执法部门可以向其所在单位、居住社区通报，由公共媒体依法曝光。
鼓励、支持群众依法对不文明行为进行监督。
-/

/- 造成恶劣社会影响的不文明行为通报和曝光。相关行政执法部门可以向所在单位和居住社区通报、公共媒体依法曝光，但排除涉及法定保护事项及其他不应曝光的情形 -/
def publicityCondition
    (uncivil severeImpact stateSecret tradeSecret minorInformation privateInformation
      otherwiseExcluded : Bool) : Bool :=
  uncivil && severeImpact &&
    !(stateSecret || tradeSecret || minorInformation || privateInformation || otherwiseExcluded)

theorem minorInformationExcludesPublicity (stateSecret tradeSecret privateInformation other : Bool) :
    publicityCondition true true stateSecret tradeSecret true privateInformation other = false := by
  simp [publicityCondition]

example : publicityCondition true true false false false false false = true := by decide
example : publicityCondition true true false false false true false = false := by decide

end LocalLaw.«吉林省».«延边朝鲜族自治州».«延边朝鲜族自治州文明行为促进条例»


/- 《延边朝鲜族自治州文明行为促进条例》
延边朝鲜族自治州人民代表大会常务委员会 · 索引公布日 2021-12-10，施行日 2021-12-10
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
-/

namespace LocalLaw.«吉林省».«延边朝鲜族自治州».«延边朝鲜族自治州文明行为促进条例».Extra25

/- 原文
第二十五条　鼓励无偿献血，自愿捐献造血干细胞、人体器官（组织），依法保障捐献者的合法权益。
-/

/- 捐献倡导及捐献者权益保障。区分无偿献血、造血干细胞自愿捐献和人体器官（组织）自愿捐献，另登记依法保障捐献者合法权益。 -/
inductive DonationKind where
  | blood
  | hematopoieticStemCells
  | organOrTissue

def encouragesDonation (kind : DonationKind) (unpaid voluntary : Bool) : Bool :=
  match kind with
  | .blood => unpaid
  | .hematopoieticStemCells | .organOrTissue => voluntary

def triggersLawfulDonorRightsProtection (donor rightRecognizedByLaw : Bool) : Bool :=
  donor && rightRecognizedByLaw

theorem involuntaryOrganDonationNotEncouraged (unpaid : Bool) :
    encouragesDonation .organOrTissue unpaid false = false := by
  cases unpaid <;> decide

example : encouragesDonation .blood true true = true := by decide
example : encouragesDonation .organOrTissue true false = false := by decide
example : triggersLawfulDonorRightsProtection true true = true := by decide
example : triggersLawfulDonorRightsProtection true false = false := by decide

/- 原文
第二十七条　倡导为他人提供必要的帮助或者救助，鼓励具备急救技能的公民，对需要急救的人员实施紧急现场救护。
-/

/- 为他人提供必要帮助或者救助的倡导。为他人提供必要的帮助或者救助受倡导；单独区分必要性、行为类别和受助对象。 -/
inductive AssistanceKind where
  | help
  | rescue
  | other

def advocatesAssistance (kind : AssistanceKind) (forOthers necessary : Bool) : Bool :=
  match kind with
  | .help | .rescue => forOthers && necessary
  | .other => false

theorem necessityRequiredForAssistance (kind : AssistanceKind) (forOthers : Bool) :
    advocatesAssistance kind forOthers false = false := by
  cases kind <;> cases forOthers <;> decide

example : advocatesAssistance .rescue true true = true := by decide
example : advocatesAssistance .help false true = false := by decide

/- 原文
第二十八条　积极参加志愿服务活动，支持和发展各类志愿服务组织，倡导公民、法人和其他组织为开展志愿服务提供场所和其他便利条件。
-/

/- 志愿服务的参与、组织发展与便利条件。积极参加志愿服务活动，支持和发展志愿服务组织，倡导公民、法人和其他组织为开展志愿服务提供场所或者其他便利。 -/
inductive VolunteerAction where
  | participate
  | supportOrganization
  | developOrganization
  | provideVenue
  | provideOtherConvenience
  | other

inductive Provider where
  | citizen
  | legalPerson
  | otherOrganization
  | other

def coveredVolunteerAction (action : VolunteerAction) (relatesToVolunteerService : Bool) : Bool :=
  match action with
  | .participate | .supportOrganization | .developOrganization => relatesToVolunteerService
  | _ => false

def advocatesVolunteerConvenience (provider : Provider) (action : VolunteerAction)
    (facilitatesVolunteerService : Bool) : Bool :=
  match provider, action with
  | .other, _ => false
  | _, .provideVenue | _, .provideOtherConvenience => facilitatesVolunteerService
  | _, _ => false

theorem organizationVenueAdvocated :
    advocatesVolunteerConvenience .otherOrganization .provideVenue true = true := by decide

example : advocatesVolunteerConvenience .legalPerson .provideOtherConvenience true = true := by decide
example : advocatesVolunteerConvenience .citizen .provideVenue false = false := by decide
example : coveredVolunteerAction .developOrganization true = true := by decide
example : coveredVolunteerAction .participate false = false := by decide

/- 原文
第三十七条　公安机关应当在依法打击违法犯罪、开展治安防范、处置矛盾纠纷的过程中，加强法治教育，制止和纠正不文明行为。
交通管理部门应当会同有关部门建设完善道路监控系统，保持道路交通信号灯、交通标志、交通标线等交通安全设施清晰、醒目、准确、完好，加强文明出行宣传，及时制止不文明行为。
-/

/- 第二款交通安全设施及文明出行宣传子句。交通管理部门应会同有关部门保持交通安全设施清晰、醒目、准确、完好，加强文明出行宣传；此处核对设施四项状态。 -/
def meetsTrafficFacilityRequirements (clear noticeable accurate intact : Bool) : Bool :=
  clear && noticeable && accurate && intact

theorem inaccurateFacilityFails (clear noticeable intact : Bool) :
    meetsTrafficFacilityRequirements clear noticeable false intact = false := by
  simp [meetsTrafficFacilityRequirements]

example : meetsTrafficFacilityRequirements true true true true = true := by decide
example : meetsTrafficFacilityRequirements true false true true = false := by decide

end LocalLaw.«吉林省».«延边朝鲜族自治州».«延边朝鲜族自治州文明行为促进条例».Extra25
