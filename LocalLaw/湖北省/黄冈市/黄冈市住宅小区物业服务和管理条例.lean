import Std

/- 《黄冈市住宅小区物业服务和管理条例》
黄冈市人民代表大会 · 索引公布日 2024-05-06，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
-/

namespace LocalLaw.«湖北省».«黄冈市».«黄冈市住宅小区物业服务和管理条例»

/- 原文
第三条　住宅小区物业服务和管理活动应当坚持党建引领，按照政府监管、属地管理、业主自治、协商共建相结合的工作原则，推动物业服务和管理专业化、社会化、市场化、法治化。
-/

/- 物业管理的四项工作原则。政府监管、属地管理、业主自治和协商共建应相结合。 -/
def combinesPropertyPrinciples (oversight territorial ownerAutonomy consultation : Bool) : Bool :=
  oversight && territorial && ownerAutonomy && consultation

theorem combinesPropertyPrinciplesRule : combinesPropertyPrinciples true true true true = true := by decide

example : combinesPropertyPrinciples true true true true = true := by decide
example : combinesPropertyPrinciples true true true false = false := by decide

/- 原文
第四十条　物业保修期满后，发生下列危及房屋安全和人身财产安全等紧急情况时，物业服务人、业主委员会或者相关业主应当先行采取应急措施，并向住房和城乡建设主管部门提出使用住宅专项维修资金的申请，住房和城乡建设主管部门应当即时核准并拨付住宅专项维修资金：
（一）屋面、外墙渗漏的；
（二）电梯故障的；
（三）消防设施故障的；
（四）公共护栏（围）破损严重的；
（五）楼体外立面有脱落危险的；
（六）共用排水设施因坍塌、堵塞、爆裂等造成功能障碍的；
（七）危及房屋安全和人身财产安全的其他情形。
发生前款情况后，未采取应急措施的，街道办事处、乡镇人民政府应当会同县（市、区）住房和城乡建设主管部门立即组织代修，维修费用从相关业主住宅专项维修资金分户账中列支；涉及已售公有住房的，还应当从公有住房住宅专项维修资金中列支。
-/

/- 屋面或外墙渗漏时的资金申请。保修期满发生该款所列渗漏紧急情形时，物业服务人、业主委员会或相关业主应申请使用住宅专项维修资金。 -/
def mustApplyForLeakRepairFunds (expired qualifyingLeak responsibleApplicant : Bool) : Bool :=
  expired && qualifyingLeak && responsibleApplicant

theorem mustApplyForLeakRepairFundsRule : mustApplyForLeakRepairFunds true true true = true := by decide

example : mustApplyForLeakRepairFunds true true true = true := by decide
example : mustApplyForLeakRepairFunds false true true = false := by decide

end LocalLaw.«湖北省».«黄冈市».«黄冈市住宅小区物业服务和管理条例»
