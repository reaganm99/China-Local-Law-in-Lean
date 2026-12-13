import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第三十四条（节选）　提请常务委员会会议审议的法规案，有关的专门委员会或者工作委员会可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
可选事项正反记录核对
-/
def check_c2820e8b8453_34 : Rule :=
  ⟨"提请常务委员会会议审议的法规案，有关的专门委员会或者工作委员会", .choice, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_c2820e8b8453_34 (e : Evidence) :
    (review check_c2820e8b8453_34 e = present check_c2820e8b8453_34.mode ↔ eligible check_c2820e8b8453_34 e ∧
      e.confirms check_c2820e8b8453_34.conduct = .yes ∧ e.refutes check_c2820e8b8453_34.conduct = .no) ∧
    (review check_c2820e8b8453_34 e = absent check_c2820e8b8453_34.mode ↔ eligible check_c2820e8b8453_34 e ∧
      e.confirms check_c2820e8b8453_34.conduct = .no ∧ e.refutes check_c2820e8b8453_34.conduct = .yes) ∧
    (review check_c2820e8b8453_34 e = .conflict ↔ eligible check_c2820e8b8453_34 e ∧
      e.confirms check_c2820e8b8453_34.conduct = .yes ∧ e.refutes check_c2820e8b8453_34.conduct = .yes) :=
  outcomes check_c2820e8b8453_34 e
example : tests check_c2820e8b8453_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文节选
第三十四条（节选）　从事服装干洗和机动车维修等服务活动的经营者，应当按照国家有关标准或者要求设置异味和废气处理装置等污染防治设施并保持正常使用，防止影响周边环境。
应为事项正反记录核对
-/
def check_baec4ad0fda2_34 : Rule :=
  ⟨"从事服装干洗和机动车维修等服务活动的经营者，", .duty, "按照国家有关标准或者要求设置异味和废气处理装置等污染防治设施并保持正常使用，防止影响周边环境"⟩
theorem rule_baec4ad0fda2_34 (e : Evidence) :
    (review check_baec4ad0fda2_34 e = present check_baec4ad0fda2_34.mode ↔ eligible check_baec4ad0fda2_34 e ∧
      e.confirms check_baec4ad0fda2_34.conduct = .yes ∧ e.refutes check_baec4ad0fda2_34.conduct = .no) ∧
    (review check_baec4ad0fda2_34 e = absent check_baec4ad0fda2_34.mode ↔ eligible check_baec4ad0fda2_34 e ∧
      e.confirms check_baec4ad0fda2_34.conduct = .no ∧ e.refutes check_baec4ad0fda2_34.conduct = .yes) ∧
    (review check_baec4ad0fda2_34 e = .conflict ↔ eligible check_baec4ad0fda2_34 e ∧
      e.confirms check_baec4ad0fda2_34.conduct = .yes ∧ e.refutes check_baec4ad0fda2_34.conduct = .yes) :=
  outcomes check_baec4ad0fda2_34 e
example : tests check_baec4ad0fda2_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文节选
第二十二条（节选）　在历史文化街区核心保护范围内，不得进行新建、扩建活动。
禁止事项正反记录核对
-/
def check_8710586137b1_22 : Rule :=
  ⟨"在历史文化街区核心保护范围内，", .ban, "进行新建、扩建活动"⟩
theorem rule_8710586137b1_22 (e : Evidence) :
    (review check_8710586137b1_22 e = present check_8710586137b1_22.mode ↔ eligible check_8710586137b1_22 e ∧
      e.confirms check_8710586137b1_22.conduct = .yes ∧ e.refutes check_8710586137b1_22.conduct = .no) ∧
    (review check_8710586137b1_22 e = absent check_8710586137b1_22.mode ↔ eligible check_8710586137b1_22 e ∧
      e.confirms check_8710586137b1_22.conduct = .no ∧ e.refutes check_8710586137b1_22.conduct = .yes) ∧
    (review check_8710586137b1_22 e = .conflict ↔ eligible check_8710586137b1_22 e ∧
      e.confirms check_8710586137b1_22.conduct = .yes ∧ e.refutes check_8710586137b1_22.conduct = .yes) :=
  outcomes check_8710586137b1_22 e
example : tests check_8710586137b1_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
