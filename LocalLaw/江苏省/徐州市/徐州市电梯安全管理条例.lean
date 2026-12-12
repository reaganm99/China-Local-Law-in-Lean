import Std

/- 《徐州市电梯安全管理条例》
徐州市人民代表大会常务委员会 · 索引公布日 2023-01-31，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市电梯安全管理条例»

/- 原文
第十五条　销售、转让使用过的电梯，应当向购买者或者受让者提供原使用单位的特种设备使用登记注销证明、安全技术档案和检验合格证明。
-/

/- 二手电梯销售转让的证明材料。对已经发生的二手电梯销售或转让，检查三份应提供给买受人或受让人的材料是否齐备。 -/
def usedElevatorDocumentsComplete (cancellation technicalArchive inspectionCertificate : Bool) : Bool :=
  cancellation && technicalArchive && inspectionCertificate

theorem missingCancellationCertificate (technicalArchive inspectionCertificate : Bool) :
    usedElevatorDocumentsComplete false technicalArchive inspectionCertificate = false := by
  rfl

example : usedElevatorDocumentsComplete true true true = true := by decide
example : usedElevatorDocumentsComplete true false true = false := by decide

/- 原文
第三十五条　对学校、幼儿园、医院、车站、宾馆、商场、体育场馆、展览馆、公园等公共场所使用的电梯，举办重要会议或者重大活动场所使用的电梯，以及使用年限超过十五年的电梯，特种设备安全监督管理部门应当实施重点安全监督检查。
-/

/- 重点安全监督检查范围。公共场所、举办重要会议或重大活动的场所，以及使用年限超过十五年，均可独立触发重点安全监督检查。年限以整年加不足整年的尾数表示。 -/
def priorityInspection (publicVenue importantMeeting majorEvent : Bool)
    (wholeYears : Nat) (hasPartialYear : Bool) : Bool :=
  publicVenue || importantMeeting || majorEvent ||
    (decide (15 < wholeYears) || (wholeYears == 15 && hasPartialYear))

theorem exactlyFifteenYearsWithoutVenueTrigger :
    priorityInspection false false false 15 false = false := by decide

example : priorityInspection false false false 15 true = true := by decide
example : priorityInspection true false false 1 false = true := by decide
example : priorityInspection false false false 14 true = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市电梯安全管理条例»
