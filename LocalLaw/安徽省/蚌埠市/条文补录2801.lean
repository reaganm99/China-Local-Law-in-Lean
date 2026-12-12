import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《蚌埠市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a2ed4380704
原文节选
第十二条（节选）　市、县人民政府应当统筹配置土地要素资源，
统筹职责核对
-/
def check_5888c4d61225_12 : Rule := ⟨"市、县人民政府", .coordination, "统筹", "配置土地要素资源"⟩
theorem rule_5888c4d61225_12 (e : Evidence) :
    review check_5888c4d61225_12 e = .met ↔ fulfilled check_5888c4d61225_12 e :=
  met_iff check_5888c4d61225_12 e
example : tests check_5888c4d61225_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文节选
第十三条（节选）　市、县（区）人民政府物业管理主管部门应当加强指导和协助，
加强工作力度核对
-/
def check_95f0f617c283_13 : Rule := ⟨"市、县（区）人民政府物业管理主管部门", .strengthen, "加强", "指导和协助"⟩
theorem rule_95f0f617c283_13 (e : Evidence) :
    review check_95f0f617c283_13 e = .met ↔ fulfilled check_95f0f617c283_13 e :=
  met_iff check_95f0f617c283_13 e
example : tests check_95f0f617c283_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《蚌埠市促进智能传感产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4546f07e7c9d
原文节选
第十三条（节选）　市、县（区）人民政府及其有关部门应当促进智能传感产业应用场景培育、发现、实施和示范性场景推广，
促进职责核对
-/
def check_7617de8bee8e_13 : Rule := ⟨"市、县（区）人民政府及其有关部门", .promotion, "促进", "智能传感产业应用场景培育、发现、实施和示范性场景推广"⟩
theorem rule_7617de8bee8e_13 (e : Evidence) :
    review check_7617de8bee8e_13 e = .met ↔ fulfilled check_7617de8bee8e_13 e :=
  met_iff check_7617de8bee8e_13 e
example : tests check_7617de8bee8e_13 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《蚌埠市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
原文节选
第十七条（节选）　城镇中空闲土地所在地的县（区）城镇绿化主管部门、开发区管理机构绿化管理部门，应当督促土地使用权人和建设单位，
督促职责核对
-/
def check_28538618fb8a_17 : Rule := ⟨"城镇中空闲土地所在地的县（区）城镇绿化主管部门、开发区管理机构绿化管理部门，", .procedure, "督促", "土地使用权人和建设单位"⟩
theorem rule_28538618fb8a_17 (e : Evidence) :
    review check_28538618fb8a_17 e = .met ↔ fulfilled check_28538618fb8a_17 e :=
  met_iff check_28538618fb8a_17 e
example : tests check_28538618fb8a_17 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《蚌埠市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2
原文节选
第十四条（节选）　县（区）人民政府民政部门应当鼓励农村特困供养机构等符合条件的专业养老机构发挥自身优势，
鼓励职责核对
-/
def check_6bc60f43a4a2_14 : Rule := ⟨"县（区）人民政府民政部门", .promotion, "鼓励", "农村特困供养机构等符合条件的专业养老机构发挥自身优势"⟩
theorem rule_6bc60f43a4a2_14 (e : Evidence) :
    review check_6bc60f43a4a2_14 e = .met ↔ fulfilled check_6bc60f43a4a2_14 e :=
  met_iff check_6bc60f43a4a2_14 e
example : tests check_6bc60f43a4a2_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《蚌埠市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b8481307152d7
原文节选
第五条（节选）　广播、电视、报刊、网络等媒体应当加强对电动自行车管理法律、法规和安全常识的公益宣传。
加强工作力度核对
-/
def check_e43c8de0c809_5 : Rule := ⟨"广播、电视、报刊、网络等媒体", .strengthen, "加强", "对电动自行车管理法律、法规和安全常识的公益宣传"⟩
theorem rule_e43c8de0c809_5 (e : Evidence) :
    review check_e43c8de0c809_5 e = .met ↔ fulfilled check_e43c8de0c809_5 e :=
  met_iff check_e43c8de0c809_5 e
example : tests check_e43c8de0c809_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
