import Std

/- 《银川市户外广告设施设置管理条例》
银川市人民代表大会常务委员会 · 索引公布日 2013-08-12，施行日 2013-10-01
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
-/

namespace LocalLaw.«宁夏回族自治区».«银川市».«银川市户外广告设施设置管理条例»

/- 原文
第二十九条　户外广告设施设置许可期满，且依照本条例规定不得延续设置许可的，户外广告设置者应当按照市城市管理部门或者县（市）人民政府负责户外广告设施设置管理的部门规定的期限自行拆除户外广告设施，市城市管理部门或者县（市）人民政府负责户外广告设施设置管理的部门依法办理设置许可注销，并书面告知工商行政管理等有关部门。
-/

/- 拆除、注销及告知。广告设施期满不得延续时设置者在规定期限自行拆除，主管部门办理注销并书面通知有关部门。 -/
def outdoorAdRemoval29 (outdoorSign licenseExpired extensionNotAllowed deadlineSetByCompetentDepartment : Bool) : Bool := outdoorSign && licenseExpired && extensionNotAllowed && deadlineSetByCompetentDepartment
theorem outdoorAdRemoval29Positive : outdoorAdRemoval29 true true true true = true := rfl
example : outdoorAdRemoval29 true true true true = true := rfl
example : outdoorAdRemoval29 true true false true = false := rfl
def adDeregistrationDuties29 (expired nonrenewable competentAgency deregister writtenNotice : Bool) : Bool :=
  expired && nonrenewable && competentAgency && deregister && writtenNotice
example : adDeregistrationDuties29 true true true true true = true := rfl
example : adDeregistrationDuties29 true true true true false = false := rfl

end LocalLaw.«宁夏回族自治区».«银川市».«银川市户外广告设施设置管理条例»
