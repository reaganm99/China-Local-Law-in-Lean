import Std

/- 《天津市房屋安全使用管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2012-05-09，施行日 2012-05-09
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
-/

namespace LocalLaw.«天津市».«本级».«天津市房屋安全使用管理条例»

/- 原文
第二条　本条例适用于本市行政区域内已建成交付使用房屋的安全使用和相关管理活动，村民在宅基地上自建的房屋除外。
-/

/- 房屋与活动适用范围。辖区内建成且交付使用的房屋适用安全使用与相关管理规则，排除村民宅基地自建房屋 -/
def coveredBuildingUse (inCity completed delivered relevantActivity villageHomesteadSelfBuild : Bool) : Bool :=
  inCity && completed && delivered && relevantActivity && !villageHomesteadSelfBuild

theorem homesteadSelfBuildExcluded (l c d r : Bool) :
    coveredBuildingUse l c d r true = false := by simp [coveredBuildingUse]
example : coveredBuildingUse true true true true false = true := by decide
example : coveredBuildingUse true true false true false = false := by decide

/- 原文
第十八条　依照国家有关规定设立的房屋安全鉴定机构，负责房屋安全鉴定的具体工作。
-/

/- 鉴定责任主体。依国家有关规定设立的鉴定机构负责房屋安全鉴定具体工作 -/
def handlesBuildingAssessment (assessmentInstitution establishedUnderNationalRules : Bool) : Bool :=
  assessmentInstitution && establishedUnderNationalRules

theorem lawfulBuildingAssessmentInstitutionResponsible :
    handlesBuildingAssessment true true = true := by decide
example : handlesBuildingAssessment false true = false := by decide
example : handlesBuildingAssessment true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市房屋安全使用管理条例»
