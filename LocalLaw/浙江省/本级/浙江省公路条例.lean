import Std

/- 《浙江省公路条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-05-15，施行日 2020-09-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
-/

namespace LocalLaw.«浙江省».«本级».«浙江省公路条例»

/- 原文
第十二条　除高速公路以外的国道、省道应当严格控制平面交叉数量。
属于国道、省道的一级公路与其他道路交叉的，除受地形和其他特殊条件限制外，应当选用主辅路、高架桥、地下通道等方式交叉。
国道、省道平面交叉数量控制的具体办法，由省交通运输主管部门制定。
-/

/- 一级国道或省道与其他道路交叉。属于国道或省道的一级公路与其他道路交叉时，除受地形和其他特殊条件限制外，应当采用主辅路、高架桥、地下通道等方式。 -/
def specifiedCrossingRequired
    (nationalOrProvincial firstClass intersectsOtherRoad terrainLimited speciallyLimited : Bool) : Bool :=
  nationalOrProvincial && firstClass && intersectsOtherRoad &&
    !(terrainLimited || speciallyLimited)

theorem specialLimitsExcuseSpecifiedCrossing
    (nationalOrProvincial firstClass intersectsOtherRoad : Bool) :
    specifiedCrossingRequired nationalOrProvincial firstClass intersectsOtherRoad false true = false ∧
    specifiedCrossingRequired nationalOrProvincial firstClass intersectsOtherRoad true false = false := by
  simp [specifiedCrossingRequired]

example : specifiedCrossingRequired true true true false false = true := by decide
example : specifiedCrossingRequired false true true false false = false := by decide

/- 原文
第二十七条　涉及跨越、穿越高速公路的建设项目，项目初步设计方案应当征求省交通运输主管部门、收费公路经营管理者的意见。
涉及跨越、穿越除高速公路以外的国道、省道的建设项目，项目初步设计方案应当征求设区的市交通运输主管部门的意见。
-/

/- 跨越或穿越公路项目的初步设计征求意见。跨越或穿越高速公路，应征求省交通运输主管部门与收费公路经营管理者意见。涉及非高速国道或省道，则应征求设区的市交通运输主管部门意见。 -/
def preliminaryConsultationMet
    (involvesExpressway involvesOtherNationalOrProvincial province operator city : Bool) : Bool :=
  (!involvesExpressway || (province && operator)) &&
  (!involvesOtherNationalOrProvincial || city)

theorem bothCrossingTypesRequireAllConsultations (province operator city : Bool) :
    preliminaryConsultationMet true true province operator city = (province && operator && city) := by
  simp [preliminaryConsultationMet]

example : preliminaryConsultationMet false true false false true = true := by decide
example : preliminaryConsultationMet true false true false true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省公路条例»
