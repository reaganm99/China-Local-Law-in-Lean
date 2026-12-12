import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第十六条（节选）　常务委员会法制工作机构研究编制立法规划草案和年度立法计划草案，应当听取有关的专门委员会、常务委员会工作机构、市人民政府法制机构、有关部门、区（市、县）人民代表大会常务委员会、基层立法联系点、市人民代表大会代表和专家等方面的意见，
听取职责核对
-/
def check_bf0f55f0c6b3_16 : Rule := ⟨"常务委员会法制工作机构研究编制立法规划草案和年度立法计划草案，", .procedure, "听取", "有关的专门委员会、常务委员会工作机构、市人民政府法制机构、有关部门、区（市、县）人民代表大会常务委员会、基层立法联系点、市人民代表大会代表和专家等方面的意见"⟩
theorem rule_bf0f55f0c6b3_16 (e : Evidence) :
    review check_bf0f55f0c6b3_16 e = .met ↔ fulfilled check_bf0f55f0c6b3_16 e :=
  met_iff check_bf0f55f0c6b3_16 e
example : tests check_bf0f55f0c6b3_16 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第二十八条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_bf0f55f0c6b3_28 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_bf0f55f0c6b3_28 (e : Evidence) :
    review check_bf0f55f0c6b3_28 e = .met ↔ fulfilled check_bf0f55f0c6b3_28 e :=
  met_iff check_bf0f55f0c6b3_28 e
example : tests check_bf0f55f0c6b3_28 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第四十一条（节选）　市和区（市、县）人民政府及其有关部门应当加大中小企业权益保障力度，
加强工作力度核对
-/
def check_493a3e7989c6_41 : Rule := ⟨"市和区（市、县）人民政府及其有关部门", .strengthen, "加大", "中小企业权益保障力度"⟩
theorem rule_493a3e7989c6_41 (e : Evidence) :
    review check_493a3e7989c6_41 e = .met ↔ fulfilled check_493a3e7989c6_41 e :=
  met_iff check_493a3e7989c6_41 e
example : tests check_493a3e7989c6_41 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文节选
第三十九条（节选）　本市应当加强成德眉资区域协同，
加强工作力度核对
-/
def check_2f28138581ab_39 : Rule := ⟨"本市", .strengthen, "加强", "成德眉资区域协同"⟩
theorem rule_2f28138581ab_39 (e : Evidence) :
    review check_2f28138581ab_39 e = .met ↔ fulfilled check_2f28138581ab_39 e :=
  met_iff check_2f28138581ab_39 e
example : tests check_2f28138581ab_39 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《德阳市社区治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24a6af02564d
原文节选
第十一条（节选）　居民委员会应当协助街道办事处（乡镇人民政府）开展住宅小区治理，
协助职责核对
-/
def check_62f0ed91e0b8_11 : Rule := ⟨"居民委员会", .assistance, "协助", "街道办事处（乡镇人民政府）开展住宅小区治理"⟩
theorem rule_62f0ed91e0b8_11 (e : Evidence) :
    review check_62f0ed91e0b8_11 e = .met ↔ fulfilled check_62f0ed91e0b8_11 e :=
  met_iff check_62f0ed91e0b8_11 e
example : tests check_62f0ed91e0b8_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
