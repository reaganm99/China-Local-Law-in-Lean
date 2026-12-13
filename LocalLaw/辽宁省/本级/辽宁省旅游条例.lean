import Std

/- 《辽宁省旅游条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2017-09-28，施行日 2017-09-28
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省旅游条例»

/- 原文
第三十条　经旅游者同意，组团旅行社转团和并团的，其服务内容和标准不得低于原合同约定的内容和标准。
-/

/- 经同意转团或并团时的服务保障。维持原合同约定的服务内容和标准两道底线。 -/
def regroupingServiceBreach
    (consented transferred merged contentMeets standardMeets : Bool) : Bool :=
  consented && (transferred || merged) && !(contentMeets && standardMeets)

theorem regrouping_service_floor (transferred merged contentMeets standardMeets : Bool)
    (h : (transferred || merged) = true) :
    regroupingServiceBreach true transferred merged contentMeets standardMeets =
      !(contentMeets && standardMeets) := by
  simp [regroupingServiceBreach, h]

example : regroupingServiceBreach true false true false true = true := by decide
example : regroupingServiceBreach true true false true true = false := by decide

/- 原文
第四十八条　旅行社违反本条例第二十八条第一项规定，未经许可从事旅游经营业务的，由旅游主管部门或者工商行政管理部门责令改正，没收违法所得，并处五万元罚款；违法所得十万元以上的，并处违法所得二倍罚款；对有关责任人员，处五千元罚款。
旅行社违反本条例第二十八条第一项规定，超越核定的经营范围从事旅游经营业务的，除依照前款规定处罚外，责令停业整顿；情节严重的，吊销旅行社业务经营许可证；对直接负责的主管人员，处一万元罚款。
-/

/- 未经许可或超越核定经营范围的罚款。按违法所得十万元门槛确定经营主体罚款，并对超范围经营叠加停业整顿及严重情形吊销。 -/
def tourismAgencyFine (illegalIncome : Nat) : Nat :=
  if 100000 ≤ illegalIncome then 2 * illegalIncome else 50000

def excessScopeMeasures (excessScope serious : Bool) : Bool × Bool :=
  (excessScope, excessScope && serious)

theorem excess_scope_additional_measures (serious : Bool) :
    excessScopeMeasures true serious = (true, serious) := by
  simp [excessScopeMeasures]

example : tourismAgencyFine 99999 = 50000 := by decide
example : tourismAgencyFine 100000 = 200000 := by decide
example : excessScopeMeasures true false = (true, false) := by decide
example : excessScopeMeasures false true = (false, false) := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省旅游条例»
