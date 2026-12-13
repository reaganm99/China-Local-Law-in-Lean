import Std

/- 《吐鲁番市文明行为促进条例》
吐鲁番市人民代表大会常务委员会 · 索引公布日 2020-04-22，施行日 2020-06-01
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
-/

namespace LocalLaw.«新疆维吾尔自治区».«吐鲁番市».«吐鲁番市文明行为促进条例»

/- 原文
第七条　市、区（县）网信、住房和城乡建设、城市管理、生态环境、市场监督管理、公安、交通运输、文化体育和旅游、卫健、广播电视等部门，工会、共青团、妇联等群团组织，按照各自职责做好文明行为促进相关工作。
-/

/- 部门及群团组织职责。市、区（县）有关部门和列举的群团组织按各自职责开展促进工作。 -/
def civilPromotionDuty (coveredActor withinRemit : Bool) : Bool :=
  coveredActor && withinRemit

theorem noDutyOutsideRemit (coveredActor : Bool) :
    civilPromotionDuty coveredActor false = false := by
  cases coveredActor <;> decide

example : civilPromotionDuty true true = true := by decide
example : civilPromotionDuty false true = false := by decide

/- 原文
第三十九条　违反本条例规定应当受到罚款处罚的行为人，可以向行政执法部门申请参加与文明行为促进工作相关的社会服务；行政执法部门可以根据其违法行为和社会服务岗位设置情况，安排违法行为人参加一定时长的社会服务，违法行为人参加并完成相应社会服务的，可以依法从轻、减轻或者免予处罚。
-/

/- 社会服务及处罚裁量。应受罚款者可申请相关社会服务，完成安排的服务后有依法从轻、减轻或免予处罚的可能。 -/
def mayApplyForService (liableToFine relatedService : Bool) : Bool :=
  liableToFine && relatedService

def mayConsiderPenaltyRelief (liableToFine completedAssignedService : Bool) : Bool :=
  liableToFine && completedAssignedService

theorem completionRequired (liableToFine : Bool) :
    mayConsiderPenaltyRelief liableToFine false = false := by
  cases liableToFine <;> decide

example : mayApplyForService true true = true := by decide
example : mayApplyForService true false = false := by decide
example : mayConsiderPenaltyRelief true true = true := by decide
example : mayConsiderPenaltyRelief true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«吐鲁番市».«吐鲁番市文明行为促进条例»


/- 《吐鲁番市文明行为促进条例》
吐鲁番市人民代表大会常务委员会 · 索引公布日 2020-04-22，施行日 2020-06-01
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
-/

namespace LocalLaw.«新疆维吾尔自治区».«吐鲁番市».«吐鲁番市文明行为促进条例».Extra25

/- 原文
第二十五条　鼓励无偿献血和自愿捐献造血干细胞、人体器官、遗体等行为。尊重和保护捐献人的捐献意愿、捐献行为和个人尊严。
-/

/- 行政倡导和权益。倡导无偿献血和自愿捐献，尊重和保护捐献意愿、行为及人格尊严。 -/
def donorProtection25 (coveredDonation voluntary respectedIntent protectedConduct protectsDignity : Bool) : Bool := coveredDonation && voluntary && respectedIntent && protectedConduct && protectsDignity
theorem donorProtection25Positive : donorProtection25 true true true true true = true := rfl
example : donorProtection25 true true true true true = true := rfl
example : donorProtection25 true true true true false = false := rfl

end LocalLaw.«新疆维吾尔自治区».«吐鲁番市».«吐鲁番市文明行为促进条例».Extra25
