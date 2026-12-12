import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《河池市文明行为促进规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e1554d6c01
原文节选
第六条（节选）　新闻媒体应当加强文明行为促进工作的宣传，
加强工作力度核对
-/
def check_7d17ccbfc9fd_6 : Rule := ⟨"新闻媒体", .strengthen, "加强", "文明行为促进工作的宣传"⟩
theorem rule_7d17ccbfc9fd_6 (e : Evidence) :
    review check_7d17ccbfc9fd_6 e = .met ↔ fulfilled check_7d17ccbfc9fd_6 e :=
  met_iff check_7d17ccbfc9fd_6 e
example : tests check_7d17ccbfc9fd_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第十五条（节选）　列入立法计划的立法项目，有关专门委员会、常务委员会工作机构应当组织做好立法调研，
组织职责核对
-/
def check_905f717b5231_15 : Rule := ⟨"列入立法计划的立法项目，有关专门委员会、常务委员会工作机构", .coordination, "组织", "做好立法调研"⟩
theorem rule_905f717b5231_15 (e : Evidence) :
    review check_905f717b5231_15 e = .met ↔ fulfilled check_905f717b5231_15 e :=
  met_iff check_905f717b5231_15 e
example : tests check_905f717b5231_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第二十六条（节选）　代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_905f717b5231_26 : Rule := ⟨"代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_905f717b5231_26 (e : Evidence) :
    review check_905f717b5231_26 e = .met ↔ fulfilled check_905f717b5231_26 e :=
  met_iff check_905f717b5231_26 e
example : tests check_905f717b5231_26 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河池市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a725a3a3cec
原文节选
第十四条（节选）　广播、电视、报刊、互联网等媒体应当加强红色文化遗址保护公益宣传。
加强工作力度核对
-/
def check_53e49207fe77_14 : Rule := ⟨"广播、电视、报刊、互联网等媒体", .strengthen, "加强", "红色文化遗址保护公益宣传"⟩
theorem rule_53e49207fe77_14 (e : Evidence) :
    review check_53e49207fe77_14 e = .met ↔ fulfilled check_53e49207fe77_14 e :=
  met_iff check_53e49207fe77_14 e
example : tests check_53e49207fe77_14 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河池市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01dfc5d2f14
原文节选
第十二条（节选）　市、县（区）人民政府及其有关部门应当推进智能化监督管理服务平台建设，
推进职责核对
-/
def check_1160d2022599_12 : Rule := ⟨"市、县（区）人民政府及其有关部门", .promotion, "推进", "智能化监督管理服务平台建设"⟩
theorem rule_1160d2022599_12 (e : Evidence) :
    review check_1160d2022599_12 e = .met ↔ fulfilled check_1160d2022599_12 e :=
  met_iff check_1160d2022599_12 e
example : tests check_1160d2022599_12 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
