import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《北海市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde4baef3110c
原文节选
第十六条（节选）　检测不合格的，应当要求食品经营者立即停止销售，并向市场监督管理部门报告。
应为事项正反记录核对
-/
def check_1ceda34ac6d6_16 : Rule :=
  ⟨"检测不合格的，", .duty, "要求食品经营者立即停止销售，并向市场监督管理部门报告"⟩
theorem rule_1ceda34ac6d6_16 (e : Evidence) :
    (review check_1ceda34ac6d6_16 e = present check_1ceda34ac6d6_16.mode ↔ eligible check_1ceda34ac6d6_16 e ∧
      e.confirms check_1ceda34ac6d6_16.conduct = .yes ∧ e.refutes check_1ceda34ac6d6_16.conduct = .no) ∧
    (review check_1ceda34ac6d6_16 e = absent check_1ceda34ac6d6_16.mode ↔ eligible check_1ceda34ac6d6_16 e ∧
      e.confirms check_1ceda34ac6d6_16.conduct = .no ∧ e.refutes check_1ceda34ac6d6_16.conduct = .yes) ∧
    (review check_1ceda34ac6d6_16 e = .conflict ↔ eligible check_1ceda34ac6d6_16 e ∧
      e.confirms check_1ceda34ac6d6_16.conduct = .yes ∧ e.refutes check_1ceda34ac6d6_16.conduct = .yes) :=
  outcomes check_1ceda34ac6d6_16 e
example : tests check_1ceda34ac6d6_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北海市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20
原文节选
第九条（节选）　市有关部门应当加强对重要海岸线绿地、公园绿地等重点绿地的建设和管理，严格保护。
应为事项正反记录核对
-/
def check_5beb8b9688e2_9 : Rule :=
  ⟨"市有关部门", .duty, "加强对重要海岸线绿地、公园绿地等重点绿地的建设和管理，严格保护"⟩
theorem rule_5beb8b9688e2_9 (e : Evidence) :
    (review check_5beb8b9688e2_9 e = present check_5beb8b9688e2_9.mode ↔ eligible check_5beb8b9688e2_9 e ∧
      e.confirms check_5beb8b9688e2_9.conduct = .yes ∧ e.refutes check_5beb8b9688e2_9.conduct = .no) ∧
    (review check_5beb8b9688e2_9 e = absent check_5beb8b9688e2_9.mode ↔ eligible check_5beb8b9688e2_9 e ∧
      e.confirms check_5beb8b9688e2_9.conduct = .no ∧ e.refutes check_5beb8b9688e2_9.conduct = .yes) ∧
    (review check_5beb8b9688e2_9 e = .conflict ↔ eligible check_5beb8b9688e2_9 e ∧
      e.confirms check_5beb8b9688e2_9.conduct = .yes ∧ e.refutes check_5beb8b9688e2_9.conduct = .yes) :=
  outcomes check_5beb8b9688e2_9 e
example : tests check_5beb8b9688e2_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
