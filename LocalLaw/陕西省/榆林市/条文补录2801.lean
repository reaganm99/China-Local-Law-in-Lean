import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第十二条（节选）　专门委员会和工作委员会进行立法调研，应当邀请有关的市人民代表大会代表参加。
邀请职责核对
-/
def check_ddab9aed31ca_12 : Rule := ⟨"专门委员会和工作委员会进行立法调研，", .procedure, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_ddab9aed31ca_12 (e : Evidence) :
    review check_ddab9aed31ca_12 e = .met ↔ fulfilled check_ddab9aed31ca_12 e :=
  met_iff check_ddab9aed31ca_12 e
example : tests check_ddab9aed31ca_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第十四条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_ddab9aed31ca_14 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_ddab9aed31ca_14 (e : Evidence) :
    review check_ddab9aed31ca_14 e = .met ↔ fulfilled check_ddab9aed31ca_14 e :=
  met_iff check_ddab9aed31ca_14 e
example : tests check_ddab9aed31ca_14 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第二十六条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_ddab9aed31ca_26 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_ddab9aed31ca_26 (e : Evidence) :
    review check_ddab9aed31ca_26 e = .met ↔ fulfilled check_ddab9aed31ca_26 e :=
  met_iff check_ddab9aed31ca_26 e
example : tests check_ddab9aed31ca_26 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第四十九条（节选）　市人民代表大会有关的专门委员会、常务委员会有关的工作委员会和办公室应当督促立法规划、立法计划的落实。
督促职责核对
-/
def check_ddab9aed31ca_49 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会有关的工作委员会和办公室", .procedure, "督促", "立法规划、立法计划的落实"⟩
theorem rule_ddab9aed31ca_49 (e : Evidence) :
    review check_ddab9aed31ca_49 e = .met ↔ fulfilled check_ddab9aed31ca_49 e :=
  met_iff check_ddab9aed31ca_49 e
example : tests check_ddab9aed31ca_49 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第九条（节选）　市人民政府应当协调解决流域内县（市、区）人民政府开展水污染联合防治、检查会商、应急处置等跨行政区域的水污染防治工作。
协调职责核对
-/
def check_4454751c6179_9 : Rule := ⟨"市人民政府", .coordination, "协调", "解决流域内县（市、区）人民政府开展水污染联合防治、检查会商、应急处置等跨行政区域的水污染防治工作"⟩
theorem rule_4454751c6179_9 (e : Evidence) :
    review check_4454751c6179_9 e = .met ↔ fulfilled check_4454751c6179_9 e :=
  met_iff check_4454751c6179_9 e
example : tests check_4454751c6179_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第三十三条（节选）　市人民政府应当鼓励和支持煤炭开采集聚区的县（市、区）人民政府和煤炭开采单位对采煤废水实行综合利用，
鼓励支持职责核对
-/
def check_4454751c6179_33 : Rule := ⟨"市人民政府", .combined, "鼓励和支持", "煤炭开采集聚区的县（市、区）人民政府和煤炭开采单位对采煤废水实行综合利用"⟩
theorem rule_4454751c6179_33 (e : Evidence) :
    review check_4454751c6179_33 e = .met ↔ fulfilled check_4454751c6179_33 e :=
  met_iff check_4454751c6179_33 e
example : tests check_4454751c6179_33 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《榆林市统万城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cac9a35990
原文节选
第十九条（节选）　靖边县人民政府应当组织有关部门和统万城遗址保护管理机构根据统万城遗址保护需要，
组织职责核对
-/
def check_e57a31b82af3_19 : Rule := ⟨"靖边县人民政府", .coordination, "组织", "有关部门和统万城遗址保护管理机构根据统万城遗址保护需要"⟩
theorem rule_e57a31b82af3_19 (e : Evidence) :
    review check_e57a31b82af3_19 e = .met ↔ fulfilled check_e57a31b82af3_19 e :=
  met_iff check_e57a31b82af3_19 e
example : tests check_e57a31b82af3_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第七条（节选）　市、县(市、区)人民政府及其水利、住房和城乡建设、生态环境、工业和信息化、农业农村、教育等有关部门和乡（镇）人民政府、街道办事处应当组织开展节约用水宣传教育活动，
组织开展职责核对
-/
def check_749cf656eb43_7 : Rule := ⟨"市、县(市、区)人民政府及其水利、住房和城乡建设、生态环境、工业和信息化、农业农村、教育等有关部门和乡（镇）人民政府、街道办事处", .combined, "组织开展", "节约用水宣传教育活动"⟩
theorem rule_749cf656eb43_7 (e : Evidence) :
    review check_749cf656eb43_7 e = .met ↔ fulfilled check_749cf656eb43_7 e :=
  met_iff check_749cf656eb43_7 e
example : tests check_749cf656eb43_7 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第三十六条（节选）　工业园区应当统筹规划建设集中式污水处理设施和再生水利用系统，
统筹职责核对
-/
def check_749cf656eb43_36 : Rule := ⟨"工业园区", .coordination, "统筹", "规划建设集中式污水处理设施和再生水利用系统"⟩
theorem rule_749cf656eb43_36 (e : Evidence) :
    review check_749cf656eb43_36 e = .met ↔ fulfilled check_749cf656eb43_36 e :=
  met_iff check_749cf656eb43_36 e
example : tests check_749cf656eb43_36 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
