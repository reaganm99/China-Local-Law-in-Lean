import Std

/- 《佳木斯市红色文化资源保护利用条例》
佳木斯市人民代表大会常务委员会 · 索引公布日 2023-12-25，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731
-/

namespace LocalLaw.«黑龙江省».«佳木斯市».«佳木斯市红色文化资源保护利用条例»

/- 原文
第十六条　不可移动红色文化资源自公布之日起一年内，由所在地县（市、区）人民政府合理划定建设控制地带并向社会公布。
建设控制地带内禁止以下行为：
（一）建设污染不可移动红色文化资源及其环境的设施；
（二）存放易燃、易爆、易腐蚀等危及不可移动红色文化资源安全的物品；
（三）其他可能影响不可移动红色文化资源安全及其环境的活动。
-/

/- 第一款。政府自不可移动资源公布之日起一年内划定建设控制地带并公布 -/
def controlZoneDutyMet (designatedByDeadline publishedByDeadline : Bool) : Bool :=
  designatedByDeadline && publishedByDeadline

theorem designationAloneInsufficient
    (designatedByDeadline : Bool) :
    controlZoneDutyMet designatedByDeadline false = false := by
  simp [controlZoneDutyMet]

example : controlZoneDutyMet true true = true := by decide
example : controlZoneDutyMet false true = false := by decide

/- 原文
第十七条　建设工程选址，应当尽可能避开不可移动红色文化资源，因特殊情况不能避开的，应当尽可能实施原址保护。
因重大公共利益需要无法实施原址保护，必须迁移异地保护或者拆除的，应当依法履行审批程序，所需费用由建设单位列入建设工程预算。
-/

/- 第二款。重大公共利益需要且无法原址保护而必须迁移保护或拆除的，建设单位应列预算并依法报批 -/
def relocationProcedureMet
    (majorPublicInterest originalSiteProtectionImpossible relocationOrRemovalRequired
     approvalProcedureFollowed costsBudgeted : Bool) : Bool :=
  !(majorPublicInterest && originalSiteProtectionImpossible && relocationOrRemovalRequired) ||
    (approvalProcedureFollowed && costsBudgeted)

theorem approvalAloneInsufficient :
    relocationProcedureMet true true true true false = false := rfl

example : relocationProcedureMet true true true true true = true := by decide
example : relocationProcedureMet true true true false true = false := by decide

end LocalLaw.«黑龙江省».«佳木斯市».«佳木斯市红色文化资源保护利用条例»
