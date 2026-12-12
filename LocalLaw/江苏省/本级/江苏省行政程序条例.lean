import Std

/- 《江苏省行政程序条例》
江苏省人民代表大会常务委员会 · 索引公布日 2022-07-29，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
-/

namespace LocalLaw.«江苏省».«本级».«江苏省行政程序条例»

/- 原文
第十九条　当事人、利害关系人可以委托一至二名代理人参与行政程序；法律、法规、规章明确规定当事人、利害关系人必须亲自参与行政程序的，应当亲自参与。
无民事行为能力或者限制民事行为能力的公民参与行政程序，参照《中华人民共和国民事诉讼法》等相关规定执行。
当事人、利害关系人人数众多的，可以委托共同代理人，也可以推选二至五名代表人参与行政程序。
代表人的选定、增减、更换，应当以书面形式告知行政机关。
-/

/- 当事人和利害关系人的委托代理与推选代表。委托一至二名代理人且无法定亲自参加要求。人数众多时，可推选二至五名代表人。 -/
def Art19OrdinaryAgency (mustAttend : Bool) (agents : Nat) : Prop :=
  mustAttend = false ∧ 1 ≤ agents ∧ agents ≤ 2

def Art19ElectedRepresentatives (numerous : Bool) (representatives : Nat) : Prop :=
  numerous = true ∧ 2 ≤ representatives ∧ representatives ≤ 5

theorem art19_mandatory_presence_precludes_representation (agents : Nat) :
    ¬ Art19OrdinaryAgency true agents :=
  fun h => Bool.noConfusion h.1

example : Art19OrdinaryAgency false 2 ∧ Art19ElectedRepresentatives true 5 := by
  unfold Art19OrdinaryAgency Art19ElectedRepresentatives
  decide

example : ¬ Art19OrdinaryAgency false 3 ∧ ¬ Art19ElectedRepresentatives true 6 := by
  unfold Art19OrdinaryAgency Art19ElectedRepresentatives
  decide

/- 原文
第四十八条　对事实清楚、证据确凿、依据充分，当事人对权利义务关系没有异议的，行政机关可以采用简易程序作出行政决定。
行政机关采用简易程序作出行政决定，可以口头告知当事人行政决定的事实、依据和理由，当场听取当事人的陈述与申辩，并可以当场采用格式化的方式作出。
-/

/- 简易程序作出行政决定的适用条件。事实清楚、证据确凿、依据充分且当事人对权利义务关系没有异议时，可以采用简易程序。 -/
def Art48SimplifiedDecision (clearFacts conclusiveEvidence sufficientBasis noObjection : Bool) : Prop :=
  clearFacts = true ∧ conclusiveEvidence = true ∧ sufficientBasis = true ∧ noObjection = true

theorem art48_objection_bars_simplified_procedure (facts evidence basis : Bool) :
    ¬ Art48SimplifiedDecision facts evidence basis false :=
  fun h => Bool.noConfusion h.2.2.2

example : Art48SimplifiedDecision true true true true := by
  unfold Art48SimplifiedDecision
  decide

example : ¬ Art48SimplifiedDecision true false true true := by
  unfold Art48SimplifiedDecision
  decide

end LocalLaw.«江苏省».«本级».«江苏省行政程序条例»
