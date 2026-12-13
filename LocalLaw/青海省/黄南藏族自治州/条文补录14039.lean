import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第二十七条（节选）　优秀传统文化展示和利用应当尊重历史原貌的真实性，禁止歪曲、贬损其历史文化价值。
义务和禁令分句分别核对
-/
def check_a2c899b65792_27 : Rule :=
  ⟨⟨"优秀传统文化展示和利用", .duty, "尊重历史原貌的真实性"⟩, ⟨"", .ban, "歪曲、贬损其历史文化价值"⟩⟩
theorem rule_a2c899b65792_27 (a b : Evidence) :
    verified check_a2c899b65792_27.first a (review check_a2c899b65792_27 a b).1 ∧
    verified check_a2c899b65792_27.second b (review check_a2c899b65792_27 a b).2 :=
  verified_pair check_a2c899b65792_27 a b
example : tests check_a2c899b65792_27 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第十条（节选）　自治州、县（市）人民政府相关部门应当按照有关规定开展平安建设相关业务数据采集、研判、运用、共享等工作，及时向数字平安系统提供相关信息，做到信息和资料真实、完整、准确，不得瞒报、漏报、迟报、谎报、拒报。
义务和禁令分句分别核对
-/
def check_f6c8d4063a37_10 : Rule :=
  ⟨⟨"自治州、县（市）人民政府相关部门", .duty, "按照有关规定开展平安建设相关业务数据采集、研判、运用、共享等工作，及时向数字平安系统提供相关信息，做到信息和资料真实、完整、准确"⟩, ⟨"", .ban, "瞒报、漏报、迟报、谎报、拒报"⟩⟩
theorem rule_f6c8d4063a37_10 (a b : Evidence) :
    verified check_f6c8d4063a37_10.first a (review check_f6c8d4063a37_10 a b).1 ∧
    verified check_f6c8d4063a37_10.second b (review check_f6c8d4063a37_10 a b).2 :=
  verified_pair check_f6c8d4063a37_10 a b
example : tests check_f6c8d4063a37_10 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《黄南藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5
原文节选
第二十八条（节选）　在自治州行政区域内进行非物质文化遗产参观、考察、观摩等活动，应当尊重非物质文化遗产真实形态和文化内涵，遵守有关法律、法规的规定，尊重各民族的民风民俗，不得从事有损非物质文化遗产经济、文化价值和公共利益的行为。
义务和禁令分句分别核对
-/
def check_dd80a416f643_28 : Rule :=
  ⟨⟨"在自治州行政区域内进行非物质文化遗产参观、考察、观摩等活动，", .duty, "尊重非物质文化遗产真实形态和文化内涵，遵守有关法律、法规的规定，尊重各民族的民风民俗"⟩, ⟨"", .ban, "从事有损非物质文化遗产经济、文化价值和公共利益的行为"⟩⟩
theorem rule_dd80a416f643_28 (a b : Evidence) :
    verified check_dd80a416f643_28.first a (review check_dd80a416f643_28 a b).1 ∧
    verified check_dd80a416f643_28.second b (review check_dd80a416f643_28 a b).2 :=
  verified_pair check_dd80a416f643_28 a b
example : tests check_dd80a416f643_28 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
