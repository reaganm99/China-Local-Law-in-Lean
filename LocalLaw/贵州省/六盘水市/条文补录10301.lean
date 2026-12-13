import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第六十一条（节选）　有关专门委员会和法制工作机构可以对报送备案的规章进行主动审查，并可以根据需要进行专项审查。
选项和选项分句分别核对
-/
def check_d653614b330a_61 : Rule :=
  ⟨⟨"有关专门委员会和法制工作机构", .option, "对报送备案的规章进行主动审查"⟩, ⟨"并", .option, "根据需要进行专项审查"⟩⟩
theorem rule_d653614b330a_61 (a b : Evidence) :
    verified check_d653614b330a_61.first a (review check_d653614b330a_61 a b).1 ∧
    verified check_d653614b330a_61.second b (review check_d653614b330a_61 a b).2 :=
  verified_pair check_d653614b330a_61 a b
example : tests check_d653614b330a_61 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第六十二条（节选）　有关专门委员会和法制工作机构对报送备案的规章进行审查，认为其与宪法、法律、行政法规、省地方性法规、市地方性法规相抵触，或者存在合法性问题的，可以向制定机关提出书面审查意见；也可以由法制委员会与有关专门委员会、法制工作机构召开联合审查会议，要求制定机关到会说明情况，再向制定机关提出书面审查意见。
选项和选项分句分别核对
-/
def check_d653614b330a_62 : Rule :=
  ⟨⟨"有关专门委员会和法制工作机构对报送备案的规章进行审查，认为其与宪法、法律、行政法规、省地方性法规、市地方性法规相抵触，或者存在合法性问题的，", .option, "向制定机关提出书面审查意见"⟩, ⟨"也", .option, "由法制委员会与有关专门委员会、法制工作机构召开联合审查会议，要求制定机关到会说明情况，再向制定机关提出书面审查意见"⟩⟩
theorem rule_d653614b330a_62 (a b : Evidence) :
    verified check_d653614b330a_62.first a (review check_d653614b330a_62 a b).1 ∧
    verified check_d653614b330a_62.second b (review check_d653614b330a_62 a b).2 :=
  verified_pair check_d653614b330a_62 a b
example : tests check_d653614b330a_62 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文节选
第三十二条（节选）　生活垃圾应当分类收集、分类运输，禁止将已分类投放的生活垃圾混合收集、运输。
义务和禁令分句分别核对
-/
def check_df16c6745c49_32 : Rule :=
  ⟨⟨"生活垃圾", .duty, "分类收集、分类运输"⟩, ⟨"", .ban, "将已分类投放的生活垃圾混合收集、运输"⟩⟩
theorem rule_df16c6745c49_32 (a b : Evidence) :
    verified check_df16c6745c49_32.first a (review check_df16c6745c49_32 a b).1 ∧
    verified check_df16c6745c49_32.second b (review check_df16c6745c49_32 a b).2 :=
  verified_pair check_df16c6745c49_32 a b
example : tests check_df16c6745c49_32 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
