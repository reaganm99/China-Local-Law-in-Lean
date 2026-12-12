import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第二十二条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_1da5582e4105_22 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_1da5582e4105_22 (e : Evidence) :
    review check_1da5582e4105_22 e = .met ↔ fulfilled check_1da5582e4105_22 e :=
  met_iff check_1da5582e4105_22 e
example : tests check_1da5582e4105_22 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第六条（节选）　市容环境卫生行政主管部门和广播电视、新闻出版、教育、卫生等部门，应当加强市容环境卫生科学知识和公民行为规范的宣传教育工作，
加强工作力度核对
-/
def check_d60bbb56fa37_6 : Rule := ⟨"市容环境卫生行政主管部门和广播电视、新闻出版、教育、卫生等部门，", .strengthen, "加强", "市容环境卫生科学知识和公民行为规范的宣传教育工作"⟩
theorem rule_d60bbb56fa37_6 (e : Evidence) :
    review check_d60bbb56fa37_6 e = .met ↔ fulfilled check_d60bbb56fa37_6 e :=
  met_iff check_d60bbb56fa37_6 e
example : tests check_d60bbb56fa37_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《厦门市无居民海岛保护与利用管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfec4acf6338
原文节选
第七条（节选）　无居民海岛保护与利用规划编制过程中，应当征求社会公众的意见，
征求职责核对
-/
def check_43da844c8fe7_7 : Rule := ⟨"无居民海岛保护与利用规划编制过程中，", .procedure, "征求", "社会公众的意见"⟩
theorem rule_43da844c8fe7_7 (e : Evidence) :
    review check_43da844c8fe7_7 e = .met ↔ fulfilled check_43da844c8fe7_7 e :=
  met_iff check_43da844c8fe7_7 e
example : tests check_43da844c8fe7_7 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第五条（节选）　市自然资源和规划主管部门在组织编制市国土空间总体规划时，应当统筹协调生态环境保护规划、生态功能区划以及有关专项规划，
统筹协调职责核对
-/
def check_993539fdd7ec_5 : Rule := ⟨"市自然资源和规划主管部门在组织编制市国土空间总体规划时，", .coordination, "统筹协调", "生态环境保护规划、生态功能区划以及有关专项规划"⟩
theorem rule_993539fdd7ec_5 (e : Evidence) :
    review check_993539fdd7ec_5 e = .met ↔ fulfilled check_993539fdd7ec_5 e :=
  met_iff check_993539fdd7ec_5 e
example : tests check_993539fdd7ec_5 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第十条（节选）　社会保障性住房应当统筹规划、合理布局、配套建设，
统筹职责核对
-/
def check_8714938a5e45_10 : Rule := ⟨"社会保障性住房", .coordination, "统筹", "规划、合理布局、配套建设"⟩
theorem rule_8714938a5e45_10 (e : Evidence) :
    review check_8714938a5e45_10 e = .met ↔ fulfilled check_8714938a5e45_10 e :=
  met_iff check_8714938a5e45_10 e
example : tests check_8714938a5e45_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《厦门市风景名胜资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff5234a64e8
原文节选
第二十条（节选）　风景名胜资源保护范围内的建设项目，有关部门在办理立项、建设审批时应当征求园林风景行政主管部门的意见，
征求职责核对
-/
def check_7f80dd1bf002_20 : Rule := ⟨"风景名胜资源保护范围内的建设项目，有关部门在办理立项、建设审批时", .procedure, "征求", "园林风景行政主管部门的意见"⟩
theorem rule_7f80dd1bf002_20 (e : Evidence) :
    review check_7f80dd1bf002_20 e = .met ↔ fulfilled check_7f80dd1bf002_20 e :=
  met_iff check_7f80dd1bf002_20 e
example : tests check_7f80dd1bf002_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
