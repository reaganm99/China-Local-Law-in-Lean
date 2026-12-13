import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第四十五条（节选）　受灾地区县级以上人民政府应当在确保安全的前提下，采取就地安置与异地安置、政府安置与自行安置相结合的方式，对受灾人员进行过渡性安置。
应为事项正反记录核对
-/
def check_719fa6e5c2d3_45 : Rule :=
  ⟨"受灾地区县级以上人民政府", .duty, "在确保安全的前提下，采取就地安置与异地安置、政府安置与自行安置相结合的方式，对受灾人员进行过渡性安置"⟩
theorem rule_719fa6e5c2d3_45 (e : Evidence) :
    (review check_719fa6e5c2d3_45 e = present check_719fa6e5c2d3_45.mode ↔ eligible check_719fa6e5c2d3_45 e ∧
      e.confirms check_719fa6e5c2d3_45.conduct = .yes ∧ e.refutes check_719fa6e5c2d3_45.conduct = .no) ∧
    (review check_719fa6e5c2d3_45 e = absent check_719fa6e5c2d3_45.mode ↔ eligible check_719fa6e5c2d3_45 e ∧
      e.confirms check_719fa6e5c2d3_45.conduct = .no ∧ e.refutes check_719fa6e5c2d3_45.conduct = .yes) ∧
    (review check_719fa6e5c2d3_45 e = .conflict ↔ eligible check_719fa6e5c2d3_45 e ∧
      e.confirms check_719fa6e5c2d3_45.conduct = .yes ∧ e.refutes check_719fa6e5c2d3_45.conduct = .yes) :=
  outcomes check_719fa6e5c2d3_45 e
example : tests check_719fa6e5c2d3_45 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
