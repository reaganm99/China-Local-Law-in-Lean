import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《岳阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de49f3bed10d5
原文节选
第三条（节选）　居家养老服务应当以居家老年人的服务需求为导向，坚持政府主导、家庭尽责、社会参与、保障基本、便利可及的原则。
应为事项正反记录核对
-/
def check_aa3aadd37932_3 : Rule :=
  ⟨"居家养老服务", .duty, "以居家老年人的服务需求为导向，坚持政府主导、家庭尽责、社会参与、保障基本、便利可及的原则"⟩
theorem rule_aa3aadd37932_3 (e : Evidence) :
    (review check_aa3aadd37932_3 e = present check_aa3aadd37932_3.mode ↔ eligible check_aa3aadd37932_3 e ∧
      e.confirms check_aa3aadd37932_3.conduct = .yes ∧ e.refutes check_aa3aadd37932_3.conduct = .no) ∧
    (review check_aa3aadd37932_3 e = absent check_aa3aadd37932_3.mode ↔ eligible check_aa3aadd37932_3 e ∧
      e.confirms check_aa3aadd37932_3.conduct = .no ∧ e.refutes check_aa3aadd37932_3.conduct = .yes) ∧
    (review check_aa3aadd37932_3 e = .conflict ↔ eligible check_aa3aadd37932_3 e ∧
      e.confirms check_aa3aadd37932_3.conduct = .yes ∧ e.refutes check_aa3aadd37932_3.conduct = .yes) :=
  outcomes check_aa3aadd37932_3 e
example : tests check_aa3aadd37932_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文节选
第三条（节选）　文明行为促进工作应当构建党委统一领导、政府组织实施、部门各负其责、社会协同推进、公民共同参与的共建共治共享工作格局。
应为事项正反记录核对
-/
def check_b11a3c6d4e53_3 : Rule :=
  ⟨"文明行为促进工作", .duty, "构建党委统一领导、政府组织实施、部门各负其责、社会协同推进、公民共同参与的共建共治共享工作格局"⟩
theorem rule_b11a3c6d4e53_3 (e : Evidence) :
    (review check_b11a3c6d4e53_3 e = present check_b11a3c6d4e53_3.mode ↔ eligible check_b11a3c6d4e53_3 e ∧
      e.confirms check_b11a3c6d4e53_3.conduct = .yes ∧ e.refutes check_b11a3c6d4e53_3.conduct = .no) ∧
    (review check_b11a3c6d4e53_3 e = absent check_b11a3c6d4e53_3.mode ↔ eligible check_b11a3c6d4e53_3 e ∧
      e.confirms check_b11a3c6d4e53_3.conduct = .no ∧ e.refutes check_b11a3c6d4e53_3.conduct = .yes) ∧
    (review check_b11a3c6d4e53_3 e = .conflict ↔ eligible check_b11a3c6d4e53_3 e ∧
      e.confirms check_b11a3c6d4e53_3.conduct = .yes ∧ e.refutes check_b11a3c6d4e53_3.conduct = .yes) :=
  outcomes check_b11a3c6d4e53_3 e
example : tests check_b11a3c6d4e53_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
