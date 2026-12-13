import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第六条（节选）　自治州立法应当坚持党委领导、人大主导、政府依托、各方参与的立法工作格局。
应为事项正反记录核对
-/
def check_f8464127ec6a_6 : Rule :=
  ⟨"自治州立法", .duty, "坚持党委领导、人大主导、政府依托、各方参与的立法工作格局"⟩
theorem rule_f8464127ec6a_6 (e : Evidence) :
    (review check_f8464127ec6a_6 e = present check_f8464127ec6a_6.mode ↔ eligible check_f8464127ec6a_6 e ∧
      e.confirms check_f8464127ec6a_6.conduct = .yes ∧ e.refutes check_f8464127ec6a_6.conduct = .no) ∧
    (review check_f8464127ec6a_6 e = absent check_f8464127ec6a_6.mode ↔ eligible check_f8464127ec6a_6 e ∧
      e.confirms check_f8464127ec6a_6.conduct = .no ∧ e.refutes check_f8464127ec6a_6.conduct = .yes) ∧
    (review check_f8464127ec6a_6 e = .conflict ↔ eligible check_f8464127ec6a_6 e ∧
      e.confirms check_f8464127ec6a_6.conduct = .yes ∧ e.refutes check_f8464127ec6a_6.conduct = .yes) :=
  outcomes check_f8464127ec6a_6 e
example : tests check_f8464127ec6a_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第五十条（节选）　自治州人民代表大会认为必要时，可以组织关于特定问题的调查委员会。
可选事项正反记录核对
-/
def check_073362df1073_50 : Rule :=
  ⟨"自治州人民代表大会认为必要时，", .choice, "组织关于特定问题的调查委员会"⟩
theorem rule_073362df1073_50 (e : Evidence) :
    (review check_073362df1073_50 e = present check_073362df1073_50.mode ↔ eligible check_073362df1073_50 e ∧
      e.confirms check_073362df1073_50.conduct = .yes ∧ e.refutes check_073362df1073_50.conduct = .no) ∧
    (review check_073362df1073_50 e = absent check_073362df1073_50.mode ↔ eligible check_073362df1073_50 e ∧
      e.confirms check_073362df1073_50.conduct = .no ∧ e.refutes check_073362df1073_50.conduct = .yes) ∧
    (review check_073362df1073_50 e = .conflict ↔ eligible check_073362df1073_50 e ∧
      e.confirms check_073362df1073_50.conduct = .yes ∧ e.refutes check_073362df1073_50.conduct = .yes) :=
  outcomes check_073362df1073_50 e
example : tests check_073362df1073_50 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
