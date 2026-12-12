import Std

/- 《苏州市生活垃圾分类管理条例》
苏州市人民代表大会常务委员会 · 索引公布日 2022-08-08，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市生活垃圾分类管理条例»

/- 原文
第三十四条　机关、国有企事业单位和使用财政资金的其他组织应当实行绿色办公，使用有利于环境保护的设施、设备和产品，提高再生纸的使用比例，减少使用一次性办公用品，内部办公场所禁止使用一次性杯具。
政府采购应当按照规定优先采购可循环利用的产品。
鼓励其他企业、社会组织实行绿色办公，节约使用和重复利用办公用品，减少使用一次性杯具。
-/

/- 绿色办公和政府采购。机关、国有企事业单位和使用财政资金的其他组织实行绿色办公，内部办公场所禁止使用一次性杯具；政府采购按规定优先采购可循环利用的产品。 -/
def article34GreenOfficeRequired (agency stateOwned otherFiscalFunded : Bool) : Bool :=
  agency || stateOwned || otherFiscalFunded

def article34CupUseProhibited (agency stateOwned otherFiscalFunded internalOffice disposableCup : Bool) : Bool :=
  article34GreenOfficeRequired agency stateOwned otherFiscalFunded &&
    internalOffice && disposableCup

def article34RecyclablePurchasePriority (governmentPurchase : Bool) : Bool :=
  governmentPurchase

theorem article34_office_cup_ban (agency stateOwned otherFiscalFunded disposableCup : Bool) :
    article34CupUseProhibited agency stateOwned otherFiscalFunded true disposableCup =
      (article34GreenOfficeRequired agency stateOwned otherFiscalFunded && disposableCup) := by
  simp [article34CupUseProhibited]

example : article34CupUseProhibited false false true true true = true := rfl
example : article34CupUseProhibited true false false false true = false := rfl
example : article34RecyclablePurchasePriority true = true := rfl

/- 原文
第四十一条　市、县级市环境卫生主管部门应当会同商务等部门，编制低值可回收物目录、制定推动低值可回收物资源化利用优惠政策，报同级人民政府批准后组织实施。
-/

/- 低值可回收物目录和优惠政策的制定实施程序。市、县级市环境卫生主管部门应会同商务等部门编制目录和制定优惠政策，报同级人民政府批准后组织实施。 -/
def article41ImplementationReady
    (competentSanitationAuthority coordinated directoryPrepared policyFormulated
      submittedToSameLevel sameLevelApproval : Bool) : Bool :=
  competentSanitationAuthority && coordinated && directoryPrepared &&
    policyFormulated && submittedToSameLevel && sameLevelApproval

theorem article41_approval_required (authority coordinated directory policy submitted : Bool) :
    article41ImplementationReady authority coordinated directory policy submitted false = false := by
  simp [article41ImplementationReady]

example : article41ImplementationReady true true true true true true = true := rfl
example : article41ImplementationReady true true true true true false = false := by
  decide
example : article41ImplementationReady true true false true true true = false := by
  decide

end LocalLaw.«江苏省».«苏州市».«苏州市生活垃圾分类管理条例»
