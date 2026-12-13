import Std

/- 《河北省地热资源管理条例》
河北省人民代表大会常务委员会 · 索引公布日 2006-09-28
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1e773ae3
-/

namespace LocalLaw.«河北省».«本级».«河北省地热资源管理条例»

/- 原文
第三条　本条例所称地热资源，是指由地质作用形成，蕴藏在地壳内部或者溢出地表，达到国家规定的25℃以上温度，以水和岩石等为载体的热能资源。
-/

/- 地热资源定义。地质成因、赋存或溢出状态、温度及热能载体共同限定定义范围。 -/
def geothermalResource
    (geologicalOrigin inCrust emergesAtSurface heatCarrier : Bool)
    (temperatureC : Int) : Bool :=
  geologicalOrigin && (inCrust || emergesAtSurface) && heatCarrier &&
    decide (25 ≤ temperatureC)

theorem qualifies_at_or_above_threshold (t : Int) (h : 25 ≤ t) :
    geothermalResource true true false true t = true := by
  simp [geothermalResource, h]

example : geothermalResource true false true true 25 = true := by decide
example : geothermalResource true true false true 24 = false := by decide
example : geothermalResource true false false true 40 = false := by decide

/- 原文
第八条　勘查地热资源，勘查单位应当根据地热田的埋藏条件、资源特点及热储层特征，依照国家《地热资源勘查规范》，合理确定勘查阶段，组织施工，编写地质勘查报告，并按规定汇交勘查成果资料，进行矿产资源储量登记。
-/

/- 地热勘查单位履行所列工作。依规范确定阶段、组织施工、编写报告，并按规定汇交成果资料、登记储量。 -/
def explorationWorkComplete
    (stageDetermined constructionOrganized reportWritten
      resultsSubmitted reservesRegistered : Bool) : Bool :=
  stageDetermined && constructionOrganized && reportWritten &&
    resultsSubmitted && reservesRegistered

theorem missing_registration_prevents_completion (s c r d : Bool) :
    explorationWorkComplete s c r d false = false := by
  simp [explorationWorkComplete]

example : explorationWorkComplete true true true true true = true := by decide
example : explorationWorkComplete true true true false true = false := by decide

end LocalLaw.«河北省».«本级».«河北省地热资源管理条例»
