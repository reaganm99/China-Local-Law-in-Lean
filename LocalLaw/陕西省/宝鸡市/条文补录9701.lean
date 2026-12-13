import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《宝鸡市人民代表大会常务委员会规范性文件备案审查实施办法》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971e706e1ade
原文节选
第三条（节选）　备案审查工作应当通过多种方式践行全过程人民民主，保障人民群众对备案审查工作的知情权、参与权、表达权、监督权。
应为事项正反记录核对
-/
def check_f87f02e04862_3 : Rule :=
  ⟨"备案审查工作", .duty, "通过多种方式践行全过程人民民主，保障人民群众对备案审查工作的知情权、参与权、表达权、监督权"⟩
theorem rule_f87f02e04862_3 (e : Evidence) :
    (review check_f87f02e04862_3 e = present check_f87f02e04862_3.mode ↔ eligible check_f87f02e04862_3 e ∧
      e.confirms check_f87f02e04862_3.conduct = .yes ∧ e.refutes check_f87f02e04862_3.conduct = .no) ∧
    (review check_f87f02e04862_3 e = absent check_f87f02e04862_3.mode ↔ eligible check_f87f02e04862_3 e ∧
      e.confirms check_f87f02e04862_3.conduct = .no ∧ e.refutes check_f87f02e04862_3.conduct = .yes) ∧
    (review check_f87f02e04862_3 e = .conflict ↔ eligible check_f87f02e04862_3 e ∧
      e.confirms check_f87f02e04862_3.conduct = .yes ∧ e.refutes check_f87f02e04862_3.conduct = .yes) :=
  outcomes check_f87f02e04862_3 e
example : tests check_f87f02e04862_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宝鸡市周原遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943aaa21683aa6
原文节选
第十条（节选）　县级以上人民政府及其有关部门对在周原遗址保护、研究、利用工作中做出突出贡献的组织和个人，应当给予表彰奖励。
应为事项正反记录核对
-/
def check_9abb529e6cd5_10 : Rule :=
  ⟨"县级以上人民政府及其有关部门对在周原遗址保护、研究、利用工作中做出突出贡献的组织和个人，", .duty, "给予表彰奖励"⟩
theorem rule_9abb529e6cd5_10 (e : Evidence) :
    (review check_9abb529e6cd5_10 e = present check_9abb529e6cd5_10.mode ↔ eligible check_9abb529e6cd5_10 e ∧
      e.confirms check_9abb529e6cd5_10.conduct = .yes ∧ e.refutes check_9abb529e6cd5_10.conduct = .no) ∧
    (review check_9abb529e6cd5_10 e = absent check_9abb529e6cd5_10.mode ↔ eligible check_9abb529e6cd5_10 e ∧
      e.confirms check_9abb529e6cd5_10.conduct = .no ∧ e.refutes check_9abb529e6cd5_10.conduct = .yes) ∧
    (review check_9abb529e6cd5_10 e = .conflict ↔ eligible check_9abb529e6cd5_10 e ∧
      e.confirms check_9abb529e6cd5_10.conduct = .yes ∧ e.refutes check_9abb529e6cd5_10.conduct = .yes) :=
  outcomes check_9abb529e6cd5_10 e
example : tests check_9abb529e6cd5_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第三十五条（节选）　提请常务委员会会议审议的法规案，有关的专门委员会或者工作委员会可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
可选事项正反记录核对
-/
def check_b74a5cc24ea3_35 : Rule :=
  ⟨"提请常务委员会会议审议的法规案，有关的专门委员会或者工作委员会", .choice, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_b74a5cc24ea3_35 (e : Evidence) :
    (review check_b74a5cc24ea3_35 e = present check_b74a5cc24ea3_35.mode ↔ eligible check_b74a5cc24ea3_35 e ∧
      e.confirms check_b74a5cc24ea3_35.conduct = .yes ∧ e.refutes check_b74a5cc24ea3_35.conduct = .no) ∧
    (review check_b74a5cc24ea3_35 e = absent check_b74a5cc24ea3_35.mode ↔ eligible check_b74a5cc24ea3_35 e ∧
      e.confirms check_b74a5cc24ea3_35.conduct = .no ∧ e.refutes check_b74a5cc24ea3_35.conduct = .yes) ∧
    (review check_b74a5cc24ea3_35 e = .conflict ↔ eligible check_b74a5cc24ea3_35 e ∧
      e.confirms check_b74a5cc24ea3_35.conduct = .yes ∧ e.refutes check_b74a5cc24ea3_35.conduct = .yes) :=
  outcomes check_b74a5cc24ea3_35 e
example : tests check_b74a5cc24ea3_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第五十九条（节选）　市地方性法规修改后，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_b74a5cc24ea3_59 : Rule :=
  ⟨"市地方性法规修改后，", .duty, "公布新的法规文本"⟩
theorem rule_b74a5cc24ea3_59 (e : Evidence) :
    (review check_b74a5cc24ea3_59 e = present check_b74a5cc24ea3_59.mode ↔ eligible check_b74a5cc24ea3_59 e ∧
      e.confirms check_b74a5cc24ea3_59.conduct = .yes ∧ e.refutes check_b74a5cc24ea3_59.conduct = .no) ∧
    (review check_b74a5cc24ea3_59 e = absent check_b74a5cc24ea3_59.mode ↔ eligible check_b74a5cc24ea3_59 e ∧
      e.confirms check_b74a5cc24ea3_59.conduct = .no ∧ e.refutes check_b74a5cc24ea3_59.conduct = .yes) ∧
    (review check_b74a5cc24ea3_59 e = .conflict ↔ eligible check_b74a5cc24ea3_59 e ∧
      e.confirms check_b74a5cc24ea3_59.conduct = .yes ∧ e.refutes check_b74a5cc24ea3_59.conduct = .yes) :=
  outcomes check_b74a5cc24ea3_59 e
example : tests check_b74a5cc24ea3_59 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宝鸡市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20
原文节选
第十三条（节选）　分期开发、分期交付使用的建设项目，在城市公共交通场站、服务设施建成前，应当根据需要设置过渡设施。
应为事项正反记录核对
-/
def check_9eb9a0c108b6_13 : Rule :=
  ⟨"分期开发、分期交付使用的建设项目，在城市公共交通场站、服务设施建成前，", .duty, "根据需要设置过渡设施"⟩
theorem rule_9eb9a0c108b6_13 (e : Evidence) :
    (review check_9eb9a0c108b6_13 e = present check_9eb9a0c108b6_13.mode ↔ eligible check_9eb9a0c108b6_13 e ∧
      e.confirms check_9eb9a0c108b6_13.conduct = .yes ∧ e.refutes check_9eb9a0c108b6_13.conduct = .no) ∧
    (review check_9eb9a0c108b6_13 e = absent check_9eb9a0c108b6_13.mode ↔ eligible check_9eb9a0c108b6_13 e ∧
      e.confirms check_9eb9a0c108b6_13.conduct = .no ∧ e.refutes check_9eb9a0c108b6_13.conduct = .yes) ∧
    (review check_9eb9a0c108b6_13 e = .conflict ↔ eligible check_9eb9a0c108b6_13 e ∧
      e.confirms check_9eb9a0c108b6_13.conduct = .yes ∧ e.refutes check_9eb9a0c108b6_13.conduct = .yes) :=
  outcomes check_9eb9a0c108b6_13 e
example : tests check_9eb9a0c108b6_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
