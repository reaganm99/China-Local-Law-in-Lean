import Std

/- 《大连市邮政条例》
大连市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127feda38400b
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市邮政条例»

/- 原文
第十三条　新建、改建、扩建机场、车站、港口，应当明确快递功能区的位置和规模，统筹规划快递基础设施建设。
鼓励机场、车站、港口对快递企业交运的快件提供快速安检、配载、交接等便利。
-/

/- 机场车站港口建设的快递功能区规划。新建、改建、扩建所列场所时明确功能区位置和规模，统筹规划快递基础设施 -/
inductive Facility where
  | airport | station | port | other
  deriving DecidableEq

inductive FacilityProject where
  | newConstruction | reconstruction | expansion | other
  deriving DecidableEq

def expressPlanningRequired (facility : Facility) (project : FacilityProject) : Bool :=
  decide (facility ≠ .other) && decide (project ≠ .other)

theorem airportExpansionNeedsExpressPlanning :
    expressPlanningRequired .airport .expansion = true := by decide

example : expressPlanningRequired .port .reconstruction = true := by decide
example : expressPlanningRequired .station .other = false := by decide

/- 原文
第四十五条　市邮政管理部门工作人员在监督管理过程中滥用职权、玩忽职守、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予行政处分。
-/

/- 市邮政管理部门工作人员监督管理过程中的责任分支。列举行为构成犯罪时依法追究刑事责任，未构成犯罪时依法给予行政处分 -/
inductive PostalResponsibility where
  | criminal | administrativeDiscipline
  deriving DecidableEq

def postalResponsibility (postalStaff supervising abuse neglect favoritism crime : Bool) :
    Option PostalResponsibility :=
  if postalStaff && supervising && (abuse || neglect || favoritism) then
    if crime then some .criminal else some .administrativeDiscipline
  else none

theorem supervisoryNeglectBelowCriminalThreshold :
    postalResponsibility true true false true false false = some .administrativeDiscipline := rfl

example : postalResponsibility true true false false true true = some .criminal := by decide
example : postalResponsibility true false true false false true = none := by decide

end LocalLaw.«辽宁省».«大连市».«大连市邮政条例»


/- 《大连市邮政条例》
大连市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127feda38400b
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市邮政条例».Extra34

/- 原文
第三十四条　本条例第十八条第一款、第二十条、第二十二条
第二款关于邮政企业的规定适用于快递企业，第二十一条第一项的规定适用于快件投递。
-/

/- 邮政条款对快递的适用。第十八条第一款、第二十条及第二十二条第二款适用于快递企业，第二十一条第一项适用于快件投递 -/
def postalRuleExtensionScope (expressEnterprise article18Paragraph1 article20 article22Paragraph2 expressDelivery article21Item1 : Bool) : Bool :=
  (expressEnterprise && (article18Paragraph1 || article20 || article22Paragraph2)) || (expressDelivery && article21Item1)

theorem postalRuleExtensionScopeBoundary :
    postalRuleExtensionScope true true true true true true = true ∧ postalRuleExtensionScope false true true true true false = false := by decide

example : postalRuleExtensionScope true true true true true true = true := by decide
example : postalRuleExtensionScope false true true true true false = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市邮政条例».Extra34
