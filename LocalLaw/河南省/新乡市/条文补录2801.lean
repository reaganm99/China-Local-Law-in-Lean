import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《新乡市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f639510e0d7e
原文节选
第八条（节选）　市、县（市）城市管理行政主管部门应当会同有关部门依据户外广告设置专项规划编制户外广告设置导则。
会同职责核对
-/
def check_fc66f68e80e6_8 : Rule := ⟨"市、县（市）城市管理行政主管部门", .coordination, "会同有关部门", "依据户外广告设置专项规划编制户外广告设置导则"⟩
theorem rule_fc66f68e80e6_8 (e : Evidence) :
    review check_fc66f68e80e6_8 e = .met ↔ fulfilled check_fc66f68e80e6_8 e :=
  met_iff check_fc66f68e80e6_8 e
example : tests check_fc66f68e80e6_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第九条（节选）　本市各级人民政府及有关部门、新闻媒体应当加强河道保护与管理的宣传教育，
加强工作力度核对
-/
def check_1804721f0bae_9 : Rule := ⟨"本市各级人民政府及有关部门、新闻媒体", .strengthen, "加强", "河道保护与管理的宣传教育"⟩
theorem rule_1804721f0bae_9 (e : Evidence) :
    review check_1804721f0bae_9 e = .met ↔ fulfilled check_1804721f0bae_9 e :=
  met_iff check_1804721f0bae_9 e
example : tests check_1804721f0bae_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《新乡市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b5cbb0b6413
原文节选
第十九条（节选）　网格化服务管理主管部门、乡镇人民政府、街道办事处应当加强网格长、网格员职业技能培训，
加强工作力度核对
-/
def check_b000c7a555cc_19 : Rule := ⟨"网格化服务管理主管部门、乡镇人民政府、街道办事处", .strengthen, "加强", "网格长、网格员职业技能培训"⟩
theorem rule_b000c7a555cc_19 (e : Evidence) :
    review check_b000c7a555cc_19 e = .met ↔ fulfilled check_b000c7a555cc_19 e :=
  met_iff check_b000c7a555cc_19 e
example : tests check_b000c7a555cc_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《新乡市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b5cbb0b6413
原文节选
第二十条（节选）　市、县（市）、区人民政府及其有关部门、新闻媒体应当加强网格化服务管理宣传，
加强工作力度核对
-/
def check_b000c7a555cc_20 : Rule := ⟨"市、县（市）、区人民政府及其有关部门、新闻媒体", .strengthen, "加强", "网格化服务管理宣传"⟩
theorem rule_b000c7a555cc_20 (e : Evidence) :
    review check_b000c7a555cc_20 e = .met ↔ fulfilled check_b000c7a555cc_20 e :=
  met_iff check_b000c7a555cc_20 e
example : tests check_b000c7a555cc_20 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
