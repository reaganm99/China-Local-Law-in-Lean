import Std

/- 《天津市人才发展促进条例》
天津市人民代表大会 · 索引公布日 2024-01-26，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
-/

namespace LocalLaw.«天津市».«天津市人才发展促进条例»

/- 原文
第五十二条　本市健全完善流动人员人事档案管理服务体系，促进人才资源顺畅有序流动。
公共人力资源服务机构和经市人力资源和社会保障部门授权的单位应当免费为流动人员提供人事档案基本公共服务。
-/

/- 第二款的流动人员人事档案基本公共服务。服务对象为流动人员、事项为人事档案基本公共服务，且提供方为公共人力资源服务机构或经市人力资源和社会保障部门授权的单位时，应当免费提供。 -/
def mustProvideFreeArchiveService
    (mobileWorker basicArchiveService publicAgency cityAuthorized : Bool) : Bool :=
  mobileWorker && basicArchiveService && (publicAgency || cityAuthorized)

theorem authorizedUnitMustProvideFreeArchiveService (publicAgency : Bool) :
    mustProvideFreeArchiveService true true publicAgency true = true := by
  cases publicAgency <;> decide

example : mustProvideFreeArchiveService true true true false = true := by decide
example : mustProvideFreeArchiveService true true false false = false := by decide
example : mustProvideFreeArchiveService true false true true = false := by decide

end LocalLaw.«天津市».«天津市人才发展促进条例»
