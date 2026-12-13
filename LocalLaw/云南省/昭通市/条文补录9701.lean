import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《昭通市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561425584c18
原文节选
第五十六条（节选）　拟提请常务委员会会议审议通过的地方性法规案，法制工作委员会可以对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
可选事项正反记录核对
-/
def check_c0867edde735_56 : Rule :=
  ⟨"拟提请常务委员会会议审议通过的地方性法规案，法制工作委员会", .choice, "对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_c0867edde735_56 (e : Evidence) :
    (review check_c0867edde735_56 e = present check_c0867edde735_56.mode ↔ eligible check_c0867edde735_56 e ∧
      e.confirms check_c0867edde735_56.conduct = .yes ∧ e.refutes check_c0867edde735_56.conduct = .no) ∧
    (review check_c0867edde735_56 e = absent check_c0867edde735_56.mode ↔ eligible check_c0867edde735_56 e ∧
      e.confirms check_c0867edde735_56.conduct = .no ∧ e.refutes check_c0867edde735_56.conduct = .yes) ∧
    (review check_c0867edde735_56 e = .conflict ↔ eligible check_c0867edde735_56 e ∧
      e.confirms check_c0867edde735_56.conduct = .yes ∧ e.refutes check_c0867edde735_56.conduct = .yes) :=
  outcomes check_c0867edde735_56 e
example : tests check_c0867edde735_56 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第十四条（节选）　易地搬迁安置点的养老服务设施应当合理设置，与迁入地公共服务设施同步规划、同步建设。
应为事项正反记录核对
-/
def check_0acd04453aeb_14 : Rule :=
  ⟨"易地搬迁安置点的养老服务设施", .duty, "合理设置，与迁入地公共服务设施同步规划、同步建设"⟩
theorem rule_0acd04453aeb_14 (e : Evidence) :
    (review check_0acd04453aeb_14 e = present check_0acd04453aeb_14.mode ↔ eligible check_0acd04453aeb_14 e ∧
      e.confirms check_0acd04453aeb_14.conduct = .yes ∧ e.refutes check_0acd04453aeb_14.conduct = .no) ∧
    (review check_0acd04453aeb_14 e = absent check_0acd04453aeb_14.mode ↔ eligible check_0acd04453aeb_14 e ∧
      e.confirms check_0acd04453aeb_14.conduct = .no ∧ e.refutes check_0acd04453aeb_14.conduct = .yes) ∧
    (review check_0acd04453aeb_14 e = .conflict ↔ eligible check_0acd04453aeb_14 e ∧
      e.confirms check_0acd04453aeb_14.conduct = .yes ∧ e.refutes check_0acd04453aeb_14.conduct = .yes) :=
  outcomes check_0acd04453aeb_14 e
example : tests check_0acd04453aeb_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文节选
第六条（节选）　城市管理应当坚持以人为本、分级负责、公众参与、社会监督的原则。
应为事项正反记录核对
-/
def check_7e1e9b627027_6 : Rule :=
  ⟨"城市管理", .duty, "坚持以人为本、分级负责、公众参与、社会监督的原则"⟩
theorem rule_7e1e9b627027_6 (e : Evidence) :
    (review check_7e1e9b627027_6 e = present check_7e1e9b627027_6.mode ↔ eligible check_7e1e9b627027_6 e ∧
      e.confirms check_7e1e9b627027_6.conduct = .yes ∧ e.refutes check_7e1e9b627027_6.conduct = .no) ∧
    (review check_7e1e9b627027_6 e = absent check_7e1e9b627027_6.mode ↔ eligible check_7e1e9b627027_6 e ∧
      e.confirms check_7e1e9b627027_6.conduct = .no ∧ e.refutes check_7e1e9b627027_6.conduct = .yes) ∧
    (review check_7e1e9b627027_6 e = .conflict ↔ eligible check_7e1e9b627027_6 e ∧
      e.confirms check_7e1e9b627027_6.conduct = .yes ∧ e.refutes check_7e1e9b627027_6.conduct = .yes) :=
  outcomes check_7e1e9b627027_6 e
example : tests check_7e1e9b627027_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文节选
第二十四条（节选）　从事食品加工、餐饮服务的单位和个人，应当配置并使用油烟净化装置或者油烟排放管道。
应为事项正反记录核对
-/
def check_7e1e9b627027_24 : Rule :=
  ⟨"从事食品加工、餐饮服务的单位和个人，", .duty, "配置并使用油烟净化装置或者油烟排放管道"⟩
theorem rule_7e1e9b627027_24 (e : Evidence) :
    (review check_7e1e9b627027_24 e = present check_7e1e9b627027_24.mode ↔ eligible check_7e1e9b627027_24 e ∧
      e.confirms check_7e1e9b627027_24.conduct = .yes ∧ e.refutes check_7e1e9b627027_24.conduct = .no) ∧
    (review check_7e1e9b627027_24 e = absent check_7e1e9b627027_24.mode ↔ eligible check_7e1e9b627027_24 e ∧
      e.confirms check_7e1e9b627027_24.conduct = .no ∧ e.refutes check_7e1e9b627027_24.conduct = .yes) ∧
    (review check_7e1e9b627027_24 e = .conflict ↔ eligible check_7e1e9b627027_24 e ∧
      e.confirms check_7e1e9b627027_24.conduct = .yes ∧ e.refutes check_7e1e9b627027_24.conduct = .yes) :=
  outcomes check_7e1e9b627027_24 e
example : tests check_7e1e9b627027_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
