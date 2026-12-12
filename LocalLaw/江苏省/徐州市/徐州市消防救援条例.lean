import Std

/- 《徐州市消防救援条例》
徐州市人民代表大会常务委员会 · 索引公布日 2025-12-08，施行日 2026-02-01
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市消防救援条例»

/- 原文
第九条　公共消防设施、消防装备应当与消防安全需要相适应，不足或者不适应实际需要的，消防救援机构应当书面报告本级人民政府，人民政府应当及时组织有关部门增建、改建、配置或者进行技术改造。
-/

/- 第二句。公共消防设施或消防装备不足或者不适应实际需要时，消防救援机构须书面报告本级人民政府。 -/
def writtenReportRequired
    (facilitiesInsufficient facilitiesUnsuitable equipmentInsufficient equipmentUnsuitable : Bool) : Bool :=
  facilitiesInsufficient || facilitiesUnsuitable || equipmentInsufficient || equipmentUnsuitable

theorem equipmentMismatchRequiresWrittenReport (facilitiesInsufficient facilitiesUnsuitable equipmentInsufficient : Bool) :
    writtenReportRequired facilitiesInsufficient facilitiesUnsuitable equipmentInsufficient true = true := by
  simp [writtenReportRequired]

example : writtenReportRequired true false false false = true := by decide
example : writtenReportRequired false false false false = false := by decide

/- 原文
第三十一条　对因参加执勤训练、火灾扑救和应急救援等工作受伤、致残或者死亡人员的医疗、抚恤政策，国家综合性消防救援队人员，按照国家有关规定执行；政府专职消防员和单位专职消防队员，按照工伤保险等规定执行；被确认为见义勇为人员的志愿消防队员和其他人员，按照奖励和保护见义勇为人员的规定执行；符合评定烈士条件的，按照国家有关烈士褒扬的规定办理。
建立专职消防队和志愿消防队的单位应当为消防队员投保人身意外伤害保险。
-/

/- 第二款。建立专职消防队和志愿消防队的单位应当为消防队员投保人身意外伤害保险。 -/
def accidentInsuranceRequired
    (establishedFullTimeTeam establishedVolunteerTeam isUnitFirefighter : Bool) : Bool :=
  establishedFullTimeTeam && establishedVolunteerTeam && isUnitFirefighter

theorem memberOfUnitWithBothTeamsRequiresInsurance :
    accidentInsuranceRequired true true true = true := by decide

example : accidentInsuranceRequired true true true = true := by decide
example : accidentInsuranceRequired true true false = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市消防救援条例»
