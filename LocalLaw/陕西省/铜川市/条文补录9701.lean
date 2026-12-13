import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第三十四条（节选）　提请常务委员会会议审议的法规案，有关的专门委员会或者工作委员会可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
可选事项正反记录核对
-/
def check_75f8636c416e_34 : Rule :=
  ⟨"提请常务委员会会议审议的法规案，有关的专门委员会或者工作委员会", .choice, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_75f8636c416e_34 (e : Evidence) :
    (review check_75f8636c416e_34 e = present check_75f8636c416e_34.mode ↔ eligible check_75f8636c416e_34 e ∧
      e.confirms check_75f8636c416e_34.conduct = .yes ∧ e.refutes check_75f8636c416e_34.conduct = .no) ∧
    (review check_75f8636c416e_34 e = absent check_75f8636c416e_34.mode ↔ eligible check_75f8636c416e_34 e ∧
      e.confirms check_75f8636c416e_34.conduct = .no ∧ e.refutes check_75f8636c416e_34.conduct = .yes) ∧
    (review check_75f8636c416e_34 e = .conflict ↔ eligible check_75f8636c416e_34 e ∧
      e.confirms check_75f8636c416e_34.conduct = .yes ∧ e.refutes check_75f8636c416e_34.conduct = .yes) :=
  outcomes check_75f8636c416e_34 e
example : tests check_75f8636c416e_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第四十二条（节选）　市地方性法规修改后，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_75f8636c416e_42 : Rule :=
  ⟨"市地方性法规修改后，", .duty, "公布新的法规文本"⟩
theorem rule_75f8636c416e_42 (e : Evidence) :
    (review check_75f8636c416e_42 e = present check_75f8636c416e_42.mode ↔ eligible check_75f8636c416e_42 e ∧
      e.confirms check_75f8636c416e_42.conduct = .yes ∧ e.refutes check_75f8636c416e_42.conduct = .no) ∧
    (review check_75f8636c416e_42 e = absent check_75f8636c416e_42.mode ↔ eligible check_75f8636c416e_42 e ∧
      e.confirms check_75f8636c416e_42.conduct = .no ∧ e.refutes check_75f8636c416e_42.conduct = .yes) ∧
    (review check_75f8636c416e_42 e = .conflict ↔ eligible check_75f8636c416e_42 e ∧
      e.confirms check_75f8636c416e_42.conduct = .yes ∧ e.refutes check_75f8636c416e_42.conduct = .yes) :=
  outcomes check_75f8636c416e_42 e
example : tests check_75f8636c416e_42 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文节选
第二十九条（节选）　各级各类学校、干部教育机构应当将照金革命旧址所承载的革命精神融入教育教学环节，鼓励依托旧址开展研学实践活动。
应为事项正反记录核对
-/
def check_0b59817a509b_29 : Rule :=
  ⟨"各级各类学校、干部教育机构", .duty, "将照金革命旧址所承载的革命精神融入教育教学环节，鼓励依托旧址开展研学实践活动"⟩
theorem rule_0b59817a509b_29 (e : Evidence) :
    (review check_0b59817a509b_29 e = present check_0b59817a509b_29.mode ↔ eligible check_0b59817a509b_29 e ∧
      e.confirms check_0b59817a509b_29.conduct = .yes ∧ e.refutes check_0b59817a509b_29.conduct = .no) ∧
    (review check_0b59817a509b_29 e = absent check_0b59817a509b_29.mode ↔ eligible check_0b59817a509b_29 e ∧
      e.confirms check_0b59817a509b_29.conduct = .no ∧ e.refutes check_0b59817a509b_29.conduct = .yes) ∧
    (review check_0b59817a509b_29 e = .conflict ↔ eligible check_0b59817a509b_29 e ∧
      e.confirms check_0b59817a509b_29.conduct = .yes ∧ e.refutes check_0b59817a509b_29.conduct = .yes) :=
  outcomes check_0b59817a509b_29 e
example : tests check_0b59817a509b_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
