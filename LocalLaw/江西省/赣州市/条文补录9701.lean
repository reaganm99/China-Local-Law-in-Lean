import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第七条（节选）　市人民代表大会常务委员会在市人民代表大会会议举行的一个月前，应当将开会日期和建议会议讨论的主要事项通知代表，并将准备提请会议审议的法规草案发给代表。
应为事项正反记录核对
-/
def check_f0f6c9e5c15a_7 : Rule :=
  ⟨"市人民代表大会常务委员会在市人民代表大会会议举行的一个月前，", .duty, "将开会日期和建议会议讨论的主要事项通知代表，并将准备提请会议审议的法规草案发给代表"⟩
theorem rule_f0f6c9e5c15a_7 (e : Evidence) :
    (review check_f0f6c9e5c15a_7 e = present check_f0f6c9e5c15a_7.mode ↔ eligible check_f0f6c9e5c15a_7 e ∧
      e.confirms check_f0f6c9e5c15a_7.conduct = .yes ∧ e.refutes check_f0f6c9e5c15a_7.conduct = .no) ∧
    (review check_f0f6c9e5c15a_7 e = absent check_f0f6c9e5c15a_7.mode ↔ eligible check_f0f6c9e5c15a_7 e ∧
      e.confirms check_f0f6c9e5c15a_7.conduct = .no ∧ e.refutes check_f0f6c9e5c15a_7.conduct = .yes) ∧
    (review check_f0f6c9e5c15a_7 e = .conflict ↔ eligible check_f0f6c9e5c15a_7 e ∧
      e.confirms check_f0f6c9e5c15a_7.conduct = .yes ∧ e.refutes check_f0f6c9e5c15a_7.conduct = .yes) :=
  outcomes check_f0f6c9e5c15a_7 e
example : tests check_f0f6c9e5c15a_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第五十八条（节选）　代表团审议议案和有关报告的时候，有关部门应当派负责人员到会，听取意见，回答代表提出的询问。
应为事项正反记录核对
-/
def check_f0f6c9e5c15a_58 : Rule :=
  ⟨"代表团审议议案和有关报告的时候，有关部门", .duty, "派负责人员到会，听取意见，回答代表提出的询问"⟩
theorem rule_f0f6c9e5c15a_58 (e : Evidence) :
    (review check_f0f6c9e5c15a_58 e = present check_f0f6c9e5c15a_58.mode ↔ eligible check_f0f6c9e5c15a_58 e ∧
      e.confirms check_f0f6c9e5c15a_58.conduct = .yes ∧ e.refutes check_f0f6c9e5c15a_58.conduct = .no) ∧
    (review check_f0f6c9e5c15a_58 e = absent check_f0f6c9e5c15a_58.mode ↔ eligible check_f0f6c9e5c15a_58 e ∧
      e.confirms check_f0f6c9e5c15a_58.conduct = .no ∧ e.refutes check_f0f6c9e5c15a_58.conduct = .yes) ∧
    (review check_f0f6c9e5c15a_58 e = .conflict ↔ eligible check_f0f6c9e5c15a_58 e ∧
      e.confirms check_f0f6c9e5c15a_58.conduct = .yes ∧ e.refutes check_f0f6c9e5c15a_58.conduct = .yes) :=
  outcomes check_f0f6c9e5c15a_58 e
example : tests check_f0f6c9e5c15a_58 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《赣州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
原文节选
第三条（节选）　扬尘污染防治应当坚持源头治理、规划先行，突出重点、综合防治，政府主导、公众参与，协同控制、损害担责的原则。
应为事项正反记录核对
-/
def check_7c48223a669e_3 : Rule :=
  ⟨"扬尘污染防治", .duty, "坚持源头治理、规划先行，突出重点、综合防治，政府主导、公众参与，协同控制、损害担责的原则"⟩
theorem rule_7c48223a669e_3 (e : Evidence) :
    (review check_7c48223a669e_3 e = present check_7c48223a669e_3.mode ↔ eligible check_7c48223a669e_3 e ∧
      e.confirms check_7c48223a669e_3.conduct = .yes ∧ e.refutes check_7c48223a669e_3.conduct = .no) ∧
    (review check_7c48223a669e_3 e = absent check_7c48223a669e_3.mode ↔ eligible check_7c48223a669e_3 e ∧
      e.confirms check_7c48223a669e_3.conduct = .no ∧ e.refutes check_7c48223a669e_3.conduct = .yes) ∧
    (review check_7c48223a669e_3 e = .conflict ↔ eligible check_7c48223a669e_3 e ∧
      e.confirms check_7c48223a669e_3.conduct = .yes ∧ e.refutes check_7c48223a669e_3.conduct = .yes) :=
  outcomes check_7c48223a669e_3 e
example : tests check_7c48223a669e_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第三十三条（节选）　贸易、投资、金融、运输、房地产、工程建设、知识产权等领域的商事争议，当事人可以向商事调解组织申请调解。
可选事项正反记录核对
-/
def check_12aaa2da370d_33 : Rule :=
  ⟨"贸易、投资、金融、运输、房地产、工程建设、知识产权等领域的商事争议，当事人", .choice, "向商事调解组织申请调解"⟩
theorem rule_12aaa2da370d_33 (e : Evidence) :
    (review check_12aaa2da370d_33 e = present check_12aaa2da370d_33.mode ↔ eligible check_12aaa2da370d_33 e ∧
      e.confirms check_12aaa2da370d_33.conduct = .yes ∧ e.refutes check_12aaa2da370d_33.conduct = .no) ∧
    (review check_12aaa2da370d_33 e = absent check_12aaa2da370d_33.mode ↔ eligible check_12aaa2da370d_33 e ∧
      e.confirms check_12aaa2da370d_33.conduct = .no ∧ e.refutes check_12aaa2da370d_33.conduct = .yes) ∧
    (review check_12aaa2da370d_33 e = .conflict ↔ eligible check_12aaa2da370d_33 e ∧
      e.confirms check_12aaa2da370d_33.conduct = .yes ∧ e.refutes check_12aaa2da370d_33.conduct = .yes) :=
  outcomes check_12aaa2da370d_33 e
example : tests check_12aaa2da370d_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
