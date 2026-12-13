import Std

/- 《潍坊市电梯安全条例》
潍坊市人民代表大会常务委员会 · 索引公布日 2020-01-15，施行日 2020-01-15
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
-/

namespace LocalLaw.«山东省».«潍坊市».«潍坊市电梯安全条例»

/- 原文
第三十九条　特种设备安全监督管理部门实施监督检查时，发现违反法律法规和安全技术规范要求的行为或者电梯存在事故隐患，应当以书面形式发出安全监察指令，责令有关单位及时采取措施予以改正或者消除事故隐患。
-/

/- 特种设备安全监督管理部门监督检查时的书面监察指令义务。监督检查发现违规或者电梯事故隐患即应发出书面指令并责令及时改正或者消除隐患 -/
def mustIssueWrittenElevatorSafetyOrder (duringInspection foundViolation foundHazard : Bool) : Bool :=
  duringInspection && (foundViolation || foundHazard)

theorem hazardTriggersWrittenOrder (violation : Bool) :
    mustIssueWrittenElevatorSafetyOrder true violation true = true := by
  cases violation <;> decide

example : mustIssueWrittenElevatorSafetyOrder true true false = true := by decide
example : mustIssueWrittenElevatorSafetyOrder true false false = false := by decide
example : mustIssueWrittenElevatorSafetyOrder false true true = false := by decide

end LocalLaw.«山东省».«潍坊市».«潍坊市电梯安全条例»
