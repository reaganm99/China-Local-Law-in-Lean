import Std

/- 《聊城市失能老年人照护服务条例》
聊城市人民代表大会常务委员会 · 索引公布日 2023-04-06，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797876e951b52
-/

namespace LocalLaw.«山东省».«聊城市».«聊城市失能老年人照护服务条例»

/- 原文
第三条　失能老年人照护服务坚持以人民为中心的发展思想，遵循政府主导、社会参与、市场运作、统筹发展、保障基本、普惠多样的原则，做到与本地经济社会发展相协调，实现高质量发展。
-/

/- 失能老年人照护服务原则。照护服务应体现条文列举的原则，并与本地经济社会发展相协调。 -/
def meetsCarePrinciples
    (peopleCentered governmentLed socialParticipation marketOperation coordinatedDevelopment
      basicProtection inclusiveDiversity localCoordination : Bool) : Bool :=
  peopleCentered && governmentLed && socialParticipation && marketOperation &&
    coordinatedDevelopment && basicProtection && inclusiveDiversity && localCoordination

theorem localCoordinationRequired :
    meetsCarePrinciples true true true true true true true false = false := rfl

example : meetsCarePrinciples true true true true true true true true = true := rfl
example : meetsCarePrinciples true true true true false true true true = false := rfl

/- 原文
第二十二条　在照护服务机构从事医疗卫生服务且符合相关执业要求的医师、护士、医技人员等医疗卫生专业技术人员，在职称评定、进修培训、继续教育等方面与医疗机构同类专业技术人员享受同等待遇。
-/

/- 照护服务机构专业技术人员的同等待遇资格。在照护服务机构从事医疗卫生服务的专业技术人员符合相关执业要求时，享受本条规定的同等待遇。 -/
def qualifiesForEqualProfessionalTreatment
    (professional providesHealthServicesInCareInstitution meetsPracticeRequirements : Bool) : Bool :=
  professional && providesHealthServicesInCareInstitution && meetsPracticeRequirements

theorem practiceRequirementsNecessary :
    qualifiesForEqualProfessionalTreatment true true false = false := rfl

example : qualifiesForEqualProfessionalTreatment true true true = true := rfl
example : qualifiesForEqualProfessionalTreatment true false true = false := rfl

end LocalLaw.«山东省».«聊城市».«聊城市失能老年人照护服务条例»
