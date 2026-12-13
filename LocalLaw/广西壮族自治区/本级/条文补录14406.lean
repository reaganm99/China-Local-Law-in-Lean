import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第五十一条（节选）　片区管理机构应当与相关中央驻桂单位建立联动执法和协调机制。
应为事项正反记录核对
-/
def check_c0adb6b0108b_51 : Rule :=
  ⟨"片区管理机构", .duty, "与相关中央驻桂单位建立联动执法和协调机制"⟩
theorem rule_c0adb6b0108b_51 (e : Evidence) :
    (review check_c0adb6b0108b_51 e = present check_c0adb6b0108b_51.mode ↔ eligible check_c0adb6b0108b_51 e ∧
      e.confirms check_c0adb6b0108b_51.conduct = .yes ∧ e.refutes check_c0adb6b0108b_51.conduct = .no) ∧
    (review check_c0adb6b0108b_51 e = absent check_c0adb6b0108b_51.mode ↔ eligible check_c0adb6b0108b_51 e ∧
      e.confirms check_c0adb6b0108b_51.conduct = .no ∧ e.refutes check_c0adb6b0108b_51.conduct = .yes) ∧
    (review check_c0adb6b0108b_51 e = .conflict ↔ eligible check_c0adb6b0108b_51 e ∧
      e.confirms check_c0adb6b0108b_51.conduct = .yes ∧ e.refutes check_c0adb6b0108b_51.conduct = .yes) :=
  outcomes check_c0adb6b0108b_51 e
example : tests check_c0adb6b0108b_51 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
