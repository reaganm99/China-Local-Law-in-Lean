import Std

/- 《丽水市烟花爆竹经营燃放管理规定》
丽水市人民代表大会常务委员会 · 索引公布日 2026-10-19，施行日 2026-10-19
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bc00a9260e
-/

namespace LocalLaw.«浙江省».«丽水市».«丽水市烟花爆竹经营燃放管理规定»

/- 原文
第六条　村（居）民委员会、业主委员会和物业服务企业应当协助相关部门做好烟花爆竹经营、燃放管理工作。鼓励村民会议、居民会议和业主大会就禁止燃放烟花爆竹的内容依法制定公约。
报刊、电视、广播、网络等媒体应当开展依法经营、燃放烟花爆竹的宣传。
-/

/- 第一款首句协助义务。村（居）民委员会、业主委员会和物业服务企业应协助相关部门开展经营和燃放管理。 -/
inductive ManagementParticipant where
  | villageCommittee | residentsCommittee | ownersCommittee | propertyProvider | other

def mustAssistManagement : ManagementParticipant → Bool
  | .villageCommittee | .residentsCommittee | .ownersCommittee | .propertyProvider => true
  | .other => false

theorem ownersCommitteeAndPropertyProviderMustAssist :
    mustAssistManagement .ownersCommittee = true ∧
    mustAssistManagement .propertyProvider = true := by decide

example : mustAssistManagement .residentsCommittee = true := by decide
example : mustAssistManagement .other = false := by decide

/- 原文
第十一条　从事婚庆、殡葬等服务的单位和个人在禁止燃放烟花爆竹的地点开展经营活动的，应当告知服务对象禁止燃放烟花爆竹的规定，不得提供燃放烟花爆竹服务。
-/

/- 禁燃地点经营的告知及服务限制。从事婚庆、殡葬等服务的单位或个人在禁燃地点经营时，应当告知服务对象禁燃规定并不得提供燃放服务。 -/
def serviceRestrictions (coveredService operatingAtProhibitedSite : Bool) : Bool × Bool :=
  let applies := coveredService && operatingAtProhibitedSite
  (applies, applies)

theorem coveredBusinessAtProhibitedSiteHasBothDuties
    (coveredService operatingAtProhibitedSite : Bool)
    (covered : coveredService = true) (atSite : operatingAtProhibitedSite = true) :
    serviceRestrictions coveredService operatingAtProhibitedSite = (true, true) := by
  simp [serviceRestrictions, covered, atSite]

example : serviceRestrictions true true = (true, true) := by decide
example : serviceRestrictions true false = (false, false) := by decide
example : serviceRestrictions false true = (false, false) := by decide

end LocalLaw.«浙江省».«丽水市».«丽水市烟花爆竹经营燃放管理规定»


/- 《丽水市烟花爆竹经营燃放管理规定》
丽水市人民代表大会常务委员会 · 索引公布日 2026-10-19，施行日 2026-10-19
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bc00a9260e
-/

namespace LocalLaw.«浙江省».«丽水市».«丽水市烟花爆竹经营燃放管理规定».Extra3

/- 原文
第三条　下列区域内禁止经营、燃放烟花爆竹：
（一）莲都区行政区域内的街道辖区、镇建成区和乡人民政府所在地连片村庄建成区；
（二）县（市）人民政府所在地城市建成区、镇建成区和乡人民政府所在地连片村庄建成区；
（三）省级以上开发区（园区）实行城市化管理的区域；
（四）市、县（市、区）人民政府确定并公布的其他区域。
春节期间，确需在前款所列区域内经营、燃放烟花爆竹的，市、县（市、区）人民政府可以根据本地实际情况，按照依法、安全、环保的原则，确定经营、燃放的时间、地点和种类、规格，并予以公布。
-/

/- 区域公布职责。建模由有权地方政府确定且公布的增列区域。 -/
def addedArea (governmentDetermination published : Bool) : Bool :=
  governmentDetermination && published

theorem publicationRequiredForAddedArea (determination : Bool) :
    addedArea determination false = false := by cases determination <;> decide

example : addedArea true true = true := by decide
example : addedArea true false = false := by decide

/- 原文
第四条　在禁止燃放烟花爆竹区域外的下列地点，禁止燃放烟花爆竹：
（一）国家机关办公场所；
（二）文物保护单位、文物保护点、历史文化街区、历史建筑、传统村落、传统建筑等；
（三）车站、码头、飞机场等交通枢纽以及铁路线路安全保护区内；
（四）水库、山塘及其最高水位线以下的滩地和岸坡以及饮用水水源保护区范围内；
（五）医疗机构、幼儿园、中小学校、敬老院、社会福利机构、宗教活动场所等；
（六）博物馆、商品交易市场、娱乐场所、停车场等人员密集场所；
（七）易燃易爆物品的生产、经营、储存单位和消防安全重点单位；
（八）输变电设施安全保护区内；
（九）军事设施所在地；
（十）山林等重点防火区；
（十一）法律、法规、规章和县级以上人民政府规定的禁止燃放烟花爆竹的其他地点。
-/

/- 特别地点禁止规则。抽象输入是否已属一般禁止区域以及是否属法定列举地点，表达本条的补充适用范围。 -/
def supplementaryProhibition (inGeneralArea listedPlace : Bool) : Bool :=
  !inGeneralArea && listedPlace

theorem listedPlaceOutsideArea : supplementaryProhibition false true = true := by decide

example : supplementaryProhibition false false = false := by decide
example : supplementaryProhibition true true = false := by decide

/- 原文
第十条　在禁止经营烟花爆竹区域外，烟花爆竹零售网点的布设，由应急管理部门按照控制总量、保障安全、布局合理的原则，征求乡（镇）人民政府、街道办事处的意见后确定，并向社会公布。
从事烟花爆竹批发的企业、零售经营者应当依法取得应急管理部门核发的烟花爆竹经营许可证，并按照烟花爆竹经营许可证规定的烟花爆竹种类和经营期限经营烟花爆竹。
从事烟花爆竹批发的企业，应当建立经营档案，如实记录烟花爆竹的产品名称、规格、数量、保质期和销售时间、购买单位等内容，保存相关凭证，并留存三年备查。
-/

/- 网点布设、许可和档案职责。建模网点布设征求意见及公布、经营许可遵守和批发档案保存。 -/
def outletProcedure (consulted published : Bool) : Bool :=
  consulted && published

def licenseCompliance (licensed withinScope withinTerm : Bool) : Bool :=
  licensed && withinScope && withinTerm

def archiveCompliance (accurate recordsRetained receiptsSaved : Bool) (years : Nat) : Bool :=
  accurate && recordsRetained && receiptsSaved && decide (3 ≤ years)

theorem outletPublicationRequired (consulted : Bool) :
    outletProcedure consulted false = false := by cases consulted <;> decide

example : outletProcedure true true = true := by decide
example : outletProcedure true false = false := by decide
example : licenseCompliance true true true = true := by decide
example : licenseCompliance true true false = false := by decide
example : archiveCompliance true true true 3 = true := by decide
example : archiveCompliance true true true 2 = false := by decide

/- 原文
第十三条　除从事烟花爆竹批发的企业、零售经营者和生产烟花爆竹的企业外，任何单位和个人存放烟花爆竹的总量不得超过三十千克。
-/

/- 存放限制的主体范围。建模批发企业、零售经营者及生产企业的主体例外。 -/
def coveredByGeneralLimit (wholesale retail producer : Bool) : Bool :=
  !(wholesale || retail || producer)

theorem wholesalerOutsideGeneralLimit (retail producer : Bool) :
    coveredByGeneralLimit true retail producer = false := by rfl

example : coveredByGeneralLimit false false false = true := by decide
example : coveredByGeneralLimit false false true = false := by decide

/- 原文
第十九条　违反本规定，相关部门依法作出行政处罚，依照《浙江省公共信用信息管理条例》的规定属于不良信息的，记入信用档案。
-/

/- 信用档案。违法行为被依法行政处罚且属于规定的不良信息时记入信用档案。 -/
def recordInCreditFile (lawfulPenalty adverseInformation : Bool) : Bool :=
  lawfulPenalty && adverseInformation

theorem adverseClassificationRequired (penalty : Bool) :
    recordInCreditFile penalty false = false := by cases penalty <;> decide

example : recordInCreditFile true true = true := by decide
example : recordInCreditFile true false = false := by decide

end LocalLaw.«浙江省».«丽水市».«丽水市烟花爆竹经营燃放管理规定».Extra3
