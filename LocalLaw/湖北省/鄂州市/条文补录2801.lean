import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第二十三条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_0e62c40738f6_23 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_0e62c40738f6_23 (e : Evidence) :
    review check_0e62c40738f6_23 e = .met ↔ fulfilled check_0e62c40738f6_23 e :=
  met_iff check_0e62c40738f6_23 e
example : tests check_0e62c40738f6_23 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第三十五条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_0e62c40738f6_35 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_0e62c40738f6_35 (e : Evidence) :
    review check_0e62c40738f6_35 e = .met ↔ fulfilled check_0e62c40738f6_35 e :=
  met_iff check_0e62c40738f6_35 e
example : tests check_0e62c40738f6_35 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第四十二条（节选）　常务委员会会议审议法规案，应当邀请有关的市人民代表大会代表列席会议，
邀请职责核对
-/
def check_0e62c40738f6_42 : Rule := ⟨"常务委员会会议审议法规案，", .procedure, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_0e62c40738f6_42 (e : Evidence) :
    review check_0e62c40738f6_42 e = .met ↔ fulfilled check_0e62c40738f6_42 e :=
  met_iff check_0e62c40738f6_42 e
example : tests check_0e62c40738f6_42 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第四十六条（节选）　拟提请常务委员会会议表决的法规案，常务委员会工作机构应当组织对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
组织职责核对
-/
def check_0e62c40738f6_46 : Rule := ⟨"拟提请常务委员会会议表决的法规案，常务委员会工作机构", .coordination, "组织", "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_0e62c40738f6_46 (e : Evidence) :
    review check_0e62c40738f6_46 e = .met ↔ fulfilled check_0e62c40738f6_46 e :=
  met_iff check_0e62c40738f6_46 e
example : tests check_0e62c40738f6_46 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鄂州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08df547be6ae0
原文节选
第七条（节选）　各级人民政府及有关部门和报刊、广播、电视、网络等媒体应当加强餐饮服务业油烟污染防治宣传，
加强工作力度核对
-/
def check_641d34ee6e63_7 : Rule := ⟨"各级人民政府及有关部门和报刊、广播、电视、网络等媒体", .strengthen, "加强", "餐饮服务业油烟污染防治宣传"⟩
theorem rule_641d34ee6e63_7 (e : Evidence) :
    review check_641d34ee6e63_7 e = .met ↔ fulfilled check_641d34ee6e63_7 e :=
  met_iff check_641d34ee6e63_7 e
example : tests check_641d34ee6e63_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
