import Std

/- 《邢台市养犬管理条例》
邢台市人民代表大会常务委员会 · 索引公布日 2020-10-15，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
-/

namespace LocalLaw.«河北省».«邢台市».«邢台市养犬管理条例»

/- 原文
第十二条　任何单位和个人对于违法养犬行为，有权进行劝阻、举报和投诉。
养犬管理相关部门应当公布举报、投诉电话，及时登记和处理举报、投诉信息，并将处理结果及时向投诉人、举报人反馈，同时为举报人、投诉人保密。
对查证属实的举报，相关单位应当予以适当物质奖励。
-/

/- 违法养犬举报的奖励和保密。处理违法养犬举报时对举报人保密，查证属实时另给予适当物质奖励 -/
def reportDuties (isReport verified : Bool) : Bool × Bool :=
  (isReport, isReport && verified)

theorem verifiedReportPreservesConfidentialityAndEarnsReward :
    reportDuties true true = (true, true) := rfl

example : reportDuties true true = (true, true) := by decide
example : reportDuties true false = (true, false) := by decide

/- 原文
第四十三条　养犬人违反本条例规定，受到行政处罚的，相关信息依法计入社会信用信息公示系统。行政处罚累计超过三次或者被没收犬只的，五年内不予办理养犬登记。
-/

/- 五年内不予办理养犬登记。违反条例的行政处罚累计超过三次或者被没收犬只，适用五年登记限制 -/
def registrationBarred (penaltyCount : Nat) (confiscated withinFiveYears : Bool) : Bool :=
  withinFiveYears && (decide (penaltyCount > 3) || confiscated)

theorem confiscationTriggersRegistrationBar (penaltyCount : Nat) :
    registrationBarred penaltyCount true true = true := by
  simp [registrationBarred]

example : registrationBarred 4 false true = true := by decide
example : registrationBarred 3 false true = false := by decide
example : registrationBarred 1 true true = true := by decide
example : registrationBarred 4 true false = false := by decide

end LocalLaw.«河北省».«邢台市».«邢台市养犬管理条例»


/- 《邢台市养犬管理条例》
邢台市人民代表大会常务委员会 · 索引公布日 2020-10-15，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
-/

namespace LocalLaw.«河北省».«邢台市».«邢台市养犬管理条例».Extra10

/- 原文
第十条　广播、电视、报刊、网络等媒体应当做好有关养犬管理和养犬卫生防疫知识的宣传工作。
-/

/- 媒体宣传职责。对广播、电视、报刊、网络等媒体建模养犬管理与卫生防疫知识的宣传义务，限于宣传义务。 -/
inductive PublicityChannel where
  | radio | television | periodical | online | otherMedia | nonMedia

def dogPublicityDuties : PublicityChannel → Bool × Bool
  | .nonMedia => (false, false)
  | _ => (true, true)

theorem radioHasBothPublicityDuties : dogPublicityDuties .radio = (true, true) := rfl

example : dogPublicityDuties .online = (true, true) := rfl
example : dogPublicityDuties .nonMedia = (false, false) := rfl

/- 原文
第十八条　重点管理区内养犬人应每年携带犬只、免疫证明以及养犬登记证到公安机关办理年检手续。
-/

/- 重点管理区养犬人的年检和携带材料。重点管理区养犬人每年到公安机关办理年检，携带犬只、免疫证明和登记证。 -/
def annualInspectionOutstanding (ownerInKeyArea checkedThisYear : Bool) : Bool :=
  ownerInKeyArea && !checkedThisYear
example : annualInspectionOutstanding true false = true := rfl
example : annualInspectionOutstanding true true = false := rfl

-- 逐年按同一年检事项核对，以下只检查所需材料和受理机关。

def presentsAnnualInspectionItems
    (ownerInKeyArea atPublicSecurity bringsDog immunizationCertificate registration : Bool) :
    Bool :=
  ownerInKeyArea && atPublicSecurity && bringsDog &&
    immunizationCertificate && registration

theorem missingRegistrationFailsAnnualInspectionRequirements :
    presentsAnnualInspectionItems true true true true false = false := rfl

example : presentsAnnualInspectionItems true true true true true = true := rfl
example : presentsAnnualInspectionItems true false true true true = false := rfl

end LocalLaw.«河北省».«邢台市».«邢台市养犬管理条例».Extra10
