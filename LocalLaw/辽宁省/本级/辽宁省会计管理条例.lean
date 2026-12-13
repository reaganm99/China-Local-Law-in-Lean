import Std

/- 《辽宁省会计管理条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2010-07-30
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省会计管理条例»

/- 原文
第三十三条　违反本条例规定，未经批准擅自从事代理记账业务的，由财政部门责令停止代理记账业务，并予以公告。
-/

/- 未经批准从事代理记账的财政处理。未经批准实际从事代理记账业务时，财政部门责令停止并公告 -/
def accountingEnforcement (providesAgencyBookkeeping hasApproval : Bool) : Bool × Bool :=
  let trigger := providesAgencyBookkeeping && !hasApproval
  (trigger, trigger)

theorem approved_excludes_accounting_enforcement (providesAgencyBookkeeping : Bool) :
    accountingEnforcement providesAgencyBookkeeping true = (false, false) := by
  cases providesAgencyBookkeeping <;> decide

example : accountingEnforcement true false = (true, true) := by decide
example : accountingEnforcement false false = (false, false) := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省会计管理条例»
