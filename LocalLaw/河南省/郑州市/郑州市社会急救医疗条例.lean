import Std

/- 《郑州市社会急救医疗条例》
郑州市人民代表大会常务委员会 · 索引公布日 2019-01-22，施行日 2019-01-22
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市社会急救医疗条例»

/- 原文
第三十二条　紧急医疗救援机构可依法设立公益性岗位，优先聘用有社会急救医疗工作经历的人员。
急救人员享有国家规定的补助、津贴和福利待遇，在晋升职称、评优评先时，享受国家和本市规定的优惠政策。
-/

/- 公益性岗位聘用及急救人员待遇。依法设立公益性岗位时优先聘用具有社会急救医疗工作经历者；分别落实规定的津贴福利和职称、评优优惠。 -/
def rescueEmploymentComplies
    (publicBenefitPostsEstablished preferenceGiven subsidies allowances benefits
      promotionPreference recognitionPreference : Bool) : Bool :=
  (!publicBenefitPostsEstablished || preferenceGiven) &&
    subsidies && allowances && benefits && promotionPreference && recognitionPreference

theorem publicBenefitHiringRequiresExperiencePreference
    (subsidies allowances benefits promotionPreference recognitionPreference : Bool) :
    rescueEmploymentComplies true false subsidies allowances benefits promotionPreference
      recognitionPreference = false := by
  simp [rescueEmploymentComplies]

example : rescueEmploymentComplies false false true true true true true = true := by decide
example : rescueEmploymentComplies true true true true true false true = false := by decide

end LocalLaw.«河南省».«郑州市».«郑州市社会急救医疗条例»


/- 《郑州市社会急救医疗条例》
郑州市人民代表大会常务委员会 · 索引公布日 2019-01-22，施行日 2019-01-22
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市社会急救医疗条例».Extra4

/- 原文
第四条　社会急救医疗遵循统一指挥调度，就近、就急、合理施救的原则。
-/

/- 社会急救工作的组织原则。统一指挥调度并遵循就近就急合理施救 -/
def emergencyMedicalDispatchPrinciples (unifiedCommandDispatch proximityConsidered urgencyConsidered reasonableAid : Bool) : Bool :=
  unifiedCommandDispatch && proximityConsidered && urgencyConsidered && reasonableAid

theorem emergencyMedicalDispatchPrinciplesBoundary :
    emergencyMedicalDispatchPrinciples true true true true = true ∧ emergencyMedicalDispatchPrinciples true true true false = false := by decide

example : emergencyMedicalDispatchPrinciples true true true true = true := by decide
example : emergencyMedicalDispatchPrinciples true true true false = false := by decide

/- 原文
第十七条　紧急医疗救援机构应当设置相应数量的"120"呼救线路，配备指挥调度人员，满足公众的急救需求。
凡发现急、危、重伤病员的，均可以及时拨打"120"呼救。
-/

/- 公众急救求助渠道。救援机构保障120线路与调度，发现急危重病人可拨打120 -/
def publicEmergencyCallAccess (discoveredUrgent discoveredCritical discoveredSevere emergencyCall120 : Bool) : Bool :=
  (discoveredUrgent || discoveredCritical || discoveredSevere) && emergencyCall120

theorem publicEmergencyCallAccessBoundary :
    publicEmergencyCallAccess true true true true = true ∧ publicEmergencyCallAccess true true true false = false := by decide

example : publicEmergencyCallAccess true true true true = true := by decide
example : publicEmergencyCallAccess true true true false = false := by decide

/- 原文
第三十一条　急救人员在执行急救医疗任务时，如遇到障碍，为挽救生命，可依法采取应急措施。
-/

/- 急救医疗遇到障碍时权限。急救人员执行任务遇障碍，为挽救生命可依法采取应急措施 -/
def emergencyPersonnelLawfulResponse (emergencyMedicalPersonnel onEmergencyAssignment encounteredObstacle lifeSavingPurpose lawfulResponse : Bool) : Bool :=
  emergencyMedicalPersonnel && onEmergencyAssignment && encounteredObstacle && lifeSavingPurpose && lawfulResponse

theorem emergencyPersonnelLawfulResponseBoundary :
    emergencyPersonnelLawfulResponse true true true true true = true ∧ emergencyPersonnelLawfulResponse true true true true false = false := by decide

example : emergencyPersonnelLawfulResponse true true true true true = true := by decide
example : emergencyPersonnelLawfulResponse true true true true false = false := by decide

end LocalLaw.«河南省».«郑州市».«郑州市社会急救医疗条例».Extra4
