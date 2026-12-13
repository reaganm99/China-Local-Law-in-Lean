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


/- 《上海市社会治安综合治理条例》
上海市人民代表大会常务委员会 · 索引公布日 2018-05-24，施行日 2018-06-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c
-/

namespace LocalLaw.«上海市».«本级».«上海市社会治安综合治理条例».Extra4

/- 原文
第四条　社会治安综合治理坚持惩治与预防违法犯罪相结合和专门机关工作与群防群治相结合的方针，实行谁主管谁负责和属地管理的原则。
-/

/- 行政原则。治安综合治理结合预防惩治及公众参与，并实行主管负责、属地管理。 -/
def socialGovernancePrinciples4 (combinesPreventionAndEnforcement agenciesAndPublicParticipate competentAuthorityResponsible territorialManagement : Bool) : Bool := combinesPreventionAndEnforcement && agenciesAndPublicParticipate && competentAuthorityResponsible && territorialManagement
theorem socialGovernancePrinciples4Positive : socialGovernancePrinciples4 true true true true = true := rfl
example : socialGovernancePrinciples4 true true true true = true := rfl
example : socialGovernancePrinciples4 true true true false = false := rfl

end LocalLaw.«上海市».«本级».«上海市社会治安综合治理条例».Extra4
