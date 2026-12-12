import Std

/- 《江苏省集体协商条例》
江苏省人民代表大会常务委员会 · 索引公布日 2023-01-12，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
-/

namespace LocalLaw.«江苏省».«本级».«江苏省集体协商条例»

/- 原文
第二十七条　用人单位和职工方可以聘请本单位以外的有关专业人员作为本方协商代表参加协商，但人数不得超过本方代表总数的三分之一，且不得担任首席协商代表。
-/

/- 外聘协商代表。外聘人数不得超过本方代表总数的三分之一，外聘人员不得担任首席代表。 -/
def outsideRepresentativesAllowed (outside total : Nat) (outsideChief : Bool) : Bool :=
  decide (3 * outside ≤ total) && !outsideChief

theorem outsideRepresentatives_requireBoth (outside total : Nat) (outsideChief : Bool)
    (allowed : outsideRepresentativesAllowed outside total outsideChief = true) :
    3 * outside ≤ total ∧ outsideChief = false := by
  simp [outsideRepresentativesAllowed] at allowed
  exact allowed

example : outsideRepresentativesAllowed 2 6 false = true := by decide
example : outsideRepresentativesAllowed 2 5 false = false := by decide
example : outsideRepresentativesAllowed 1 6 true = false := by decide

/- 原文
第三十条　用人单位应当保障协商代表履行职责所必要的工作条件和工作时间。协商代表因履行职责占用工作时间，视为提供正常劳动。
协商代表在任期内，用人单位无正当理由不得扣发、降低其工资和福利，不得调动其工作岗位和免除职务、降低职级。
协商代表在任期内，用人单位不得单方变更或者解除其劳动合同；其劳动合同期限短于任期的，自动延长至任期期满。个人有严重违反劳动纪律或者用人单位规章制度等重大过失行为、退休或者本人不愿延长劳动合同期限的除外。
-/

/- 协商代表的劳动合同自动延长。劳动合同期限短于任期时自动延长至任期期满，但重大过失、退休或本人不愿延长时除外。期限用同一时间轴上的终点表示。 -/
def contractExtends (contractEnd termEnd : Nat)
    (seriousFault retired declines : Bool) : Bool :=
  decide (contractEnd < termEnd) && !(seriousFault || retired || declines)

theorem contractExtension_blockedByException (contractEnd termEnd : Nat)
    (seriousFault retired declines : Bool)
    (exceptionApplies : (seriousFault || retired || declines) = true) :
    contractExtends contractEnd termEnd seriousFault retired declines = false := by
  simp [contractExtends, exceptionApplies]

example : contractExtends 12 15 false false false = true := by decide
example : contractExtends 12 15 false true false = false := by decide
example : contractExtends 15 15 false false false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省集体协商条例»
