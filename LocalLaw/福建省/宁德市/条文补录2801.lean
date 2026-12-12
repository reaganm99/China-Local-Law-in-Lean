import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第二十二条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_be098a8d2e5b_22 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_be098a8d2e5b_22 (e : Evidence) :
    review check_be098a8d2e5b_22 e = .met ↔ fulfilled check_be098a8d2e5b_22 e :=
  met_iff check_be098a8d2e5b_22 e
example : tests check_be098a8d2e5b_22 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁德市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54
原文节选
第十八条（节选）　已建成公路、城市道路运行排放噪声对两侧噪声敏感建筑物造成严重污染的，市、县（市、区）人民政府应当组织生态环境、交通运输、城市管理、自然资源、住房和城乡建设等有关部门及道路权属单位、养护管理单位、养护维修单位，
组织职责核对
-/
def check_b1ed619d3fc4_18 : Rule := ⟨"已建成公路、城市道路运行排放噪声对两侧噪声敏感建筑物造成严重污染的，市、县（市、区）人民政府", .coordination, "组织", "生态环境、交通运输、城市管理、自然资源、住房和城乡建设等有关部门及道路权属单位、养护管理单位、养护维修单位"⟩
theorem rule_b1ed619d3fc4_18 (e : Evidence) :
    review check_b1ed619d3fc4_18 e = .met ↔ fulfilled check_b1ed619d3fc4_18 e :=
  met_iff check_b1ed619d3fc4_18 e
example : tests check_b1ed619d3fc4_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁德市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128285d996b2c
原文节选
第九条（节选）　市、县（市、区）人民政府文化行政主管部门应当会同民族事务等部门定期对本行政区域内的畲族文化进行普查，
会同职责核对
-/
def check_d8a11a7b0d59_9 : Rule := ⟨"市、县（市、区）人民政府文化行政主管部门", .coordination, "会同", "民族事务等部门定期对本行政区域内的畲族文化进行普查"⟩
theorem rule_d8a11a7b0d59_9 (e : Evidence) :
    review check_d8a11a7b0d59_9 e = .met ↔ fulfilled check_d8a11a7b0d59_9 e :=
  met_iff check_d8a11a7b0d59_9 e
example : tests check_d8a11a7b0d59_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁德市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128285d996b2c
原文节选
第十一条（节选）　对存续状态受到威胁、濒临消失的畲族非物质文化遗产代表性项目，市、县（市、区）人民政府应当组织相关部门及时进行抢救性保护。
组织职责核对
-/
def check_d8a11a7b0d59_11 : Rule := ⟨"对存续状态受到威胁、濒临消失的畲族非物质文化遗产代表性项目，市、县（市、区）人民政府", .coordination, "组织", "相关部门及时进行抢救性保护"⟩
theorem rule_d8a11a7b0d59_11 (e : Evidence) :
    review check_d8a11a7b0d59_11 e = .met ↔ fulfilled check_d8a11a7b0d59_11 e :=
  met_iff check_d8a11a7b0d59_11 e
example : tests check_d8a11a7b0d59_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁德市霍童溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c
原文节选
第二十六条（节选）　在流域内开办可能造成水土流失的生产建设项目，生产建设单位应当加强全过程水土保持管理，
加强工作力度核对
-/
def check_7d4f54d272e5_26 : Rule := ⟨"在流域内开办可能造成水土流失的生产建设项目，生产建设单位", .strengthen, "加强", "全过程水土保持管理"⟩
theorem rule_7d4f54d272e5_26 (e : Evidence) :
    review check_7d4f54d272e5_26 e = .met ↔ fulfilled check_7d4f54d272e5_26 e :=
  met_iff check_7d4f54d272e5_26 e
example : tests check_7d4f54d272e5_26 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
