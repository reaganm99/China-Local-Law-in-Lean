import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第二十七条（节选）　各代表团审议地方性法规案时，提案人应当听取意见，
听取职责核对
-/
def check_3ff67212623f_27 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .procedure, "听取", "意见"⟩
theorem rule_3ff67212623f_27 (e : Evidence) :
    review check_3ff67212623f_27 e = .met ↔ fulfilled check_3ff67212623f_27 e :=
  met_iff check_3ff67212623f_27 e
example : tests check_3ff67212623f_27 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《达州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce
原文节选
第十五条（节选）　市、县级人民政府应当鼓励引导企业采取多种方式承接国家、省、市级重点研发计划项目和重大科技项目，
鼓励职责核对
-/
def check_3940ffaaecd4_15 : Rule := ⟨"市、县级人民政府", .promotion, "鼓励", "引导企业采取多种方式承接国家、省、市级重点研发计划项目和重大科技项目"⟩
theorem rule_3940ffaaecd4_15 (e : Evidence) :
    review check_3940ffaaecd4_15 e = .met ↔ fulfilled check_3940ffaaecd4_15 e :=
  met_iff check_3940ffaaecd4_15 e
example : tests check_3940ffaaecd4_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《达州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce
原文节选
第三十条（节选）　市、县级人民政府应当引导支持大中专院校设立与本地产业发展相关的学科专业、研究机构，
引导职责核对
-/
def check_3940ffaaecd4_30 : Rule := ⟨"市、县级人民政府", .promotion, "引导", "支持大中专院校设立与本地产业发展相关的学科专业、研究机构"⟩
theorem rule_3940ffaaecd4_30 (e : Evidence) :
    review check_3940ffaaecd4_30 e = .met ↔ fulfilled check_3940ffaaecd4_30 e :=
  met_iff check_3940ffaaecd4_30 e
example : tests check_3940ffaaecd4_30 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第四十五条（节选）　市、县级人民政府应当统筹推进生活垃圾分类投放、收集、运输、处理工作。
统筹推进职责核对
-/
def check_efa1d446a626_45 : Rule := ⟨"市、县级人民政府", .combined, "统筹推进", "生活垃圾分类投放、收集、运输、处理工作"⟩
theorem rule_efa1d446a626_45 (e : Evidence) :
    review check_efa1d446a626_45 e = .met ↔ fulfilled check_efa1d446a626_45 e :=
  met_iff check_efa1d446a626_45 e
example : tests check_efa1d446a626_45 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《达州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08
原文节选
第十一条（节选）　市、县级承担红色文化遗存保护利用指导工作的机构应当会同有关部门定期开展红色文化遗存调查，
会同职责核对
-/
def check_79bd50ab3973_11 : Rule := ⟨"市、县级承担红色文化遗存保护利用指导工作的机构", .coordination, "会同有关部门", "定期开展红色文化遗存调查"⟩
theorem rule_79bd50ab3973_11 (e : Evidence) :
    review check_79bd50ab3973_11 e = .met ↔ fulfilled check_79bd50ab3973_11 e :=
  met_iff check_79bd50ab3973_11 e
example : tests check_79bd50ab3973_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《达州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08
原文节选
第二十四条（节选）　有关部门应当加强对修缮、修复的指导。
加强工作力度核对
-/
def check_79bd50ab3973_24 : Rule := ⟨"有关部门", .strengthen, "加强", "对修缮、修复的指导"⟩
theorem rule_79bd50ab3973_24 (e : Evidence) :
    review check_79bd50ab3973_24 e = .met ↔ fulfilled check_79bd50ab3973_24 e :=
  met_iff check_79bd50ab3973_24 e
example : tests check_79bd50ab3973_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门（单位）、乡镇人民政府（街道办事处）、新闻媒体应当加强对国土空间规划法律、法规和违法建设治理工作的宣传，
加强工作力度核对
-/
def check_6ac9d1651f08_8 : Rule := ⟨"市、县（市、区）人民政府及其有关部门（单位）、乡镇人民政府（街道办事处）、新闻媒体", .strengthen, "加强", "对国土空间规划法律、法规和违法建设治理工作的宣传"⟩
theorem rule_6ac9d1651f08_8 (e : Evidence) :
    review check_6ac9d1651f08_8 e = .met ↔ fulfilled check_6ac9d1651f08_8 e :=
  met_iff check_6ac9d1651f08_8 e
example : tests check_6ac9d1651f08_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《达州市野生药用植物保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24773e3d7603
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当加大品牌培育和保护力度，
加强工作力度核对
-/
def check_545de03d9714_24 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "加大", "品牌培育和保护力度"⟩
theorem rule_545de03d9714_24 (e : Evidence) :
    review check_545de03d9714_24 e = .met ↔ fulfilled check_545de03d9714_24 e :=
  met_iff check_545de03d9714_24 e
example : tests check_545de03d9714_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
