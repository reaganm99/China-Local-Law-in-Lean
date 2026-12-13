import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文节选
第五十条（节选）　住宅物业交付后，业主、物业使用人应当按照权属登记用途使用物业。
应为事项正反记录核对
-/
def check_a557d4ea7abe_50 : Rule :=
  ⟨"住宅物业交付后，业主、物业使用人", .duty, "按照权属登记用途使用物业"⟩
theorem rule_a557d4ea7abe_50 (e : Evidence) :
    (review check_a557d4ea7abe_50 e = present check_a557d4ea7abe_50.mode ↔ eligible check_a557d4ea7abe_50 e ∧
      e.confirms check_a557d4ea7abe_50.conduct = .yes ∧ e.refutes check_a557d4ea7abe_50.conduct = .no) ∧
    (review check_a557d4ea7abe_50 e = absent check_a557d4ea7abe_50.mode ↔ eligible check_a557d4ea7abe_50 e ∧
      e.confirms check_a557d4ea7abe_50.conduct = .no ∧ e.refutes check_a557d4ea7abe_50.conduct = .yes) ∧
    (review check_a557d4ea7abe_50 e = .conflict ↔ eligible check_a557d4ea7abe_50 e ∧
      e.confirms check_a557d4ea7abe_50.conduct = .yes ∧ e.refutes check_a557d4ea7abe_50.conduct = .yes) :=
  outcomes check_a557d4ea7abe_50 e
example : tests check_a557d4ea7abe_50 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第五十二条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_66c67b599b06_52 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_66c67b599b06_52 (e : Evidence) :
    (review check_66c67b599b06_52 e = present check_66c67b599b06_52.mode ↔ eligible check_66c67b599b06_52 e ∧
      e.confirms check_66c67b599b06_52.conduct = .yes ∧ e.refutes check_66c67b599b06_52.conduct = .no) ∧
    (review check_66c67b599b06_52 e = absent check_66c67b599b06_52.mode ↔ eligible check_66c67b599b06_52 e ∧
      e.confirms check_66c67b599b06_52.conduct = .no ∧ e.refutes check_66c67b599b06_52.conduct = .yes) ∧
    (review check_66c67b599b06_52 e = .conflict ↔ eligible check_66c67b599b06_52 e ∧
      e.confirms check_66c67b599b06_52.conduct = .yes ∧ e.refutes check_66c67b599b06_52.conduct = .yes) :=
  outcomes check_66c67b599b06_52 e
example : tests check_66c67b599b06_52 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
