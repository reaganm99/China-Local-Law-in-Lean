import Std

/- 《上海市社会治安综合治理条例》
上海市人民代表大会常务委员会 · 索引公布日 2018-05-24，施行日 2018-06-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c
-/

namespace LocalLaw.«上海市».«上海市社会治安综合治理条例»

/- 原文
第十条　市和区综治委可以根据需要在治安情况复杂或者跨行政区划的重要区域，建立特定区域综治委，组织、协调该地区的社会治安综合治理工作。
区设立特定区域综治委应当报市综治委备案。
-/

/- 特定区域综治委的设立和备案。市和区综治委可以根据需要在治安情况复杂或者跨行政区划的重要区域设立特定区域综治委；区设立的应报市综治委备案。 -/
def mayEstablishAreaCommittee
    (needed complex crossBoundary important : Bool) : Bool :=
  needed && important && (complex || crossBoundary)

def mustFileWithMunicipalCommittee (establishedByDistrict : Bool) : Bool :=
  establishedByDistrict

theorem importantCrossBoundaryAreaQualifies (complex : Bool) :
    mayEstablishAreaCommittee true complex true true = true := by
  cases complex <;> rfl

example : mayEstablishAreaCommittee true true false true = true := rfl
example : mayEstablishAreaCommittee true false true false = false := rfl
example : mustFileWithMunicipalCommittee true = true := rfl
example : mustFileWithMunicipalCommittee false = false := rfl

end LocalLaw.«上海市».«上海市社会治安综合治理条例»
