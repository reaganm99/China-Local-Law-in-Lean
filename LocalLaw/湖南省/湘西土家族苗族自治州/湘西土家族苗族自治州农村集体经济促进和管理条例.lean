import Std

/- 《湘西土家族苗族自治州农村集体经济促进和管理条例》
湘西土家族苗族自治州人民代表大会常务委员会 · 索引公布日 2022-01-18，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081818225814401828fd3444e1069
-/

namespace LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州农村集体经济促进和管理条例»

/- 原文
第二十五条　乡镇人民政府（街道办事处）应当加强农村集体经济组织财务管理的指导和服务。农村集体经济组织可以采取村账乡代管、代理记账，也可以委托有资质的会计专业机构代理会计业务，委托代理不得改变资产所有权、使用权、审批权和监督权。
农村集体经济组织的支出，按照其财务会计制度要求，由集体经济组织监事会审查，由集体经济组织负责人审批。
-/

/- 集体经济组织支出的审查与审批。支出须遵循财务会计制度，并经监事会审查、负责人审批。 -/
def expenditureProcedure (followsAccounting reviewedBySupervisors approvedByHead : Bool) : Bool :=
  followsAccounting && reviewedBySupervisors && approvedByHead

theorem expenditureNeedsHeadApproval (approvedByHead : Bool) :
    expenditureProcedure true true approvedByHead = approvedByHead := by
  rfl

example : expenditureProcedure true true true = true := by decide
example : expenditureProcedure true false true = false := by decide

/- 原文
第二十六条　农村集体经济组织应当实行财务公开制度，下列内容按季度在固定公开栏公开，也可以采取广播、会议、网络等形式辅助公开，并报乡镇人民政府（街道办事处）备案。
（一）财务计划；
（二）各项收入和支出；
（三）债权和债务；
（四）收益分配；
（五）各项资产资源；
（六）其他需要公开的事项。
-/

/- 集体经济组织财务公开和备案。规定事项须每季度在固定公开栏公开并报乡镇人民政府或街道办事处备案。广播等形式可作为辅助。 -/
def financialDisclosure (itemsComplete quarterlyOnNoticeboard filed : Bool)
    (_auxiliaryDisclosure : Bool) : Bool :=
  itemsComplete && quarterlyOnNoticeboard && filed

theorem auxiliaryDisclosureDoesNotReplaceNoticeboard (itemsComplete filed : Bool) :
    financialDisclosure itemsComplete false filed true = false := by
  cases itemsComplete <;> rfl

example : financialDisclosure true true true false = true := by decide
example : financialDisclosure true true false true = false := by decide

end LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州农村集体经济促进和管理条例»
