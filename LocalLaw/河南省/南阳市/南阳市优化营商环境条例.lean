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
