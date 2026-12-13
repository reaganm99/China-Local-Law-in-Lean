import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第五十九条（节选）　有关专门委员会和法制工作机构可以对报送备案的规章进行主动审查，并可以根据需要进行专项审查。
选项和选项分句分别核对
-/
def check_f014f29b09b3_59 : Rule :=
  ⟨⟨"有关专门委员会和法制工作机构", .option, "对报送备案的规章进行主动审查"⟩, ⟨"并", .option, "根据需要进行专项审查"⟩⟩
theorem rule_f014f29b09b3_59 (a b : Evidence) :
    verified check_f014f29b09b3_59.first a (review check_f014f29b09b3_59 a b).1 ∧
    verified check_f014f29b09b3_59.second b (review check_f014f29b09b3_59 a b).2 :=
  verified_pair check_f014f29b09b3_59 a b
example : tests check_f014f29b09b3_59 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第六十条（节选）　有关专门委员会和法制工作机构对市人民政府报备的规章进行审查，认为其与宪法、法律、行政法规、省、市地方性法规相抵触或者存在合法性问题的，可以向制定机关提出书面审查意见、研究意见；也可以由法制委员会与有关专门委员会和法制工作机构召开联合审查会议，要求制定机关到会说明情况，再向制定机关提出书面审查意见。
选项和选项分句分别核对
-/
def check_f014f29b09b3_60 : Rule :=
  ⟨⟨"有关专门委员会和法制工作机构对市人民政府报备的规章进行审查，认为其与宪法、法律、行政法规、省、市地方性法规相抵触或者存在合法性问题的，", .option, "向制定机关提出书面审查意见、研究意见"⟩, ⟨"也", .option, "由法制委员会与有关专门委员会和法制工作机构召开联合审查会议，要求制定机关到会说明情况，再向制定机关提出书面审查意见"⟩⟩
theorem rule_f014f29b09b3_60 (a b : Evidence) :
    verified check_f014f29b09b3_60.first a (review check_f014f29b09b3_60 a b).1 ∧
    verified check_f014f29b09b3_60.second b (review check_f014f29b09b3_60 a b).2 :=
  verified_pair check_f014f29b09b3_60 a b
example : tests check_f014f29b09b3_60 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《安顺市虹山湖公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e176b273dc
原文节选
第二十一条（节选）　在虹山湖公园内从事经营活动的经营者，不得在核定的经营场所外擅自摆摊设点和扩大经营场地，有关行政主管部门应当加强对经营活动的监督管理，维护公园内正常的经营秩序。
禁令和义务分句分别核对
-/
def check_5948e66cd92b_21 : Rule :=
  ⟨⟨"在虹山湖公园内从事经营活动的经营者，", .ban, "在核定的经营场所外擅自摆摊设点和扩大经营场地"⟩, ⟨"有关行政主管部门", .duty, "加强对经营活动的监督管理，维护公园内正常的经营秩序"⟩⟩
theorem rule_5948e66cd92b_21 (a b : Evidence) :
    verified check_5948e66cd92b_21.first a (review check_5948e66cd92b_21 a b).1 ∧
    verified check_5948e66cd92b_21.second b (review check_5948e66cd92b_21 a b).2 :=
  verified_pair check_5948e66cd92b_21 a b
example : tests check_5948e66cd92b_21 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
