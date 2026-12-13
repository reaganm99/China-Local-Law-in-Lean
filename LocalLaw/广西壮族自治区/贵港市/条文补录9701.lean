import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《贵港市古码头保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0934c5f7983
原文节选
第二十一条（节选）　有关部门在审批时，应当事先征求同级文化旅游行政主管部门的意见。
应为事项正反记录核对
-/
def check_1956de628438_21 : Rule :=
  ⟨"有关部门在审批时，", .duty, "事先征求同级文化旅游行政主管部门的意见"⟩
theorem rule_1956de628438_21 (e : Evidence) :
    (review check_1956de628438_21 e = present check_1956de628438_21.mode ↔ eligible check_1956de628438_21 e ∧
      e.confirms check_1956de628438_21.conduct = .yes ∧ e.refutes check_1956de628438_21.conduct = .no) ∧
    (review check_1956de628438_21 e = absent check_1956de628438_21.mode ↔ eligible check_1956de628438_21 e ∧
      e.confirms check_1956de628438_21.conduct = .no ∧ e.refutes check_1956de628438_21.conduct = .yes) ∧
    (review check_1956de628438_21 e = .conflict ↔ eligible check_1956de628438_21 e ∧
      e.confirms check_1956de628438_21.conduct = .yes ∧ e.refutes check_1956de628438_21.conduct = .yes) :=
  outcomes check_1956de628438_21 e
example : tests check_1956de628438_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵港市古码头保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0934c5f7983
原文节选
第二十七条（节选）　有关部门在审批时，应当事先征求同级文化旅游行政主管部门的意见。
应为事项正反记录核对
-/
def check_1956de628438_27 : Rule :=
  ⟨"有关部门在审批时，", .duty, "事先征求同级文化旅游行政主管部门的意见"⟩
theorem rule_1956de628438_27 (e : Evidence) :
    (review check_1956de628438_27 e = present check_1956de628438_27.mode ↔ eligible check_1956de628438_27 e ∧
      e.confirms check_1956de628438_27.conduct = .yes ∧ e.refutes check_1956de628438_27.conduct = .no) ∧
    (review check_1956de628438_27 e = absent check_1956de628438_27.mode ↔ eligible check_1956de628438_27 e ∧
      e.confirms check_1956de628438_27.conduct = .no ∧ e.refutes check_1956de628438_27.conduct = .yes) ∧
    (review check_1956de628438_27 e = .conflict ↔ eligible check_1956de628438_27 e ∧
      e.confirms check_1956de628438_27.conduct = .yes ∧ e.refutes check_1956de628438_27.conduct = .yes) :=
  outcomes check_1956de628438_27 e
example : tests check_1956de628438_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵港市平南龚州生态园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e03bf4723053a
原文节选
第九条（节选）　生态园内的建设项目应当严格按照规划和审批要求进行建设。
应为事项正反记录核对
-/
def check_75bb43cd6416_9 : Rule :=
  ⟨"生态园内的建设项目", .duty, "严格按照规划和审批要求进行建设"⟩
theorem rule_75bb43cd6416_9 (e : Evidence) :
    (review check_75bb43cd6416_9 e = present check_75bb43cd6416_9.mode ↔ eligible check_75bb43cd6416_9 e ∧
      e.confirms check_75bb43cd6416_9.conduct = .yes ∧ e.refutes check_75bb43cd6416_9.conduct = .no) ∧
    (review check_75bb43cd6416_9 e = absent check_75bb43cd6416_9.mode ↔ eligible check_75bb43cd6416_9 e ∧
      e.confirms check_75bb43cd6416_9.conduct = .no ∧ e.refutes check_75bb43cd6416_9.conduct = .yes) ∧
    (review check_75bb43cd6416_9 e = .conflict ↔ eligible check_75bb43cd6416_9 e ∧
      e.confirms check_75bb43cd6416_9.conduct = .yes ∧ e.refutes check_75bb43cd6416_9.conduct = .yes) :=
  outcomes check_75bb43cd6416_9 e
example : tests check_75bb43cd6416_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第五十九条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会，县级人民代表大会常务委员会可以书面向市人民代表大会常务委员会提出地方性法规解释要求。
可选事项正反记录核对
-/
def check_220289818c48_59 : Rule :=
  ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会，县级人民代表大会常务委员会", .choice, "书面向市人民代表大会常务委员会提出地方性法规解释要求"⟩
theorem rule_220289818c48_59 (e : Evidence) :
    (review check_220289818c48_59 e = present check_220289818c48_59.mode ↔ eligible check_220289818c48_59 e ∧
      e.confirms check_220289818c48_59.conduct = .yes ∧ e.refutes check_220289818c48_59.conduct = .no) ∧
    (review check_220289818c48_59 e = absent check_220289818c48_59.mode ↔ eligible check_220289818c48_59 e ∧
      e.confirms check_220289818c48_59.conduct = .no ∧ e.refutes check_220289818c48_59.conduct = .yes) ∧
    (review check_220289818c48_59 e = .conflict ↔ eligible check_220289818c48_59 e ∧
      e.confirms check_220289818c48_59.conduct = .yes ∧ e.refutes check_220289818c48_59.conduct = .yes) :=
  outcomes check_220289818c48_59 e
example : tests check_220289818c48_59 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵港市鹏山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb
原文节选
第二十九条（节选）　进入鹏山旅游景区的人员，应当爱护自然风景资源、人文历史资源和公共设施，维护环境卫生和公共秩序，遵守景区管理的有关规定。
应为事项正反记录核对
-/
def check_9010004980d3_29 : Rule :=
  ⟨"进入鹏山旅游景区的人员，", .duty, "爱护自然风景资源、人文历史资源和公共设施，维护环境卫生和公共秩序，遵守景区管理的有关规定"⟩
theorem rule_9010004980d3_29 (e : Evidence) :
    (review check_9010004980d3_29 e = present check_9010004980d3_29.mode ↔ eligible check_9010004980d3_29 e ∧
      e.confirms check_9010004980d3_29.conduct = .yes ∧ e.refutes check_9010004980d3_29.conduct = .no) ∧
    (review check_9010004980d3_29 e = absent check_9010004980d3_29.mode ↔ eligible check_9010004980d3_29 e ∧
      e.confirms check_9010004980d3_29.conduct = .no ∧ e.refutes check_9010004980d3_29.conduct = .yes) ∧
    (review check_9010004980d3_29 e = .conflict ↔ eligible check_9010004980d3_29 e ∧
      e.confirms check_9010004980d3_29.conduct = .yes ∧ e.refutes check_9010004980d3_29.conduct = .yes) :=
  outcomes check_9010004980d3_29 e
example : tests check_9010004980d3_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
