import Std

/- 《山西省实施《中华人民共和国国家通用语言文字法》办法》
山西省人民代表大会常务委员会 · 索引公布日 2021-07-29，施行日 2021-07-29
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028bc8a45407
-/

namespace LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国国家通用语言文字法》办法»

/- 原文
第二十五条　违反本办法有关规定，不按照国家通用语言文字规范和标准使用语言文字的，语言文字工作委员会聘请的监督员及其他公民可以提出批评和建议，县级以上人民政府语言文字工作委员会和有关部门应当及时受理。
-/

/- 监督员及公民的批评建议与受理。有违反办法所规定的语言文字使用规范情形且监督员或其他公民提出批评或建议时，县级以上人民政府语言文字工作委员会及有关部门应当及时受理 -/
inductive LanguageObserver where
  | appointedSupervisor
  | otherCitizen
  | other

def maySubmitLanguageFeedback (observer : LanguageObserver)
    (useViolatesMeasures : Bool) : Bool :=
  match observer with
  | .appointedSupervisor | .otherCitizen => useViolatesMeasures
  | .other => false

def promptLanguageFeedbackAcceptanceRequired (observer : LanguageObserver)
    (useViolatesMeasures submittedCriticismOrSuggestion : Bool) : Bool :=
  maySubmitLanguageFeedback observer useViolatesMeasures && submittedCriticismOrSuggestion

theorem citizenMaySubmitOnNonstandardUse {observer : LanguageObserver}
    {useViolatesMeasures submittedCriticismOrSuggestion : Bool}
    (h : promptLanguageFeedbackAcceptanceRequired observer useViolatesMeasures
      submittedCriticismOrSuggestion = true) :
    maySubmitLanguageFeedback .otherCitizen useViolatesMeasures = true := by
  cases observer <;> simp_all [promptLanguageFeedbackAcceptanceRequired, maySubmitLanguageFeedback]

example : promptLanguageFeedbackAcceptanceRequired .otherCitizen true true = true := by decide
example : promptLanguageFeedbackAcceptanceRequired .appointedSupervisor true false = false := by decide

/- 原文
第二十六条　国家机关工作人员，学校及其他教育机构的教师，广播电视播出机构的播音员、节目主持人和影视话剧演员，违反本办法有关规定的，由其所在单位给予批评教育;拒不改正的，由其所在单位做出处理。
城镇公共场所的设施、招牌、广告用字违反本办法有关规定的，由县级以上人民政府有关行政主管部门责令改正;拒不改正的，予以警告，并督促其限期改正。
-/

/- 第二款城镇公共场所用字整改。城镇公共场所设施、招牌、广告的用字违反办法的，由县级以上人民政府有关行政主管部门责令改正；拒不改正的，予以警告并督促限期改正 -/
inductive UrbanTextMedium where
  | facility
  | signboard
  | advertisement
  | other

def urbanPublicTextCorrectionRequired (medium : UrbanTextMedium)
    (urbanPublicPlace textViolatesMeasures : Bool) : Bool :=
  match medium with
  | .facility | .signboard | .advertisement => urbanPublicPlace && textViolatesMeasures
  | .other => false

def urbanTextWarningAndFollowUpRequired (medium : UrbanTextMedium)
    (urbanPublicPlace textViolatesMeasures refusedCorrection : Bool) : Bool :=
  urbanPublicTextCorrectionRequired medium urbanPublicPlace textViolatesMeasures && refusedCorrection

theorem publicSignWarningRequiresRefusal {medium : UrbanTextMedium}
    {urbanPublicPlace textViolatesMeasures refusedCorrection : Bool}
    (h : urbanTextWarningAndFollowUpRequired medium urbanPublicPlace textViolatesMeasures
      refusedCorrection = true) :
    urbanPublicTextCorrectionRequired medium urbanPublicPlace textViolatesMeasures = true ∧
      refusedCorrection = true :=
  Bool.and_eq_true_iff.mp h

example : urbanTextWarningAndFollowUpRequired .advertisement true true true = true := by decide
example : urbanTextWarningAndFollowUpRequired .facility true true false = false := by decide

end LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国国家通用语言文字法》办法»
