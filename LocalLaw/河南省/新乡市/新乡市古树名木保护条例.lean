import Std

/- 《新乡市古树名木保护条例》
新乡市人民代表大会常务委员会 · 索引公布日 2024-10-10，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acd7c7905ae7
-/

namespace LocalLaw.«河南省».«新乡市».«新乡市古树名木保护条例»

/- 原文
第二十六条　新乡高新技术产业开发区、新乡经济技术开发区和新乡市平原城乡一体化示范区管理委员会，根据新乡市人民政府的授权，依照本条例做好辖区内古树名木保护管理工作。
-/

/- 古树名木保护管理。三个列明区域的管理委员会根据市人民政府授权，依条例承担辖区内古树名木保护管理工作。 -/
inductive Area where
  | highTech | economicDevelopment | plainDemonstration | other

def treeProtectionDuty (area : Area) (municipalAuthorization inJurisdiction : Bool) : Bool :=
  match area with
  | .highTech | .economicDevelopment | .plainDemonstration =>
      municipalAuthorization && inJurisdiction
  | .other => false

theorem treeDutyRequiresMunicipalAuthorization :
    treeProtectionDuty .highTech false true = false := rfl

example : treeProtectionDuty .plainDemonstration true true = true := rfl
example : treeProtectionDuty .other true true = false := rfl
example : treeProtectionDuty .economicDevelopment true false = false := rfl

end LocalLaw.«河南省».«新乡市».«新乡市古树名木保护条例»
