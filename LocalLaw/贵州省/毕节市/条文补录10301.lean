import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第六十二条（节选）　有关专门委员会和法工委可以对报送备案的规章进行主动审查，并可以根据需要进行专项审查。
选项和选项分句分别核对
-/
def check_637dda4ef60e_62 : Rule :=
  ⟨⟨"有关专门委员会和法工委", .option, "对报送备案的规章进行主动审查"⟩, ⟨"并", .option, "根据需要进行专项审查"⟩⟩
theorem rule_637dda4ef60e_62 (a b : Evidence) :
    verified check_637dda4ef60e_62.first a (review check_637dda4ef60e_62 a b).1 ∧
    verified check_637dda4ef60e_62.second b (review check_637dda4ef60e_62 a b).2 :=
  verified_pair check_637dda4ef60e_62 a b
example : tests check_637dda4ef60e_62 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第六十五条（节选）　市人民代表大会有关专门委员会和法工委应当将审查、研究情况向提出审查要求或者建议的国家机关、社会团体、企业事业组织以及公民反馈，并可以向社会公开。
义务和选项分句分别核对
-/
def check_637dda4ef60e_65 : Rule :=
  ⟨⟨"市人民代表大会有关专门委员会和法工委", .duty, "将审查、研究情况向提出审查要求或者建议的国家机关、社会团体、企业事业组织以及公民反馈"⟩, ⟨"并", .option, "向社会公开"⟩⟩
theorem rule_637dda4ef60e_65 (a b : Evidence) :
    verified check_637dda4ef60e_65.first a (review check_637dda4ef60e_65 a b).1 ∧
    verified check_637dda4ef60e_65.second b (review check_637dda4ef60e_65 a b).2 :=
  verified_pair check_637dda4ef60e_65 a b
example : tests check_637dda4ef60e_65 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《毕节市百里杜鹃风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c
原文节选
第二十二条（节选）　一级保护区内，除遵守本条例第二十条、第二十一条规定外，禁止建设宾馆、招待所、培训中心、疗养院以及与风景名胜资源保护无关的建筑物、构筑物和其他设施；已经建设的，应当按照风景名胜区规划，逐步迁出。
禁令和义务分句分别核对
-/
def check_8682d7e20e7c_22 : Rule :=
  ⟨⟨"一级保护区内，除遵守本条例第二十条、第二十一条规定外，", .ban, "建设宾馆、招待所、培训中心、疗养院以及与风景名胜资源保护无关的建筑物、构筑物和其他设施"⟩, ⟨"已经建设的，", .duty, "按照风景名胜区规划，逐步迁出"⟩⟩
theorem rule_8682d7e20e7c_22 (a b : Evidence) :
    verified check_8682d7e20e7c_22.first a (review check_8682d7e20e7c_22 a b).1 ∧
    verified check_8682d7e20e7c_22.second b (review check_8682d7e20e7c_22 a b).2 :=
  verified_pair check_8682d7e20e7c_22 a b
example : tests check_8682d7e20e7c_22 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
