import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文节选
第三十二条（节选）　州人民代表大会法制委员会审议地方性法规案时，应当邀请州人民代表大会有关专门委员会的成员列席会议，
邀请职责核对
-/
def check_8a2adb595eb6_32 : Rule := ⟨"州人民代表大会法制委员会审议地方性法规案时，", .procedure, "邀请", "州人民代表大会有关专门委员会的成员列席会议"⟩
theorem rule_8a2adb595eb6_32 (e : Evidence) :
    review check_8a2adb595eb6_32 e = .met ↔ fulfilled check_8a2adb595eb6_32 e :=
  met_iff check_8a2adb595eb6_32 e
example : tests check_8a2adb595eb6_32 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海北藏族自治州社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099
原文节选
第七条（节选）　自治州、县社会治理组织协调机构应当推动人民团体、社会组织、企业事业单位、新经济组织、社会公众依法有序参与社会治理。
推动职责核对
-/
def check_70dc30a3bc9b_7 : Rule := ⟨"自治州、县社会治理组织协调机构", .promotion, "推动", "人民团体、社会组织、企业事业单位、新经济组织、社会公众依法有序参与社会治理"⟩
theorem rule_70dc30a3bc9b_7 (e : Evidence) :
    review check_70dc30a3bc9b_7 e = .met ↔ fulfilled check_70dc30a3bc9b_7 e :=
  met_iff check_70dc30a3bc9b_7 e
example : tests check_70dc30a3bc9b_7 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海北藏族自治州社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099
原文节选
第八条（节选）　自治州、县、乡（镇）社会治理综合服务中心应当统筹社会治理资源，
统筹职责核对
-/
def check_70dc30a3bc9b_8 : Rule := ⟨"自治州、县、乡（镇）社会治理综合服务中心", .coordination, "统筹", "社会治理资源"⟩
theorem rule_70dc30a3bc9b_8 (e : Evidence) :
    review check_70dc30a3bc9b_8 e = .met ↔ fulfilled check_70dc30a3bc9b_8 e :=
  met_iff check_70dc30a3bc9b_8 e
example : tests check_70dc30a3bc9b_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海北藏族自治州社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099
原文节选
第二十二条（节选）　车站、机场等重点部位以及学校、幼儿园、金融机构、医院、商场、宗教活动场所、文物保护单位等重点场所应当加强安全保卫工作。
加强工作力度核对
-/
def check_70dc30a3bc9b_22 : Rule := ⟨"车站、机场等重点部位以及学校、幼儿园、金融机构、医院、商场、宗教活动场所、文物保护单位等重点场所", .strengthen, "加强", "安全保卫工作"⟩
theorem rule_70dc30a3bc9b_22 (e : Evidence) :
    review check_70dc30a3bc9b_22 e = .met ↔ fulfilled check_70dc30a3bc9b_22 e :=
  met_iff check_70dc30a3bc9b_22 e
example : tests check_70dc30a3bc9b_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
