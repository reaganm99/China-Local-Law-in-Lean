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
