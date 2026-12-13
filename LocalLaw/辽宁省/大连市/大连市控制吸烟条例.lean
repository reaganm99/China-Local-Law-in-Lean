import Std

/- 《大连市控制吸烟条例》
大连市人民代表大会常务委员会 · 索引公布日 2021-04-09，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c51a155b0350
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市控制吸烟条例»

/- 原文
第十条　除本条例第九条规定以外场所的室外区域，可以设置吸烟点。吸烟点应当科学、合理设置，并符合下列规定：
（一）远离人员密集区域和行人必经的主要通道；
（二）设置明显的引导标识、吸烟区标识以及吸烟有害健康的警示标识；
（三）设置收集烟灰、烟蒂的环卫设施；
（四）符合消防安全标准。
依据本条例第八条第二款规定设置的室内吸烟室，除应当符合前款规定条件外，还应当具备将烟雾与禁止吸烟区有效隔离和良好的通风换气条件。
控制吸烟措施
-/

/- 吸烟点与室内吸烟室的设置条件。分别表示室外区域的设置范围、共同条件与室内吸烟室额外所需的隔离和通风。 -/
def sharedSmokingSiteConditions
    (awayFromCrowds awayFromMainPath signs ashCollection fireStandard : Bool) : Bool :=
  awayFromCrowds && awayFromMainPath && signs && ashCollection && fireStandard

def outdoorSmokingSiteConditions (excludedByArticleNine sharedConditions : Bool) : Bool :=
  !excludedByArticleNine && sharedConditions

def indoorSmokingRoomConditions
    (articleEightBasis sharedConditions effectiveIsolation goodVentilation : Bool) : Bool :=
  articleEightBasis && sharedConditions && effectiveIsolation && goodVentilation

theorem indoorRoomRequiresIsolationAndVentilation
    (effectiveIsolation goodVentilation : Bool) :
    indoorSmokingRoomConditions true true effectiveIsolation goodVentilation = true ↔
      effectiveIsolation = true ∧ goodVentilation = true := by
  cases effectiveIsolation <;> cases goodVentilation <;> decide

example : indoorSmokingRoomConditions true
    (sharedSmokingSiteConditions true true true true true) true true = true := by decide
example : indoorSmokingRoomConditions true
    (sharedSmokingSiteConditions true true true true true) true false = false := by decide
example : outdoorSmokingSiteConditions true true = false := by decide

/- 原文
第十一条　任何单位和个人有权对违反本条例的吸烟行为进行劝阻，有权要求禁止吸烟场所（区域）的经营者、管理者履行劝阻和制止义务，有权对违反本条例规定的行为进行举报和投诉。
市营商便民服务平台统一受理有关控制吸烟的咨询和投诉举报，并按照权限转交有关部门及时处理。
-/

/- 控烟事项的受理与转交。控烟咨询及投诉举报由市营商便民服务平台统一受理，并按照权限转交。 -/
inductive PlatformMatter where
  | smokingControlInquiry
  | smokingControlComplaintOrReport
  | other

def inSmokingControlIntake (matter : PlatformMatter) : Bool :=
  match matter with
  | .smokingControlInquiry | .smokingControlComplaintOrReport => true
  | .other => false

def smokingControlReferral (matter : PlatformMatter) (departmentHasAuthority : Bool) : Bool :=
  inSmokingControlIntake matter && departmentHasAuthority

theorem tobaccoRoutingDependsOnDepartmentAuthority (matter : PlatformMatter)
    (departmentHasAuthority : Bool) :
    smokingControlReferral matter departmentHasAuthority = true ↔
      inSmokingControlIntake matter = true ∧ departmentHasAuthority = true := by
  cases matter <;> cases departmentHasAuthority <;> decide

example : smokingControlReferral .smokingControlComplaintOrReport true = true := by decide
example : smokingControlReferral .smokingControlInquiry false = false := by decide
example : smokingControlReferral .other true = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市控制吸烟条例»


/- 《大连市控制吸烟条例》
大连市人民代表大会常务委员会 · 索引公布日 2021-04-09，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c51a155b0350
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市控制吸烟条例».Extra5

/- 原文
第五条　市及区（市）县爱国卫生运动委员会，在本级人民政府的领导下，组织、指导本行政区域内控制吸烟工作，研究和协调解决控制吸烟工作的重大问题。
-/

/- 爱国卫生运动委员会的控烟职责。市及区市县委员会在本级人民政府领导下，负责辖区控烟工作的组织、指导及重大问题研究和协调。 -/
inductive CommitteeLevel where
  | municipality | district | countyLevelCity | county | other
inductive TobaccoControlDuty where
  | organize | guide | studyMajorIssues | coordinateMajorIssues
  deriving DecidableEq
def committeeDuties : CommitteeLevel → List TobaccoControlDuty
  | .municipality | .district | .countyLevelCity | .county =>
    [.organize, .guide, .studyMajorIssues, .coordinateMajorIssues]
  | .other => []
theorem countyCommitteeCoordinatesMajorIssues :
    TobaccoControlDuty.coordinateMajorIssues ∈ committeeDuties .county := by decide
example : TobaccoControlDuty.guide ∈ committeeDuties .municipality := by decide
example : TobaccoControlDuty.organize ∉ committeeDuties .other := by decide

end LocalLaw.«辽宁省».«大连市».«大连市控制吸烟条例».Extra5
