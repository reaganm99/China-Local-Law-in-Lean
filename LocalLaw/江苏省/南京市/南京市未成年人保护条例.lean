import Std

/- 《南京市未成年人保护条例》
南京市人民代表大会常务委员会 · 索引公布日 2015-12-16
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
-/

namespace LocalLaw.«江苏省».«南京市».«南京市未成年人保护条例»

/- 原文
第三十八条　未成年人起诉其法定监护人且没有与该争议事项无利害关系的其他监护人的，具有民事行为能力的亲属、共青团、妇联、关工委、未成年人住所地的社区居（村）民委员会、未成年人父母所在单位、学校等可以帮助未成年人向司法行政主管部门申请法律援助。在上述单位和个人都没有提出申请的情况下，民政行政主管部门应当履行政府救助责任代为申请。
符合法律援助条件的，司法行政主管部门应当指定律师代理未成年人提起诉讼，保障未成年人行使诉讼权利。
-/

/- 民政部门代为申请法律援助。未成年人起诉法定监护人、没有无利害关系的其他监护人且条文所列单位和个人均未申请时，民政行政主管部门应代为申请。 -/
def civilAffairsMustApply (suingLegalGuardian hasDisinterestedGuardian listedPartyApplied : Bool) : Bool :=
  suingLegalGuardian && !hasDisinterestedGuardian && !listedPartyApplied

theorem priorApplicationPreventsFallbackDuty (suing hasOther : Bool) :
    civilAffairsMustApply suing hasOther true = false := by
  cases suing <;> cases hasOther <;> decide

example : civilAffairsMustApply true false false = true := by decide
example : civilAffairsMustApply true true false = false := by decide

/- 原文
第三十九条　人民法院在审理涉及未成年人的离婚、收养、抚养、监护等民事案件中，可以委托人民调解员或者社会工作者进行家庭走访、社会调查，提交社会观护评估意见。
委托社会观护调查的，人民法院在法庭调查阶段应当宣读社会观护调查报告，征询当事人、代理人意见。
-/

/- 已委托社会观护调查的法庭调查阶段。人民法院委托社会观护调查后，应在法庭调查阶段宣读报告并征询当事人和代理人意见。 -/
def observationReportDutiesMet
    (investigationCommissioned reportRead partiesConsulted representativesConsulted : Bool) : Bool :=
  !investigationCommissioned || (reportRead && partiesConsulted && representativesConsulted)

theorem missingRepresentativeConsultationFails :
    observationReportDutiesMet true true true false = false := by decide

example : observationReportDutiesMet true true true true = true := by decide
example : observationReportDutiesMet true false true true = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市未成年人保护条例»


/- 《南京市未成年人保护条例》
南京市人民代表大会常务委员会 · 索引公布日 2015-12-16
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
-/

namespace LocalLaw.«江苏省».«南京市».«南京市未成年人保护条例».Extra13

/- 原文
第十三条　街道办事处（镇人民政府）负责本辖区的未成年人保护和日常服务工作。
街道办事处（镇人民政府）明确专职未成年人事务社会工作者，协助区未成年人保护委员会办公室开展工作。
-/

/- 全文。街道或镇承担辖区未成年人保护服务，确定专职社工并协助区机构。 -/
def streetMinorServices13 (streetOffice townshipGovernment ownJurisdiction dailyProtection dedicatedSocialWorker districtOfficeAssistance : Bool) : Bool := (streetOffice || townshipGovernment) && ownJurisdiction && dailyProtection && dedicatedSocialWorker && districtOfficeAssistance
theorem streetMinorServices13Positive : streetMinorServices13 false true true true true true = true := rfl
example : streetMinorServices13 false true true true true true = true := rfl
example : streetMinorServices13 false true false true true true = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市未成年人保护条例».Extra13
