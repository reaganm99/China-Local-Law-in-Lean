import Std

/- 《南阳市优化营商环境条例》
南阳市人民代表大会常务委员会 · 索引公布日 2022-09-08，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
-/

namespace LocalLaw.«河南省».«南阳市».«南阳市优化营商环境条例»

/- 原文
第十三条　市、县(市）、区人民政府及其有关部门和工作人员应当依法保护市场主体经营自主权、财产权等合法权益，不得干预应当由市场主体依法自主决策的各类事项，不得对市场主体实施任何形式的摊派，不得干扰市场主体正常生产经营活动。
-/

/- 经营自主权保护。分别检查干预依法自主决策、摊派和干扰正常经营三项禁止行为。 -/
def businessProtectionCompliant
    (interferesWithLawfulDecisions imposesApportionment disruptsNormalOperations : Bool) : Bool :=
  !interferesWithLawfulDecisions && !imposesApportionment && !disruptsNormalOperations

theorem apportionmentViolatesBusinessProtection (interferes disrupts : Bool) :
    businessProtectionCompliant interferes true disrupts = false := by
  cases interferes <;> rfl

example : businessProtectionCompliant false false false = true := rfl
example : businessProtectionCompliant false false true = false := rfl

/- 原文
第二十二条　市场主体因自然灾害、事故灾难或者公共卫生事件等突发事件造成生产经营困难的，市、县(市）、区人民政府应当依法及时制定救助、安置以及推动经济社会稳定持续发展的相关措施并组织实施。
-/

/- 突发事件救助。以突发事件造成市场主体生产经营困难为触发事实，检查及时依法制定并组织实施相关措施。 -/
def emergencyResponseCompliant
    (difficultyCausedByEmergency timelyLawfulFormulation organizedImplementation : Bool) : Bool :=
  !difficultyCausedByEmergency || (timelyLawfulFormulation && organizedImplementation)

theorem formulationAloneInsufficient :
    emergencyResponseCompliant true true false = false := rfl

example : emergencyResponseCompliant true true true = true := rfl
example : emergencyResponseCompliant true false true = false := rfl
example : emergencyResponseCompliant false false false = true := rfl

/- 原文
第三十六条　市、县(市）、区人民政府有关部门应当按照教育与处罚相结合原则，对市场主体实行下列柔性执法方式：
（一）采用告知、建议、教育和劝导，预防违法违规行为；
（二）采用约谈、告诫或者行政指导纠正轻微违法违规行为；
（三）通过行政调解化解矛盾纠纷；
（四）采用行政协议规范政府、行政机关和市场主体的权利和义务；
（五）其他非强制性执法方式。
-/

/- 轻微违法违规行为的柔性纠正。限定第二项列举的具体方式，用约谈、告诫或行政指导三项择一表示。 -/
def usesListedMinorCorrectionMethod (interview admonition guidance : Bool) : Bool :=
  interview || admonition || guidance

theorem administrativeGuidanceSuffices (interview admonition : Bool) :
    usesListedMinorCorrectionMethod interview admonition true = true := by
  cases interview <;> cases admonition <;> rfl

example : usesListedMinorCorrectionMethod false true false = true := rfl
example : usesListedMinorCorrectionMethod false false false = false := rfl

end LocalLaw.«河南省».«南阳市».«南阳市优化营商环境条例»


/- 《南阳市优化营商环境条例》
南阳市人民代表大会常务委员会 · 索引公布日 2022-09-08，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
-/

namespace LocalLaw.«河南省».«南阳市».«南阳市优化营商环境条例».Extra6

/- 原文
第六条　市、县(市）、区人民政府应当建立健全优化营商环境考核和激励机制，将优化营商环境工作纳入绩效考核体系，对做出显著成绩的单位和个人按照有关规定给予表彰奖励。
-/

/- 市、县（市）、区人民政府。建立健全营商环境考核和激励机制，将工作纳入绩效考核，对成绩显著的单位和个人按有关规定给予表彰奖励。 -/
def assessmentImplemented (mechanism performanceReview significantAchievement
    eligibleUnderRules recognition : Bool) : Bool :=
  mechanism && performanceReview &&
    (!(significantAchievement && eligibleUnderRules) || recognition)

theorem assessmentRequiresRecognition :
    assessmentImplemented true true true true false = false := by decide

example : assessmentImplemented true true true true true = true := by decide
example : assessmentImplemented true false false false false = false := by decide
example : assessmentImplemented true true false true false = true := by decide

/- 原文
第十一条　市、县(市）、区人民政府应当发挥政府引导作用，加强产业生态链建设，完善产业体系布局，降低市场主体采购、运输、生产、流通和交易成本，增强本地区产业发展的便利化水平。
-/

/- 市、县（市）、区人民政府。政府发挥引导作用，加强产业生态链、完善产业布局，降低采购、运输、生产、流通和交易成本，提高本地区产业发展便利化水平。 -/
def industrialDevelopmentImplemented (governmentGuidance ecosystem layout procurement
    transport production circulation transactions convenience : Bool) : Bool :=
  governmentGuidance && ecosystem && layout && procurement && transport &&
    production && circulation && transactions && convenience

theorem circulationCostIsIncluded :
    industrialDevelopmentImplemented true true true true true true false true true =
      false := by decide

example : industrialDevelopmentImplemented true true true true true true true true true =
    true := by decide
example : industrialDevelopmentImplemented true true true true true true true true false =
    false := by decide

/- 原文
第十九条　市、县(市）、区人民政府可以设立创业投资引导基金，引导社会各类资本投资经济社会发展的重点领域和薄弱环节，支持外部性强、基础性、带动性、战略性特征明显的产业领域及中小企业创业成长，落实财政金融支持返乡创业政策。
-/

/- 市、县（市）、区人民政府设立创业投资引导基金。概括基金设立的可选择性及其引导资本、支持产业和中小企业、落实财政金融支持返乡创业政策的方向。 -/
def fundDirectionsMet (established priorityFields weakLinks spillovers foundational
    catalytic strategic smallBusinessGrowth returneePolicy : Bool) : Bool :=
  !established || (priorityFields && weakLinks && spillovers && foundational &&
    catalytic && strategic && smallBusinessGrowth && returneePolicy)

theorem fundIncludesReturneePolicy :
    fundDirectionsMet true true true true true true true true false = false := by decide

example : fundDirectionsMet true true true true true true true true true = true := by decide
example : fundDirectionsMet false false false false false false false false false =
    true := by decide
example : fundDirectionsMet true true true true true true true false true = false := by decide

end LocalLaw.«河南省».«南阳市».«南阳市优化营商环境条例».Extra6
