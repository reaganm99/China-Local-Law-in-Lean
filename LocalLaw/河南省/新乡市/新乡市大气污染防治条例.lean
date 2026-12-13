import Std

/- 《新乡市大气污染防治条例》
新乡市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
-/

namespace LocalLaw.«河南省».«新乡市».«新乡市大气污染防治条例»

/- 原文
第四十条　新乡高新技术产业开发区、新乡经济技术开发区、新乡市平原城乡一体化示范区根据市人民政府的授权，依照本条例做好辖区内大气污染防治工作。
-/

/- 大气污染防治。三个列明区域根据市人民政府授权，依条例承担辖区内大气污染防治工作。 -/
inductive Area where
  | highTech | economicDevelopment | plainDemonstration | other

def airPollutionControlDuty (area : Area) (municipalAuthorization inJurisdiction : Bool) : Bool :=
  match area with
  | .highTech | .economicDevelopment | .plainDemonstration =>
      municipalAuthorization && inJurisdiction
  | .other => false

theorem airDutyRequiresMunicipalAuthorization :
    airPollutionControlDuty .highTech false true = false := rfl

example : airPollutionControlDuty .plainDemonstration true true = true := rfl
example : airPollutionControlDuty .other true true = false := rfl
example : airPollutionControlDuty .economicDevelopment true false = false := rfl

end LocalLaw.«河南省».«新乡市».«新乡市大气污染防治条例»
