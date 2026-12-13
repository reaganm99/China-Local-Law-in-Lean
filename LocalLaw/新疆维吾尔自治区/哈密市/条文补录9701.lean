import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《哈密市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175966b484b6027
原文节选
第四条（节选）　文明行为促进工作应当坚持党委统一领导，政府组织实施，部门各负其责，社会共同参与的原则，形成共建、共治、共享的长效机制。
应为事项正反记录核对
-/
def check_6dfdd79723ff_4 : Rule :=
  ⟨"文明行为促进工作", .duty, "坚持党委统一领导，政府组织实施，部门各负其责，社会共同参与的原则，形成共建、共治、共享的长效机制"⟩
theorem rule_6dfdd79723ff_4 (e : Evidence) :
    (review check_6dfdd79723ff_4 e = present check_6dfdd79723ff_4.mode ↔ eligible check_6dfdd79723ff_4 e ∧
      e.confirms check_6dfdd79723ff_4.conduct = .yes ∧ e.refutes check_6dfdd79723ff_4.conduct = .no) ∧
    (review check_6dfdd79723ff_4 e = absent check_6dfdd79723ff_4.mode ↔ eligible check_6dfdd79723ff_4 e ∧
      e.confirms check_6dfdd79723ff_4.conduct = .no ∧ e.refutes check_6dfdd79723ff_4.conduct = .yes) ∧
    (review check_6dfdd79723ff_4 e = .conflict ↔ eligible check_6dfdd79723ff_4 e ∧
      e.confirms check_6dfdd79723ff_4.conduct = .yes ∧ e.refutes check_6dfdd79723ff_4.conduct = .yes) :=
  outcomes check_6dfdd79723ff_4 e
example : tests check_6dfdd79723ff_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《哈密市百里风区公路极端天气防范应对规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8eca74c60d6
原文节选
第五条（节选）　广播、电视、互联网等媒体和通信运营企业，应当及时、准确、无偿向公众播发极端天气预警信号，确保百里风区公路沿线预警信息及时、准确传播和接收。
应为事项正反记录核对
-/
def check_e9ba955037ec_5 : Rule :=
  ⟨"广播、电视、互联网等媒体和通信运营企业，", .duty, "及时、准确、无偿向公众播发极端天气预警信号，确保百里风区公路沿线预警信息及时、准确传播和接收"⟩
theorem rule_e9ba955037ec_5 (e : Evidence) :
    (review check_e9ba955037ec_5 e = present check_e9ba955037ec_5.mode ↔ eligible check_e9ba955037ec_5 e ∧
      e.confirms check_e9ba955037ec_5.conduct = .yes ∧ e.refutes check_e9ba955037ec_5.conduct = .no) ∧
    (review check_e9ba955037ec_5 e = absent check_e9ba955037ec_5.mode ↔ eligible check_e9ba955037ec_5 e ∧
      e.confirms check_e9ba955037ec_5.conduct = .no ∧ e.refutes check_e9ba955037ec_5.conduct = .yes) ∧
    (review check_e9ba955037ec_5 e = .conflict ↔ eligible check_e9ba955037ec_5 e ∧
      e.confirms check_e9ba955037ec_5.conduct = .yes ∧ e.refutes check_e9ba955037ec_5.conduct = .yes) :=
  outcomes check_e9ba955037ec_5 e
example : tests check_e9ba955037ec_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
