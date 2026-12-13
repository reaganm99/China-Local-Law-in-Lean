import Std

/- 《阜新市防沙治沙条例》
阜新市人民代表大会常务委员会 · 索引公布日 2020-05-24，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984819d913c0
-/

namespace LocalLaw.«辽宁省».«阜新市».«阜新市防沙治沙条例»

/- 原文
第十八条　六度至二十五度坡耕地应当修建水土保持设施；十五度至二十五度坡耕地应当采取工程措施和生物措施进行防护。
已经沙化的耕地，应当营造农田防护林网、林带。
有沙化趋势的耕地，应当改变耕作方式和种植结构。
-/

/- 第一款首句的水土保持设施。六度至二十五度的坡耕地应修建水土保持设施，坡度以十分之一度为单位。 -/
def FacilityRequired (slopingCropland : Bool) (slope : Nat) : Bool :=
  slopingCropland && decide (60 ≤ slope ∧ slope ≤ 250)

theorem facilityRangeIncludesEndpoints :
    FacilityRequired true 60 = true ∧ FacilityRequired true 250 = true := by decide

example : FacilityRequired true 120 = true := by decide
example : FacilityRequired true 251 = false := by decide

/- 原文
第十九条　荒山、荒沟、荒丘、荒滩承包合同约定承包方履行种树、种草义务，承包方未履行的，发包方可以按照合同约定依法解除合同。
-/

/- 荒地承包合同解除。荒地承包合同约定种树、种草义务而承包方未履行时，发包方可以按照合同约定依法解除。 -/
def TerminationAllowed (coveredLand duty performed contractAllows lawful : Bool) : Bool :=
  coveredLand && duty && !performed && contractAllows && lawful

theorem contractualDutyNeeded (coveredLand performed contractAllows lawful : Bool) :
    TerminationAllowed coveredLand false performed contractAllows lawful = false := by
  simp [TerminationAllowed]

example : TerminationAllowed true true false true true = true := by decide
example : TerminationAllowed true true true true true = false := by decide

end LocalLaw.«辽宁省».«阜新市».«阜新市防沙治沙条例»


/- 《阜新市防沙治沙条例》
阜新市人民代表大会常务委员会 · 索引公布日 2020-05-24，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984819d913c0
-/

namespace LocalLaw.«辽宁省».«阜新市».«阜新市防沙治沙条例».Extra12

/- 原文
第十二条　本市行政区域内实行禁牧，市人民政府依据有关规定划定的放牧区域除外。
-/

/- 本市行政区域及市人民政府划定的放牧区域。本市行政区域内实行禁牧，市人民政府依据有关规定划定的放牧区域除外。 -/
def grazingProhibited (inCity dulyDesignatedByCityGovernment : Bool) : Bool :=
  inCity && !dulyDesignatedByCityGovernment

theorem undesignatedCityAreaIsClosedToGrazing :
    grazingProhibited true false = true := by decide

example : grazingProhibited true false = true := by decide
example : grazingProhibited true true = false := by decide
example : grazingProhibited false false = false := by decide

/- 原文
第二十三条　防沙治沙区域内森林和草原防火工作实行各级人民政府行政首长负责制。
森林、林木、林地、草原的经营单位和个人，在其经营范围内承担防火责任。
-/

/- 防沙治沙区域内防火责任主体和经营范围。防沙治沙区域内森林和草原防火由各级人民政府行政首长负责；森林、林木、林地、草原的经营单位或个人在其经营范围内承担防火责任。 -/
inductive FirePreventionArea where
  | forest | forestTrees | forestLand | grassland | other

inductive FirePreventionActor where
  | governmentAdministrativeHead | operatingUnit | individualOperator | other

def bearsFirePreventionResponsibility
    (inControlArea withinOperation : Bool)
    (area : FirePreventionArea) (actor : FirePreventionActor) : Bool :=
  inControlArea && (match actor, area with
    | .governmentAdministrativeHead, .forest
    | .governmentAdministrativeHead, .grassland => true
    | .operatingUnit, .forest
    | .operatingUnit, .forestTrees
    | .operatingUnit, .forestLand
    | .operatingUnit, .grassland
    | .individualOperator, .forest
    | .individualOperator, .forestTrees
    | .individualOperator, .forestLand
    | .individualOperator, .grassland => withinOperation
    | _, _ => false)

theorem forestLandOperatorBearsResponsibilityWithinScope :
    bearsFirePreventionResponsibility true true .forestLand .individualOperator = true := by
  decide

example : bearsFirePreventionResponsibility true false .grassland
    .governmentAdministrativeHead = true := by decide
example : bearsFirePreventionResponsibility true false .forest .operatingUnit = false := by decide
example : bearsFirePreventionResponsibility false true .forest .operatingUnit = false := by decide

end LocalLaw.«辽宁省».«阜新市».«阜新市防沙治沙条例».Extra12
