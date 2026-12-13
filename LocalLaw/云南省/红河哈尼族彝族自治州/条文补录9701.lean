import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965af428887d5b
原文节选
第五十二条（节选）　拟提请自治州人民代表大会及其常务委员会会议审议通过的法规案，法制工作委员会或者民族外事侨务委员会可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
可选事项正反记录核对
-/
def check_9610556b394a_52 : Rule :=
  ⟨"拟提请自治州人民代表大会及其常务委员会会议审议通过的法规案，法制工作委员会或者民族外事侨务委员会", .choice, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_9610556b394a_52 (e : Evidence) :
    (review check_9610556b394a_52 e = present check_9610556b394a_52.mode ↔ eligible check_9610556b394a_52 e ∧
      e.confirms check_9610556b394a_52.conduct = .yes ∧ e.refutes check_9610556b394a_52.conduct = .no) ∧
    (review check_9610556b394a_52 e = absent check_9610556b394a_52.mode ↔ eligible check_9610556b394a_52 e ∧
      e.confirms check_9610556b394a_52.conduct = .no ∧ e.refutes check_9610556b394a_52.conduct = .yes) ∧
    (review check_9610556b394a_52 e = .conflict ↔ eligible check_9610556b394a_52 e ∧
      e.confirms check_9610556b394a_52.conduct = .yes ∧ e.refutes check_9610556b394a_52.conduct = .yes) :=
  outcomes check_9610556b394a_52 e
example : tests check_9610556b394a_52 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
