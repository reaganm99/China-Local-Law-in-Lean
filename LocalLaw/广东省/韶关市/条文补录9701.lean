import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《韶关市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b
原文节选
第十一条（节选）　燃气管道及设施建设、维修、更新或者改造的施工单位应当具备相应资质。
应为事项正反记录核对
-/
def check_696130ab9e2d_11 : Rule :=
  ⟨"燃气管道及设施建设、维修、更新或者改造的施工单位", .duty, "具备相应资质"⟩
theorem rule_696130ab9e2d_11 (e : Evidence) :
    (review check_696130ab9e2d_11 e = present check_696130ab9e2d_11.mode ↔ eligible check_696130ab9e2d_11 e ∧
      e.confirms check_696130ab9e2d_11.conduct = .yes ∧ e.refutes check_696130ab9e2d_11.conduct = .no) ∧
    (review check_696130ab9e2d_11 e = absent check_696130ab9e2d_11.mode ↔ eligible check_696130ab9e2d_11 e ∧
      e.confirms check_696130ab9e2d_11.conduct = .no ∧ e.refutes check_696130ab9e2d_11.conduct = .yes) ∧
    (review check_696130ab9e2d_11 e = .conflict ↔ eligible check_696130ab9e2d_11 e ∧
      e.confirms check_696130ab9e2d_11.conduct = .yes ∧ e.refutes check_696130ab9e2d_11.conduct = .yes) :=
  outcomes check_696130ab9e2d_11 e
example : tests check_696130ab9e2d_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
