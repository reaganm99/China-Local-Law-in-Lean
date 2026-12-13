import Std

/- 《辽宁省消费者权益保护条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2022-04-21，施行日 2022-04-21
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省消费者权益保护条例»

/- 原文
第四条　省、市、县（含县级市、区，下同）人民政府应当加强对消费者权益保护工作的领导，组织、协调和督促本行政区域内有关行政管理部门，依法履行保护消费者合法权益的职责。
市场监督管理部门和药品监督管理、公安、发展改革、检验检疫、文化和旅游、通信管理、住房城乡建设、农业农村、新闻出版、广播电视、工业和信息化、交通运输、教育、体育、金融等其他有关行政部门应当依照法律、法规的规定，在各自的职责范围内做好消费者权益保护工作。
-/

/- 部门保护职责。有关行政部门在各自职责范围内依法做好消费者权益保护工作。 -/
def consumerProtectionDuty (relevantDepartment withinRemit : Bool) : Bool :=
  relevantDepartment && withinRemit

theorem departmentDutyLimitedToRemit (relevantDepartment : Bool) :
    consumerProtectionDuty relevantDepartment false = false := by
  cases relevantDepartment <;> rfl

example : consumerProtectionDuty true true = true := rfl
example : consumerProtectionDuty false true = false := rfl

/- 原文
第五十三条　经营者违反本条例规定，有下列行为之一的，其他有关法律、法规对处罚机关和处罚方式有规定的，依照法律、法规的规定执行；法律、法规未作规定的，由市场监督管理部门责令限期改正，可以根据情节单处或者并处警告、没收违法所得、按照下列规定予以罚款；情节严重的，责令停业整顿：
（一）未按照规定标明真实名称和标记的，处一万元罚款；
（二）未按照规定保存进货时的原始发票、单据等能够证明进货来源的文件资料的，处二万元罚款；
（三）强迫消费者购买商品或者接受服务的，处以违法所得五倍罚款；
（四）设定最低消费，收取或者变相收取餐位费、消毒餐具费、开瓶费等不符合规定费用的，处五千元罚款。
-/

/- 本条罚款标准。其他有关法律、法规已有规定时依其规定。否则，适用本条且决定罚款的，强迫消费对应违法所得五倍罚款。 -/
inductive Conduct53 where
  | missingName | missingPurchaseRecords | forcedPurchase | prohibitedCharges

def ordinanceFineAmount (otherLawApplies : Bool) (conduct : Conduct53)
    (unlawfulGain : Nat) : Option Nat :=
  if otherLawApplies then none
  else
    match conduct with
    | .missingName => some 10000
    | .missingPurchaseRecords => some 20000
    | .forcedPurchase => some (5 * unlawfulGain)
    | .prohibitedCharges => some 5000

theorem forcedPurchaseFine (unlawfulGain : Nat) :
    ordinanceFineAmount false .forcedPurchase unlawfulGain = some (5 * unlawfulGain) := rfl

example : ordinanceFineAmount false .forcedPurchase 140 = some 700 := rfl
example : ordinanceFineAmount true .forcedPurchase 140 = none := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省消费者权益保护条例»
