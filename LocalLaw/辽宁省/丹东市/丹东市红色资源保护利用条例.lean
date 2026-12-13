import Std

/- 《丹东市红色资源保护利用条例》
丹东市人民代表大会常务委员会 · 索引公布日 2024-04-08，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa593879971a0
-/

namespace LocalLaw.«辽宁省».«丹东市».«丹东市红色资源保护利用条例»

/- 原文
第十三条　市、县（市、区）人民政府对列入红色资源名录的不可移动红色资源组织设置保护标识。保护标识样式由市文化和旅游主管部门会同相关主管部门提出，报市人民政府审核确定。
对于上述范围内已经消失但列入红色资源名录的不可移动红色资源参照前款组织设置纪念标识。
-/

/- 不可移动红色资源的标识种类。按名录、不可移动以及是否消失三项事实确定本条的标识要求 -/
inductive RedResourceMarker where
  | protection | memorial
  deriving DecidableEq

def requiredRedMarker (listed immovable disappeared : Bool) : Option RedResourceMarker :=
  if listed && immovable then
    if disappeared then some .memorial else some .protection
  else none

theorem memorialMarkerIff (listed immovable disappeared : Bool) :
    requiredRedMarker listed immovable disappeared = some .memorial ↔
      listed = true ∧ immovable = true ∧ disappeared = true := by
  cases listed <;> cases immovable <;> cases disappeared <;> decide

example : requiredRedMarker true true true = some .memorial := by decide
example : requiredRedMarker true true false = some .protection := by decide
example : requiredRedMarker false true true ≠ some .memorial := by decide

/- 原文
第十八条　非国有红色资源所有权人不具备保护能力，市、县（市、区）人民政府可以根据保护的实际需要，在公平、自愿的基础上依法通过购买、置换、托管、接受捐赠等方式保护红色资源，法律、法规规定需要评估的，依法开展评估。
-/

/- 市、县（市、区）人民政府介入保护及评估。对非国有资源，以所有权人缺乏保护能力、实际保护需要和公平自愿作为该款介入条件；对介入措施另核验法律法规是否要求评估 -/
structure RedResourceIntervention where
  nonStateOwned : Prop
  ownerLacksAbility : Prop
  neededForProtection : Prop
  fairBasis : Prop
  voluntaryBasis : Prop
  assessmentRequiredByLaw : Prop

def canInterveneForRedResource (f : RedResourceIntervention) : Prop :=
  f.nonStateOwned ∧ f.ownerLacksAbility ∧ f.neededForProtection ∧
    f.fairBasis ∧ f.voluntaryBasis

def mustAssessRedResourceIntervention (f : RedResourceIntervention) : Prop :=
  canInterveneForRedResource f ∧ f.assessmentRequiredByLaw

theorem assessmentRequiresVoluntaryBasis (f : RedResourceIntervention)
    (h : mustAssessRedResourceIntervention f) : f.voluntaryBasis :=
  h.1.2.2.2.2

example : mustAssessRedResourceIntervention ⟨True, True, True, True, True, True⟩ :=
  ⟨⟨trivial, trivial, trivial, trivial, trivial⟩, trivial⟩
example : ¬ mustAssessRedResourceIntervention ⟨True, True, True, True, False, True⟩ :=
  fun h => assessmentRequiresVoluntaryBasis _ h

end LocalLaw.«辽宁省».«丹东市».«丹东市红色资源保护利用条例»


/- 《丹东市红色资源保护利用条例》
丹东市人民代表大会常务委员会 · 索引公布日 2024-04-08，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa593879971a0
-/

namespace LocalLaw.«辽宁省».«丹东市».«丹东市红色资源保护利用条例».Extra3

/- 原文
第三条　本条例所称红色资源，是指中国共产党领导各族人民在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设新时期、中国特色社会主义新时代所形成的具有历史价值、纪念意义、教育意义的物质资源和精神资源，包括：
（一）重要机构、会议、事件、战役、战斗有关的旧址、遗址、遗迹和场所；
（二）烈士陵园、烈士骨灰堂、烈士英名墙、纪念堂馆、烈士碑亭、烈士塑像、烈士广场等纪念设施；
（三）重要人物、英雄烈士的故居旧居、活动地、墓地；
（四）重要文件、手稿、电文、报刊、音像、标语、宣传品、口述资料、回忆录、著作、档案等文字及影像资料，遗物等代表性实物；
（五）其他具有代表性的红色资源。
-/

/- 红色资源的认定范围。形成背景、历史价值、纪念意义及教育意义适用于列举资源和代表性兜底资源 -/
inductive ResourceCategory where
  | historicalSite | memorialFacility | personRelatedSite
  | historicalRecordOrObject | other
  deriving DecidableEq

def redResource (category : ResourceCategory)
    (formedInSpecifiedContext historicalValue commemorativeValue educationalValue
      representative : Bool) : Bool :=
  formedInSpecifiedContext && historicalValue && commemorativeValue && educationalValue &&
    (category != .other || representative)

theorem redResourceRequiresHistoricalValue (category : ResourceCategory)
    (context commemoration education representative : Bool) :
    redResource category context false commemoration education representative = false := by
  simp [redResource]

example : redResource .historicalSite true true true true false = true := by decide
example : redResource .other true true true true false = false := by decide
example : redResource .other true true true true true = true := by decide

/- 原文
第七条　市人民政府成立红色资源保护利用专家委员会，对红色资源认定和保护管理提供咨询、论证及评审意见。
专家委员会由宣传、党史、文化、文物、规划、教育、档案、军史等相关领域专业人士组成。
-/

/- 市政府组建专家委员会及其意见职责。以相关专业人员组成委员会，并覆盖红色资源认定、保护管理两项事项的咨询、论证及评审意见 -/
structure ExpertOpinions where
  consultation : Bool
  evaluation : Bool
  review : Bool

def opinionsComplete (opinions : ExpertOpinions) : Bool :=
  opinions.consultation && opinions.evaluation && opinions.review

def expertCommitteeComplete (createdByCityGovernment relevantProfessionals : Bool)
    (recognition protectionManagement : ExpertOpinions) : Bool :=
  createdByCityGovernment && relevantProfessionals &&
    opinionsComplete recognition && opinionsComplete protectionManagement

theorem committeeNeedsProtectionReview (created membership : Bool)
    (recognition : ExpertOpinions) (consultation evaluation : Bool) :
    expertCommitteeComplete created membership recognition
      ⟨consultation, evaluation, false⟩ = false := by
  simp [expertCommitteeComplete, opinionsComplete]

example : expertCommitteeComplete true true ⟨true, true, true⟩ ⟨true, true, true⟩ = true := by decide
example : expertCommitteeComplete true true ⟨true, true, true⟩ ⟨true, true, false⟩ = false := by decide

/- 原文
第二十二条　本市在清明节、青年节、建党节、建军节、烈士纪念日、国庆节、抗美援朝纪念日等重大历史事件、重要纪念日等时间节点，组织开展各类红色主题纪念活动。
-/

/- 本市组织红色主题纪念活动的时间节点。各列举纪念日期触发组织活动义务，其他节点以是否属于重大历史事件或重要纪念日等认定 -/
inductive CommemorationDate where
  | qingming | youthDay | partyAnniversary | armyDay
  | martyrsDay | nationalDay | koreanWarAnniversary | other (qualifying : Bool)

def cityOrganizesRedCommemoration : CommemorationDate → Bool
  | .other qualifying => qualifying
  | _ => true

theorem qingmingTriggersCommemoration :
    cityOrganizesRedCommemoration .qingming = true := rfl

example : cityOrganizesRedCommemoration .martyrsDay = true := by decide
example : cityOrganizesRedCommemoration (.other false) = false := by decide

end LocalLaw.«辽宁省».«丹东市».«丹东市红色资源保护利用条例».Extra3
