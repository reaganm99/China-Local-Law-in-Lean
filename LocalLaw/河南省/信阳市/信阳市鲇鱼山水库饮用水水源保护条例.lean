import Std

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
信阳市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
-/

namespace LocalLaw.«河南省».«信阳市».«信阳市鲇鱼山水库饮用水水源保护条例»

/- 原文
第三条　鲇鱼山水库饮用水水源保护坚持科学规划、分级负责、预防为主、防治结合的原则；维护水体生态功能，防范外来物种入侵；实施水资源的合理开发和可持续利用。
-/

/- 保护原则。保护方针同时要求科学规划、分级负责、预防为主和防治结合。 -/
def followsProtectionPrinciples
    (scientificPlanning tieredResponsibility preventionFirst preventionAndControl : Bool) : Bool :=
  scientificPlanning && tieredResponsibility && preventionFirst && preventionAndControl
theorem protectionPrinciplesTogether : followsProtectionPrinciples true true true true = true := rfl
example : followsProtectionPrinciples true false true true = false := rfl
example : followsProtectionPrinciples true true false true = false := rfl

/- 原文
第十条　一级保护区的水质应当达到国家规定的《地表水环境质量标准》的Ⅱ类标准以上；
二级保护区内的水质应当达到国家规定的《地表水环境质量标准》的Ⅲ类标准以上；
准保护区流入二级保护区的水质应当达到国家规定的《地表水环境质量标准》的Ⅲ类标准以上。
-/

/- 三个适用场景的地表水类别。水质类别序号越小标准越高，仅对有效类别Ⅰ至Ⅴ判定。 -/
inductive WaterLocation where
  | primary | secondary | inflowFromBuffer
def meetsWaterStandard (location : WaterLocation) (grade : Nat) : Bool :=
  decide (1 ≤ grade ∧ grade ≤ (match location with
    | .primary => 2
    | .secondary | .inflowFromBuffer => 3))
theorem gradeTwoMeetsPrimaryStandard : meetsWaterStandard .primary 2 = true := rfl
example : meetsWaterStandard .inflowFromBuffer 3 = true := rfl
example : meetsWaterStandard .primary 3 = false := rfl
example : meetsWaterStandard .secondary 4 = false := rfl

/- 原文
第三十八条　本条例所称的县，是指商城县。
-/

/- 县的指代。条例内所称县专指商城县。 -/
inductive CountyReference where
  | shangcheng | other
def isCountyDenotedByOrdinance : CountyReference → Bool
  | .shangcheng => true
  | .other => false
theorem countyTermDenotesShangcheng : isCountyDenotedByOrdinance .shangcheng = true := rfl
example : isCountyDenotedByOrdinance .shangcheng = true := rfl
example : isCountyDenotedByOrdinance .other = false := rfl

end LocalLaw.«河南省».«信阳市».«信阳市鲇鱼山水库饮用水水源保护条例»
