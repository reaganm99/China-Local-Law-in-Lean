import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第四十六条（节选）　拟提请常务委员会会议表决的法规案，常务委员会工作机构应当将法规草案提前报送省人民代表大会常务委员会有关工作机构征求意见。
应为事项正反记录核对
-/
def check_8d26e9c8970b_46 : Rule :=
  ⟨"拟提请常务委员会会议表决的法规案，常务委员会工作机构", .duty, "将法规草案提前报送省人民代表大会常务委员会有关工作机构征求意见"⟩
theorem rule_8d26e9c8970b_46 (e : Evidence) :
    (review check_8d26e9c8970b_46 e = present check_8d26e9c8970b_46.mode ↔ eligible check_8d26e9c8970b_46 e ∧
      e.confirms check_8d26e9c8970b_46.conduct = .yes ∧ e.refutes check_8d26e9c8970b_46.conduct = .no) ∧
    (review check_8d26e9c8970b_46 e = absent check_8d26e9c8970b_46.mode ↔ eligible check_8d26e9c8970b_46 e ∧
      e.confirms check_8d26e9c8970b_46.conduct = .no ∧ e.refutes check_8d26e9c8970b_46.conduct = .yes) ∧
    (review check_8d26e9c8970b_46 e = .conflict ↔ eligible check_8d26e9c8970b_46 e ∧
      e.confirms check_8d26e9c8970b_46.conduct = .yes ∧ e.refutes check_8d26e9c8970b_46.conduct = .yes) :=
  outcomes check_8d26e9c8970b_46 e
example : tests check_8d26e9c8970b_46 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第五十八条（节选）　法规被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_8d26e9c8970b_58 : Rule :=
  ⟨"法规被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_8d26e9c8970b_58 (e : Evidence) :
    (review check_8d26e9c8970b_58 e = present check_8d26e9c8970b_58.mode ↔ eligible check_8d26e9c8970b_58 e ∧
      e.confirms check_8d26e9c8970b_58.conduct = .yes ∧ e.refutes check_8d26e9c8970b_58.conduct = .no) ∧
    (review check_8d26e9c8970b_58 e = absent check_8d26e9c8970b_58.mode ↔ eligible check_8d26e9c8970b_58 e ∧
      e.confirms check_8d26e9c8970b_58.conduct = .no ∧ e.refutes check_8d26e9c8970b_58.conduct = .yes) ∧
    (review check_8d26e9c8970b_58 e = .conflict ↔ eligible check_8d26e9c8970b_58 e ∧
      e.confirms check_8d26e9c8970b_58.conduct = .yes ∧ e.refutes check_8d26e9c8970b_58.conduct = .yes) :=
  outcomes check_8d26e9c8970b_58 e
example : tests check_8d26e9c8970b_58 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黄冈市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767e8c536da0
原文节选
第三条（节选）　既有住宅加装电梯工作应当坚持党建引领、政府引导，业主自愿、协商共治，规范实施、保障安全的原则。
应为事项正反记录核对
-/
def check_9b64ef0f7cd7_3 : Rule :=
  ⟨"既有住宅加装电梯工作", .duty, "坚持党建引领、政府引导，业主自愿、协商共治，规范实施、保障安全的原则"⟩
theorem rule_9b64ef0f7cd7_3 (e : Evidence) :
    (review check_9b64ef0f7cd7_3 e = present check_9b64ef0f7cd7_3.mode ↔ eligible check_9b64ef0f7cd7_3 e ∧
      e.confirms check_9b64ef0f7cd7_3.conduct = .yes ∧ e.refutes check_9b64ef0f7cd7_3.conduct = .no) ∧
    (review check_9b64ef0f7cd7_3 e = absent check_9b64ef0f7cd7_3.mode ↔ eligible check_9b64ef0f7cd7_3 e ∧
      e.confirms check_9b64ef0f7cd7_3.conduct = .no ∧ e.refutes check_9b64ef0f7cd7_3.conduct = .yes) ∧
    (review check_9b64ef0f7cd7_3 e = .conflict ↔ eligible check_9b64ef0f7cd7_3 e ∧
      e.confirms check_9b64ef0f7cd7_3.conduct = .yes ∧ e.refutes check_9b64ef0f7cd7_3.conduct = .yes) :=
  outcomes check_9b64ef0f7cd7_3 e
example : tests check_9b64ef0f7cd7_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
