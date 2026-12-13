import Std

/- 《云浮市村庄规划建设管理条例》
云浮市人民代表大会常务委员会 · 索引公布日 2021-08-26，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
-/

namespace LocalLaw.«广东省».«云浮市».«云浮市村庄规划建设管理条例»

/- 原文
第十一条　编制村庄规划，应当坚持“多规合一”，因地制宜，统筹村庄发展目标、生态保护修复、耕地和永久基本农田保护、历史文化传承与保护、基础设施和基本公共服务设施布局、产业发展空间、住房布局、村庄安全和防灾减灾，明确规划近期实施项目。
-/

/- 规划编制要求。结合本地条件推进多规合一并明确近期实施项目。 -/
def planningRequirements (integrated locallyAdapted projectsIdentified : Bool) : Bool :=
  integrated && locallyAdapted && projectsIdentified

theorem nearTermProjectsRequired : planningRequirements true true false = false := by decide

example : planningRequirements true true true = true := by decide
example : planningRequirements false true true = false := by decide

/- 原文
第二十条　经批准的村庄规划，未经法定程序不得修改。确需修改村庄规划的，应当按照村庄规划编制和审批的程序执行。
村庄建设
-/

/- 已批准村庄规划确需修改时的程序。修改应遵行村庄规划的编制和审批程序。 -/
def modificationProcedure (draftingFollowed approvalFollowed : Bool) : Bool :=
  draftingFollowed && approvalFollowed

theorem approvalProcedureRequired : modificationProcedure true false = false := by decide

example : modificationProcedure true true = true := by decide
example : modificationProcedure false true = false := by decide

/- 原文
第三十一条　取得乡村建设规划许可证的农村村民自建住宅，宅基地使用权人在开工建设前应当向依法接受委托的镇人民政府申请验线。镇人民政府应当自受理申请之日起十个工作日内进行验线。
农村村民在自建住宅建设完工后应当向依法接受委托的镇人民政府申请乡村建设规划许可核实。镇人民政府应当自收到申请之日起十个工作日内进行现场核实。符合乡村建设规划许可证的，镇人民政府应当自现场核实之日起五个工作日内出具规划核实文件。
依据本条例第二十六条第一款规定核发乡村建设规划许可证的建设项目，开工验线和规划核实按照国家和省的有关规定执行。
宅基地管理
-/

/- 依法受委托的镇政府办理农村村民持证自建住宅的主要期限。受理后十个工作日内验线，收到核实申请后十个工作日内现场核实，符合许可证的现场核实后五个工作日内出具文件。 -/
def verificationTimely (lineDays siteDays issuanceDays : Nat) (conforming : Bool) : Bool :=
  decide (lineDays ≤ 10) && decide (siteDays ≤ 10) &&
    (!conforming || decide (issuanceDays ≤ 5))

theorem issuanceLimit (days : Nat) :
    verificationTimely 10 10 days true = decide (days ≤ 5) := by
  simp [verificationTimely]

example : verificationTimely 10 10 5 true = true := by decide
example : verificationTimely 10 10 6 true = false := by decide

/- 原文
第三十八条　农村集体经济组织及其成员可以采取自营、出租、入股、合作等方式盘活利用农村闲置宅基地和闲置住宅，但不得侵害他人合法的宅基地权益。
村庄公共建设保障和促进
-/

/- 闲置宅基地和闲置住宅盘活中的权利保护。农村集体经济组织及其成员采取列举方式利用时不得侵害他人合法宅基地权益。 -/
def listedActivationPermitted (eligible listedMethod infringes : Bool) : Bool :=
  eligible && listedMethod && !infringes

theorem rightsStillProtected : listedActivationPermitted true true true = false := by decide

example : listedActivationPermitted true true false = true := by decide
example : listedActivationPermitted false true false = false := by decide

end LocalLaw.«广东省».«云浮市».«云浮市村庄规划建设管理条例»
