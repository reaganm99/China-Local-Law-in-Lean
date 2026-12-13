import Std

/- 《杭州市旅游条例》
杭州市人民代表大会常务委员会 · 索引公布日 2016-12-27
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市旅游条例»

/- 原文
第三十八条　从事旅游经营活动应当依法取得营业执照。法律、行政法规规定需经有关主管部门许可的，还应当取得相应的经营许可证。
-/

/- 旅游经营证照。营业执照为必需，法定许可另有要求时还须有经营许可证。 -/
def tourismCredentialSatisfied (businessLicense permitRequired operatingPermit : Bool) : Bool :=
  businessLicense && (!permitRequired || operatingPermit)

theorem requiredPermitCannotBeOmitted :
    tourismCredentialSatisfied true true false = false := by decide

example : tourismCredentialSatisfied true false false = true := by decide
example : tourismCredentialSatisfied false true true = false := by decide

/- 原文
第五十五条　旅游者、旅游经营者的合法权益受法律保护。旅游者和旅游经营者之间发生争议的，可以通过以下途径解决：
（一）双方协商；
（二）向旅游投诉受理机构、旅游行业协会、消费者协会或者有关调解组织申请调解；
（三）根据仲裁协议申请仲裁；
（四）向人民法院提起诉讼。
-/

/- 旅游争议解决途径。列举协商、调解、仲裁和诉讼四种途径，其中仲裁以仲裁协议为依据。 -/
inductive TourismDisputeRoute
  | negotiation | mediation | arbitration | litigation
  deriving DecidableEq

def tourismRouteListed (route : TourismDisputeRoute) (arbitrationAgreement : Bool) : Bool :=
  match route with
  | .arbitration => arbitrationAgreement
  | _ => true

theorem onlyArbitrationRequiresAgreement (route : TourismDisputeRoute) :
    tourismRouteListed route false = false ↔ route = .arbitration := by
  cases route <;> decide

example : tourismRouteListed .arbitration true = true := by decide
example : tourismRouteListed .arbitration false = false := by decide
example : tourismRouteListed .mediation false = true := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市旅游条例»


/- 《杭州市旅游条例》
杭州市人民代表大会常务委员会 · 索引公布日 2016-12-27
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市旅游条例».Extra51

/- 原文
第五十一条　旅游区（点）应当具备与接待容量相适应的基础设施、服务设施和安全防护设施，根据需要配备一定比例的母婴室、残疾人停车位等便利设施，并在明显位置公示旅游咨询、旅游投诉和旅游救助电话。
-/

/- 旅游场所的设施服务和公开电话职责。基础服务设施与接待容量匹配，按需配置便利设施并公示咨询投诉救助电话 -/
def tourismSitePublicServiceObligations (tourismSite capacityAppropriateInfrastructureAndServices amenitiesNeeded amenitiesProvided visiblyPublishesContactLines : Bool) : Bool :=
  tourismSite && capacityAppropriateInfrastructureAndServices && (!amenitiesNeeded || amenitiesProvided) && visiblyPublishesContactLines

theorem tourismSitePublicServiceObligationsBoundary :
    tourismSitePublicServiceObligations true true true true true = true ∧ tourismSitePublicServiceObligations true true true true false = false := by decide

example : tourismSitePublicServiceObligations true true true true true = true := by decide
example : tourismSitePublicServiceObligations true true true true false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市旅游条例».Extra51
