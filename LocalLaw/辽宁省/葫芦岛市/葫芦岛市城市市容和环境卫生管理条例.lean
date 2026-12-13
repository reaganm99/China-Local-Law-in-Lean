import Std

/- 《葫芦岛市城市市容和环境卫生管理条例》
葫芦岛市人民代表大会常务委员会 · 索引公布日 2026-08-19，施行日 2026-08-19
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
-/

namespace LocalLaw.«辽宁省».«葫芦岛市».«葫芦岛市城市市容和环境卫生管理条例»

/- 原文
第六条　本条例规定的行政处罚权以及与行政处罚相关的行政强制等职权，除本条例有特别规定的外，由环境卫生主管部门实施；实施综合行政执法的区域，由综合行政执法部门实施。
-/

/- 行政处罚及相关行政强制等职权的普通分配。特别规定优先；普通情形下，实施综合行政执法的区域由综合行政执法部门实施，其余由环境卫生主管部门实施 -/
inductive EnforcementAuthority where
  | specialRule
  | integratedEnforcement
  | environmentalSanitation
  deriving DecidableEq

def enforcementAuthority (specialRule integratedArea : Bool) : EnforcementAuthority :=
  if specialRule then .specialRule
  else if integratedArea then .integratedEnforcement else .environmentalSanitation

theorem general_authority_differs_by_enforcement_area (specialRule : Bool)
    (h : specialRule = false) :
    enforcementAuthority specialRule true ≠ enforcementAuthority specialRule false := by
  subst specialRule
  decide

example : enforcementAuthority false true = .integratedEnforcement := by decide
example : enforcementAuthority false false = .environmentalSanitation := by decide
example : enforcementAuthority true true ≠ .integratedEnforcement := by decide

end LocalLaw.«辽宁省».«葫芦岛市».«葫芦岛市城市市容和环境卫生管理条例»
