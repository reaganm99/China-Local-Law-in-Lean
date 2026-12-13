import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第七十四条（节选）　市人民代表大会常务委员会法制工作委员会和有关的委员会，可以对报送备案的市人民政府规章进行主动审查，并可以根据需要组织开展专项审查、联合审查。
选项和选项分句分别核对
-/
def check_eda75d09a9c1_74 : Rule :=
  ⟨⟨"市人民代表大会常务委员会法制工作委员会和有关的委员会，", .option, "对报送备案的市人民政府规章进行主动审查"⟩, ⟨"并", .option, "根据需要组织开展专项审查、联合审查"⟩⟩
theorem rule_eda75d09a9c1_74 (a b : Evidence) :
    verified check_eda75d09a9c1_74.first a (review check_eda75d09a9c1_74 a b).1 ∧
    verified check_eda75d09a9c1_74.second b (review check_eda75d09a9c1_74 a b).2 :=
  verified_pair check_eda75d09a9c1_74 a b
example : tests check_eda75d09a9c1_74 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第七十五条（节选）　市人民代表大会专门委员会、常务委员会工作委员会在审查中认为市人民政府规章的内容同宪法、法律、行政法规、省地方性法规、市地方性法规或者省人民政府规章相抵触，或者存在合法性问题的，可以向市人民政府提出书面审查意见；也可以由法制委员会与有关的委员会、常务委员会法制工作委员会联合召开审查会议，要求市人民政府到会说明情况，再向其提出书面审查意见。
选项和选项分句分别核对
-/
def check_eda75d09a9c1_75 : Rule :=
  ⟨⟨"市人民代表大会专门委员会、常务委员会工作委员会在审查中认为市人民政府规章的内容同宪法、法律、行政法规、省地方性法规、市地方性法规或者省人民政府规章相抵触，或者存在合法性问题的，", .option, "向市人民政府提出书面审查意见"⟩, ⟨"也", .option, "由法制委员会与有关的委员会、常务委员会法制工作委员会联合召开审查会议，要求市人民政府到会说明情况，再向其提出书面审查意见"⟩⟩
theorem rule_eda75d09a9c1_75 (a b : Evidence) :
    verified check_eda75d09a9c1_75.first a (review check_eda75d09a9c1_75 a b).1 ∧
    verified check_eda75d09a9c1_75.second b (review check_eda75d09a9c1_75 a b).2 :=
  verified_pair check_eda75d09a9c1_75 a b
example : tests check_eda75d09a9c1_75 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第四十九条（节选）　单位或者个人装饰、修缮产生的建筑垃圾、渣土、废弃物，不得与生活垃圾混放，应当袋装堆放在指定的地点并及时清运。
禁令和义务分句分别核对
-/
def check_acb4bdf41d93_49 : Rule :=
  ⟨⟨"单位或者个人装饰、修缮产生的建筑垃圾、渣土、废弃物，", .ban, "与生活垃圾混放"⟩, ⟨"", .duty, "袋装堆放在指定的地点并及时清运"⟩⟩
theorem rule_acb4bdf41d93_49 (a b : Evidence) :
    verified check_acb4bdf41d93_49.first a (review check_acb4bdf41d93_49 a b).1 ∧
    verified check_acb4bdf41d93_49.second b (review check_acb4bdf41d93_49 a b).2 :=
  verified_pair check_acb4bdf41d93_49 a b
example : tests check_acb4bdf41d93_49 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第五十条（节选）　禁止将带泥沙及有害物的污水排入城市排水管道和河流；禁止在道路上搅拌砂浆、混凝土。
禁令和禁令分句分别核对
-/
def check_acb4bdf41d93_50 : Rule :=
  ⟨⟨"", .ban, "将带泥沙及有害物的污水排入城市排水管道和河流"⟩, ⟨"", .ban, "在道路上搅拌砂浆、混凝土"⟩⟩
theorem rule_acb4bdf41d93_50 (a b : Evidence) :
    verified check_acb4bdf41d93_50.first a (review check_acb4bdf41d93_50 a b).1 ∧
    verified check_acb4bdf41d93_50.second b (review check_acb4bdf41d93_50 a b).2 :=
  verified_pair check_acb4bdf41d93_50 a b
example : tests check_acb4bdf41d93_50 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
