import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《衡阳市南岳区综合管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186715f81414dc6
原文节选
第三条（节选）　南岳区综合管理应当坚持以人为本、优化管理、统筹协调、公众参与的原则。
应为事项正反记录核对
-/
def check_9713ae27cae4_3 : Rule :=
  ⟨"南岳区综合管理", .duty, "坚持以人为本、优化管理、统筹协调、公众参与的原则"⟩
theorem rule_9713ae27cae4_3 (e : Evidence) :
    (review check_9713ae27cae4_3 e = present check_9713ae27cae4_3.mode ↔ eligible check_9713ae27cae4_3 e ∧
      e.confirms check_9713ae27cae4_3.conduct = .yes ∧ e.refutes check_9713ae27cae4_3.conduct = .no) ∧
    (review check_9713ae27cae4_3 e = absent check_9713ae27cae4_3.mode ↔ eligible check_9713ae27cae4_3 e ∧
      e.confirms check_9713ae27cae4_3.conduct = .no ∧ e.refutes check_9713ae27cae4_3.conduct = .yes) ∧
    (review check_9713ae27cae4_3 e = .conflict ↔ eligible check_9713ae27cae4_3 e ∧
      e.confirms check_9713ae27cae4_3.conduct = .yes ∧ e.refutes check_9713ae27cae4_3.conduct = .yes) :=
  outcomes check_9713ae27cae4_3 e
example : tests check_9713ae27cae4_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《衡阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9615fcdd4495
原文节选
第九条（节选）　历史文化街区、历史地段、历史建筑、历史文化名镇、历史文化名村、传统村落保护规划应当划定保护范围。
应为事项正反记录核对
-/
def check_691de0cbc7a1_9 : Rule :=
  ⟨"历史文化街区、历史地段、历史建筑、历史文化名镇、历史文化名村、传统村落保护规划", .duty, "划定保护范围"⟩
theorem rule_691de0cbc7a1_9 (e : Evidence) :
    (review check_691de0cbc7a1_9 e = present check_691de0cbc7a1_9.mode ↔ eligible check_691de0cbc7a1_9 e ∧
      e.confirms check_691de0cbc7a1_9.conduct = .yes ∧ e.refutes check_691de0cbc7a1_9.conduct = .no) ∧
    (review check_691de0cbc7a1_9 e = absent check_691de0cbc7a1_9.mode ↔ eligible check_691de0cbc7a1_9 e ∧
      e.confirms check_691de0cbc7a1_9.conduct = .no ∧ e.refutes check_691de0cbc7a1_9.conduct = .yes) ∧
    (review check_691de0cbc7a1_9 e = .conflict ↔ eligible check_691de0cbc7a1_9 e ∧
      e.confirms check_691de0cbc7a1_9.conduct = .yes ∧ e.refutes check_691de0cbc7a1_9.conduct = .yes) :=
  outcomes check_691de0cbc7a1_9 e
example : tests check_691de0cbc7a1_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《衡阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb
原文节选
第三条（节选）　文明行为促进工作应当坚持倡导、鼓励、教育、惩戒相结合的原则，建立党委领导、政府实施、社会协同、公众参与的长效机制，形成共建共治共享的工作格局。
应为事项正反记录核对
-/
def check_5c08062ae83b_3 : Rule :=
  ⟨"文明行为促进工作", .duty, "坚持倡导、鼓励、教育、惩戒相结合的原则，建立党委领导、政府实施、社会协同、公众参与的长效机制，形成共建共治共享的工作格局"⟩
theorem rule_5c08062ae83b_3 (e : Evidence) :
    (review check_5c08062ae83b_3 e = present check_5c08062ae83b_3.mode ↔ eligible check_5c08062ae83b_3 e ∧
      e.confirms check_5c08062ae83b_3.conduct = .yes ∧ e.refutes check_5c08062ae83b_3.conduct = .no) ∧
    (review check_5c08062ae83b_3 e = absent check_5c08062ae83b_3.mode ↔ eligible check_5c08062ae83b_3 e ∧
      e.confirms check_5c08062ae83b_3.conduct = .no ∧ e.refutes check_5c08062ae83b_3.conduct = .yes) ∧
    (review check_5c08062ae83b_3 e = .conflict ↔ eligible check_5c08062ae83b_3 e ∧
      e.confirms check_5c08062ae83b_3.conduct = .yes ∧ e.refutes check_5c08062ae83b_3.conduct = .yes) :=
  outcomes check_5c08062ae83b_3 e
example : tests check_5c08062ae83b_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
