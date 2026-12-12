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
