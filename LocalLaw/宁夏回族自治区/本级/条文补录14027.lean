import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第三十条（节选）　司法鉴定机构应当自司法鉴定委托书生效之日起三十个工作日内完成鉴定，并出具司法鉴定意见书。
应为事项正反记录核对
-/
def check_9325cd749710_30 : Rule :=
  ⟨"司法鉴定机构", .duty, "自司法鉴定委托书生效之日起三十个工作日内完成鉴定，并出具司法鉴定意见书"⟩
theorem rule_9325cd749710_30 (e : Evidence) :
    (review check_9325cd749710_30 e = present check_9325cd749710_30.mode ↔ eligible check_9325cd749710_30 e ∧
      e.confirms check_9325cd749710_30.conduct = .yes ∧ e.refutes check_9325cd749710_30.conduct = .no) ∧
    (review check_9325cd749710_30 e = absent check_9325cd749710_30.mode ↔ eligible check_9325cd749710_30 e ∧
      e.confirms check_9325cd749710_30.conduct = .no ∧ e.refutes check_9325cd749710_30.conduct = .yes) ∧
    (review check_9325cd749710_30 e = .conflict ↔ eligible check_9325cd749710_30 e ∧
      e.confirms check_9325cd749710_30.conduct = .yes ∧ e.refutes check_9325cd749710_30.conduct = .yes) :=
  outcomes check_9325cd749710_30 e
example : tests check_9325cd749710_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第二十九条（节选）　转让房地产开发项目，转让人和受让人应当签订房地产开发项目转让合同，并自土地使用权变更登记手续办理完毕之日起三十日内，持房地产开发项目转让合同到房地产开发主管部门备案。
应为事项正反记录核对
-/
def check_e556c6cd0450_29 : Rule :=
  ⟨"转让房地产开发项目，转让人和受让人", .duty, "签订房地产开发项目转让合同，并自土地使用权变更登记手续办理完毕之日起三十日内，持房地产开发项目转让合同到房地产开发主管部门备案"⟩
theorem rule_e556c6cd0450_29 (e : Evidence) :
    (review check_e556c6cd0450_29 e = present check_e556c6cd0450_29.mode ↔ eligible check_e556c6cd0450_29 e ∧
      e.confirms check_e556c6cd0450_29.conduct = .yes ∧ e.refutes check_e556c6cd0450_29.conduct = .no) ∧
    (review check_e556c6cd0450_29 e = absent check_e556c6cd0450_29.mode ↔ eligible check_e556c6cd0450_29 e ∧
      e.confirms check_e556c6cd0450_29.conduct = .no ∧ e.refutes check_e556c6cd0450_29.conduct = .yes) ∧
    (review check_e556c6cd0450_29 e = .conflict ↔ eligible check_e556c6cd0450_29 e ∧
      e.confirms check_e556c6cd0450_29.conduct = .yes ∧ e.refutes check_e556c6cd0450_29.conduct = .yes) :=
  outcomes check_e556c6cd0450_29 e
example : tests check_e556c6cd0450_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第四十七条（节选）　如遇票数相等不能确定当选人时，应当就票数相等的候选人再次投票，以得票多的当选。
应为事项正反记录核对
-/
def check_da67b11b6fa3_47 : Rule :=
  ⟨"如遇票数相等不能确定当选人时，", .duty, "就票数相等的候选人再次投票，以得票多的当选"⟩
theorem rule_da67b11b6fa3_47 (e : Evidence) :
    (review check_da67b11b6fa3_47 e = present check_da67b11b6fa3_47.mode ↔ eligible check_da67b11b6fa3_47 e ∧
      e.confirms check_da67b11b6fa3_47.conduct = .yes ∧ e.refutes check_da67b11b6fa3_47.conduct = .no) ∧
    (review check_da67b11b6fa3_47 e = absent check_da67b11b6fa3_47.mode ↔ eligible check_da67b11b6fa3_47 e ∧
      e.confirms check_da67b11b6fa3_47.conduct = .no ∧ e.refutes check_da67b11b6fa3_47.conduct = .yes) ∧
    (review check_da67b11b6fa3_47 e = .conflict ↔ eligible check_da67b11b6fa3_47 e ∧
      e.confirms check_da67b11b6fa3_47.conduct = .yes ∧ e.refutes check_da67b11b6fa3_47.conduct = .yes) :=
  outcomes check_da67b11b6fa3_47 e
example : tests check_da67b11b6fa3_47 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第二十八条（节选）　国民经济和社会发展五年规划纲要经中期评估需要作部分调整的，年度计划经人民代表大会批准后在执行过程中需要作部分调整的，县级以上人民政府应当将调整方案提请本级人民代表大会常务委员会审查和批准。
应为事项正反记录核对
-/
def check_b4591d5a5cb1_28 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要经中期评估需要作部分调整的，年度计划经人民代表大会批准后在执行过程中需要作部分调整的，县级以上人民政府", .duty, "将调整方案提请本级人民代表大会常务委员会审查和批准"⟩
theorem rule_b4591d5a5cb1_28 (e : Evidence) :
    (review check_b4591d5a5cb1_28 e = present check_b4591d5a5cb1_28.mode ↔ eligible check_b4591d5a5cb1_28 e ∧
      e.confirms check_b4591d5a5cb1_28.conduct = .yes ∧ e.refutes check_b4591d5a5cb1_28.conduct = .no) ∧
    (review check_b4591d5a5cb1_28 e = absent check_b4591d5a5cb1_28.mode ↔ eligible check_b4591d5a5cb1_28 e ∧
      e.confirms check_b4591d5a5cb1_28.conduct = .no ∧ e.refutes check_b4591d5a5cb1_28.conduct = .yes) ∧
    (review check_b4591d5a5cb1_28 e = .conflict ↔ eligible check_b4591d5a5cb1_28 e ∧
      e.confirms check_b4591d5a5cb1_28.conduct = .yes ∧ e.refutes check_b4591d5a5cb1_28.conduct = .yes) :=
  outcomes check_b4591d5a5cb1_28 e
example : tests check_b4591d5a5cb1_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第二十九条（节选）　常务委员会会议举行的三十日前，人民政府应当将预算调整方案提交本级人民代表大会有关专门委员会进行初步审查，或者送交本级人民代表大会常务委员会有关工作机构研究提出意见。
应为事项正反记录核对
-/
def check_b4591d5a5cb1_29 : Rule :=
  ⟨"常务委员会会议举行的三十日前，人民政府", .duty, "将预算调整方案提交本级人民代表大会有关专门委员会进行初步审查，或者送交本级人民代表大会常务委员会有关工作机构研究提出意见"⟩
theorem rule_b4591d5a5cb1_29 (e : Evidence) :
    (review check_b4591d5a5cb1_29 e = present check_b4591d5a5cb1_29.mode ↔ eligible check_b4591d5a5cb1_29 e ∧
      e.confirms check_b4591d5a5cb1_29.conduct = .yes ∧ e.refutes check_b4591d5a5cb1_29.conduct = .no) ∧
    (review check_b4591d5a5cb1_29 e = absent check_b4591d5a5cb1_29.mode ↔ eligible check_b4591d5a5cb1_29 e ∧
      e.confirms check_b4591d5a5cb1_29.conduct = .no ∧ e.refutes check_b4591d5a5cb1_29.conduct = .yes) ∧
    (review check_b4591d5a5cb1_29 e = .conflict ↔ eligible check_b4591d5a5cb1_29 e ∧
      e.confirms check_b4591d5a5cb1_29.conduct = .yes ∧ e.refutes check_b4591d5a5cb1_29.conduct = .yes) :=
  outcomes check_b4591d5a5cb1_29 e
example : tests check_b4591d5a5cb1_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d69c8b707f2
原文节选
第二十二条（节选）　被依法查处的生态环境违法企业的法定代表人以及相关责任人，应当接受生态环境主管部门组织的约谈。
应为事项正反记录核对
-/
def check_7edd445f21b1_22 : Rule :=
  ⟨"被依法查处的生态环境违法企业的法定代表人以及相关责任人，", .duty, "接受生态环境主管部门组织的约谈"⟩
theorem rule_7edd445f21b1_22 (e : Evidence) :
    (review check_7edd445f21b1_22 e = present check_7edd445f21b1_22.mode ↔ eligible check_7edd445f21b1_22 e ∧
      e.confirms check_7edd445f21b1_22.conduct = .yes ∧ e.refutes check_7edd445f21b1_22.conduct = .no) ∧
    (review check_7edd445f21b1_22 e = absent check_7edd445f21b1_22.mode ↔ eligible check_7edd445f21b1_22 e ∧
      e.confirms check_7edd445f21b1_22.conduct = .no ∧ e.refutes check_7edd445f21b1_22.conduct = .yes) ∧
    (review check_7edd445f21b1_22 e = .conflict ↔ eligible check_7edd445f21b1_22 e ∧
      e.confirms check_7edd445f21b1_22.conduct = .yes ∧ e.refutes check_7edd445f21b1_22.conduct = .yes) :=
  outcomes check_7edd445f21b1_22 e
example : tests check_7edd445f21b1_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
