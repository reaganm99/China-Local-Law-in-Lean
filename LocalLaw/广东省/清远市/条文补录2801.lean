import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文节选
第二十六条（节选）　市、英德市人民政府应当支持英德红茶产业与特色旅游、休闲度假、观光体验、历史文化、农事研学、健康养生等产业融合发展，
支持职责核对
-/
def check_91177504fb57_26 : Rule := ⟨"市、英德市人民政府", .assistance, "支持", "英德红茶产业与特色旅游、休闲度假、观光体验、历史文化、农事研学、健康养生等产业融合发展"⟩
theorem rule_91177504fb57_26 (e : Evidence) :
    review check_91177504fb57_26 e = .met ↔ fulfilled check_91177504fb57_26 e :=
  met_iff check_91177504fb57_26 e
example : tests check_91177504fb57_26 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第三十一条（节选）　各代表团审议法规案时，提案人应当派人到会听取意见，
派员职责核对
-/
def check_90a8829823c6_31 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_90a8829823c6_31 (e : Evidence) :
    review check_90a8829823c6_31 e = .met ↔ fulfilled check_90a8829823c6_31 e :=
  met_iff check_90a8829823c6_31 e
example : tests check_90a8829823c6_31 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《清远市城乡基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d
原文节选
第十一条（节选）　网格长、网格员应当参加所在网格的物业服务管理协调联动工作。
参加职责核对
-/
def check_8b3dcc4daedd_11 : Rule := ⟨"网格长、网格员", .procedure, "参加", "所在网格的物业服务管理协调联动工作"⟩
theorem rule_8b3dcc4daedd_11 (e : Evidence) :
    review check_8b3dcc4daedd_11 e = .met ↔ fulfilled check_8b3dcc4daedd_11 e :=
  met_iff check_8b3dcc4daedd_11 e
example : tests check_8b3dcc4daedd_11 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《清远市城乡基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d
原文节选
第二十七条（节选）　网格化联动部门应当推动本部门社会治理相关信息平台与网格化服务管理信息平台实现功能对接、数据共享。
推动职责核对
-/
def check_8b3dcc4daedd_27 : Rule := ⟨"网格化联动部门", .promotion, "推动", "本部门社会治理相关信息平台与网格化服务管理信息平台实现功能对接、数据共享"⟩
theorem rule_8b3dcc4daedd_27 (e : Evidence) :
    review check_8b3dcc4daedd_27 e = .met ↔ fulfilled check_8b3dcc4daedd_27 e :=
  met_iff check_8b3dcc4daedd_27 e
example : tests check_8b3dcc4daedd_27 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《清远市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed36e7e612304
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强暴雨灾害预警与响应工作的组织领导和统筹协调，
加强工作力度核对
-/
def check_c983fd148268_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "加强", "暴雨灾害预警与响应工作的组织领导和统筹协调"⟩
theorem rule_c983fd148268_4 (e : Evidence) :
    review check_c983fd148268_4 e = .met ↔ fulfilled check_c983fd148268_4 e :=
  met_iff check_c983fd148268_4 e
example : tests check_c983fd148268_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《清远市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa5ce823a3a
原文节选
第二十三条（节选）　市、县（市、区）人民政府文化主管部门应当指导非物质文化遗产代表性项目保护单位和代表性传承人依法保护其享有的知识产权。
指导职责核对
-/
def check_c8746c05a9b6_23 : Rule := ⟨"市、县（市、区）人民政府文化主管部门", .assistance, "指导", "非物质文化遗产代表性项目保护单位和代表性传承人依法保护其享有的知识产权"⟩
theorem rule_c8746c05a9b6_23 (e : Evidence) :
    review check_c8746c05a9b6_23 e = .met ↔ fulfilled check_c8746c05a9b6_23 e :=
  met_iff check_c8746c05a9b6_23 e
example : tests check_c8746c05a9b6_23 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
