import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第二十三条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_10332f7df3b4_23 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_10332f7df3b4_23 (e : Evidence) :
    review check_10332f7df3b4_23 e = .met ↔ fulfilled check_10332f7df3b4_23 e :=
  met_iff check_10332f7df3b4_23 e
example : tests check_10332f7df3b4_23 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第三十七条（节选）　常务委员会会议审议法规案，应当邀请有关的市人民代表大会代表列席会议。
邀请职责核对
-/
def check_10332f7df3b4_37 : Rule := ⟨"常务委员会会议审议法规案，", .procedure, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_10332f7df3b4_37 (e : Evidence) :
    review check_10332f7df3b4_37 e = .met ↔ fulfilled check_10332f7df3b4_37 e :=
  met_iff check_10332f7df3b4_37 e
example : tests check_10332f7df3b4_37 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第五十一条（节选）　有关专门委员会，常务委员会工作机构、办事机构和有关部门应当加强立法宣传。
加强工作力度核对
-/
def check_10332f7df3b4_51 : Rule := ⟨"有关专门委员会，常务委员会工作机构、办事机构和有关部门", .strengthen, "加强", "立法宣传"⟩
theorem rule_10332f7df3b4_51 (e : Evidence) :
    review check_10332f7df3b4_51 e = .met ↔ fulfilled check_10332f7df3b4_51 e :=
  met_iff check_10332f7df3b4_51 e
example : tests check_10332f7df3b4_51 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
原文节选
第十一条（节选）　常务委员会会议公开举行，一般应当邀请新闻单位采访并报道。
邀请职责核对
-/
def check_1d64eb3027bf_11 : Rule := ⟨"常务委员会会议公开举行，一般", .procedure, "邀请", "新闻单位采访并报道"⟩
theorem rule_1d64eb3027bf_11 (e : Evidence) :
    review check_1d64eb3027bf_11 e = .met ↔ fulfilled check_1d64eb3027bf_11 e :=
  met_iff check_1d64eb3027bf_11 e
example : tests check_1d64eb3027bf_11 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第十五条（节选）　相关行业主管部门组织编制的专项规划应当征求城乡规划行政主管部门意见，
征求职责核对
-/
def check_50564963874a_15 : Rule := ⟨"相关行业主管部门组织编制的专项规划", .procedure, "征求", "城乡规划行政主管部门意见"⟩
theorem rule_50564963874a_15 (e : Evidence) :
    review check_50564963874a_15 e = .met ↔ fulfilled check_50564963874a_15 e :=
  met_iff check_50564963874a_15 e
example : tests check_50564963874a_15 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85c3f9b81e40
原文节选
第十二条（节选）　档案馆应当加强同博物馆、图书馆、纪念馆、党史馆、高校等单位的协作，
加强工作力度核对
-/
def check_a537dee8cf8f_12 : Rule := ⟨"档案馆", .strengthen, "加强", "同博物馆、图书馆、纪念馆、党史馆、高校等单位的协作"⟩
theorem rule_a537dee8cf8f_12 (e : Evidence) :
    review check_a537dee8cf8f_12 e = .met ↔ fulfilled check_a537dee8cf8f_12 e :=
  met_iff check_a537dee8cf8f_12 e
example : tests check_a537dee8cf8f_12 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac54f7626fc
原文节选
第七条（节选）　市、县（市）区人民政府以及违法建设治理机关、街道办事处应当组织开展城乡规划和违法建设治理的法律、法规宣传工作。
组织开展职责核对
-/
def check_8245e507c89a_7 : Rule := ⟨"市、县（市）区人民政府以及违法建设治理机关、街道办事处", .combined, "组织开展", "城乡规划和违法建设治理的法律、法规宣传工作"⟩
theorem rule_8245e507c89a_7 (e : Evidence) :
    review check_8245e507c89a_7 e = .met ↔ fulfilled check_8245e507c89a_7 e :=
  met_iff check_8245e507c89a_7 e
example : tests check_8245e507c89a_7 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
