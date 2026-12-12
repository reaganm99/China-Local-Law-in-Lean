import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文节选
第三十一条（节选）　市、县、区人民政府应当统筹本行政区域内历史建筑资源，
统筹职责核对
-/
def check_453af2a7422d_31 : Rule := ⟨"市、县、区人民政府", .coordination, "统筹", "本行政区域内历史建筑资源"⟩
theorem rule_453af2a7422d_31 (e : Evidence) :
    review check_453af2a7422d_31 e = .met ↔ fulfilled check_453af2a7422d_31 e :=
  met_iff check_453af2a7422d_31 e
example : tests check_453af2a7422d_31 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第二十四条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_8197d3d17f94_24 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_8197d3d17f94_24 (e : Evidence) :
    review check_8197d3d17f94_24 e = .met ↔ fulfilled check_8197d3d17f94_24 e :=
  met_iff check_8197d3d17f94_24 e
example : tests check_8197d3d17f94_24 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第四十条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_8197d3d17f94_40 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_8197d3d17f94_40 (e : Evidence) :
    review check_8197d3d17f94_40 e = .met ↔ fulfilled check_8197d3d17f94_40 e :=
  met_iff check_8197d3d17f94_40 e
example : tests check_8197d3d17f94_40 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《濮阳市基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba3ae05312a
原文节选
第二十四条（节选）　市、县、区人民政府及其相关部门、新闻媒体应当加强基层网格化服务管理宣传，
加强工作力度核对
-/
def check_049aef27d1f1_24 : Rule := ⟨"市、县、区人民政府及其相关部门、新闻媒体", .strengthen, "加强", "基层网格化服务管理宣传"⟩
theorem rule_049aef27d1f1_24 (e : Evidence) :
    review check_049aef27d1f1_24 e = .met ↔ fulfilled check_049aef27d1f1_24 e :=
  met_iff check_049aef27d1f1_24 e
example : tests check_049aef27d1f1_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《濮阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e33a7f4710d
原文节选
第六条（节选）　新闻媒体应当加强扬尘污染防治法律法规和科学防治知识的公益宣传，
加强工作力度核对
-/
def check_3577e14b683f_6 : Rule := ⟨"新闻媒体", .strengthen, "加强", "扬尘污染防治法律法规和科学防治知识的公益宣传"⟩
theorem rule_3577e14b683f_6 (e : Evidence) :
    review check_3577e14b683f_6 e = .met ↔ fulfilled check_3577e14b683f_6 e :=
  met_iff check_3577e14b683f_6 e
example : tests check_3577e14b683f_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
