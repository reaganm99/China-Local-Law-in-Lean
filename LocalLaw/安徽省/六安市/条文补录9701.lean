import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《六安市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831c043f7f6f15
原文节选
第二十七条（节选）　国家机关、企业事业单位和社会组织，应当利用革命遗址遗迹开展爱国主义和革命传统教育。
应为事项正反记录核对
-/
def check_11cf1ac2f1c6_27 : Rule :=
  ⟨"国家机关、企业事业单位和社会组织，", .duty, "利用革命遗址遗迹开展爱国主义和革命传统教育"⟩
theorem rule_11cf1ac2f1c6_27 (e : Evidence) :
    (review check_11cf1ac2f1c6_27 e = present check_11cf1ac2f1c6_27.mode ↔ eligible check_11cf1ac2f1c6_27 e ∧
      e.confirms check_11cf1ac2f1c6_27.conduct = .yes ∧ e.refutes check_11cf1ac2f1c6_27.conduct = .no) ∧
    (review check_11cf1ac2f1c6_27 e = absent check_11cf1ac2f1c6_27.mode ↔ eligible check_11cf1ac2f1c6_27 e ∧
      e.confirms check_11cf1ac2f1c6_27.conduct = .no ∧ e.refutes check_11cf1ac2f1c6_27.conduct = .yes) ∧
    (review check_11cf1ac2f1c6_27 e = .conflict ↔ eligible check_11cf1ac2f1c6_27 e ∧
      e.confirms check_11cf1ac2f1c6_27.conduct = .yes ∧ e.refutes check_11cf1ac2f1c6_27.conduct = .yes) :=
  outcomes check_11cf1ac2f1c6_27 e
example : tests check_11cf1ac2f1c6_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
