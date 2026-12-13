import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第十九条（节选）　车辆修理、装饰、清洗等经营者应当在指定区域作业，配置废弃物收集设施，按规定处理污油、污水，不得妨碍门前道路通行或者占用公共区域堆放设备、废弃物。
义务和禁令分句分别核对
-/
def check_9c2b5acbd204_19 : Rule :=
  ⟨⟨"车辆修理、装饰、清洗等经营者", .duty, "在指定区域作业，配置废弃物收集设施，按规定处理污油、污水"⟩, ⟨"", .ban, "妨碍门前道路通行或者占用公共区域堆放设备、废弃物"⟩⟩
theorem rule_9c2b5acbd204_19 (a b : Evidence) :
    verified check_9c2b5acbd204_19.first a (review check_9c2b5acbd204_19 a b).1 ∧
    verified check_9c2b5acbd204_19.second b (review check_9c2b5acbd204_19 a b).2 :=
  verified_pair check_9c2b5acbd204_19 a b
example : tests check_9c2b5acbd204_19 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
