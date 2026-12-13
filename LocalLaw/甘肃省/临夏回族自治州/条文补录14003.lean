import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第三十四条（节选）　犬只收容留检场所应当建立犬只领养制度，对收留的和按照弃养犬处理的犬只，允许单位和个人按照规定领养。
应为事项正反记录核对
-/
def check_3ff74e0b5e16_34 : Rule :=
  ⟨"犬只收容留检场所", .duty, "建立犬只领养制度，对收留的和按照弃养犬处理的犬只，允许单位和个人按照规定领养"⟩
theorem rule_3ff74e0b5e16_34 (e : Evidence) :
    (review check_3ff74e0b5e16_34 e = present check_3ff74e0b5e16_34.mode ↔ eligible check_3ff74e0b5e16_34 e ∧
      e.confirms check_3ff74e0b5e16_34.conduct = .yes ∧ e.refutes check_3ff74e0b5e16_34.conduct = .no) ∧
    (review check_3ff74e0b5e16_34 e = absent check_3ff74e0b5e16_34.mode ↔ eligible check_3ff74e0b5e16_34 e ∧
      e.confirms check_3ff74e0b5e16_34.conduct = .no ∧ e.refutes check_3ff74e0b5e16_34.conduct = .yes) ∧
    (review check_3ff74e0b5e16_34 e = .conflict ↔ eligible check_3ff74e0b5e16_34 e ∧
      e.confirms check_3ff74e0b5e16_34.conduct = .yes ∧ e.refutes check_3ff74e0b5e16_34.conduct = .yes) :=
  outcomes check_3ff74e0b5e16_34 e
example : tests check_3ff74e0b5e16_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
