import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《迪庆藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966165505a18c9
原文节选
第四十二条（节选）　拟提请常务委员会会议审议通过的地方性法规案，法制委员会、社会建设和法制工作委员会可以对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
可选事项正反记录核对
-/
def check_301026d082de_42 : Rule :=
  ⟨"拟提请常务委员会会议审议通过的地方性法规案，法制委员会、社会建设和法制工作委员会", .choice, "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_301026d082de_42 (e : Evidence) :
    (review check_301026d082de_42 e = present check_301026d082de_42.mode ↔ eligible check_301026d082de_42 e ∧
      e.confirms check_301026d082de_42.conduct = .yes ∧ e.refutes check_301026d082de_42.conduct = .no) ∧
    (review check_301026d082de_42 e = absent check_301026d082de_42.mode ↔ eligible check_301026d082de_42 e ∧
      e.confirms check_301026d082de_42.conduct = .no ∧ e.refutes check_301026d082de_42.conduct = .yes) ∧
    (review check_301026d082de_42 e = .conflict ↔ eligible check_301026d082de_42 e ∧
      e.confirms check_301026d082de_42.conduct = .yes ∧ e.refutes check_301026d082de_42.conduct = .yes) :=
  outcomes check_301026d082de_42 e
example : tests check_301026d082de_42 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
