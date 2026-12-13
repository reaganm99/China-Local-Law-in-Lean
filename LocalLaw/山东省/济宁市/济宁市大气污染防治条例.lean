import Std

/- 《济宁市大气污染防治条例》
济宁市人民代表大会常务委员会 · 索引公布日 2026-07-24，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e44c2c5f36
-/

namespace LocalLaw.«山东省».«济宁市».«济宁市大气污染防治条例»

/- 原文
第二十一条　市、县（市、区）人民政府可以根据本行政区域的实际情况，确定限制或者禁止燃放烟花爆竹的时间、地点和种类。
-/

/- 地方政府确定燃放管制的权限。市及县级人民政府可以结合辖区实际，确定限制或禁止燃放的时间、地点和种类 -/
inductive FireworksAuthority where
  | municipalGovernment
  | countyLevelGovernment
  | other
  deriving DecidableEq

def maySetFireworksRestrictions (authority : FireworksAuthority)
    (withinJurisdiction considersLocalConditions : Bool) : Bool :=
  (authority != .other) && withinJurisdiction && considersLocalConditions

theorem localGovernmentMaySetFireworksRestrictions (authority : FireworksAuthority) :
    maySetFireworksRestrictions authority true true = true ↔
      authority = .municipalGovernment ∨ authority = .countyLevelGovernment := by
  cases authority <;> decide

example : maySetFireworksRestrictions .countyLevelGovernment true true = true := by decide
example : maySetFireworksRestrictions .municipalGovernment false true = false := by decide

end LocalLaw.«山东省».«济宁市».«济宁市大气污染防治条例»
