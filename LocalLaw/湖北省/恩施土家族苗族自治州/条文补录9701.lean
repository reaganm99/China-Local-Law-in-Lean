import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《恩施土家族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d
原文节选
第十七条（节选）　立法项目应当在法规立项、起草、提出法规案以及审议、提请表决等环节开展论证评估，保证立法质量。
应为事项正反记录核对
-/
def check_e974b325f56d_17 : Rule :=
  ⟨"立法项目", .duty, "在法规立项、起草、提出法规案以及审议、提请表决等环节开展论证评估，保证立法质量"⟩
theorem rule_e974b325f56d_17 (e : Evidence) :
    (review check_e974b325f56d_17 e = present check_e974b325f56d_17.mode ↔ eligible check_e974b325f56d_17 e ∧
      e.confirms check_e974b325f56d_17.conduct = .yes ∧ e.refutes check_e974b325f56d_17.conduct = .no) ∧
    (review check_e974b325f56d_17 e = absent check_e974b325f56d_17.mode ↔ eligible check_e974b325f56d_17 e ∧
      e.confirms check_e974b325f56d_17.conduct = .no ∧ e.refutes check_e974b325f56d_17.conduct = .yes) ∧
    (review check_e974b325f56d_17 e = .conflict ↔ eligible check_e974b325f56d_17 e ∧
      e.confirms check_e974b325f56d_17.conduct = .yes ∧ e.refutes check_e974b325f56d_17.conduct = .yes) :=
  outcomes check_e974b325f56d_17 e
example : tests check_e974b325f56d_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《恩施土家族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d
原文节选
第六十条（节选）　法规被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_e974b325f56d_60 : Rule :=
  ⟨"法规被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_e974b325f56d_60 (e : Evidence) :
    (review check_e974b325f56d_60 e = present check_e974b325f56d_60.mode ↔ eligible check_e974b325f56d_60 e ∧
      e.confirms check_e974b325f56d_60.conduct = .yes ∧ e.refutes check_e974b325f56d_60.conduct = .no) ∧
    (review check_e974b325f56d_60 e = absent check_e974b325f56d_60.mode ↔ eligible check_e974b325f56d_60 e ∧
      e.confirms check_e974b325f56d_60.conduct = .no ∧ e.refutes check_e974b325f56d_60.conduct = .yes) ∧
    (review check_e974b325f56d_60 e = .conflict ↔ eligible check_e974b325f56d_60 e ∧
      e.confirms check_e974b325f56d_60.conduct = .yes ∧ e.refutes check_e974b325f56d_60.conduct = .yes) :=
  outcomes check_e974b325f56d_60 e
example : tests check_e974b325f56d_60 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
