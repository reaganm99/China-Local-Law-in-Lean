import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第二十二条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_97292c2c5e99_22 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_97292c2c5e99_22 (e : Evidence) :
    review check_97292c2c5e99_22 e = .met ↔ fulfilled check_97292c2c5e99_22 e :=
  met_iff check_97292c2c5e99_22 e
example : tests check_97292c2c5e99_22 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《沧州市大运河文化遗产保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a8fbf3c646e
原文节选
第十三条（节选）　市文化和旅游主管部门应当会同大运河文化带建设、水务等部门以及大运河文化遗产所在地县级人民政府组织普查、编制和修订保护名录，
会同职责核对
-/
def check_123e0dc55969_13 : Rule := ⟨"市文化和旅游主管部门", .coordination, "会同", "大运河文化带建设、水务等部门以及大运河文化遗产所在地县级人民政府组织普查、编制和修订保护名录"⟩
theorem rule_123e0dc55969_13 (e : Evidence) :
    review check_123e0dc55969_13 e = .met ↔ fulfilled check_123e0dc55969_13 e :=
  met_iff check_123e0dc55969_13 e
example : tests check_123e0dc55969_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《沧州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034b2129d3573
原文节选
第十七条（节选）　市、县级爱卫会应当组织开展吸烟危害健康的宣传教育。
组织开展职责核对
-/
def check_bb1eab8ac1fa_17 : Rule := ⟨"市、县级爱卫会", .combined, "组织开展", "吸烟危害健康的宣传教育"⟩
theorem rule_bb1eab8ac1fa_17 (e : Evidence) :
    review check_bb1eab8ac1fa_17 e = .met ↔ fulfilled check_bb1eab8ac1fa_17 e :=
  met_iff check_bb1eab8ac1fa_17 e
example : tests check_bb1eab8ac1fa_17 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《沧州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
原文节选
第十三条（节选）　既有电梯，电梯使用单位应当配合通信运营企业实现电梯轿厢内无线通信信号覆盖。
配合职责核对
-/
def check_729e86370a9c_13 : Rule := ⟨"既有电梯，电梯使用单位", .assistance, "配合", "通信运营企业实现电梯轿厢内无线通信信号覆盖"⟩
theorem rule_729e86370a9c_13 (e : Evidence) :
    review check_729e86370a9c_13 e = .met ↔ fulfilled check_729e86370a9c_13 e :=
  met_iff check_729e86370a9c_13 e
example : tests check_729e86370a9c_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
