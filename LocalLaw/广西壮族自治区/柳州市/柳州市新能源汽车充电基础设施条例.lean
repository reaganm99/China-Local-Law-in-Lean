import Std

/- 《柳州市新能源汽车充电基础设施条例》
柳州市人民代表大会 · 索引公布日 2024-06-07，施行日 2024-08-01
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a04a3c0d16
-/

namespace LocalLaw.«广西壮族自治区».«柳州市».«柳州市新能源汽车充电基础设施条例»

/- 原文
第二十一条　充电基础设施所有权人或者管理人是充电基础设施的安全责任人，承担安全管理责任。
-/

/- 充电基础设施安全管理责任主体。充电基础设施的所有权人或管理人承担相应安全管理责任。 -/
inductive InfrastructureKind where
  | charging | other

def carriesSafetyResponsibility
    (infrastructure : InfrastructureKind) (owner manager : Bool) : Bool :=
  match infrastructure with
  | .charging => owner || manager
  | .other => false

theorem managerCarriesSafetyResponsibility (owner : Bool) :
    carriesSafetyResponsibility .charging owner true = true := by
  cases owner <;> decide

example : carriesSafetyResponsibility .charging true false = true := by decide
example : carriesSafetyResponsibility .charging false false = false := by decide

end LocalLaw.«广西壮族自治区».«柳州市».«柳州市新能源汽车充电基础设施条例»
