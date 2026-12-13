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


/- 《大同市预防和制止家庭暴力条例》
大同市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281872db5928
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281872db5928
-/

namespace LocalLaw.«山西省».«大同市».«大同市预防和制止家庭暴力条例».Extra5

/- 原文
第五条　预防和制止家庭暴力，应当贯彻预防为主、标本兼治、综合治理的方针，坚持教育和处罚相结合的原则。
-/

/- 全文。家庭暴力预防及制止实行预防为主、标本兼治、综合治理、教育与处罚结合。 -/
def combinedViolencePrevention5 (preventionFirst rootAndSymptoms integrated education punishment : Bool) : Bool := preventionFirst && rootAndSymptoms && integrated && education && punishment
theorem combinedViolencePrevention5Positive : combinedViolencePrevention5 true true true true true = true := rfl
example : combinedViolencePrevention5 true true true true true = true := rfl
example : combinedViolencePrevention5 true true true false true = false := rfl

/- 原文
第六条　预防和制止家庭暴力是全社会的共同责任。
任何单位和个人对于家庭暴力行为，应当予以劝阻、制止或者向有关部门报案、控告和举报。
-/

/- 全文。单位或个人面对家庭暴力应劝阻、制止或向有关部门报告。 -/
def requiresViolenceResponse6 (unit individual domesticViolence : Bool) : Bool := (unit || individual) && domesticViolence
theorem requiresViolenceResponse6Positive : requiresViolenceResponse6 false true true = true := rfl
example : requiresViolenceResponse6 false true true = true := rfl
example : requiresViolenceResponse6 true false false = false := rfl

/- 原文
第十一条　家庭暴力受害人可以直接或者委托他人向居民委员会、村民委员会、家庭暴力当事人所在单位、乡镇人民政府、街道办事处以及各级妇联、工会、共青团、老龄委、残联等组织投诉或者求助，也可以向公安机关报警。
-/

/- 全文。受害者可直接或委托求助、投诉或报警。 -/
def victimAccess11 (victim direct delegated listedHelpBody police : Bool) : Bool := victim && (direct || delegated) && (listedHelpBody || police)
theorem victimAccess11Positive : victimAccess11 true false true true false = true := rfl
example : victimAccess11 true false true true false = true := rfl
example : victimAccess11 true false false false true = false := rfl

/- 原文
第十四条　有关部门和组织对已经调解、处理的家庭暴力案件应当开展回访工作，预防家庭暴力事件再次发生。
-/

/- 全文。有关部门组织应回访已调解或处理的案件。 -/
def followUpRequired14 (relevantBody domesticViolenceCase alreadyMediated alreadyHandled : Bool) : Bool := relevantBody && domesticViolenceCase && (alreadyMediated || alreadyHandled)
theorem followUpRequired14Positive : followUpRequired14 true true true false = true := rfl
example : followUpRequired14 true true true false = true := rfl
example : followUpRequired14 true true false false = false := rfl

end LocalLaw.«山西省».«大同市».«大同市预防和制止家庭暴力条例».Extra5
