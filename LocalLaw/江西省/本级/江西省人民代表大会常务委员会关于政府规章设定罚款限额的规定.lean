import Std

/- 《江西省人民代表大会常务委员会关于政府规章设定罚款限额的规定》
江西省人民代表大会常务委员会 · 索引公布日 2023-09-27，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0e45163ae4
-/

namespace LocalLaw.«江西省».«本级».«江西省人民代表大会常务委员会关于政府规章设定罚款限额的规定»

/- 原文
第二条　江西省人民政府和设区的市人民政府制定规章（以下简称政府规章）可以在法律、行政法规或者地方性法规规定的给予行政处罚的行为、种类和幅度的范围内作出具体规定；尚未制定法律、行政法规或者地方性法规的，政府规章对违反行政管理秩序的行为，可以设定警告、通报批评或者一定数额罚款的行政处罚。
-/

/- 政府规章设定行政处罚。已有上位规范时具体规定须同时符合行为、种类及幅度范围；尚无上位规范时仅模型列举的三类处罚适用，罚款须设定一定数额。 -/
inductive Article2Penalty where
  | warning | publicCriticism | fine | other

def article2Permitted (hasBasis behaviorInScope kindInScope amountInScope
    violatesAdministrativeOrder specifiedFineAmount : Bool)
    (penalty : Article2Penalty) : Bool :=
  if hasBasis then behaviorInScope && kindInScope && amountInScope
  else violatesAdministrativeOrder &&
    (match penalty with
    | .warning | .publicCriticism => true
    | .fine => specifiedFineAmount
    | .other => false)

theorem out_of_range_with_basis (behavior kind violation amount : Bool)
    (penalty : Article2Penalty) :
    article2Permitted true behavior kind false violation amount penalty = false := by
  simp [article2Permitted]

example : article2Permitted false false false false true true .fine = true := by decide
example : article2Permitted false false false false true false .fine = false := by decide

/- 原文
第四条　设定罚款应当依据过罚相当原则，在罚款限额内，根据违反行政管理秩序行为的事实、性质、情节以及社会危害程度，对公民、法人和其他组织违反行政管理秩序的行为设定不同幅度的罚款。
-/

/- 设定罚款时的限额及考量。以给定适用限额检查幅度上界，并将过罚相当、按具体因素区分幅度及四项因素是否考虑作为独立输入。 -/
def article4RangePasses (upper limit : Nat)
    (proportionate differentiated facts nature circumstances harm : Bool) : Bool :=
  decide (upper ≤ limit) && proportionate && differentiated &&
    facts && nature && circumstances && harm

theorem upper_bound_over_limit {upper limit : Nat} (over : limit < upper)
    (proportionate differentiated facts nature circumstances harm : Bool) :
    article4RangePasses upper limit proportionate differentiated facts nature
      circumstances harm = false := by
  simp [article4RangePasses, Nat.not_le.mpr over]

example : article4RangePasses 100 100 true true true true true true = true := by decide
example : article4RangePasses 100 100 true true true true true false = false := by decide
example : article4RangePasses 101 100 true true true true true true = false := by decide

end LocalLaw.«江西省».«本级».«江西省人民代表大会常务委员会关于政府规章设定罚款限额的规定»
