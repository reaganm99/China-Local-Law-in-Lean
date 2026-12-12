import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第十条（节选）　编制立法规划和立法计划，应当征求省人民代表大会常务委员会的意见，
征求职责核对
-/
def check_f063caa8ad81_10 : Rule := ⟨"编制立法规划和立法计划，", .procedure, "征求", "省人民代表大会常务委员会的意见"⟩
theorem rule_f063caa8ad81_10 (e : Evidence) :
    review check_f063caa8ad81_10 e = .met ↔ fulfilled check_f063caa8ad81_10 e :=
  met_iff check_f063caa8ad81_10 e
example : tests check_f063caa8ad81_10 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第十九条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_f063caa8ad81_19 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_f063caa8ad81_19 (e : Evidence) :
    review check_f063caa8ad81_19 e = .met ↔ fulfilled check_f063caa8ad81_19 e :=
  met_iff check_f063caa8ad81_19 e
example : tests check_f063caa8ad81_19 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第三十一条（节选）　常务委员会审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_f063caa8ad81_31 : Rule := ⟨"常务委员会审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_f063caa8ad81_31 (e : Evidence) :
    review check_f063caa8ad81_31 e = .met ↔ fulfilled check_f063caa8ad81_31 e :=
  met_iff check_f063caa8ad81_31 e
example : tests check_f063caa8ad81_31 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第三十八条（节选）　常务委员会会议审议法规案，应当邀请有关的人民代表大会代表列席会议，
邀请职责核对
-/
def check_f063caa8ad81_38 : Rule := ⟨"常务委员会会议审议法规案，", .procedure, "邀请", "有关的人民代表大会代表列席会议"⟩
theorem rule_f063caa8ad81_38 (e : Evidence) :
    review check_f063caa8ad81_38 e = .met ↔ fulfilled check_f063caa8ad81_38 e :=
  met_iff check_f063caa8ad81_38 e
example : tests check_f063caa8ad81_38 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第四十二条（节选）　拟提请常务委员会会议表决的法规案，常务委员会工作机构应当组织对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
组织职责核对
-/
def check_f063caa8ad81_42 : Rule := ⟨"拟提请常务委员会会议表决的法规案，常务委员会工作机构", .coordination, "组织", "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_f063caa8ad81_42 (e : Evidence) :
    review check_f063caa8ad81_42 e = .met ↔ fulfilled check_f063caa8ad81_42 e :=
  met_iff check_f063caa8ad81_42 e
example : tests check_f063caa8ad81_42 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黄石市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b
原文节选
第十四条（节选）　老旧小区改造、完整社区建设等城市更新项目应当统筹推进停车场改造建设，
统筹推进职责核对
-/
def check_526414e6e088_14 : Rule := ⟨"老旧小区改造、完整社区建设等城市更新项目", .combined, "统筹推进", "停车场改造建设"⟩
theorem rule_526414e6e088_14 (e : Evidence) :
    review check_526414e6e088_14 e = .met ↔ fulfilled check_526414e6e088_14 e :=
  met_iff check_526414e6e088_14 e
example : tests check_526414e6e088_14 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文节选
第四条（节选）　市、县（市、区）人民政府（含黄石经济技术开发区管委会、新港（物流）工业园区管委会，下同）应当加强对城镇排水与污水处理工作的领导，
加强工作力度核对
-/
def check_81ad4ce469b3_4 : Rule := ⟨"市、县（市、区）人民政府（含黄石经济技术开发区管委会、新港（物流）工业园区管委会，下同）", .strengthen, "加强", "对城镇排水与污水处理工作的领导"⟩
theorem rule_81ad4ce469b3_4 (e : Evidence) :
    review check_81ad4ce469b3_4 e = .met ↔ fulfilled check_81ad4ce469b3_4 e :=
  met_iff check_81ad4ce469b3_4 e
example : tests check_81ad4ce469b3_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当组织有关部门建立内涝防治预警、会商、联动机制，
组织职责核对
-/
def check_81ad4ce469b3_35 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "组织", "有关部门建立内涝防治预警、会商、联动机制"⟩
theorem rule_81ad4ce469b3_35 (e : Evidence) :
    review check_81ad4ce469b3_35 e = .met ↔ fulfilled check_81ad4ce469b3_35 e :=
  met_iff check_81ad4ce469b3_35 e
example : tests check_81ad4ce469b3_35 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
