import Std

/- 《东莞市养犬管理条例》
东莞市人民代表大会常务委员会 · 索引公布日 2022-08-29，施行日 2022-08-29
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33
-/

namespace LocalLaw.«广东省».«东莞市».«东莞市养犬管理条例»

/- 原文
第二十七条　除残疾人携带导盲犬、扶助犬等工作犬外，村民委员会、居民委员会可以根据村规民约或者居民公约划定禁止携带犬只进入的公共区域和时间段；业主大会、业主委员会可以在物业管理区域内划定禁止携带犬只进入的公共区域和时间段；其他单位和个人可以在其管理的场所内划定禁止携带犬只进入的区域和时间段。
-/

/- 村民委员会和居民委员会划定犬只禁入范围。依据村规民约或居民公约对公共区域及时间段划定禁入，残疾人携带工作犬适用例外 -/
def committeeBanApplies (underLocalConvention publicArea withinPeriod disabledWithWorkingDog : Bool) : Bool :=
  underLocalConvention && publicArea && withinPeriod && !disabledWithWorkingDog

theorem workingDogException (basis area period : Bool) :
    committeeBanApplies basis area period true = false := by
  simp [committeeBanApplies]

example : committeeBanApplies true true true false = true := by decide
example : committeeBanApplies true false true false = false := by decide

/- 原文
第二十八条　禁止携带犬只进入区域的管理机构应当在入口等位置设置明显的禁入标识；临时禁止携带犬只进入区域的禁入标识，由公安机关负责设置。禁入区域的禁入期限届满后，应当及时解禁，撤除犬只禁入标识。
禁入标识由公安机关确定统一样式。
-/

/- 犬只禁入标识的设置和撤除。临时禁入由公安机关设置标识，期限届满后及时解除并撤标 -/
def signDuties (temporary expired : Bool) : Bool × Bool × Bool :=
  (temporary, expired, expired)

theorem expiryRequiresLiftingAndRemoval (temporary : Bool) :
    (signDuties temporary true).2 = (true, true) := rfl

example : signDuties true false = (true, false, false) := by decide
example : signDuties false true = (false, true, true) := by decide

end LocalLaw.«广东省».«东莞市».«东莞市养犬管理条例»


/- 《东莞市养犬管理条例》
东莞市人民代表大会常务委员会 · 索引公布日 2022-08-29，施行日 2022-08-29
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33
-/

namespace LocalLaw.«广东省».«东莞市».«东莞市养犬管理条例».Extra16

/- 原文
第十六条　养犬人饲养犬只，应当依法对犬只免疫接种狂犬病疫苗，并取得免疫证明。养犬人可以将其饲养的犬只送农业农村部门或者受委托的动物诊疗机构注射免费狂犬病疫苗。
初生幼犬三月龄时进行狂犬病初次免疫，十二月龄时进行第二次免疫，以后每年免疫一次。
狂犬病疫苗实行政府财政补助。
-/

/- 第一款免疫证明及免费服务，第三款财政补助。养犬人应取得免疫证明，可以向农业农村部门或受委托的动物诊疗机构获取免费服务，狂犬病疫苗实行政府财政补助 -/
inductive ServiceProvider where
  | agricultureDepartment
  | animalClinic (entrusted : Bool)
  | other

def offersFreeServiceUnderArticle16 (provider : ServiceProvider) : Bool :=
  match provider with
  | .agricultureDepartment => true
  | .animalClinic entrusted => entrusted
  | .other => false

def owesImmunizationCertificate (keepsDog : Bool) : Prop :=
  keepsDog = true

inductive SubsidyPayer where
  | governmentBudget
  | other
  deriving DecidableEq

def providesArticle16Subsidy (payer : SubsidyPayer) : Bool :=
  decide (payer = .governmentBudget)

theorem entrustedClinicIsFreeServiceProvider :
    offersFreeServiceUnderArticle16 (.animalClinic true) = true := by decide

example : offersFreeServiceUnderArticle16 .agricultureDepartment = true := by decide
example : offersFreeServiceUnderArticle16 (.animalClinic false) = false := by decide
example : owesImmunizationCertificate true := by rfl
example : ¬ owesImmunizationCertificate false := by unfold owesImmunizationCertificate; decide
example : providesArticle16Subsidy .governmentBudget = true := by decide
example : providesArticle16Subsidy .other = false := by decide

/- 原文
第三十条　犬只伤人的，养犬人、携犬人应当将伤人犬只送受委托的动物诊疗机构、犬只收治场所等社会机构连续进行医学观察十日，以确认是否患有狂犬病。
医学观察确认犬只患有狂犬病的，应当立即采取隔离控制措施防止动物疫情扩散，并通知农业农村部门依法处置。
-/

/- 第二款通知职责。医学观察确认伤人犬只患狂犬病的，应通知农业农村部门依法处置 -/
def notifyAgricultureDepartment (dogInjuredPerson confirmedByMedicalObservation : Bool) : Bool :=
  dogInjuredPerson && confirmedByMedicalObservation

theorem confirmedInjuringDogTriggersNotice
    (dogInjuredPerson : Bool) (h : dogInjuredPerson = true) :
    notifyAgricultureDepartment dogInjuredPerson true = true := by
  cases h
  decide

example : notifyAgricultureDepartment true true = true := by decide
example : notifyAgricultureDepartment true false = false := by decide

/- 原文
第三十六条　违反本条例第十六条第一款、第二款，未按规定进行犬只狂犬病免疫的，由农业农村部门按照《中华人民共和国动物防疫法》的有关规定处罚。
-/

/- 处罚机关和依据。违反第十六条第一款或第二款且未按规定进行犬只狂犬病免疫的，由农业农村部门依照动物防疫法有关规定处罚 -/
def agricultureDepartmentEnforcesUnderAnimalEpidemicPreventionLaw
    (violatesFirstParagraph violatesSecondParagraph missesRequiredImmunization : Bool) : Bool :=
  (violatesFirstParagraph || violatesSecondParagraph) && missesRequiredImmunization

theorem secondParagraphViolationTriggersEnforcement (violatesFirstParagraph : Bool) :
    agricultureDepartmentEnforcesUnderAnimalEpidemicPreventionLaw
      violatesFirstParagraph true true = true := by
  cases violatesFirstParagraph <;> decide

example :
    agricultureDepartmentEnforcesUnderAnimalEpidemicPreventionLaw true false true = true := by decide
example :
    agricultureDepartmentEnforcesUnderAnimalEpidemicPreventionLaw true false false = false := by decide
example :
    agricultureDepartmentEnforcesUnderAnimalEpidemicPreventionLaw false false true = false := by decide

end LocalLaw.«广东省».«东莞市».«东莞市养犬管理条例».Extra16
