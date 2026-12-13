import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《威海市温泉资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3580269232e3
原文节选
第二十条（节选）　已完成勘探任务的温泉勘查工程井孔，因无法完成施工而未投入使用、报废、依法应当停止取水的温泉井，应当由温泉资源勘查或者开采单位按照国家相关技术规范进行封井或者回填处理，并将处理情况及时向所在区（县级市）人民政府自然资源主管部门和水行政主管部门报告。
义务和义务分句分别核对
-/
def check_5aebaae81f5b_20 : Rule :=
  ⟨⟨"已完成勘探任务的温泉勘查工程井孔，因无法完成施工而未投入使用、报废、依法", .duty, "停止取水的温泉井"⟩, ⟨"", .duty, "由温泉资源勘查或者开采单位按照国家相关技术规范进行封井或者回填处理，并将处理情况及时向所在区（县级市）人民政府自然资源主管部门和水行政主管部门报告"⟩⟩
theorem rule_5aebaae81f5b_20 (a b : Evidence) :
    verified check_5aebaae81f5b_20.first a (review check_5aebaae81f5b_20 a b).1 ∧
    verified check_5aebaae81f5b_20.second b (review check_5aebaae81f5b_20 a b).2 :=
  verified_pair check_5aebaae81f5b_20 a b
example : tests check_5aebaae81f5b_20 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第四十三条（节选）　公众应当遵守公园、广场的管理规定，举止文明，爱护花草树木和各类设施设备，不得有危害他人人身安全和妨碍社会秩序管理的行为。
义务和禁令分句分别核对
-/
def check_a351da003a05_43 : Rule :=
  ⟨⟨"公众", .duty, "遵守公园、广场的管理规定，举止文明，爱护花草树木和各类设施设备"⟩, ⟨"", .ban, "有危害他人人身安全和妨碍社会秩序管理的行为"⟩⟩
theorem rule_a351da003a05_43 (a b : Evidence) :
    verified check_a351da003a05_43.first a (review check_a351da003a05_43 a b).1 ∧
    verified check_a351da003a05_43.second b (review check_a351da003a05_43 a b).2 :=
  verified_pair check_a351da003a05_43 a b
example : tests check_a351da003a05_43 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
