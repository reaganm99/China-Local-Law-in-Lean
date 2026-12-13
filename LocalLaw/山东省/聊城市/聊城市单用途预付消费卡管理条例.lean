import Std

/- 《聊城市单用途预付消费卡管理条例》
聊城市人民代表大会常务委员会 · 索引公布日 2023-01-31，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11df8045d0c
-/

namespace LocalLaw.«山东省».«聊城市».«聊城市单用途预付消费卡管理条例»

/- 原文
第一条　为了加强单用途预付消费卡管理，保护消费者的合法权益，维护市场秩序，防范社会风险，根据《[中华人民共和国消费者权益保护法](javascript:SLC(211792,0))》《山东省消费者权益保护条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。保护消费者合法权益和维护市场秩序均属立法目的 -/
def consumerMarketPurposes (protectRights preserveOrder : Bool) : Bool := protectRights && preserveOrder

theorem consumerMarketPurposesApplies : consumerMarketPurposes true true = true := by decide

example : consumerMarketPurposes true true = true := by decide
example : consumerMarketPurposes true false = false := by decide

/- 原文
第二条　本市行政区域内单用途预付消费卡的发行、兑付及其监督管理等活动适用本条例，法律、法规另有规定的除外。
本条例所称单用途预付消费卡（以下简称"预付卡"），是指经营者以预收资金方式发行的，供消费者按照约定，在经营者乃至其所属集团、同一品牌特许经营体系内，可以分次兑付商品或者服务的实体凭证和虚拟凭证。实体凭证包括磁条卡、芯片卡、纸券等载体；虚拟凭证包括密码、串码、图形、生物特征信息以及其他约定信息等载体。
-/

/- 条例适用。本市发行、兑付及监督管理活动适用条例，法律法规另有规定的除外 -/
def cardRegulationApplies (localActivity coveredActivity otherProvision : Bool) : Bool := localActivity && coveredActivity && !otherProvision

theorem cardRegulationAppliesApplies : cardRegulationApplies true true false = true := by decide

example : cardRegulationApplies true true false = true := by decide
example : cardRegulationApplies true true true = false := by decide

/- 原文
第七条　经营者可以发行不记名预付卡和记名预付卡，不记名预付卡单张限额不得超过1000元，记名预付卡单张限额不得超过5000元。记名预付卡可以挂失。
经营者应当对购卡消费者的身份信息和交易信息保密，不得泄露或者向第三方提供，法律、法规另有规定的除外。
-/

/- 单卡限额。不记名卡上限一千元，记名卡上限五千元 -/
def cardAmountAllowed (named : Bool) (yuan : Nat) : Bool :=
  decide (yuan ≤ if named then 5000 else 1000)

theorem namedCardLimit : cardAmountAllowed true 5000 = true := by decide

example : cardAmountAllowed false 1000 = true := by decide
example : cardAmountAllowed false 1001 = false := by decide
example : cardAmountAllowed true 5001 = false := by decide

/- 原文
第十一条　经营者有下列可能影响预付卡兑付情形之一的，应当于三十日前在经营场所显著位置、协同服务平台等发布公告，同时以电话、短信、微信、电子邮件等形式告知已购买记名预付卡的消费者：
（一）终止预付卡业务；
（二）停业、歇业或者经营场所变更；
（三）提供的商品或者服务发生重大变更；
（四）法律、法规规定的其他情形。
经营者因前款情形不能继续提供商品或者服务的，或者预付卡余额不足以兑付单次最低消费项目的，消费者有权根据法律、法规的规定或者合同约定，要求经营者退回预付卡余额。
-/

/- 终止业务公告及通知。终止预付卡业务时提前三十日公告，并告知已购买记名卡的消费者 -/
def terminationNoticeComplete (days : Nat) (publicNotice namedBuyersNotified : Bool) : Bool :=
  decide (30 ≤ days) && publicNotice && namedBuyersNotified

theorem terminationNoticeBoundary : terminationNoticeComplete 30 true true = true := by decide

example : terminationNoticeComplete 29 true true = false := by decide
example : terminationNoticeComplete 30 true false = false := by decide

/- 原文
第十七条　本条例第十五条、第十六条规定的行政处罚，分别由市场监督管理、商务、教育体育、文化和旅游、民政、人力资源和社会保障、交通运输、卫生健康、综合行政执法等部门，按照市、县（市、区）人民政府确定的职责分工实施。
-/

/- 行政处罚职责。第十五、十六条处罚由有关部门按市、县级政府明确的职责分工实施 -/
def assignedPenaltyDepartment (coveredPenalty assignedDuty : Bool) : Bool := coveredPenalty && assignedDuty

theorem assignedPenaltyDepartmentApplies : assignedPenaltyDepartment true true = true := by decide

example : assignedPenaltyDepartment true true = true := by decide
example : assignedPenaltyDepartment true false = false := by decide

end LocalLaw.«山东省».«聊城市».«聊城市单用途预付消费卡管理条例»
