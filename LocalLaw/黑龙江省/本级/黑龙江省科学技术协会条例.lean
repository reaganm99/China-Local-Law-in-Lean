import Std

/- 《黑龙江省科学技术协会条例》
黑龙江省人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127e6928c25b7
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6928c25b7
-/

namespace LocalLaw.«黑龙江省».«本级».«黑龙江省科学技术协会条例»

/- 原文
第十一条　科协对违反法律、法规，侵犯科学技术工作者及科学技术社会团体合法权益的行为，有权建议行为发生单位或有关部门认真处理。县级以上科协（含县级，下同）对侵犯科学技术工作者及其团体合法权益的行为可以参与调查并提出处理意见。\
-/

/- 科协参与权益侵害调查。县级以上科协可参与调查科技工作者及其团体合法权益遭受侵害的行为。 -/
def mayInvestigate (countyOrAbove infringesProtectedRights : Bool) : Bool :=
  countyOrAbove && infringesProtectedRights

theorem mayInvestigate_of_countyLevel_and_infringement
    (countyOrAbove infringesProtectedRights : Bool)
    (level : countyOrAbove = true) (infringement : infringesProtectedRights = true) :
    mayInvestigate countyOrAbove infringesProtectedRights = true := by
  simp [mayInvestigate, level, infringement]

example : mayInvestigate true true = true := by decide
example : mayInvestigate false true = false := by decide
example : mayInvestigate true false = false := by decide

/- 原文
第十五条　科协基层组织和各级学会的专职工作人员，应当享受其所在单位同级同类工作人员的同等待遇。\
科协、学会兼职工作人员的所在单位，应当将兼职人员从事科协、学会工作的实绩视为其本职工作的业绩，他们的行政职务晋升、专业技术职务评聘和工资福利、社会保险等待遇与其他工作人员同等对待。 \
县级以上科协机关的专职工作人员，可以评定技术职务任职资格。\
-/

/- 科协机关专职人员任职资格。县级以上科协机关的专职工作人员可以评定技术职务任职资格。 -/
def mayAssessTechnicalQualification (countyOrAboveAssociationOffice fullTime : Bool) : Bool :=
  countyOrAboveAssociationOffice && fullTime

theorem mayAssessTechnicalQualification_of_countyLevel_and_fullTime
    (countyOrAboveAssociationOffice fullTime : Bool)
    (office : countyOrAboveAssociationOffice = true) (staff : fullTime = true) :
    mayAssessTechnicalQualification countyOrAboveAssociationOffice fullTime = true := by
  simp [mayAssessTechnicalQualification, office, staff]

example : mayAssessTechnicalQualification true true = true := by decide
example : mayAssessTechnicalQualification true false = false := by decide
example : mayAssessTechnicalQualification false true = false := by decide

end LocalLaw.«黑龙江省».«本级».«黑龙江省科学技术协会条例»
