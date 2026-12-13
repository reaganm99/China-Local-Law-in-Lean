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
