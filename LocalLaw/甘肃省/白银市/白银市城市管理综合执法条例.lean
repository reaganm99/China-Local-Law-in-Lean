import Std

/- 《白银市城市管理综合执法条例》
白银市人民代表大会常务委员会 · 索引公布日 2020-04-21，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055
-/

namespace LocalLaw.«甘肃省».«白银市».«白银市城市管理综合执法条例»

/- 原文
第四条　城市管理综合执法部门是同级人民政府设立的行使城市管理相对集中行政处罚权的部门，依法履行职责，并承担相应的法律责任。
-/

/- 执法部门的定位。由同级政府设立，行使相对集中的城市管理行政处罚权，依法履职并承担相应法律责任 -/
inductive CityEnforcementDuty where
  | performDutiesLawfully
  | bearCorrespondingLegalResponsibility

def article4Duty (establishedByPeerGovernment hasConcentratedPenaltyPower : Bool)
    (_ : CityEnforcementDuty) : Bool :=
  establishedByPeerGovernment && hasConcentratedPenaltyPower

theorem departmentCarriesBothObligations :
    article4Duty true true .performDutiesLawfully = true ∧
    article4Duty true true .bearCorrespondingLegalResponsibility = true := by decide

example : article4Duty false true .performDutiesLawfully = false := by decide
example : article4Duty true false .bearCorrespondingLegalResponsibility = false := by decide

/- 原文
第十一条　城市管理综合执法部门与其他行政机关对职责范围发生争议的，报请同级人民政府或者共同的上级机关解决。
-/

/- 职责范围争议的报请。综合执法部门与其他行政机关发生职责范围争议时，得报请同级人民政府或者共同上级机关解决 -/
inductive ScopeDisputeAuthority where
  | peerGovernment
  | sharedSuperior
  | other

def article11Referral (scopeDispute : Bool) (authority : ScopeDisputeAuthority) : Bool :=
  scopeDispute && (match authority with
    | .peerGovernment | .sharedSuperior => true
    | .other => false)

theorem scopeDisputeHasTwoReferralAuthorities :
    article11Referral true .peerGovernment = true ∧
    article11Referral true .sharedSuperior = true ∧
    article11Referral true .other = false := by decide

example : article11Referral true .sharedSuperior = true := by decide
example : article11Referral false .peerGovernment = false := by decide

/- 原文
第二十条　城市管理综合执法人员调查取证，应当全面、客观、公正，符合法定程序，不得以利诱、欺诈、胁迫、暴力等非法手段收集证据，不得伪造、隐匿证据。
-/

/- 调查取证的要求。要求全面、客观、公正并符合法定程序，同时禁止非法取证及伪造、隐匿证据 -/
def article20Compliance
    (comprehensive objective impartial lawfulProcedure unlawfulCollection fabricated concealed : Bool) :
    Bool :=
  comprehensive && objective && impartial && lawfulProcedure &&
    !unlawfulCollection && !fabricated && !concealed

theorem evidenceMisconductDefeatsCompliance
    (comprehensive objective impartial lawfulProcedure unlawfulCollection fabricated concealed : Bool)
    (misconduct : (unlawfulCollection || fabricated || concealed) = true) :
    article20Compliance comprehensive objective impartial lawfulProcedure unlawfulCollection
      fabricated concealed = false := by
  cases unlawfulCollection <;> cases fabricated <;> cases concealed <;> simp_all [article20Compliance]

example : article20Compliance true true true true false false false = true := by decide
example : article20Compliance true true true false false false false = false := by decide

/- 原文
第三十二条　对以暴力或者威胁手段阻碍城市管理综合执法人员依法执行职务的行为，公安部门应当依法及时制止和处理。
-/

/- 公安部门的法定处置职责。对以暴力或威胁阻碍综合执法人员依法执行职务的行为，公安部门负有依法及时制止和处理的职责 -/
inductive PublicSecurityResponse where
  | timelyLawfulStop
  | timelyLawfulHandling

def article32Duty (lawfulPerformance violentObstruction threateningObstruction : Bool)
    (_ : PublicSecurityResponse) : Bool :=
  lawfulPerformance && (violentObstruction || threateningObstruction)

theorem qualifyingObstructionRequiresBothResponses (violence threat : Bool)
    (qualifies : (violence || threat) = true) :
    article32Duty true violence threat .timelyLawfulStop = true ∧
    article32Duty true violence threat .timelyLawfulHandling = true := by
  simp [article32Duty, qualifies]

example : article32Duty true false true .timelyLawfulHandling = true := by decide
example : article32Duty false true false .timelyLawfulStop = false := by decide

/- 原文
第四十二条　公民、法人或者其他组织阻碍城市管理综合执法人员依法执行职务，有下列情形之一的，由公安部门依照治安管理处罚法的有关规定处理，构成犯罪的，依法追究刑事责任：
（一）以暴力、威胁方法妨碍综合执法人员依法执行职务的；
（二）阻碍执法车辆通行或者破坏执法车辆和执法设备的；
（三）扰乱公共秩序或者办公秩序，致使综合执法工作不能正常进行的；
（四）对综合执法人员及其亲属进行威胁、侮辱、殴打或者打击报复的；
（五）其他妨碍综合执法人员依法执行职务的情形。
7.  附 则
-/

/- 妨碍依法履职的责任分支。对公民、法人或其他组织妨碍依法履职且符合列举情形的行为规定公安部门依法处理，构成犯罪的依法追究刑事责任 -/
inductive EnforcementInterference where
  | violenceOrThreat
  | vehicleObstructionOrDamage
  | orderDisruptionPreventingNormalWork
  | mistreatmentOrRetaliationAgainstStaffOrFamily
  | otherInterference
  | outsideEnumeratedCases

def article42PoliceHandling (obstructsLawfulPerformance : Bool)
    (conduct : EnforcementInterference) : Bool :=
  obstructsLawfulPerformance && (match conduct with
    | .outsideEnumeratedCases => false
    | _ => true)

def article42CriminalResponsibility (obstructsLawfulPerformance : Bool)
    (conduct : EnforcementInterference) (constitutesCrime : Bool) : Bool :=
  article42PoliceHandling obstructsLawfulPerformance conduct && constitutesCrime

theorem crimeAddsCriminalResponsibility (conduct : EnforcementInterference)
    (qualifies : article42PoliceHandling true conduct = true) :
    article42CriminalResponsibility true conduct true = true ∧
    article42CriminalResponsibility true conduct false = false := by
  simp [article42CriminalResponsibility, qualifies]

example : article42PoliceHandling true .orderDisruptionPreventingNormalWork = true := by decide
example : article42CriminalResponsibility true .outsideEnumeratedCases true = false := by decide

/- 原文
第四十四条　本条例所称期间有关"日"的规定，指工作日，不含法定节假日。
-/

/- 期间按日计算。本条例规定的期间以工作日计，法定节假日排除 -/
def article44CountedDay (workday statutoryHoliday : Bool) : Bool :=
  workday && !statutoryHoliday

theorem statutoryHolidayIsExcluded (workday : Bool) :
    article44CountedDay workday true = false := by simp [article44CountedDay]

example : article44CountedDay true false = true := by decide
example : article44CountedDay false false = false := by decide

end LocalLaw.«甘肃省».«白银市».«白银市城市管理综合执法条例»
