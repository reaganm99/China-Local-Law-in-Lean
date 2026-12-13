import Std

/- 《济宁市养犬管理条例》
济宁市人民代表大会常务委员会 · 索引公布日 2019-06-05，施行日 2019-09-01
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
-/

namespace LocalLaw.«山东省».«济宁市».«济宁市养犬管理条例»

/- 原文
第十条　任何单位和个人有权劝阻、监督、举报违反本条例的行为。
养犬管理相关职能部门应当公布受理举报的电话、信箱、电子邮箱等，接到举报后应当登记并及时处理，在十个工作日内将处理情况告知举报人。
受理举报的部门应当对举报人信息予以保密，保护举报人的合法权益。
-/

/- 第二款处理情况告知期限。接到举报后应在十个工作日内告知举报人处理情况。 -/
def timelyReportNotice (received : Bool) (noticeWorkday : Option Nat) : Bool :=
  !received || (noticeWorkday.map (fun days => decide (days ≤ 10))).getD false

theorem reportNoticeOnTenthWorkday : timelyReportNotice true (some 10) = true := by decide

example : timelyReportNotice true (some 11) = false := by decide
example : timelyReportNotice true none = false := by decide
example : timelyReportNotice false none = true := by decide

/- 原文
第十九条　在重点管理区内，养犬登记、签注应当向公安机关交纳养犬管理服务费。养犬管理服务费的收取按照有关规定报省有关部门批准后执行。
盲人饲养导盲犬、肢体重度残疾人饲养辅助犬，免收养犬管理服务费。
-/

/- 重点管理区登记、签注的服务费及免收。重点管理区办理登记或签注应交养犬管理服务费。盲人饲养导盲犬、肢体重度残疾人饲养辅助犬免收。 -/
def dogManagementFeeDue (keyArea registration endorsement blind guideDog
    severePhysicalDisability assistanceDog : Bool) : Bool :=
  keyArea && (registration || endorsement) &&
    !((blind && guideDog) || (severePhysicalDisability && assistanceDog))

theorem eligibleHandlersAreExempt (registration endorsement : Bool) :
    dogManagementFeeDue true registration endorsement true true false false = false ∧
    dogManagementFeeDue true registration endorsement false false true true = false := by
  cases registration <;> cases endorsement <;> decide

example : dogManagementFeeDue true false true true false false false = true := by decide
example : dogManagementFeeDue true true false false false true true = false := by decide
example : dogManagementFeeDue false true false false false false false = false := by decide

/- 原文
第二十八条　养犬人携犬乘坐电梯应当征得其他共同乘梯人同意，并避让共同乘梯人；养犬人携犬乘坐出租车的，应当征得出租车驾驶员同意，并为犬只佩戴嘴套，或者怀抱、装入犬袋犬笼。
携犬乘坐电梯或者进入人员密集场所的，应当为犬只佩戴嘴套，或者怀抱、装入犬袋犬笼。
违反第二款规定的，由经营管理者劝阻；不听劝阻的，由公安机关责令改正，处五十元罚款。
-/

/- 第一款和第二款携犬乘梯、乘出租车及进入人员密集场所。携犬乘电梯须经共同乘梯人同意并避让，携犬乘出租车须经驾驶员同意。上述场景及人员密集场所须采取嘴套、怀抱、装入犬袋或犬笼之一。 -/
inductive DogTravelPlace where
  | elevator | taxi | crowdedPlace

def complyingWithDogTravel (place : DogTravelPlace)
    (ridersConsent ridersAvoided driverConsents muzzle held inBag inCrate : Bool) : Bool :=
  let restrained := muzzle || held || inBag || inCrate
  match place with
  | .elevator => ridersConsent && ridersAvoided && restrained
  | .taxi => driverConsents && restrained
  | .crowdedPlace => restrained

theorem elevatorConsentDoesNotSatisfyRestraint :
    complyingWithDogTravel .elevator true true false false false false false = false := by decide

example : complyingWithDogTravel .elevator true true false false false true false = true := by decide
example : complyingWithDogTravel .taxi false false false true false false false = false := by decide
example : complyingWithDogTravel .crowdedPlace false false false false false false true = true := by decide

end LocalLaw.«山东省».«济宁市».«济宁市养犬管理条例»


/- 《济宁市养犬管理条例》
济宁市人民代表大会常务委员会 · 索引公布日 2019-06-05，施行日 2019-09-01
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
-/

namespace LocalLaw.«山东省».«济宁市».«济宁市养犬管理条例».Extra38

/- 原文
第三十八条　犬只经营、诊疗机构发现犬只感染、疑似感染狂犬病或者其他传染病的，应当立即采取隔离等控制措施，并向农业农村部门报告，由农业农村部门依据有关规定处置，犬只经营、诊疗机构不得擅自处置。
-/

/- 报告、部门处置权限及禁止擅自处置部分。犬只经营、诊疗机构发现犬只感染或疑似感染狂犬病或者其他传染病的，应向农业农村部门报告。该部门依据有关规定处置，相关机构不得擅自处置 -/
inductive Actor where
  | operator | clinic | agricultureDepartment | other
  deriving DecidableEq

inductive Finding where
  | infected | suspected | neither
  deriving DecidableEq

def reportingTrigger (actor : Actor) (finding : Finding) : Prop :=
  (actor = .operator ∨ actor = .clinic) ∧
    (finding = .infected ∨ finding = .suspected)

def reportRequired (actor : Actor) (finding : Finding) (recipient : Actor) : Prop :=
  reportingTrigger actor finding ∧ recipient = .agricultureDepartment

def departmentDisposal (actor : Actor) (followsApplicableRules : Prop) : Prop :=
  actor = .agricultureDepartment ∧ followsApplicableRules

def unauthorizedDisposalForbidden (actor : Actor) (finding : Finding)
    (authorized : Bool) : Prop :=
  reportingTrigger actor finding ∧ authorized = false

theorem suspectedCaseAtClinicRequiresReportingAndBarsUnauthorizedDisposal :
    reportRequired .clinic .suspected .agricultureDepartment ∧
    unauthorizedDisposalForbidden .clinic .suspected false := by
  unfold reportRequired unauthorizedDisposalForbidden reportingTrigger
  decide

example : reportRequired .operator .infected .agricultureDepartment := by
  unfold reportRequired reportingTrigger
  decide

example : ¬ reportRequired .clinic .suspected .other := by
  unfold reportRequired reportingTrigger
  decide

example : ¬ reportRequired .operator .neither .agricultureDepartment := by
  unfold reportRequired reportingTrigger
  decide

example : departmentDisposal .agricultureDepartment True := by
  unfold departmentDisposal
  decide

example : ¬ departmentDisposal .agricultureDepartment False := by
  unfold departmentDisposal
  decide

example : ¬ unauthorizedDisposalForbidden .operator .infected true := by
  unfold unauthorizedDisposalForbidden reportingTrigger
  decide

end LocalLaw.«山东省».«济宁市».«济宁市养犬管理条例».Extra38
