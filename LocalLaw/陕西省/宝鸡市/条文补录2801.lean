import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《宝鸡市周原遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943aaa21683aa6
原文节选
第二十七条（节选）　在不破坏周原遗址本体的前提下，市人民政府、遗址所在地的县人民政府应当加强周原遗址的合理利用，
加强工作力度核对
-/
def check_9abb529e6cd5_27 : Rule := ⟨"在不破坏周原遗址本体的前提下，市人民政府、遗址所在地的县人民政府", .strengthen, "加强", "周原遗址的合理利用"⟩
theorem rule_9abb529e6cd5_27 (e : Evidence) :
    review check_9abb529e6cd5_27 e = .met ↔ fulfilled check_9abb529e6cd5_27 e :=
  met_iff check_9abb529e6cd5_27 e
example : tests check_9abb529e6cd5_27 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第十三条（节选）　专门委员会和工作委员会进行立法调研，应当邀请有关的市人民代表大会代表参加。
邀请职责核对
-/
def check_b74a5cc24ea3_13 : Rule := ⟨"专门委员会和工作委员会进行立法调研，", .procedure, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_b74a5cc24ea3_13 (e : Evidence) :
    review check_b74a5cc24ea3_13 e = .met ↔ fulfilled check_b74a5cc24ea3_13 e :=
  met_iff check_b74a5cc24ea3_13 e
example : tests check_b74a5cc24ea3_13 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第十五条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_b74a5cc24ea3_15 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_b74a5cc24ea3_15 (e : Evidence) :
    review check_b74a5cc24ea3_15 e = .met ↔ fulfilled check_b74a5cc24ea3_15 e :=
  met_iff check_b74a5cc24ea3_15 e
example : tests check_b74a5cc24ea3_15 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第二十七条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_b74a5cc24ea3_27 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_b74a5cc24ea3_27 (e : Evidence) :
    review check_b74a5cc24ea3_27 e = .met ↔ fulfilled check_b74a5cc24ea3_27 e :=
  met_iff check_b74a5cc24ea3_27 e
example : tests check_b74a5cc24ea3_27 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第五十二条（节选）　市人民代表大会有关的专门委员会、常务委员会有关的工作委员会和办公室应当督促立法规划、立法计划落实。
督促职责核对
-/
def check_b74a5cc24ea3_52 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会有关的工作委员会和办公室", .procedure, "督促", "立法规划、立法计划落实"⟩
theorem rule_b74a5cc24ea3_52 (e : Evidence) :
    review check_b74a5cc24ea3_52 e = .met ↔ fulfilled check_b74a5cc24ea3_52 e :=
  met_iff check_b74a5cc24ea3_52 e
example : tests check_b74a5cc24ea3_52 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宝鸡市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215f985264ab
原文节选
第十三条（节选）　市、县（区）文化和旅游主管部门对本级人民政府批准公布的非物质文化遗产代表性项目应当组织制定保护规划。
组织职责核对
-/
def check_9ccd462ab41d_13 : Rule := ⟨"市、县（区）文化和旅游主管部门对本级人民政府批准公布的非物质文化遗产代表性项目", .coordination, "组织", "制定保护规划"⟩
theorem rule_9ccd462ab41d_13 (e : Evidence) :
    review check_9ccd462ab41d_13 e = .met ↔ fulfilled check_9ccd462ab41d_13 e :=
  met_iff check_9ccd462ab41d_13 e
example : tests check_9ccd462ab41d_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文节选
第二十九条（节选）　市、县（区）人民政府应当组织有关部门监测、评估本行政区域内饮用水水源的水质安全状况。
组织职责核对
-/
def check_5fac70c1f092_29 : Rule := ⟨"市、县（区）人民政府", .coordination, "组织", "有关部门监测、评估本行政区域内饮用水水源的水质安全状况"⟩
theorem rule_5fac70c1f092_29 (e : Evidence) :
    review check_5fac70c1f092_29 e = .met ↔ fulfilled check_5fac70c1f092_29 e :=
  met_iff check_5fac70c1f092_29 e
example : tests check_5fac70c1f092_29 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
