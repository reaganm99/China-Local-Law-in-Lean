import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《广东省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224ef41a03fe
原文节选
第三条（节选）　文物工作贯彻保护为主、抢救第一、合理利用、加强管理的方针。
明示工作方针与并列要求
-/
def check_796684305ebc_3 : Rule :=
  ⟨"文物工作贯彻保护为主、抢救第一、合理利用、加强管理的方针。", ["保护为主", "抢救第一", "合理利用", "加强管理"], .plain⟩
theorem rule_796684305ebc_3 (e : Evidence) :
    review check_796684305ebc_3 e = .recorded ↔ e.scope check_796684305ebc_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_796684305ebc_3.items ≠ [] ∧ (∀ x ∈ check_796684305ebc_3.items, e.item x = .yes) ∧
      relationFact check_796684305ebc_3 e = .yes :=
  recorded_iff check_796684305ebc_3 e
example : tests check_796684305ebc_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第三条（节选）　消防工作贯彻预防为主、防消结合的方针，坚持政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。
明示工作方针与协调关系
-/
def check_376e2d9f083a_3 : Rule :=
  ⟨"消防工作贯彻预防为主、防消结合的方针，坚持政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。", ["预防为主", "防消结合"], .link⟩
theorem rule_376e2d9f083a_3 (e : Evidence) :
    review check_376e2d9f083a_3 e = .recorded ↔ e.scope check_376e2d9f083a_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_376e2d9f083a_3.items ≠ [] ∧ (∀ x ∈ check_376e2d9f083a_3.items, e.item x = .yes) ∧
      relationFact check_376e2d9f083a_3 e = .yes :=
  recorded_iff check_376e2d9f083a_3 e
example : tests check_376e2d9f083a_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第三条（节选）　查处生产、销售假冒伪劣商品违法行为，实行统一领导、分工负责、社会监督、打防结合、综合治理的原则，坚持日常监管与专项查处相结合，重点查处食品、药品等与人体健康、生命安全密切相关的假冒伪劣商品。
明示工作方针与并列要求
-/
def check_cc1bc7fc310f_3 : Rule :=
  ⟨"查处生产、销售假冒伪劣商品违法行为，实行统一领导、分工负责、社会监督、打防结合、综合治理的原则，坚持日常监管与专项查处相结合，重点查处食品、药品等与人体健康、生命安全密切相关的假冒伪劣商品。", ["统一领导", "分工负责", "社会监督", "打防结合", "综合治理"], .plain⟩
theorem rule_cc1bc7fc310f_3 (e : Evidence) :
    review check_cc1bc7fc310f_3 e = .recorded ↔ e.scope check_cc1bc7fc310f_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_cc1bc7fc310f_3.items ≠ [] ∧ (∀ x ∈ check_cc1bc7fc310f_3.items, e.item x = .yes) ∧
      relationFact check_cc1bc7fc310f_3 e = .yes :=
  recorded_iff check_cc1bc7fc310f_3 e
example : tests check_cc1bc7fc310f_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
