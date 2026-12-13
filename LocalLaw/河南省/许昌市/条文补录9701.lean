import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第三十八条（节选）　被监督检查的单位和人员应当予以配合。
应为事项正反记录核对
-/
def check_751fefcb07a5_38 : Rule :=
  ⟨"被监督检查的单位和人员", .duty, "予以配合"⟩
theorem rule_751fefcb07a5_38 (e : Evidence) :
    (review check_751fefcb07a5_38 e = present check_751fefcb07a5_38.mode ↔ eligible check_751fefcb07a5_38 e ∧
      e.confirms check_751fefcb07a5_38.conduct = .yes ∧ e.refutes check_751fefcb07a5_38.conduct = .no) ∧
    (review check_751fefcb07a5_38 e = absent check_751fefcb07a5_38.mode ↔ eligible check_751fefcb07a5_38 e ∧
      e.confirms check_751fefcb07a5_38.conduct = .no ∧ e.refutes check_751fefcb07a5_38.conduct = .yes) ∧
    (review check_751fefcb07a5_38 e = .conflict ↔ eligible check_751fefcb07a5_38 e ∧
      e.confirms check_751fefcb07a5_38.conduct = .yes ∧ e.refutes check_751fefcb07a5_38.conduct = .yes) :=
  outcomes check_751fefcb07a5_38 e
example : tests check_751fefcb07a5_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《许昌市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f5a688d470c
原文节选
第二十五条（节选）　市、贾鲁河流域县级人民政府应当结合城乡融合共同富裕先行试验区建设，推动节水型农业和高效生态农业的融合发展，积极推广节水灌溉技术，降低农业生产耗水量，提高农田灌溉用水效率。
应为事项正反记录核对
-/
def check_603d82e533de_25 : Rule :=
  ⟨"市、贾鲁河流域县级人民政府", .duty, "结合城乡融合共同富裕先行试验区建设，推动节水型农业和高效生态农业的融合发展，积极推广节水灌溉技术，降低农业生产耗水量，提高农田灌溉用水效率"⟩
theorem rule_603d82e533de_25 (e : Evidence) :
    (review check_603d82e533de_25 e = present check_603d82e533de_25.mode ↔ eligible check_603d82e533de_25 e ∧
      e.confirms check_603d82e533de_25.conduct = .yes ∧ e.refutes check_603d82e533de_25.conduct = .no) ∧
    (review check_603d82e533de_25 e = absent check_603d82e533de_25.mode ↔ eligible check_603d82e533de_25 e ∧
      e.confirms check_603d82e533de_25.conduct = .no ∧ e.refutes check_603d82e533de_25.conduct = .yes) ∧
    (review check_603d82e533de_25 e = .conflict ↔ eligible check_603d82e533de_25 e ∧
      e.confirms check_603d82e533de_25.conduct = .yes ∧ e.refutes check_603d82e533de_25.conduct = .yes) :=
  outcomes check_603d82e533de_25 e
example : tests check_603d82e533de_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文节选
第二十六条（节选）　热经营企业应当于每年集中供热期结束后二个月内结清减收或者免收的热费。
应为事项正反记录核对
-/
def check_c1de39ad20a4_26 : Rule :=
  ⟨"热经营企业", .duty, "于每年集中供热期结束后二个月内结清减收或者免收的热费"⟩
theorem rule_c1de39ad20a4_26 (e : Evidence) :
    (review check_c1de39ad20a4_26 e = present check_c1de39ad20a4_26.mode ↔ eligible check_c1de39ad20a4_26 e ∧
      e.confirms check_c1de39ad20a4_26.conduct = .yes ∧ e.refutes check_c1de39ad20a4_26.conduct = .no) ∧
    (review check_c1de39ad20a4_26 e = absent check_c1de39ad20a4_26.mode ↔ eligible check_c1de39ad20a4_26 e ∧
      e.confirms check_c1de39ad20a4_26.conduct = .no ∧ e.refutes check_c1de39ad20a4_26.conduct = .yes) ∧
    (review check_c1de39ad20a4_26 e = .conflict ↔ eligible check_c1de39ad20a4_26 e ∧
      e.confirms check_c1de39ad20a4_26.conduct = .yes ∧ e.refutes check_c1de39ad20a4_26.conduct = .yes) :=
  outcomes check_c1de39ad20a4_26 e
example : tests check_c1de39ad20a4_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
