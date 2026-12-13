import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第八条（节选）　自治州人民代表大会常务委员会在人民代表大会会议举行的一个月前，应当将开会日期和建议会议讨论的主要事项通知代表。
应为事项正反记录核对
-/
def check_e565cc57b887_8 : Rule :=
  ⟨"自治州人民代表大会常务委员会在人民代表大会会议举行的一个月前，", .duty, "将开会日期和建议会议讨论的主要事项通知代表"⟩
theorem rule_e565cc57b887_8 (e : Evidence) :
    (review check_e565cc57b887_8 e = present check_e565cc57b887_8.mode ↔ eligible check_e565cc57b887_8 e ∧
      e.confirms check_e565cc57b887_8.conduct = .yes ∧ e.refutes check_e565cc57b887_8.conduct = .no) ∧
    (review check_e565cc57b887_8 e = absent check_e565cc57b887_8.mode ↔ eligible check_e565cc57b887_8 e ∧
      e.confirms check_e565cc57b887_8.conduct = .no ∧ e.refutes check_e565cc57b887_8.conduct = .yes) ∧
    (review check_e565cc57b887_8 e = .conflict ↔ eligible check_e565cc57b887_8 e ∧
      e.confirms check_e565cc57b887_8.conduct = .yes ∧ e.refutes check_e565cc57b887_8.conduct = .yes) :=
  outcomes check_e565cc57b887_8 e
example : tests check_e565cc57b887_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
