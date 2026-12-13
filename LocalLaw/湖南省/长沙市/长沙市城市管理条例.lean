import Std

/- 《长沙市城市管理条例》
长沙市人民代表大会常务委员会 · 索引公布日 2026-06-11，施行日 2026-06-11
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
-/

namespace LocalLaw.«湖南省».«长沙市».«长沙市城市管理条例»

/- 原文
第二十六条　本市城市管理行政执法工作依据《中华人民共和国行政处罚法》、《湖南省城市综合管理条例》的规定和国务院、省人民政府有关决定，实行相对集中行政处罚权制度，相对集中行使规定的行政处罚权。
-/

/- 城管行政处罚权的集中行使范围。依法和依照国务院、省政府决定，相对集中行使规定的城管处罚权 -/
def centralizedUrbanPenaltyPower (municipalUrbanManagement administrativePenalty includedInAuthorizedConcentration : Bool) : Bool :=
  municipalUrbanManagement && administrativePenalty && includedInAuthorizedConcentration

theorem centralizedUrbanPenaltyPowerBoundary :
    centralizedUrbanPenaltyPower true true true = true ∧ centralizedUrbanPenaltyPower true true false = false := by decide

example : centralizedUrbanPenaltyPower true true true = true := by decide
example : centralizedUrbanPenaltyPower true true false = false := by decide

end LocalLaw.«湖南省».«长沙市».«长沙市城市管理条例»
