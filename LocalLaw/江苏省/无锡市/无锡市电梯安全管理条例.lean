import Std

/- 《无锡市电梯安全管理条例》
无锡市人民代表大会常务委员会 · 索引公布日 2021-12-10，施行日 2022-02-01
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市电梯安全管理条例»

/- 原文
第十三条　在本市销售境外制造的电梯，制造单位没有在境内设立直销机构的，应当明确在境内注册的代理商，可以由代理商先行承担法律、法规规定的电梯制造单位的安全责任。
-/

/- 在无锡销售境外制造电梯。未设境内直销机构时应明确在境内注册的代理商 -/
def agentDesignationMet (soldLocally madeOverseas domesticDirectOffice
    designatedDomesticAgent : Bool) : Bool :=
  !(soldLocally && madeOverseas && !domesticDirectOffice) || designatedDomesticAgent

theorem saleUnmetWithoutAgent :
    agentDesignationMet true true false false = false := by decide

example : agentDesignationMet true true false true = true := by decide
example : agentDesignationMet true true true false = true := by decide
example : agentDesignationMet false true false false = true := by decide

/- 原文
第十九条　电梯安装、改造、修理完成并经监督检验合格，电梯施工单位将钥匙、相关资料移交给电梯使用单位，即为交付使用。电梯施工单位应当在交付使用前采取措施保障电梯安全。
-/

/- 电梯交付使用认定。施工完成并经监督检验合格后，钥匙及相关资料均须移交使用单位 -/
def elevatorDelivered (workFinished inspectionPassed keysTransferredToUser
    documentsTransferredToUser : Bool) : Bool :=
  workFinished && inspectionPassed && keysTransferredToUser && documentsTransferredToUser

theorem deliveryRequiresDocuments (finished inspected keys : Bool) :
    elevatorDelivered finished inspected keys false = false := by
  simp [elevatorDelivered]

example : elevatorDelivered true true true true = true := by decide
example : elevatorDelivered true false true true = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市电梯安全管理条例»


/- 《无锡市电梯安全管理条例》
无锡市人民代表大会常务委员会 · 索引公布日 2021-12-10，施行日 2022-02-01
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市电梯安全管理条例».Extra43

/- 原文
第四十三条　除不可抗力外，电梯维护保养单位接到电梯困人故障报告后，应当在三十分钟内赶到现场实施救援，救援结束后应当及时做好记录，并对电梯进行检修，排除故障。
-/

/- 电梯困人救援时限。不可抗力除外，接到报告后三十分钟内赶到现场救援，结束后及时记载、检修并排除故障。 -/
def elevatorRescueDeadline (forceMajeure : Bool) (reportToArrivalMinutes : Nat) : Bool :=
  forceMajeure || decide (reportToArrivalMinutes ≤ 30)
def elevatorRescueAftercare (timelyRecord repaired faultRemedied : Bool) : Bool :=
  timelyRecord && repaired && faultRemedied
theorem elevatorRescueDeadlineIff (reportToArrivalMinutes : Nat) :
    elevatorRescueDeadline false reportToArrivalMinutes = true ↔ reportToArrivalMinutes ≤ 30 := by
  simp [elevatorRescueDeadline]
example : elevatorRescueDeadline false 30 = true := by decide
example : elevatorRescueDeadline false 31 = false := by decide
example : elevatorRescueAftercare true true false = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市电梯安全管理条例».Extra43
