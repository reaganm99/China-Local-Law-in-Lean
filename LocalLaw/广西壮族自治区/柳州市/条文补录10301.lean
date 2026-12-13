import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第四十条（节选）　建筑物、构筑物是历史建筑的，不动产登记机构应当在不动产登记簿和不动产权属证书中注明，城乡规划主管部门应当在建设工程规划许可证的附图、附件中载明保护要求。
义务和义务分句分别核对
-/
def check_9134ee6f3886_40 : Rule :=
  ⟨⟨"建筑物、构筑物是历史建筑的，不动产登记机构", .duty, "在不动产登记簿和不动产权属证书中注明"⟩, ⟨"城乡规划主管部门", .duty, "在建设工程规划许可证的附图、附件中载明保护要求"⟩⟩
theorem rule_9134ee6f3886_40 (a b : Evidence) :
    verified check_9134ee6f3886_40.first a (review check_9134ee6f3886_40 a b).1 ∧
    verified check_9134ee6f3886_40.second b (review check_9134ee6f3886_40 a b).2 :=
  verified_pair check_9134ee6f3886_40 a b
example : tests check_9134ee6f3886_40 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第三十七条（节选）　保护柳江流域生态环境保护范围内的洲岛景观，对于适于游览的洲岛应当以自然景观为主，禁止与自然景观不相协调的建设活动。
义务和禁令分句分别核对
-/
def check_ced97e37df00_37 : Rule :=
  ⟨⟨"保护柳江流域生态环境保护范围内的洲岛景观，对于适于游览的洲岛", .duty, "以自然景观为主"⟩, ⟨"", .ban, "与自然景观不相协调的建设活动"⟩⟩
theorem rule_ced97e37df00_37 (a b : Evidence) :
    verified check_ced97e37df00_37.first a (review check_ced97e37df00_37 a b).1 ∧
    verified check_ced97e37df00_37.second b (review check_ced97e37df00_37 a b).2 :=
  verified_pair check_ced97e37df00_37 a b
example : tests check_ced97e37df00_37 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第五十七条（节选）　有关的专门委员会、常务委员会法制工作机构应当将审查情况向提出审查要求或者建议的国家机关、社会团体、企业事业组织以及公民反馈，并可以向社会公开。
义务和选项分句分别核对
-/
def check_625dff11d637_57 : Rule :=
  ⟨⟨"有关的专门委员会、常务委员会法制工作机构", .duty, "将审查情况向提出审查要求或者建议的国家机关、社会团体、企业事业组织以及公民反馈"⟩, ⟨"并", .option, "向社会公开"⟩⟩
theorem rule_625dff11d637_57 (a b : Evidence) :
    verified check_625dff11d637_57.first a (review check_625dff11d637_57 a b).1 ∧
    verified check_625dff11d637_57.second b (review check_625dff11d637_57 a b).2 :=
  verified_pair check_625dff11d637_57 a b
example : tests check_625dff11d637_57 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

end LocalLaw.Supplement
