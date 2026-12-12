import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第十八条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_c3732a083d8c_18 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_c3732a083d8c_18 (e : Evidence) :
    review check_c3732a083d8c_18 e = .met ↔ fulfilled check_c3732a083d8c_18 e :=
  met_iff check_c3732a083d8c_18 e
example : tests check_c3732a083d8c_18 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第三十三条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_c3732a083d8c_33 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_c3732a083d8c_33 (e : Evidence) :
    review check_c3732a083d8c_33 e = .met ↔ fulfilled check_c3732a083d8c_33 e :=
  met_iff check_c3732a083d8c_33 e
example : tests check_c3732a083d8c_33 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《酒泉市农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a47a05da8779a
原文节选
第十八条（节选）　市、县（市、区）人民政府应当组织有关单位定期对农田防护林开展调查监测，
组织职责核对
-/
def check_e13c6e9a5fe4_18 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "组织", "有关单位定期对农田防护林开展调查监测"⟩
theorem rule_e13c6e9a5fe4_18 (e : Evidence) :
    review check_e13c6e9a5fe4_18 e = .met ↔ fulfilled check_e13c6e9a5fe4_18 e :=
  met_iff check_e13c6e9a5fe4_18 e
example : tests check_e13c6e9a5fe4_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《酒泉市锁阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056af625f31e4
原文节选
第二十二条（节选）　报刊、广播、电视、网络等公共媒体应当加强对锁阳城遗址历史、艺术和科学价值及保护利用成果的宣传，
加强工作力度核对
-/
def check_a9636c9b0856_22 : Rule := ⟨"报刊、广播、电视、网络等公共媒体", .strengthen, "加强", "对锁阳城遗址历史、艺术和科学价值及保护利用成果的宣传"⟩
theorem rule_a9636c9b0856_22 (e : Evidence) :
    review check_a9636c9b0856_22 e = .met ↔ fulfilled check_a9636c9b0856_22 e :=
  met_iff check_a9636c9b0856_22 e
example : tests check_a9636c9b0856_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
