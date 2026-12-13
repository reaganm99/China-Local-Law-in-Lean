import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《伊犁哈萨克自治州渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba
原文节选
第三十七条（节选）　位于自然保护区、饮用水水源保护区、湿地等法定保护水域的渔业资源保护应符合相关法律法规的规定。
单字义务词与主语或事项与履行记录
-/
def check_44a28eeead2a_37 : Rule :=
  ⟨"位于自然保护区、饮用水水源保护区、湿地等法定保护水域的渔业资源保护", .subject, "应符合相关法律法规的规定"⟩
theorem rule_44a28eeead2a_37 (e : Evidence) :
    review check_44a28eeead2a_37 e = .supports ↔ e.scope check_44a28eeead2a_37.lead = .yes ∧
      e.subject check_44a28eeead2a_37.lead = .yes ∧ frameMatches check_44a28eeead2a_37 e = .yes ∧ e.excepted = .no ∧
      found check_44a28eeead2a_37 e true = true ∧ found check_44a28eeead2a_37 e false = false :=
  support_iff check_44a28eeead2a_37 e
example : tests check_44a28eeead2a_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第四十一条（节选）　施工单位在建设活动中产生的弃渣、弃土存放须按照环境影响评价和水土保持方案的要求采取相应的工程措施；
单字义务词与主语或事项与履行记录
-/
def check_b9019dab9155_41 : Rule :=
  ⟨"施工单位在建设活动中产生的弃渣、弃土存放", .subject, "须按照环境影响评价和水土保持方案的要求采取相应的工程措施"⟩
theorem rule_b9019dab9155_41 (e : Evidence) :
    review check_b9019dab9155_41 e = .supports ↔ e.scope check_b9019dab9155_41.lead = .yes ∧
      e.subject check_b9019dab9155_41.lead = .yes ∧ frameMatches check_b9019dab9155_41 e = .yes ∧ e.excepted = .no ∧
      found check_b9019dab9155_41 e true = true ∧ found check_b9019dab9155_41 e false = false :=
  support_iff check_b9019dab9155_41 e
example : tests check_b9019dab9155_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
