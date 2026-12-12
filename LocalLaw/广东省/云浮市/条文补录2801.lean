import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第二十八条（节选）　各代表团审议地方性法规案时，提案人应当派人到会听取意见，
派员职责核对
-/
def check_2a8025cadf57_28 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_2a8025cadf57_28 (e : Evidence) :
    review check_2a8025cadf57_28 e = .met ↔ fulfilled check_2a8025cadf57_28 e :=
  met_iff check_2a8025cadf57_28 e
example : tests check_2a8025cadf57_28 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第四十一条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人到会听取意见，
派员职责核对
-/
def check_2a8025cadf57_41 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_2a8025cadf57_41 (e : Evidence) :
    review check_2a8025cadf57_41 e = .met ↔ fulfilled check_2a8025cadf57_41 e :=
  met_iff check_2a8025cadf57_41 e
example : tests check_2a8025cadf57_41 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第五十八条（节选）　市人民代表大会常务委员会法制工作机构应当会同常务委员会其他工作机构对地方性法规的解释要求进行审查，
会同职责核对
-/
def check_2a8025cadf57_58 : Rule := ⟨"市人民代表大会常务委员会法制工作机构", .coordination, "会同", "常务委员会其他工作机构对地方性法规的解释要求进行审查"⟩
theorem rule_2a8025cadf57_58 (e : Evidence) :
    review check_2a8025cadf57_58 e = .met ↔ fulfilled check_2a8025cadf57_58 e :=
  met_iff check_2a8025cadf57_58 e
example : tests check_2a8025cadf57_58 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文节选
第二十八条（节选）　市容环境卫生主管部门应当加强对公共环境卫生设施日常使用的监督检查。
加强工作力度核对
-/
def check_00aef399f7f7_28 : Rule := ⟨"市容环境卫生主管部门", .strengthen, "加强", "对公共环境卫生设施日常使用的监督检查"⟩
theorem rule_00aef399f7f7_28 (e : Evidence) :
    review check_00aef399f7f7_28 e = .met ↔ fulfilled check_00aef399f7f7_28 e :=
  met_iff check_00aef399f7f7_28 e
example : tests check_00aef399f7f7_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云浮市工业园区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d2a4f37087c
原文节选
第二十四条（节选）　市、县（市、区）人民政府及其有关部门、工业园区管理机构应当统筹政务信息系统和服务资源，
统筹职责核对
-/
def check_116f64bd05ae_24 : Rule := ⟨"市、县（市、区）人民政府及其有关部门、工业园区管理机构", .coordination, "统筹", "政务信息系统和服务资源"⟩
theorem rule_116f64bd05ae_24 (e : Evidence) :
    review check_116f64bd05ae_24 e = .met ↔ fulfilled check_116f64bd05ae_24 e :=
  met_iff check_116f64bd05ae_24 e
example : tests check_116f64bd05ae_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云浮市工业园区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d2a4f37087c
原文节选
第三十三条（节选）　市、县（市、区）人民政府和工业园区管理机构应当推进贸易高质量发展，
推进职责核对
-/
def check_116f64bd05ae_33 : Rule := ⟨"市、县（市、区）人民政府和工业园区管理机构", .promotion, "推进", "贸易高质量发展"⟩
theorem rule_116f64bd05ae_33 (e : Evidence) :
    review check_116f64bd05ae_33 e = .met ↔ fulfilled check_116f64bd05ae_33 e :=
  met_iff check_116f64bd05ae_33 e
example : tests check_116f64bd05ae_33 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第四十六条（节选）　县（市、区）和镇人民政府、街道办事处应当组织建设村庄垃圾分类收集和再生资源回收设施，
组织职责核对
-/
def check_598401ebae92_46 : Rule := ⟨"县（市、区）和镇人民政府、街道办事处", .coordination, "组织", "建设村庄垃圾分类收集和再生资源回收设施"⟩
theorem rule_598401ebae92_46 (e : Evidence) :
    review check_598401ebae92_46 e = .met ↔ fulfilled check_598401ebae92_46 e :=
  met_iff check_598401ebae92_46 e
example : tests check_598401ebae92_46 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云浮市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948
原文节选
第二十三条（节选）　县（市、区）人民政府环境卫生主管部门应当组织建立、完善农村地区的生活垃圾分类收集、运输体系，
组织职责核对
-/
def check_00da94801d25_23 : Rule := ⟨"县（市、区）人民政府环境卫生主管部门", .coordination, "组织", "建立、完善农村地区的生活垃圾分类收集、运输体系"⟩
theorem rule_00da94801d25_23 (e : Evidence) :
    review check_00da94801d25_23 e = .met ↔ fulfilled check_00da94801d25_23 e :=
  met_iff check_00da94801d25_23 e
example : tests check_00da94801d25_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云浮市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a
原文节选
第三条（节选）　防治畜禽养殖污染，应当统筹考虑保护生态环境与促进畜牧业持续健康发展的需要，
统筹职责核对
-/
def check_212ff0d5ddb7_3 : Rule := ⟨"防治畜禽养殖污染，", .coordination, "统筹", "考虑保护生态环境与促进畜牧业持续健康发展的需要"⟩
theorem rule_212ff0d5ddb7_3 (e : Evidence) :
    review check_212ff0d5ddb7_3 e = .met ↔ fulfilled check_212ff0d5ddb7_3 e :=
  met_iff check_212ff0d5ddb7_3 e
example : tests check_212ff0d5ddb7_3 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云浮市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a
原文节选
第十一条（节选）　市、县（市、区）人民政府农业农村主管部门会同生态环境主管部门编制畜牧业发展规划，应当统筹考虑环境承载能力以及畜禽养殖污染防治要求，
统筹职责核对
-/
def check_212ff0d5ddb7_11 : Rule := ⟨"市、县（市、区）人民政府农业农村主管部门会同生态环境主管部门编制畜牧业发展规划，", .coordination, "统筹", "考虑环境承载能力以及畜禽养殖污染防治要求"⟩
theorem rule_212ff0d5ddb7_11 (e : Evidence) :
    review check_212ff0d5ddb7_11 e = .met ↔ fulfilled check_212ff0d5ddb7_11 e :=
  met_iff check_212ff0d5ddb7_11 e
example : tests check_212ff0d5ddb7_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云浮市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a
原文节选
第二十条（节选）　市、县（市、区）人民政府应当鼓励和支持采取制取沼气等方法对畜禽养殖废弃物进行能源化利用。
鼓励支持职责核对
-/
def check_212ff0d5ddb7_20 : Rule := ⟨"市、县（市、区）人民政府", .combined, "鼓励和支持", "采取制取沼气等方法对畜禽养殖废弃物进行能源化利用"⟩
theorem rule_212ff0d5ddb7_20 (e : Evidence) :
    review check_212ff0d5ddb7_20 e = .met ↔ fulfilled check_212ff0d5ddb7_20 e :=
  met_iff check_212ff0d5ddb7_20 e
example : tests check_212ff0d5ddb7_20 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云浮市磨刀山遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2295df602d
原文节选
第八条（节选）　编制涉及磨刀山遗址保护的相关规划以及决定其他与磨刀山遗址有关的重大事项，应当征求专家意见。
征求职责核对
-/
def check_ff5339fdfd24_8 : Rule := ⟨"编制涉及磨刀山遗址保护的相关规划以及决定其他与磨刀山遗址有关的重大事项，", .procedure, "征求", "专家意见"⟩
theorem rule_ff5339fdfd24_8 (e : Evidence) :
    review check_ff5339fdfd24_8 e = .met ↔ fulfilled check_ff5339fdfd24_8 e :=
  met_iff check_ff5339fdfd24_8 e
example : tests check_ff5339fdfd24_8 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
