import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处及村（居）民委员会应当协助做好中小学校、幼儿园土地征收、供应等工作。
协助职责核对
-/
def check_582952536ed1_4 : Rule := ⟨"乡（镇）人民政府、街道办事处及村（居）民委员会", .assistance, "协助", "做好中小学校、幼儿园土地征收、供应等工作"⟩
theorem rule_582952536ed1_4 (e : Evidence) :
    review check_582952536ed1_4 e = .met ↔ fulfilled check_582952536ed1_4 e :=
  met_iff check_582952536ed1_4 e
example : tests check_582952536ed1_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文节选
第十四条（节选）　市、县自然资源和规划主管部门编制控制性详细规划、审定建设工程设计方案总平图时，涉及中小学校、幼儿园规划建设的，应当征求教育主管部门意见，
征求职责核对
-/
def check_582952536ed1_14 : Rule := ⟨"市、县自然资源和规划主管部门编制控制性详细规划、审定建设工程设计方案总平图时，涉及中小学校、幼儿园规划建设的，", .procedure, "征求", "教育主管部门意见"⟩
theorem rule_582952536ed1_14 (e : Evidence) :
    review check_582952536ed1_14 e = .met ↔ fulfilled check_582952536ed1_14 e :=
  met_iff check_582952536ed1_14 e
example : tests check_582952536ed1_14 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第二十三条（节选）　城乡规划主管部门进行项目选址，涉及土地、文物、宗教、环保、消防、教育、卫生、水利、人防、市政、园林绿化、公共安全等相关事项的，应当征求相关部门的意见。
征求职责核对
-/
def check_a828623c4362_23 : Rule := ⟨"城乡规划主管部门进行项目选址，涉及土地、文物、宗教、环保、消防、教育、卫生、水利、人防、市政、园林绿化、公共安全等相关事项的，", .procedure, "征求", "相关部门的意见"⟩
theorem rule_a828623c4362_23 (e : Evidence) :
    review check_a828623c4362_23 e = .met ↔ fulfilled check_a828623c4362_23 e :=
  met_iff check_a828623c4362_23 e
example : tests check_a828623c4362_23 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《漯河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f985fa1a2c7c
原文节选
第八条（节选）　机关、团体、企事业单位和新闻媒体应当加强对城市绿化保护的宣传，
加强工作力度核对
-/
def check_669c880f94e6_8 : Rule := ⟨"机关、团体、企事业单位和新闻媒体", .strengthen, "加强", "对城市绿化保护的宣传"⟩
theorem rule_669c880f94e6_8 (e : Evidence) :
    review check_669c880f94e6_8 e = .met ↔ fulfilled check_669c880f94e6_8 e :=
  met_iff check_669c880f94e6_8 e
example : tests check_669c880f94e6_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《漯河市澧河集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e2a62cd4d1a
原文节选
第八条（节选）　市人民政府及澧河干支流所在地人民政府及其有关部门，应当加强澧河集中式饮用水水源地保护的宣传教育，
加强工作力度核对
-/
def check_3f0334e0b49b_8 : Rule := ⟨"市人民政府及澧河干支流所在地人民政府及其有关部门，", .strengthen, "加强", "澧河集中式饮用水水源地保护的宣传教育"⟩
theorem rule_3f0334e0b49b_8 (e : Evidence) :
    review check_3f0334e0b49b_8 e = .met ↔ fulfilled check_3f0334e0b49b_8 e :=
  met_iff check_3f0334e0b49b_8 e
example : tests check_3f0334e0b49b_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《漯河市黑臭水体防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e25b8246f7f
原文节选
第十条（节选）　市、县（区）人民政府应当统筹规划建设污水管网和集中处理设施。
统筹职责核对
-/
def check_eef22d6a95b2_10 : Rule := ⟨"市、县（区）人民政府", .coordination, "统筹", "规划建设污水管网和集中处理设施"⟩
theorem rule_eef22d6a95b2_10 (e : Evidence) :
    review check_eef22d6a95b2_10 e = .met ↔ fulfilled check_eef22d6a95b2_10 e :=
  met_iff check_eef22d6a95b2_10 e
example : tests check_eef22d6a95b2_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《漯河市黑臭水体防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e25b8246f7f
原文节选
第十一条（节选）　市、县（区）人民政府应当统筹规划建设城镇雨水排放管网，
统筹职责核对
-/
def check_eef22d6a95b2_11 : Rule := ⟨"市、县（区）人民政府", .coordination, "统筹", "规划建设城镇雨水排放管网"⟩
theorem rule_eef22d6a95b2_11 (e : Evidence) :
    review check_eef22d6a95b2_11 e = .met ↔ fulfilled check_eef22d6a95b2_11 e :=
  met_iff check_eef22d6a95b2_11 e
example : tests check_eef22d6a95b2_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
