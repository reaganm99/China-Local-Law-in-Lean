import Std

/- 《聊城市养犬管理条例》
聊城市人民代表大会常务委员会 · 索引公布日 2020-06-15，施行日 2020-09-01
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
-/

namespace LocalLaw.«山东省».«聊城市».«聊城市养犬管理条例»

/- 原文
第八条　任何单位和个人有权劝阻、监督、向有关部门举报违反本条例的行为，可以通过12345市民热线举报。
受理举报的部门应当及时核实处理，并将处理情况告知举报人。
受理举报的部门应当对举报人信息予以保密，保护举报人的合法权益。
2.  养犬区划管理、免疫与登记
-/

/- 第二款。受理部门及时核实处理并告知举报人处理情况。 -/
def acceptedReportHandled (timelyVerifiedAndHandled resultNotified : Bool) : Bool :=
  timelyVerifiedAndHandled && resultNotified

theorem acceptedReportDuties (verified notified : Bool) :
    acceptedReportHandled verified notified = true ↔ verified = true ∧ notified = true := by
  cases verified <;> cases notified <;> decide

example : acceptedReportHandled true true = true := by decide
example : acceptedReportHandled true false = false := by decide

/- 原文
第十一条　重点管理区内禁止饲养烈性犬和大型犬。
禁养犬的品种和标准由市级农业农村部门会同公安机关、城市管理部门确定，报市人民政府批准后向社会公布。
导盲犬、搜救犬的饲养和科研机构、动物园、专业表演团队等单位特殊需要犬只的饲养，不受第一款规定限制。
-/

/- 第一款及第三款。重点管理区的烈性犬及大型犬原则上禁养，导盲犬、搜救犬及单位特殊需要犬只适用例外。 -/
def keepingProhibited (keyArea fierce large guide rescue specialUnitNeed : Bool) : Bool :=
  keyArea && (fierce || large) && !(guide || rescue || specialUnitNeed)

theorem largeDogProhibition (fierce guide rescue specialUnitNeed : Bool) :
    keepingProhibited true fierce true guide rescue specialUnitNeed =
      !(guide || rescue || specialUnitNeed) := by
  cases fierce <;> rfl

example : keepingProhibited true false true false false false = true := by decide
example : keepingProhibited true false true true false false = false := by decide
example : keepingProhibited false true true false false false = false := by decide

end LocalLaw.«山东省».«聊城市».«聊城市养犬管理条例»


/- 《聊城市养犬管理条例》
聊城市人民代表大会常务委员会 · 索引公布日 2020-06-15，施行日 2020-09-01
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
-/

namespace LocalLaw.«山东省».«聊城市».«聊城市养犬管理条例».Extra30

/- 原文
第三十条　犬只收容救助场所应当对收容救助的犬只采取免疫和必要的医疗措施，建立犬只信息查询平台供公众免费查询。
-/

/- 犬只收容救助场所的免费公开查询义务。核查场所是否建立供公众免费查询的犬只信息平台。节选平台义务。 -/
def meetsPublicLookupRequirement (hasDogInformationPlatform publicAccess chargesFee : Bool) : Bool :=
  hasDogInformationPlatform && publicAccess && !chargesFee

theorem chargingFailsPublicLookupRequirement (platform access : Bool) :
    meetsPublicLookupRequirement platform access true = false := by
  cases platform <;> cases access <;> decide

example : meetsPublicLookupRequirement true true false = true := by decide
example : meetsPublicLookupRequirement true true true = false := by decide
example : meetsPublicLookupRequirement true false false = false := by decide

/- 原文
第三十六条　犬只交易应当具备有效的狂犬病免疫、检疫合格证明和电子芯片植入的证明。
-/

/- 犬只交易须具备的电子芯片植入证明。按有无有效证明核验其中一项交易文书要求。节选电子芯片植入证明要求。 -/
inductive ChipProof where
  | absent
  | invalid
  | valid

def chipProofDeficiency (isDogTransaction : Bool) (proof : ChipProof) : Bool :=
  isDogTransaction && (match proof with
    | .absent | .invalid => true
    | .valid => false)

theorem absentOrInvalidChipProofFails :
    chipProofDeficiency true .absent = true ∧
      chipProofDeficiency true .invalid = true := by decide

example : chipProofDeficiency true .valid = false := by decide
example : chipProofDeficiency true .absent = true := by decide
example : chipProofDeficiency false .absent = false := by decide

/- 原文
第四十六条　本条例第十二条所称的户，是以住所为单位，每处住所为一户。
-/

/- 本条例第十二条中的户。以住所标识归并，同一处住所算一户，不同处住所分开计户。 -/
def sameArticleTwelveHousehold (firstResidence secondResidence : Nat) : Bool :=
  firstResidence == secondResidence

theorem sameResidenceFormsOneHousehold (residence : Nat) :
    sameArticleTwelveHousehold residence residence = true := by
  simp [sameArticleTwelveHousehold]

example : sameArticleTwelveHousehold 12 12 = true := by decide
example : sameArticleTwelveHousehold 12 13 = false := by decide

/- 原文
第四十七条　本条例所称的三日、五日、十日为工作日，不包括节假日。
-/

/- 本条例所称的三日、五日和十日。按工作日计数，节假日排除；日历中是否为工作日和节假日作为输入。 -/
inductive CoveredPeriod where
  | three | five | ten

structure CalendarDay where
  workday : Bool
  holiday : Bool

def reachesWorkdayLimit (period : CoveredPeriod) (days : List CalendarDay) : Bool :=
  let required := match period with
    | .three => 3
    | .five => 5
    | .ten => 10
  required ≤ (days.filter fun day => day.workday && !day.holiday).length

theorem holidayDoesNotAdvanceCoveredDeadline (period : CoveredPeriod)
    (day : CalendarDay) (days : List CalendarDay) (holiday : day.holiday = true) :
    reachesWorkdayLimit period (day :: days) = reachesWorkdayLimit period days := by
  simp [reachesWorkdayLimit, holiday]

example : reachesWorkdayLimit .three (List.replicate 3 ⟨true, false⟩) = true := by decide
example : reachesWorkdayLimit .three (⟨true, true⟩ :: List.replicate 2 ⟨true, false⟩) = false := by decide
example : reachesWorkdayLimit .ten (List.replicate 9 ⟨true, false⟩) = false := by decide

end LocalLaw.«山东省».«聊城市».«聊城市养犬管理条例».Extra30
