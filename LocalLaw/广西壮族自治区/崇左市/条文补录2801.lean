import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《崇左市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190529262330ba4
原文节选
第十八条（节选）　市、县级人民政府及其有关部门应当推动解决涉及企业的历史遗留问题，
推动职责核对
-/
def check_cca7a7a95ac1_18 : Rule := ⟨"市、县级人民政府及其有关部门", .promotion, "推动", "解决涉及企业的历史遗留问题"⟩
theorem rule_cca7a7a95ac1_18 (e : Evidence) :
    review check_cca7a7a95ac1_18 e = .met ↔ fulfilled check_cca7a7a95ac1_18 e :=
  met_iff check_cca7a7a95ac1_18 e
example : tests check_cca7a7a95ac1_18 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《崇左市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0821184e2ab4
原文节选
第八条（节选）　报刊、广播、电视、网络等传统媒体与新媒体应当加强对农村留守儿童关爱保护法律法规和政策措施宣传，
加强工作力度核对
-/
def check_7e40c4a6a930_8 : Rule := ⟨"报刊、广播、电视、网络等传统媒体与新媒体", .strengthen, "加强", "对农村留守儿童关爱保护法律法规和政策措施宣传"⟩
theorem rule_7e40c4a6a930_8 (e : Evidence) :
    review check_7e40c4a6a930_8 e = .met ↔ fulfilled check_7e40c4a6a930_8 e :=
  met_iff check_7e40c4a6a930_8 e
example : tests check_7e40c4a6a930_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《崇左市壮族天琴艺术传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a4fb31d3bb6
原文节选
第二十一条（节选）　市、县级人民政府文化和旅游、知识产权保护等主管部门应当指导有关组织和个人依法开展壮族天琴制作技艺、表演形式以及文化衍生品专利申请、著作权登记、商标注册。
指导职责核对
-/
def check_5f4d92354701_21 : Rule := ⟨"市、县级人民政府文化和旅游、知识产权保护等主管部门", .assistance, "指导", "有关组织和个人依法开展壮族天琴制作技艺、表演形式以及文化衍生品专利申请、著作权登记、商标注册"⟩
theorem rule_5f4d92354701_21 (e : Evidence) :
    review check_5f4d92354701_21 e = .met ↔ fulfilled check_5f4d92354701_21 e :=
  met_iff check_5f4d92354701_21 e
example : tests check_5f4d92354701_21 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《崇左市旅游民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2c1db852209
原文节选
第九条（节选）　市、县级人民政府应当统筹乡村振兴、交通运输、水利电力、农村电商、文化和旅游相关资金，
统筹职责核对
-/
def check_9d97705d184e_9 : Rule := ⟨"市、县级人民政府", .coordination, "统筹", "乡村振兴、交通运输、水利电力、农村电商、文化和旅游相关资金"⟩
theorem rule_9d97705d184e_9 (e : Evidence) :
    review check_9d97705d184e_9 e = .met ↔ fulfilled check_9d97705d184e_9 e :=
  met_iff check_9d97705d184e_9 e
example : tests check_9d97705d184e_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第十八条（节选）　对列入年度立法计划的项目，有关的专门委员会、常务委员会有关工作机构应当组织立法调研活动。
组织职责核对
-/
def check_95b01c94bf01_18 : Rule := ⟨"对列入年度立法计划的项目，有关的专门委员会、常务委员会有关工作机构", .coordination, "组织", "立法调研活动"⟩
theorem rule_95b01c94bf01_18 (e : Evidence) :
    review check_95b01c94bf01_18 e = .met ↔ fulfilled check_95b01c94bf01_18 e :=
  met_iff check_95b01c94bf01_18 e
example : tests check_95b01c94bf01_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第二十三条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_95b01c94bf01_23 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_95b01c94bf01_23 (e : Evidence) :
    review check_95b01c94bf01_23 e = .met ↔ fulfilled check_95b01c94bf01_23 e :=
  met_iff check_95b01c94bf01_23 e
example : tests check_95b01c94bf01_23 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第三十六条（节选）　常务委员会分组审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_95b01c94bf01_36 : Rule := ⟨"常务委员会分组审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_95b01c94bf01_36 (e : Evidence) :
    review check_95b01c94bf01_36 e = .met ↔ fulfilled check_95b01c94bf01_36 e :=
  met_iff check_95b01c94bf01_36 e
example : tests check_95b01c94bf01_36 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
