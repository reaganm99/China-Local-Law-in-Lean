import Std

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
按索引 2024-06-05 公布版本，2024-06-05 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«内蒙古自治区».«呼伦贝尔市».«草案征求意见»

/- 原文 · 第三十九条
第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其修改的说明向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«内蒙古自治区».«呼伦贝尔市».«草案征求意见»


/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
呼伦贝尔市人民代表大会 · 索引公布日 2024-06-05，施行日 2024-06-05
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
-/

namespace LocalLaw.«内蒙古自治区».«呼伦贝尔市».«呼伦贝尔市人民代表大会及其常务委员会立法条例».Extra51

/- 原文
第五十一条　市人民代表大会及其常务委员会通过的地方性法规的解释权属于常务委员会。
-/

/- 全文。市人大或其常委会通过的地方性法规解释权属于市人大常委会。 -/
def standingCommitteeInterpretation51 (localRegulation passedByCityCongress passedByStandingCommittee interpretingStandingCommittee : Bool) : Bool := localRegulation && (passedByCityCongress || passedByStandingCommittee) && interpretingStandingCommittee
theorem standingCommitteeInterpretation51Positive : standingCommitteeInterpretation51 true true false true = true := rfl
example : standingCommitteeInterpretation51 true true false true = true := rfl
example : standingCommitteeInterpretation51 true true false false = false := rfl

end LocalLaw.«内蒙古自治区».«呼伦贝尔市».«呼伦贝尔市人民代表大会及其常务委员会立法条例».Extra51
