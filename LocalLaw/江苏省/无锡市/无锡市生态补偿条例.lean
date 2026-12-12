import Std

/- 《无锡市生态补偿条例》
无锡市人民代表大会常务委员会 · 索引公布日 2019-04-08，施行日 2019-06-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a68cda3cd0784
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市生态补偿条例»

/- 原文
第六条　市、县级市、区人民政府应当将生态补偿与精准脱贫相结合，向经济薄弱的重点生态区域倾斜生态补偿资金，优先保障有劳动能力的贫困人口就地从事生态保护工作。
-/

/- 补偿资金倾斜。以经济薄弱和重点生态区域为本款所列资金倾斜条件 -/
def fundingPriority (economicallyWeak keyEcologicalArea : Bool) : Bool :=
  economicallyWeak && keyEcologicalArea

theorem fundingPriorityInKeyArea (economicallyWeak : Bool) :
    fundingPriority economicallyWeak true = economicallyWeak := by
  cases economicallyWeak <;> decide

example : fundingPriority true true = true := by decide
example : fundingPriority true false = false := by decide

/- 原文
第十三条　承担生态保护责任的下列组织和个人可以获得生态补偿：
（一）镇人民政府、街道办事处以及县级市、区人民政府的其他派出机构；
（二）集体经济组织或者村（居）民委员会；
（三）集体经济组织成员；
（四）市、县级市、区人民政府规定可以获得生态补偿的其他组织和个人。
-/

/- 生态补偿对象。列举四类对象，均须承担生态保护责任 -/
def compensationEligible
    (responsible publicBody collectiveBody collectiveMember governmentDesignated : Bool) :
    Bool :=
  responsible && (publicBody || collectiveBody || collectiveMember || governmentDesignated)

theorem noCompensationWithoutResponsibility
    (publicBody collectiveBody collectiveMember governmentDesignated : Bool) :
    compensationEligible false publicBody collectiveBody collectiveMember
      governmentDesignated = false := by
  rfl

example : compensationEligible true false false true false = true := by decide
example : compensationEligible true false false false false = false := by decide
example : compensationEligible false false false false true = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市生态补偿条例»
