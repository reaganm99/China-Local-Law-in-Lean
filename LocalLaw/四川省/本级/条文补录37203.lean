import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文节选
第二条（节选）　集体合同是企业职工一方与企业就劳动标准等事项平等协商签订的书面协议。
集体合同的协商与书面要件
-/
-- 限企业职工一方与本企业，核对原文定义要件，不判定合同生效。
def collectiveTerms_88b13df21348_2 (staffAndEnterprise laborMatters equalNegotiation signedWritten : Bool) : Bool :=
  staffAndEnterprise && laborMatters && equalNegotiation && signedWritten
theorem rule_88b13df21348_2 : collectiveTerms_88b13df21348_2 true true true true = true ∧ collectiveTerms_88b13df21348_2 false true true true = false := by decide
example : collectiveTerms_88b13df21348_2 true true true true = true := by decide
example : collectiveTerms_88b13df21348_2 false true true true = false := by decide
example : collectiveTerms_88b13df21348_2 true true false true = false := by decide
example : collectiveTerms_88b13df21348_2 true true true false = false := by decide

end LocalLaw.Supplement
