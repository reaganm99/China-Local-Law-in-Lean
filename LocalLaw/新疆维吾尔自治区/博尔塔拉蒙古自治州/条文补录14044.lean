import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第十三条（节选）　赛里木湖一级保护区范围内，除在观赏区域内设置步行道、自行车道和马道外，不得建设其他与自然风景保护无关的设施，不得设置住宿场馆。
禁令和禁令分句分别核对
-/
def check_3f5eb158991d_13 : Rule :=
  ⟨⟨"赛里木湖一级保护区范围内，除在观赏区域内设置步行道、自行车道和马道外，", .ban, "建设其他与自然风景保护无关的设施"⟩, ⟨"", .ban, "设置住宿场馆"⟩⟩
theorem rule_3f5eb158991d_13 (a b : Evidence) :
    verified check_3f5eb158991d_13.first a (review check_3f5eb158991d_13 a b).1 ∧
    verified check_3f5eb158991d_13.second b (review check_3f5eb158991d_13 a b).2 :=
  verified_pair check_3f5eb158991d_13 a b
example : tests check_3f5eb158991d_13 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第三十条（节选）　赛里木湖管理机构应当完善基础交通设施，配备清洁能源型的交通工具，旅游线路的确定，应当符合生态环境保护的要求。
义务和义务分句分别核对
-/
def check_3f5eb158991d_30 : Rule :=
  ⟨⟨"赛里木湖管理机构", .duty, "完善基础交通设施，配备清洁能源型的交通工具，旅游线路的确定"⟩, ⟨"", .duty, "符合生态环境保护的要求"⟩⟩
theorem rule_3f5eb158991d_30 (a b : Evidence) :
    verified check_3f5eb158991d_30.first a (review check_3f5eb158991d_30 a b).1 ∧
    verified check_3f5eb158991d_30.second b (review check_3f5eb158991d_30 a b).2 :=
  verified_pair check_3f5eb158991d_30 a b
example : tests check_3f5eb158991d_30 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
