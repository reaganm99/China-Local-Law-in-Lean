import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第五十条（节选）　在市人民代表大会投票选举前，主席团应当组织被选举的各项职务正式候选人，
组织职责核对
-/
def check_6dfd6f3d15ff_50 : Rule := ⟨"在市人民代表大会投票选举前，主席团", .coordination, "组织", "被选举的各项职务正式候选人"⟩
theorem rule_6dfd6f3d15ff_50 (e : Evidence) :
    review check_6dfd6f3d15ff_50 e = .met ↔ fulfilled check_6dfd6f3d15ff_50 e :=
  met_iff check_6dfd6f3d15ff_50 e
example : tests check_6dfd6f3d15ff_50 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第六十条（节选）　各代表团审议议案和审议工作报告时，有关机关应当派员到会听取意见，
派员职责核对
-/
def check_6dfd6f3d15ff_60 : Rule := ⟨"各代表团审议议案和审议工作报告时，有关机关", .delegation, "派员", "到会听取意见"⟩
theorem rule_6dfd6f3d15ff_60 (e : Evidence) :
    review check_6dfd6f3d15ff_60 e = .met ↔ fulfilled check_6dfd6f3d15ff_60 e :=
  met_iff check_6dfd6f3d15ff_60 e
example : tests check_6dfd6f3d15ff_60 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第七条（节选）　市人民代表大会及其常务委员会，应当加强对立法工作的组织协调，
加强工作力度核对
-/
def check_c616770fb9e7_7 : Rule := ⟨"市人民代表大会及其常务委员会，", .strengthen, "加强", "对立法工作的组织协调"⟩
theorem rule_c616770fb9e7_7 (e : Evidence) :
    review check_c616770fb9e7_7 e = .met ↔ fulfilled check_c616770fb9e7_7 e :=
  met_iff check_c616770fb9e7_7 e
example : tests check_c616770fb9e7_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第二十二条（节选）　起草法规草案，应当征求市人大代表、相关部门、基层单位、管理相对人和有关专家的意见。
征求职责核对
-/
def check_c616770fb9e7_22 : Rule := ⟨"起草法规草案，", .procedure, "征求", "市人大代表、相关部门、基层单位、管理相对人和有关专家的意见"⟩
theorem rule_c616770fb9e7_22 (e : Evidence) :
    review check_c616770fb9e7_22 e = .met ↔ fulfilled check_c616770fb9e7_22 e :=
  met_iff check_c616770fb9e7_22 e
example : tests check_c616770fb9e7_22 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第三十条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_c616770fb9e7_30 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_c616770fb9e7_30 (e : Evidence) :
    review check_c616770fb9e7_30 e = .met ↔ fulfilled check_c616770fb9e7_30 e :=
  met_iff check_c616770fb9e7_30 e
example : tests check_c616770fb9e7_30 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第四十六条（节选）　常务委员会审议法规案时，应当邀请有关的市人大代表列席会议，
邀请职责核对
-/
def check_c616770fb9e7_46 : Rule := ⟨"常务委员会审议法规案时，", .procedure, "邀请", "有关的市人大代表列席会议"⟩
theorem rule_c616770fb9e7_46 (e : Evidence) :
    review check_c616770fb9e7_46 e = .met ↔ fulfilled check_c616770fb9e7_46 e :=
  met_iff check_c616770fb9e7_46 e
example : tests check_c616770fb9e7_46 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
原文节选
第三条（节选）　防治大气污染，应当加强对燃煤、工业、机动车船、扬尘、农业等大气污染的综合防治，
加强工作力度核对
-/
def check_65fbfef5b1cd_3 : Rule := ⟨"防治大气污染，", .strengthen, "加强", "对燃煤、工业、机动车船、扬尘、农业等大气污染的综合防治"⟩
theorem rule_65fbfef5b1cd_3 (e : Evidence) :
    review check_65fbfef5b1cd_3 e = .met ↔ fulfilled check_65fbfef5b1cd_3 e :=
  met_iff check_65fbfef5b1cd_3 e
example : tests check_65fbfef5b1cd_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当推进桑干河流域河道综合治理与生态修复工程，
推进职责核对
-/
def check_adbd0f335c7d_23 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "推进", "桑干河流域河道综合治理与生态修复工程"⟩
theorem rule_adbd0f335c7d_23 (e : Evidence) :
    review check_adbd0f335c7d_23 e = .met ↔ fulfilled check_adbd0f335c7d_23 e :=
  met_iff check_adbd0f335c7d_23 e
example : tests check_adbd0f335c7d_23 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第二十九条（节选）　桑干河流域水资源配置应当统筹兼顾上下游、左右岸和有关地区之间的需求，
统筹职责核对
-/
def check_adbd0f335c7d_29 : Rule := ⟨"桑干河流域水资源配置", .coordination, "统筹", "兼顾上下游、左右岸和有关地区之间的需求"⟩
theorem rule_adbd0f335c7d_29 (e : Evidence) :
    review check_adbd0f335c7d_29 e = .met ↔ fulfilled check_adbd0f335c7d_29 e :=
  met_iff check_adbd0f335c7d_29 e
example : tests check_adbd0f335c7d_29 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第三十八条（节选）　可能影响防洪、供水、堤防安全和河势稳定的入河排污口设置审核，应当征求水行政主管部门的意见。
征求职责核对
-/
def check_adbd0f335c7d_38 : Rule := ⟨"可能影响防洪、供水、堤防安全和河势稳定的入河排污口设置审核，", .procedure, "征求", "水行政主管部门的意见"⟩
theorem rule_adbd0f335c7d_38 (e : Evidence) :
    review check_adbd0f335c7d_38 e = .met ↔ fulfilled check_adbd0f335c7d_38 e :=
  met_iff check_adbd0f335c7d_38 e
example : tests check_adbd0f335c7d_38 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
