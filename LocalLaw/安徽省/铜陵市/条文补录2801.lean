import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《铜陵市城市生活污水排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a388d625436
原文节选
第六条（节选）　需要接入城市生活污水排放设施的新建、改建、扩建建设工程，自然资源和规划部门在依法核发建设工程规划许可证时，应当征求城市生活污水排放主管部门的意见。
征求职责核对
-/
def check_0ab94f3eed60_6 : Rule := ⟨"需要接入城市生活污水排放设施的新建、改建、扩建建设工程，自然资源和规划部门在依法核发建设工程规划许可证时，", .procedure, "征求", "城市生活污水排放主管部门的意见"⟩
theorem rule_0ab94f3eed60_6 (e : Evidence) :
    review check_0ab94f3eed60_6 e = .met ↔ fulfilled check_0ab94f3eed60_6 e :=
  met_iff check_0ab94f3eed60_6 e
example : tests check_0ab94f3eed60_6 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《铜陵市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164cf390647063a
原文节选
第九条（节选）　编制城市绿地系统规划，有关部门报批前应当组织专家论证，
组织职责核对
-/
def check_118ab32d3244_9 : Rule := ⟨"编制城市绿地系统规划，有关部门报批前", .coordination, "组织", "专家论证"⟩
theorem rule_118ab32d3244_9 (e : Evidence) :
    review check_118ab32d3244_9 e = .met ↔ fulfilled check_118ab32d3244_9 e :=
  met_iff check_118ab32d3244_9 e
example : tests check_118ab32d3244_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《铜陵市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
原文节选
第二十九条（节选）　教育主管部门和教育机构应当推进文明校园建设，
推进职责核对
-/
def check_96e99a09e514_29 : Rule := ⟨"教育主管部门和教育机构", .promotion, "推进", "文明校园建设"⟩
theorem rule_96e99a09e514_29 (e : Evidence) :
    review check_96e99a09e514_29 e = .met ↔ fulfilled check_96e99a09e514_29 e :=
  met_iff check_96e99a09e514_29 e
example : tests check_96e99a09e514_29 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《铜陵市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f355e027a5
原文节选
第十二条（节选）　市和县、区文化和旅游主管部门应当会同市场监管、新闻出版等部门支持、指导非物质文化遗产代表性项目的保护单位、代表性传承人，
会同职责核对
-/
def check_474061609a1e_12 : Rule := ⟨"市和县、区文化和旅游主管部门", .coordination, "会同", "市场监管、新闻出版等部门支持、指导非物质文化遗产代表性项目的保护单位、代表性传承人"⟩
theorem rule_474061609a1e_12 (e : Evidence) :
    review check_474061609a1e_12 e = .met ↔ fulfilled check_474061609a1e_12 e :=
  met_iff check_474061609a1e_12 e
example : tests check_474061609a1e_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
