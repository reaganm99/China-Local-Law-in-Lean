import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《烟台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d36570fc33f08
原文节选
第二十条（节选）　禁止丢弃犬只尸体，禁止买卖病死犬只。
禁令和禁令分句分别核对
-/
def check_65ac9a69cffc_20 : Rule :=
  ⟨⟨"", .ban, "丢弃犬只尸体"⟩, ⟨"", .ban, "买卖病死犬只"⟩⟩
theorem rule_65ac9a69cffc_20 (a b : Evidence) :
    verified check_65ac9a69cffc_20.first a (review check_65ac9a69cffc_20 a b).1 ∧
    verified check_65ac9a69cffc_20.second b (review check_65ac9a69cffc_20 a b).2 :=
  verified_pair check_65ac9a69cffc_20 a b
example : tests check_65ac9a69cffc_20 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《烟台市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c
原文节选
第十九条（节选）　在一般保护名录山体保护控制线内，任何单位和个人不得擅自从事本条例第十七条第一款第一项至第五项规定的行为；不得从事本条例第十七条第一款第六项至第十项规定的行为。
禁令和禁令分句分别核对
-/
def check_7fc810291c8b_19 : Rule :=
  ⟨⟨"在一般保护名录山体保护控制线内，任何单位和个人", .ban, "擅自从事本条例第十七条第一款第一项至第五项规定的行为"⟩, ⟨"", .ban, "从事本条例第十七条第一款第六项至第十项规定的行为"⟩⟩
theorem rule_7fc810291c8b_19 (a b : Evidence) :
    verified check_7fc810291c8b_19.first a (review check_7fc810291c8b_19 a b).1 ∧
    verified check_7fc810291c8b_19.second b (review check_7fc810291c8b_19 a b).2 :=
  verified_pair check_7fc810291c8b_19 a b
example : tests check_7fc810291c8b_19 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第四十七条（节选）　任何单位和个人不得利用数据、算法、流量损害他人合法权益，妨碍、破坏其他平台和应用独立运行，不得对消费者实施不公平的差别待遇和选择限制。
禁令和禁令分句分别核对
-/
def check_2e22afbcfe0a_47 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "利用数据、算法、流量损害他人合法权益，妨碍、破坏其他平台和应用独立运行"⟩, ⟨"", .ban, "对消费者实施不公平的差别待遇和选择限制"⟩⟩
theorem rule_2e22afbcfe0a_47 (a b : Evidence) :
    verified check_2e22afbcfe0a_47.first a (review check_2e22afbcfe0a_47 a b).1 ∧
    verified check_2e22afbcfe0a_47.second b (review check_2e22afbcfe0a_47 a b).2 :=
  verified_pair check_2e22afbcfe0a_47 a b
example : tests check_2e22afbcfe0a_47 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第十条（节选）　任何单位和个人有权对不文明行为予以劝阻、制止，并可以向有关部门投诉、举报。
权利和选项分句分别核对
-/
def check_b4325cb4e769_10 : Rule :=
  ⟨⟨"任何单位和个人", .right, "对不文明行为予以劝阻、制止"⟩, ⟨"并", .option, "向有关部门投诉、举报"⟩⟩
theorem rule_b4325cb4e769_10 (a b : Evidence) :
    verified check_b4325cb4e769_10.first a (review check_b4325cb4e769_10 a b).1 ∧
    verified check_b4325cb4e769_10.second b (review check_b4325cb4e769_10 a b).2 :=
  verified_pair check_b4325cb4e769_10 a b
example : tests check_b4325cb4e769_10 =
    [.exercised, .chosen, .exercised, .unused, .unexercised, .chosen, .unexercised, .unused, .outside, .chosen,
     .unexercised, .outside, .pending, .chosen, .unexercised, .pending] := by rfl

end LocalLaw.Supplement
