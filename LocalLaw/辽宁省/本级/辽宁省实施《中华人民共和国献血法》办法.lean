import Std

/- 《辽宁省实施《中华人民共和国献血法》办法》
辽宁省人民代表大会常务委员会 · 索引公布日 2021-05-27，施行日 2021-05-27
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e474f2f2ce4
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国献血法》办法»

/- 原文
第十六条　省卫生行政部门可以根据各市临床用血情况，对血站的血液进行调剂。
-/

/- 省级行政调剂权限。省卫生行政部门可以根据各市临床用血情况作出调剂决定。 -/
def mayCoordinateAllocation (provincialHealthAuthority considersMunicipalDemand : Bool) : Bool :=
  provincialHealthAuthority && considersMunicipalDemand

theorem mayCoordinateAllocation_iff (authority considersDemand : Bool) :
    mayCoordinateAllocation authority considersDemand = true ↔
      authority = true ∧ considersDemand = true := by
  simp [mayCoordinateAllocation]

example : mayCoordinateAllocation true true = true := by decide
example : mayCoordinateAllocation false true = false := by decide
example : mayCoordinateAllocation true false = false := by decide

/- 原文
第十八条　血站违反有关操作规程和制度采集血液，由卫生行政部门责令改正；给献血者健康造成损害的，应当依法赔偿，对直接负责的主管人员和其他直接责任人员，依法给予行政处分；构成犯罪的，依法追究刑事责任。
-/

/- 违反规程和制度后的行政纠正。血站出现条文所列违规行为时，由卫生行政部门责令改正。 -/
def mustOrderCorrection (healthAuthority violationCoveredByArticle : Bool) : Bool :=
  healthAuthority && violationCoveredByArticle

theorem mustOrderCorrection_iff (authority violation : Bool) :
    mustOrderCorrection authority violation = true ↔
      authority = true ∧ violation = true := by
  simp [mustOrderCorrection]

example : mustOrderCorrection true true = true := by decide
example : mustOrderCorrection true false = false := by decide
example : mustOrderCorrection false true = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国献血法》办法»
