import Std

/- 《河北省养老服务条例》
河北省人民代表大会常务委员会 · 索引公布日 2021-05-28，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
-/

namespace LocalLaw.«河北省».«本级».«河北省养老服务条例»

/- 原文
第十三条　新建城镇居住区按照国家和省有关规定的标准配套建设养老服务设施。配套建设的养老服务设施验收合格后，由乡镇人民政府或者街道办事处统筹安排使用。
现有城镇居住区无养老服务设施或者现有设施未达到规划要求的，由县（市、区）人民政府通过购置、置换、租赁、补建、改建等方式，按照国家和省有关规定的标准配齐。
-/

/- 现有城镇居住区养老设施补齐。设施缺失或设施未达到规划要求时，县市区政府应按有关标准补齐 -/
inductive ExistingFacilityStatus where
  | missing
  | belowPlan
  | meetsPlan

def countySupplementRequired (existingUrbanResidentialArea : Bool)
    (status : ExistingFacilityStatus) : Bool :=
  existingUrbanResidentialArea && match status with
  | .missing | .belowPlan => true
  | .meetsPlan => false

theorem adequateFacilitiesExcludeSupplementTrigger (existingUrbanResidentialArea : Bool) :
    countySupplementRequired existingUrbanResidentialArea .meetsPlan = false := by
  cases existingUrbanResidentialArea <;> rfl

example : countySupplementRequired true .missing = true := rfl
example : countySupplementRequired true .belowPlan = true := rfl
example : countySupplementRequired true .meetsPlan = false := rfl
example : countySupplementRequired false .missing = false := rfl

/- 原文
第二十八条　养老机构应当与收住的老年人或者其代理人签订养老服务协议，明确双方的权利和义务，并按照有关服务标准、规范以及养老服务协议约定提供下列服务：
根据需要为老年人提供生活照料、康复护理、精神慰藉、文化娱乐等服务；
提供符合老年人居住条件的住房，并配备适合老年人安全保护要求的养老服务设施和用具；
定期对老年人活动场所和使用物品进行清洗消毒；
提供符合食品安全要求和民族风俗习惯、适宜老年人食用的膳食；
建立夜间值班制度，做好老年人夜间监护工作；
其他适合老年人的服务。
-/

/- 养老服务协议。养老机构须与收住的老年人或其代理人签订协议，明确双方权利义务 -/
def residentialCareAgreementOk (signedWithResident signedWithProxy
    statesRightsAndDuties : Prop) : Prop :=
  (signedWithResident ∨ signedWithProxy) ∧ statesRightsAndDuties

theorem proxyAgreementSatisfiesAgreementComponent
    {signedWithResident signedWithProxy statesRightsAndDuties : Prop}
    (proxy : signedWithProxy) (terms : statesRightsAndDuties) :
    residentialCareAgreementOk signedWithResident signedWithProxy statesRightsAndDuties :=
  ⟨Or.inr proxy, terms⟩

example : residentialCareAgreementOk False True True := by
  unfold residentialCareAgreementOk
  decide
example : ¬ residentialCareAgreementOk False False True := by
  unfold residentialCareAgreementOk
  decide
example : ¬ residentialCareAgreementOk True False False := by
  unfold residentialCareAgreementOk
  decide

end LocalLaw.«河北省».«本级».«河北省养老服务条例»
