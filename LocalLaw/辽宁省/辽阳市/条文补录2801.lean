import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第十九条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_4aa6790e2e10_19 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_4aa6790e2e10_19 (e : Evidence) :
    review check_4aa6790e2e10_19 e = .met ↔ fulfilled check_4aa6790e2e10_19 e :=
  met_iff check_4aa6790e2e10_19 e
example : tests check_4aa6790e2e10_19 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第三十五条（节选）　常务委员会会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_4aa6790e2e10_35 : Rule := ⟨"常务委员会会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_4aa6790e2e10_35 (e : Evidence) :
    review check_4aa6790e2e10_35 e = .met ↔ fulfilled check_4aa6790e2e10_35 e :=
  met_iff check_4aa6790e2e10_35 e
example : tests check_4aa6790e2e10_35 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第六十八条（节选）　涉及行政管理的地方性法规草案，应当征求利益相关方的意见；
征求职责核对
-/
def check_4aa6790e2e10_68 : Rule := ⟨"涉及行政管理的地方性法规草案，", .procedure, "征求", "利益相关方的意见"⟩
theorem rule_4aa6790e2e10_68 (e : Evidence) :
    review check_4aa6790e2e10_68 e = .met ↔ fulfilled check_4aa6790e2e10_68 e :=
  met_iff check_4aa6790e2e10_68 e
example : tests check_4aa6790e2e10_68 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第十二条（节选）　辽阳市、灯塔市城乡规划主管部门根据城市总体规划的要求，应当组织编制城市控制性详细规划，
组织职责核对
-/
def check_bfe44ea86808_12 : Rule := ⟨"辽阳市、灯塔市城乡规划主管部门根据城市总体规划的要求，", .coordination, "组织", "编制城市控制性详细规划"⟩
theorem rule_bfe44ea86808_12 (e : Evidence) :
    review check_bfe44ea86808_12 e = .met ↔ fulfilled check_bfe44ea86808_12 e :=
  met_iff check_bfe44ea86808_12 e
example : tests check_bfe44ea86808_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第十九条（节选）　建设项目涉及变更规划条件的，相关部门在审批项目、办理土地权属转移、拍卖资产前，应当征求城乡规划主管部门意见。
征求职责核对
-/
def check_bfe44ea86808_19 : Rule := ⟨"建设项目涉及变更规划条件的，相关部门在审批项目、办理土地权属转移、拍卖资产前，", .procedure, "征求", "城乡规划主管部门意见"⟩
theorem rule_bfe44ea86808_19 (e : Evidence) :
    review check_bfe44ea86808_19 e = .met ↔ fulfilled check_bfe44ea86808_19 e :=
  met_iff check_bfe44ea86808_19 e
example : tests check_bfe44ea86808_19 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd935ea377eb5
原文节选
第九条（节选）　市、县(市)区人民政府应当加大对农村学前教育的投入，
加强工作力度核对
-/
def check_fc7537a5f477_9 : Rule := ⟨"市、县(市)区人民政府", .strengthen, "加大", "对农村学前教育的投入"⟩
theorem rule_fc7537a5f477_9 (e : Evidence) :
    review check_fc7537a5f477_9 e = .met ↔ fulfilled check_fc7537a5f477_9 e :=
  met_iff check_fc7537a5f477_9 e
example : tests check_fc7537a5f477_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd935ea377eb5
原文节选
第十九条（节选）　幼儿园应当支持保育教育人员参加业务培训，
支持职责核对
-/
def check_fc7537a5f477_19 : Rule := ⟨"幼儿园", .assistance, "支持", "保育教育人员参加业务培训"⟩
theorem rule_fc7537a5f477_19 (e : Evidence) :
    review check_fc7537a5f477_19 e = .met ↔ fulfilled check_fc7537a5f477_19 e :=
  met_iff check_fc7537a5f477_19 e
example : tests check_fc7537a5f477_19 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd935ea377eb5
原文节选
第二十条（节选）　幼儿园应当参加学生意外伤害校方责任险，
参加职责核对
-/
def check_fc7537a5f477_20 : Rule := ⟨"幼儿园", .procedure, "参加", "学生意外伤害校方责任险"⟩
theorem rule_fc7537a5f477_20 (e : Evidence) :
    review check_fc7537a5f477_20 e = .met ↔ fulfilled check_fc7537a5f477_20 e :=
  met_iff check_fc7537a5f477_20 e
example : tests check_fc7537a5f477_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
原文节选
第十四条（节选）　市、县（市、区）人民政府及其有关部门应当引导民营经济组织应用绿色低碳技术，
引导职责核对
-/
def check_ff4d8589746a_14 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .promotion, "引导", "民营经济组织应用绿色低碳技术"⟩
theorem rule_ff4d8589746a_14 (e : Evidence) :
    review check_ff4d8589746a_14 e = .met ↔ fulfilled check_ff4d8589746a_14 e :=
  met_iff check_ff4d8589746a_14 e
example : tests check_ff4d8589746a_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
原文节选
第二十一条（节选）　市、县（市、区）人民政府有关部门应当支持民营经济组织上市、并购重组，
支持职责核对
-/
def check_ff4d8589746a_21 : Rule := ⟨"市、县（市、区）人民政府有关部门", .assistance, "支持", "民营经济组织上市、并购重组"⟩
theorem rule_ff4d8589746a_21 (e : Evidence) :
    review check_ff4d8589746a_21 e = .met ↔ fulfilled check_ff4d8589746a_21 e :=
  met_iff check_ff4d8589746a_21 e
example : tests check_ff4d8589746a_21 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
原文节选
第三十条（节选）　执法、司法部门应当加大以案普法力度，
加强工作力度核对
-/
def check_ff4d8589746a_30 : Rule := ⟨"执法、司法部门", .strengthen, "加大", "以案普法力度"⟩
theorem rule_ff4d8589746a_30 (e : Evidence) :
    review check_ff4d8589746a_30 e = .met ↔ fulfilled check_ff4d8589746a_30 e :=
  met_iff check_ff4d8589746a_30 e
example : tests check_ff4d8589746a_30 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
原文节选
第三十四条（节选）　本市应当加强对民营经济组织原始创新保护力度，
加强工作力度核对
-/
def check_ff4d8589746a_34 : Rule := ⟨"本市", .strengthen, "加强", "对民营经济组织原始创新保护力度"⟩
theorem rule_ff4d8589746a_34 (e : Evidence) :
    review check_ff4d8589746a_34 e = .met ↔ fulfilled check_ff4d8589746a_34 e :=
  met_iff check_ff4d8589746a_34 e
example : tests check_ff4d8589746a_34 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
原文节选
第十一条（节选）　市、县（市）人民政府编制本地区国土空间总体规划，应当统筹考虑减少生活垃圾产生量、促进生活垃圾资源化利用和无害化处置。
统筹职责核对
-/
def check_83e6d764a761_11 : Rule := ⟨"市、县（市）人民政府编制本地区国土空间总体规划，", .coordination, "统筹", "考虑减少生活垃圾产生量、促进生活垃圾资源化利用和无害化处置"⟩
theorem rule_83e6d764a761_11 (e : Evidence) :
    review check_83e6d764a761_11 e = .met ↔ fulfilled check_83e6d764a761_11 e :=
  met_iff check_83e6d764a761_11 e
example : tests check_83e6d764a761_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
