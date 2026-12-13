import Std

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
昌吉回族自治州人民代表大会常务委员会 · 索引公布日 2023-06-27，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
-/

namespace LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州城乡容貌和环境卫生治理条例»

/- 原文
第三十七条　县（市）城乡容貌和环境卫生主管部门和其他有关主管部门、乡（镇）人民政府、街道办事处应当建立城乡容貌和环境卫生投诉处理机制，设立并公布举报信箱、投诉电话和其他联系方式，及时查处影响城乡容貌和环境卫生的行为。
对损害城乡容貌和环境卫生行为的投诉，自受理投诉之日起三十个工作日内将处理意见答复投诉人。
-/

/- 第二款规定的投诉处理意见答复。对损害城乡容貌和环境卫生行为的投诉，受理后应在三十个工作日内将处理意见答复投诉人。 -/
def complaintReplyMet (sentOpinionToComplainant : Bool) (workingDaysAfterAcceptance : Nat) :
    Prop :=
  sentOpinionToComplainant = true ∧ workingDaysAfterAcceptance ≤ 30

theorem complaintReplyWithinThirtyWorkingDays {sent : Bool} {days : Nat}
    (h : complaintReplyMet sent days) : days ≤ 30 :=
  h.2

example : complaintReplyMet true 30 := by unfold complaintReplyMet; decide

example : ¬ complaintReplyMet true 31 := by unfold complaintReplyMet; decide

/- 原文
第四十条　违反本条例第十五条第三款规定的，由城乡容貌和环境卫生主管部门或者其委托的组织责令改正；拒不改正的，处以两百元以上五百元以下罚款。
-/

/- 违反第十五条第三款且拒不改正的罚款。违反第十五条第三款规定的，先责令改正；拒不改正的，罚款二百元至五百元，含上下限。 -/
def marketFineApplicable
    (violatesMarketRule orderedToCorrect refusesCorrection : Bool) (yuan : Nat) : Prop :=
  violatesMarketRule = true ∧ orderedToCorrect = true ∧ refusesCorrection = true ∧
    200 ≤ yuan ∧ yuan ≤ 500

theorem marketFineRequiresRefusalAfterOrder {violation order refusal : Bool} {yuan : Nat}
    (h : marketFineApplicable violation order refusal yuan) :
    order = true ∧ refusal = true :=
  ⟨h.2.1, h.2.2.1⟩

example : marketFineApplicable true true true 200 := by unfold marketFineApplicable; decide

example : ¬ marketFineApplicable true true false 500 := by unfold marketFineApplicable; decide

example : ¬ marketFineApplicable true true true 501 := by unfold marketFineApplicable; decide

end LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州城乡容貌和环境卫生治理条例»


/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
昌吉回族自治州人民代表大会常务委员会 · 索引公布日 2023-06-27，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
-/

namespace LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州城乡容貌和环境卫生治理条例».Extra3

/- 原文
第三条　城乡容貌和环境卫生治理工作实行党委领导、政府主导、分级负责、属地管理、公众参与、社会监督的原则。
-/

/- 城乡容貌与卫生治理原则。党委领导政府主导、分级负责属地管理、公众参与社会监督 -/
def urbanRuralSanitationGovernance (partyLeadership governmentLed tieredResponsibility territorialManagement publicParticipation socialSupervision : Bool) : Bool :=
  partyLeadership && governmentLed && tieredResponsibility && territorialManagement && publicParticipation && socialSupervision

theorem urbanRuralSanitationGovernanceBoundary :
    urbanRuralSanitationGovernance true true true true true true = true ∧ urbanRuralSanitationGovernance true true true true true false = false := by decide

example : urbanRuralSanitationGovernance true true true true true true = true := by decide
example : urbanRuralSanitationGovernance true true true true true false = false := by decide

/- 原文
第十一条　道路两旁或者公共场所设置的体育锻炼器械、雕塑、街景小品等设施，由管理维护单位保持整洁美观，确保使用安全。
-/

/- 道路两旁及公共场所设施养护义务。所列公共设施的管理维护单位保持整洁美观及使用安全 -/
def publicFacilityMaintenanceDuty (roadside publicPlace listedFacility managementMaintenanceUnit cleanlinessAndSafety : Bool) : Bool :=
  (roadside || publicPlace) && listedFacility && managementMaintenanceUnit && cleanlinessAndSafety

theorem publicFacilityMaintenanceDutyBoundary :
    publicFacilityMaintenanceDuty true true true true true = true ∧ publicFacilityMaintenanceDuty true true true true false = false := by decide

example : publicFacilityMaintenanceDuty true true true true true = true := by decide
example : publicFacilityMaintenanceDuty true true true true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州城乡容貌和环境卫生治理条例».Extra3
