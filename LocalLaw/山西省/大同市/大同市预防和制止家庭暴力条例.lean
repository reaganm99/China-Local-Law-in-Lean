import Std

/- 《大同市预防和制止家庭暴力条例》
大同市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281872db5928
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281872db5928
-/

namespace LocalLaw.«山西省».«大同市».«大同市预防和制止家庭暴力条例»

/- 原文
第二十三条　监护人对被监护人实施家庭暴力，侵犯被监护人合法权益的，其他有监护资格的人或者单位可以向人民法院起诉要求变更监护关系，并可要求监护人承担相应的法律责任。
-/

/- 申请变更监护关系。以现任监护人侵害被监护人合法权益的家庭暴力事实和申请人的监护资格为条件 -/
def maySeekGuardianshipChange
    (violenceByGuardian rightsInfringed otherQualifiedApplicant : Bool) : Bool :=
  violenceByGuardian && rightsInfringed && otherQualifiedApplicant

theorem qualifiedApplicantMaySeekChange :
    maySeekGuardianshipChange true true true = true := by decide

example : maySeekGuardianshipChange true true true = true := by decide
example : maySeekGuardianshipChange true true false = false := by decide

/- 原文
第二十五条　有关部门和组织及其工作人员在处理家庭暴力案件及其相关事务时，对当事人个人隐私，应当予以保密。
通过大众传播媒介或者其他方式侵犯家庭暴力当事人个人隐私的，当事人可以要求有关行政主管部门依法处理，也可以向人民法院提起诉讼，依法追究相关责任人的法律责任。
-/

/- 隐私侵害救济。隐私受侵害的当事人可选择行政处理或者向法院起诉 -/
inductive PrivacyRemedy where
  | administrative
  | judicial

def maySeekPrivacyRemedy (affectedParty privacyViolated : Bool)
    (_remedy : PrivacyRemedy) : Bool :=
  affectedParty && privacyViolated

theorem privacyRemediesAvailable (remedy : PrivacyRemedy) :
    maySeekPrivacyRemedy true true remedy = true := by
  cases remedy <;> decide

example : maySeekPrivacyRemedy true true .judicial = true := by decide
example : maySeekPrivacyRemedy true false .administrative = false := by decide

end LocalLaw.«山西省».«大同市».«大同市预防和制止家庭暴力条例»
