import Std

/- 《山西省禁牧轮牧休牧条例》
山西省人民代表大会常务委员会 · 索引公布日 2022-12-09，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff80818186024df301860fca3f835863
-/

namespace LocalLaw.«山西省».«本级».«山西省禁牧轮牧休牧条例»

/- 原文
第十条　下列区域应当划定为禁牧区：
（一）封育期的林地；
（二）人工造林二十年以内的林地；
（三）严重退化、沙化、盐碱化的草地；
（四）修复改良期内的草地；
（五）划定为种质资源区的草地；
（六）法律、法规规定禁牧的其他区域。
-/

/- 禁牧区的法定划定范围。依列举的林地、草地或其他法定情形确定是否应当划定为禁牧区 -/
def mustDesignateGrazingProhibition
    (forestInEnclosure : Bool) (plantedForestAge : Option Nat)
    (severelyDegraded desertified salinized underRestoration germplasmArea otherLegalGround : Bool) :
    Bool :=
  let youngPlantation := match plantedForestAge with
    | some age => decide (age ≤ 20)
    | none => false
  forestInEnclosure || youngPlantation || severelyDegraded || desertified ||
    salinized || underRestoration || germplasmArea || otherLegalGround

theorem twentyYearPlantationCovered :
    mustDesignateGrazingProhibition false (some 20) false false false false false false = true := rfl

example :
    mustDesignateGrazingProhibition false (some 21) false false false false false false = false := rfl
example :
    mustDesignateGrazingProhibition false none false false false true false false = true := rfl

end LocalLaw.«山西省».«本级».«山西省禁牧轮牧休牧条例»
