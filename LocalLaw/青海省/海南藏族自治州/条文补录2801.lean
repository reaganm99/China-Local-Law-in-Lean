import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《海南藏族自治州不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae57d75f3c0c
原文节选
第七条（节选）　国家机关、社会团体、企业事业单位、基层群众性自治组织应当加强不可降解塑料制品污染防治宣传教育，
加强工作力度核对
-/
def check_91f41f89ee51_7 : Rule := ⟨"国家机关、社会团体、企业事业单位、基层群众性自治组织", .strengthen, "加强", "不可降解塑料制品污染防治宣传教育"⟩
theorem rule_91f41f89ee51_7 (e : Evidence) :
    review check_91f41f89ee51_7 e = .met ↔ fulfilled check_91f41f89ee51_7 e :=
  met_iff check_91f41f89ee51_7 e
example : tests check_91f41f89ee51_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南藏族自治州促进清洁能源产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323
原文节选
第五条（节选）　自治州、县人民政府应当加强对清洁能源产业发展工作的组织领导和统筹协调，
加强工作力度核对
-/
def check_aa407425dced_5 : Rule := ⟨"自治州、县人民政府", .strengthen, "加强", "对清洁能源产业发展工作的组织领导和统筹协调"⟩
theorem rule_aa407425dced_5 (e : Evidence) :
    review check_aa407425dced_5 e = .met ↔ fulfilled check_aa407425dced_5 e :=
  met_iff check_aa407425dced_5 e
example : tests check_aa407425dced_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南藏族自治州促进清洁能源产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323
原文节选
第十条（节选）　自治州、县人民政府及其有关部门应当支持地热发电及综合利用相关项目的开发与应用，
支持职责核对
-/
def check_aa407425dced_10 : Rule := ⟨"自治州、县人民政府及其有关部门", .assistance, "支持", "地热发电及综合利用相关项目的开发与应用"⟩
theorem rule_aa407425dced_10 (e : Evidence) :
    review check_aa407425dced_10 e = .met ↔ fulfilled check_aa407425dced_10 e :=
  met_iff check_aa407425dced_10 e
example : tests check_aa407425dced_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南藏族自治州促进清洁能源产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323
原文节选
第二十五条（节选）　自治州、县人民政府及其有关部门应当推进清洁能源产业和数字经济融合发展，
推进职责核对
-/
def check_aa407425dced_25 : Rule := ⟨"自治州、县人民政府及其有关部门", .promotion, "推进", "清洁能源产业和数字经济融合发展"⟩
theorem rule_aa407425dced_25 (e : Evidence) :
    review check_aa407425dced_25 e = .met ↔ fulfilled check_aa407425dced_25 e :=
  met_iff check_aa407425dced_25 e
example : tests check_aa407425dced_25 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南藏族自治州促进清洁能源产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323
原文节选
第三十二条（节选）　自治州、县人民政府及其有关部门、新闻媒体应当加强清洁能源产业发展的宣传和教育，
加强工作力度核对
-/
def check_aa407425dced_32 : Rule := ⟨"自治州、县人民政府及其有关部门、新闻媒体", .strengthen, "加强", "清洁能源产业发展的宣传和教育"⟩
theorem rule_aa407425dced_32 (e : Evidence) :
    review check_aa407425dced_32 e = .met ↔ fulfilled check_aa407425dced_32 e :=
  met_iff check_aa407425dced_32 e
example : tests check_aa407425dced_32 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南藏族自治州城镇集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c
原文节选
第二十四条（节选）　供热价格确定和调整前，自治州、县价格主管部门应当会同住房城乡建设主管部门进行成本监审，
会同职责核对
-/
def check_9c863a61df97_24 : Rule := ⟨"供热价格确定和调整前，自治州、县价格主管部门", .coordination, "会同", "住房城乡建设主管部门进行成本监审"⟩
theorem rule_9c863a61df97_24 (e : Evidence) :
    review check_9c863a61df97_24 e = .met ↔ fulfilled check_9c863a61df97_24 e :=
  met_iff check_9c863a61df97_24 e
example : tests check_9c863a61df97_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南藏族自治州快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd5286c16ea
原文节选
第七条（节选）　自治州、县人民政府应当统筹推进快递服务末端基础设施规划布局，
统筹推进职责核对
-/
def check_8bb3989fbee3_7 : Rule := ⟨"自治州、县人民政府", .combined, "统筹推进", "快递服务末端基础设施规划布局"⟩
theorem rule_8bb3989fbee3_7 (e : Evidence) :
    review check_8bb3989fbee3_7 e = .met ↔ fulfilled check_8bb3989fbee3_7 e :=
  met_iff check_8bb3989fbee3_7 e
example : tests check_8bb3989fbee3_7 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
