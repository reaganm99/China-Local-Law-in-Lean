import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《黔西南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f7e66e060dd
原文节选
第十二条（节选）　列入自治州人民代表大会会议议程的自治条例、单行条例、地方性法规案，有关专门委员会应当进行审议，向主席团提出审议意见，并印发会议。
应为事项正反记录核对
-/
def check_236d998a8ac7_12 : Rule :=
  ⟨"列入自治州人民代表大会会议议程的自治条例、单行条例、地方性法规案，有关专门委员会", .duty, "进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_236d998a8ac7_12 (e : Evidence) :
    (review check_236d998a8ac7_12 e = present check_236d998a8ac7_12.mode ↔ eligible check_236d998a8ac7_12 e ∧
      e.confirms check_236d998a8ac7_12.conduct = .yes ∧ e.refutes check_236d998a8ac7_12.conduct = .no) ∧
    (review check_236d998a8ac7_12 e = absent check_236d998a8ac7_12.mode ↔ eligible check_236d998a8ac7_12 e ∧
      e.confirms check_236d998a8ac7_12.conduct = .no ∧ e.refutes check_236d998a8ac7_12.conduct = .yes) ∧
    (review check_236d998a8ac7_12 e = .conflict ↔ eligible check_236d998a8ac7_12 e ∧
      e.confirms check_236d998a8ac7_12.conduct = .yes ∧ e.refutes check_236d998a8ac7_12.conduct = .yes) :=
  outcomes check_236d998a8ac7_12 e
example : tests check_236d998a8ac7_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黔西南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f7e66e060dd
原文节选
第四十五条（节选）　自治州人民代表大会及其常务委员会制定的自治条例、单行条例、地方性法规，自治州人民政府、自治州人民代表大会各专门委员会可以向常务委员会提出法规解释要求或者提出相关法规案。
可选事项正反记录核对
-/
def check_236d998a8ac7_45 : Rule :=
  ⟨"自治州人民代表大会及其常务委员会制定的自治条例、单行条例、地方性法规，自治州人民政府、自治州人民代表大会各专门委员会", .choice, "向常务委员会提出法规解释要求或者提出相关法规案"⟩
theorem rule_236d998a8ac7_45 (e : Evidence) :
    (review check_236d998a8ac7_45 e = present check_236d998a8ac7_45.mode ↔ eligible check_236d998a8ac7_45 e ∧
      e.confirms check_236d998a8ac7_45.conduct = .yes ∧ e.refutes check_236d998a8ac7_45.conduct = .no) ∧
    (review check_236d998a8ac7_45 e = absent check_236d998a8ac7_45.mode ↔ eligible check_236d998a8ac7_45 e ∧
      e.confirms check_236d998a8ac7_45.conduct = .no ∧ e.refutes check_236d998a8ac7_45.conduct = .yes) ∧
    (review check_236d998a8ac7_45 e = .conflict ↔ eligible check_236d998a8ac7_45 e ∧
      e.confirms check_236d998a8ac7_45.conduct = .yes ∧ e.refutes check_236d998a8ac7_45.conduct = .yes) :=
  outcomes check_236d998a8ac7_45 e
example : tests check_236d998a8ac7_45 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
