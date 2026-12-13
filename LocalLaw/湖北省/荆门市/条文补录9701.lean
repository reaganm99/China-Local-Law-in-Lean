import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第四十五条（节选）　拟提请常务委员会会议表决的地方性法规案，常务委员会工作机构应当将地方性法规草案提前报送省人民代表大会常务委员会有关工作机构征求意见。
应为事项正反记录核对
-/
def check_fcaf3647d60e_45 : Rule :=
  ⟨"拟提请常务委员会会议表决的地方性法规案，常务委员会工作机构", .duty, "将地方性法规草案提前报送省人民代表大会常务委员会有关工作机构征求意见"⟩
theorem rule_fcaf3647d60e_45 (e : Evidence) :
    (review check_fcaf3647d60e_45 e = present check_fcaf3647d60e_45.mode ↔ eligible check_fcaf3647d60e_45 e ∧
      e.confirms check_fcaf3647d60e_45.conduct = .yes ∧ e.refutes check_fcaf3647d60e_45.conduct = .no) ∧
    (review check_fcaf3647d60e_45 e = absent check_fcaf3647d60e_45.mode ↔ eligible check_fcaf3647d60e_45 e ∧
      e.confirms check_fcaf3647d60e_45.conduct = .no ∧ e.refutes check_fcaf3647d60e_45.conduct = .yes) ∧
    (review check_fcaf3647d60e_45 e = .conflict ↔ eligible check_fcaf3647d60e_45 e ∧
      e.confirms check_fcaf3647d60e_45.conduct = .yes ∧ e.refutes check_fcaf3647d60e_45.conduct = .yes) :=
  outcomes check_fcaf3647d60e_45 e
example : tests check_fcaf3647d60e_45 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第五十八条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_fcaf3647d60e_58 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_fcaf3647d60e_58 (e : Evidence) :
    (review check_fcaf3647d60e_58 e = present check_fcaf3647d60e_58.mode ↔ eligible check_fcaf3647d60e_58 e ∧
      e.confirms check_fcaf3647d60e_58.conduct = .yes ∧ e.refutes check_fcaf3647d60e_58.conduct = .no) ∧
    (review check_fcaf3647d60e_58 e = absent check_fcaf3647d60e_58.mode ↔ eligible check_fcaf3647d60e_58 e ∧
      e.confirms check_fcaf3647d60e_58.conduct = .no ∧ e.refutes check_fcaf3647d60e_58.conduct = .yes) ∧
    (review check_fcaf3647d60e_58 e = .conflict ↔ eligible check_fcaf3647d60e_58 e ∧
      e.confirms check_fcaf3647d60e_58.conduct = .yes ∧ e.refutes check_fcaf3647d60e_58.conduct = .yes) :=
  outcomes check_fcaf3647d60e_58 e
example : tests check_fcaf3647d60e_58 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《荆门市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04767f18f352a
原文节选
第三十四条（节选）　在环境敏感区和大中型灌区内，县级以上水利湖泊、农业农村等部门应当建设生态缓冲带、生态沟渠、污水净化塘、地表径流集蓄池等设施，净化农田退水、鱼塘尾水和地表径流。
应为事项正反记录核对
-/
def check_ac4e1145cbad_34 : Rule :=
  ⟨"在环境敏感区和大中型灌区内，县级以上水利湖泊、农业农村等部门", .duty, "建设生态缓冲带、生态沟渠、污水净化塘、地表径流集蓄池等设施，净化农田退水、鱼塘尾水和地表径流"⟩
theorem rule_ac4e1145cbad_34 (e : Evidence) :
    (review check_ac4e1145cbad_34 e = present check_ac4e1145cbad_34.mode ↔ eligible check_ac4e1145cbad_34 e ∧
      e.confirms check_ac4e1145cbad_34.conduct = .yes ∧ e.refutes check_ac4e1145cbad_34.conduct = .no) ∧
    (review check_ac4e1145cbad_34 e = absent check_ac4e1145cbad_34.mode ↔ eligible check_ac4e1145cbad_34 e ∧
      e.confirms check_ac4e1145cbad_34.conduct = .no ∧ e.refutes check_ac4e1145cbad_34.conduct = .yes) ∧
    (review check_ac4e1145cbad_34 e = .conflict ↔ eligible check_ac4e1145cbad_34 e ∧
      e.confirms check_ac4e1145cbad_34.conduct = .yes ∧ e.refutes check_ac4e1145cbad_34.conduct = .yes) :=
  outcomes check_ac4e1145cbad_34 e
example : tests check_ac4e1145cbad_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
