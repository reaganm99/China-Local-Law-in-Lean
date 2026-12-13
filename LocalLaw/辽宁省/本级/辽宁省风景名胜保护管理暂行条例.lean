import Std

/- 《辽宁省风景名胜保护管理暂行条例》
辽宁省人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161286c942e2af9
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c942e2af9
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省风景名胜保护管理暂行条例»

/- 原文
第七条　加强风景名胜区林木的保护，积极防治病虫害。对古树名木，必须实行特殊保护，按照国家要求登记注册，建立档案，设置保护标志，制定保护措施，落实保护责任。风景名胜区的林木只准进行抚育和必要的更新性质采伐。凡属更新性质的采伐，必须从严控制，无论数量多寡，须经地方主管部门批准。
风景名胜区内，禁止发生一切易引起火灾的行为。所有风景名胜区都要建立护林防火组织，落实防火技术措施，严防发生森林火灾。
-/

/- 林木采伐类型及更新采伐审批。模型区分抚育采伐与必要的更新采伐，并保留更新采伐须经批准的条件 -/
def loggingCondition (tending necessaryRenewal locallyApproved : Bool) : Bool :=
  tending || (necessaryRenewal && locallyApproved)

theorem renewalWithoutApproval : loggingCondition false true false = false := rfl

example : loggingCondition false true true = true := rfl
example : loggingCondition false false true = false := rfl

/- 原文
第二十一条　本条例与国家有关法令、规定有抵触时，按国家有关法令、规定执行。本省过去有关规定与本条例相抵触的，按本条例执行。
-/

/- 分别处理国家规定与旧省规定的冲突。国家规定与本条例冲突时适用国家规定，旧省规定与本条例冲突时适用本条例 -/
inductive ConflictResult where
  | nationalRule
  | thisRegulation
  | neitherConflict
  deriving DecidableEq

def resolveConflict (nationalConflict priorProvincialConflict : Bool) : ConflictResult :=
  if nationalConflict then .nationalRule
  else if priorProvincialConflict then .thisRegulation
  else .neitherConflict

theorem nationalConflictControls (oldConflict : Bool) :
    resolveConflict true oldConflict = .nationalRule := rfl

example : resolveConflict false true = .thisRegulation := rfl
example : resolveConflict false false ≠ .thisRegulation := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省风景名胜保护管理暂行条例»
