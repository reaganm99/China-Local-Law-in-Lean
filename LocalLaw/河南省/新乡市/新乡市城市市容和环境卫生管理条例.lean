import Std

/- 《新乡市城市市容和环境卫生管理条例》
新乡市人民代表大会常务委员会 · 索引公布日 2026-06-16，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
-/

namespace LocalLaw.«河南省».«新乡市».«新乡市城市市容和环境卫生管理条例»

/- 原文
第三十二条　环境卫生专业服务单位或者所有权人、管理人应当对垃圾收集站（点）、转运站、公共厕所等环境卫生设施定期灭害消毒，废物箱应当加盖（罩），防止污染环境和蚊蝇等虫害孳生。
-/

/- 废物箱的盖罩。废物箱应当加盖或者加罩。本模型只涵盖盖罩要求。 -/
def wasteBinCoverDutyViolated (isWasteBin hasLid hasHood : Bool) : Bool :=
  isWasteBin && !(hasLid || hasHood)

theorem uncoveredWasteBinViolatesDuty :
    wasteBinCoverDutyViolated true false false = true := rfl

example : wasteBinCoverDutyViolated true true false = false := rfl
example : wasteBinCoverDutyViolated true false true = false := rfl
example : wasteBinCoverDutyViolated false false false = false := rfl

/- 原文
第六十条　新乡高新技术产业开发区、新乡经济技术开发区、新乡市平原城乡一体化示范区根据市人民政府的授权，依照本条例做好城市市容和环境卫生管理工作。
-/

/- 城市市容和环境卫生管理。三个列明区域根据市人民政府授权，依条例承担城市市容和环境卫生管理工作。 -/
inductive Area where
  | highTech | economicDevelopment | plainDemonstration | other

def amenityManagementDuty (area : Area) (municipalAuthorization : Bool) : Bool :=
  match area with
  | .highTech | .economicDevelopment | .plainDemonstration =>
      municipalAuthorization
  | .other => false

theorem amenityDutyRequiresMunicipalAuthorization :
    amenityManagementDuty .highTech false = false := rfl

example : amenityManagementDuty .plainDemonstration true = true := rfl
example : amenityManagementDuty .other true = false := rfl

end LocalLaw.«河南省».«新乡市».«新乡市城市市容和环境卫生管理条例»
