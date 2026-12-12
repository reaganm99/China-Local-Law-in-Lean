import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《汉中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79fc1e7307ed
原文节选
第六条（节选）　本市各级人民政府和有关部门、新闻媒体应当加强社会公德教育和养犬知识宣传，
加强工作力度核对
-/
def check_433b3eab09f7_6 : Rule := ⟨"本市各级人民政府和有关部门、新闻媒体", .strengthen, "加强", "社会公德教育和养犬知识宣传"⟩
theorem rule_433b3eab09f7_6 (e : Evidence) :
    review check_433b3eab09f7_6 e = .met ↔ fulfilled check_433b3eab09f7_6 e :=
  met_iff check_433b3eab09f7_6 e
example : tests check_433b3eab09f7_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第十三条（节选）　专门委员会和工作委员会进行立法调研，应当邀请有关的市人民代表大会代表参加。
邀请职责核对
-/
def check_38e1a8e9af7a_13 : Rule := ⟨"专门委员会和工作委员会进行立法调研，", .procedure, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_38e1a8e9af7a_13 (e : Evidence) :
    review check_38e1a8e9af7a_13 e = .met ↔ fulfilled check_38e1a8e9af7a_13 e :=
  met_iff check_38e1a8e9af7a_13 e
example : tests check_38e1a8e9af7a_13 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第十五条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_38e1a8e9af7a_15 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_38e1a8e9af7a_15 (e : Evidence) :
    review check_38e1a8e9af7a_15 e = .met ↔ fulfilled check_38e1a8e9af7a_15 e :=
  met_iff check_38e1a8e9af7a_15 e
example : tests check_38e1a8e9af7a_15 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第二十八条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_38e1a8e9af7a_28 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_38e1a8e9af7a_28 (e : Evidence) :
    review check_38e1a8e9af7a_28 e = .met ↔ fulfilled check_38e1a8e9af7a_28 e :=
  met_iff check_38e1a8e9af7a_28 e
example : tests check_38e1a8e9af7a_28 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第三条（节选）　大气污染防治，应当加强对燃煤、工业、机动车船、非道路移动机械、扬尘、农业等大气污染的综合防治，
加强工作力度核对
-/
def check_dec71b6852e1_3 : Rule := ⟨"大气污染防治，", .strengthen, "加强", "对燃煤、工业、机动车船、非道路移动机械、扬尘、农业等大气污染的综合防治"⟩
theorem rule_dec71b6852e1_3 (e : Evidence) :
    review check_dec71b6852e1_3 e = .met ↔ fulfilled check_dec71b6852e1_3 e :=
  met_iff check_dec71b6852e1_3 e
example : tests check_dec71b6852e1_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第三十三条（节选）　汉江流域旅游景区、景点和乡村旅游经营集中的地方应当加强公共卫生管理，
加强工作力度核对
-/
def check_119ab8d99c60_33 : Rule := ⟨"汉江流域旅游景区、景点和乡村旅游经营集中的地方", .strengthen, "加强", "公共卫生管理"⟩
theorem rule_119ab8d99c60_33 (e : Evidence) :
    review check_119ab8d99c60_33 e = .met ↔ fulfilled check_119ab8d99c60_33 e :=
  met_iff check_119ab8d99c60_33 e
example : tests check_119ab8d99c60_33 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《汉中市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac161064c89
原文节选
第十七条（节选）　市、县（区）财政、审计、文化等部门应当加强对陕南民歌保护专项资金的监督管理，
加强工作力度核对
-/
def check_9d6f774e93e3_17 : Rule := ⟨"市、县（区）财政、审计、文化等部门", .strengthen, "加强", "对陕南民歌保护专项资金的监督管理"⟩
theorem rule_9d6f774e93e3_17 (e : Evidence) :
    review check_9d6f774e93e3_17 e = .met ↔ fulfilled check_9d6f774e93e3_17 e :=
  met_iff check_9d6f774e93e3_17 e
example : tests check_9d6f774e93e3_17 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《汉中藤编保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28eaed270d4d
原文节选
第十四条（节选）　报刊、广播、电视、网络等媒体应当加强汉中藤编等非物质文化遗产的宣传推广，
加强工作力度核对
-/
def check_b990a0f55b61_14 : Rule := ⟨"报刊、广播、电视、网络等媒体", .strengthen, "加强", "汉中藤编等非物质文化遗产的宣传推广"⟩
theorem rule_b990a0f55b61_14 (e : Evidence) :
    review check_b990a0f55b61_14 e = .met ↔ fulfilled check_b990a0f55b61_14 e :=
  met_iff check_b990a0f55b61_14 e
example : tests check_b990a0f55b61_14 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《汉中藤编保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28eaed270d4d
原文节选
第十八条（节选）　市、县（区）文化、农业农村等主管部门应当加强汉中藤编生产性保护，
加强工作力度核对
-/
def check_b990a0f55b61_18 : Rule := ⟨"市、县（区）文化、农业农村等主管部门", .strengthen, "加强", "汉中藤编生产性保护"⟩
theorem rule_b990a0f55b61_18 (e : Evidence) :
    review check_b990a0f55b61_18 e = .met ↔ fulfilled check_b990a0f55b61_18 e :=
  met_iff check_b990a0f55b61_18 e
example : tests check_b990a0f55b61_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
