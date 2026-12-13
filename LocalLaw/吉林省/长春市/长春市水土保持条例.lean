import Std

/- 《长春市水土保持条例》
长春市人民代表大会常务委员会 · 索引公布日 2015-11-26
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873cc1531bf
-/

namespace LocalLaw.«吉林省».«长春市».«长春市水土保持条例»

/- 原文
第一条　为预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙灾害，改善生态环境，保障经济社会可持续发展，根据有关法律、[法规](http://www.chinalawedu.com/falvfagui)的规定，结合本市实际，制定本条例。
-/

/- 水土流失治理和水土资源目标。预防治理水土流失并保护和合理利用水土资源 -/
def soilConservationPurpose (preventsAndControlsErosion protectsAndUsesResourcesRationally : Bool) : Bool :=
  preventsAndControlsErosion && protectsAndUsesResourcesRationally

theorem soilConservationPurposeRequiresProtectsAndUsesResourcesRationally (preventsAndControlsErosion : Bool) : soilConservationPurpose preventsAndControlsErosion false = false := by
  cases preventsAndControlsErosion <;> decide

example : soilConservationPurpose true true = true := by decide
example : soilConservationPurpose true false = false := by decide

/- 原文
第三十一条　违反本条例规定，水土保持主管部门或者其他依照本条例规定行使监督管理权的部门，不依法作出行政许可决定或者办理批准文件的，发现违法行为或者接到对违法行为的举报不予查处的，或者有其他未依照本条例规定履行职责的行为的，对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/- 接举报不予查处的责任。有监督管理权的部门接到违法举报不予查处时，对直接责任人员依法处分 -/
def uninvestigatedReportDiscipline (responsibleForFailureToInvestigateReport disciplinedUnderLaw : Bool) : Bool :=
  !responsibleForFailureToInvestigateReport || disciplinedUnderLaw

theorem uninvestigatedReportDisciplineOnTrigger (disciplinedUnderLaw : Bool) : uninvestigatedReportDiscipline true disciplinedUnderLaw = disciplinedUnderLaw := by
  cases disciplinedUnderLaw <;> decide

example : uninvestigatedReportDiscipline true true = true := by decide
example : uninvestigatedReportDiscipline true false = false := by decide

end LocalLaw.«吉林省».«长春市».«长春市水土保持条例»
