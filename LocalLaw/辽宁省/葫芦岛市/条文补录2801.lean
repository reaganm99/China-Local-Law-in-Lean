import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第五条（节选）　市人民代表大会常务委员会（以下简称常务委员会）应当加强基层立法联系点、立法咨询专家制度建设，
加强工作力度核对
-/
def check_5d22049e413e_5 : Rule := ⟨"市人民代表大会常务委员会（以下简称常务委员会）", .strengthen, "加强", "基层立法联系点、立法咨询专家制度建设"⟩
theorem rule_5d22049e413e_5 (e : Evidence) :
    review check_5d22049e413e_5 e = .met ↔ fulfilled check_5d22049e413e_5 e :=
  met_iff check_5d22049e413e_5 e
example : tests check_5d22049e413e_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第二十四条（节选）　涉及多个行政管理部门权限的，应当征求相关部门的意见，
征求职责核对
-/
def check_5d22049e413e_24 : Rule := ⟨"涉及多个行政管理部门权限的，", .procedure, "征求", "相关部门的意见"⟩
theorem rule_5d22049e413e_24 (e : Evidence) :
    review check_5d22049e413e_24 e = .met ↔ fulfilled check_5d22049e413e_24 e :=
  met_iff check_5d22049e413e_24 e
example : tests check_5d22049e413e_24 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第三十条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_5d22049e413e_30 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_5d22049e413e_30 (e : Evidence) :
    review check_5d22049e413e_30 e = .met ↔ fulfilled check_5d22049e413e_30 e :=
  met_iff check_5d22049e413e_30 e
example : tests check_5d22049e413e_30 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第四十五条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_5d22049e413e_45 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_5d22049e413e_45 (e : Evidence) :
    review check_5d22049e413e_45 e = .met ↔ fulfilled check_5d22049e413e_45 e :=
  met_iff check_5d22049e413e_45 e
example : tests check_5d22049e413e_45 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文节选
第二十条（节选）　市、县（市）区人民政府和供热单位应当加大城市老旧供热管网改造和建筑节能的资金投入，
加强工作力度核对
-/
def check_f36863c622a0_20 : Rule := ⟨"市、县（市）区人民政府和供热单位", .strengthen, "加大", "城市老旧供热管网改造和建筑节能的资金投入"⟩
theorem rule_f36863c622a0_20 (e : Evidence) :
    review check_f36863c622a0_20 e = .met ↔ fulfilled check_f36863c622a0_20 e :=
  met_iff check_f36863c622a0_20 e
example : tests check_f36863c622a0_20 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《葫芦岛市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
原文节选
第三条（节选）　畜禽养殖污染防治，应当统筹考虑生态环境保护与畜禽养殖业健康发展的需要，
统筹职责核对
-/
def check_52fbd9d273eb_3 : Rule := ⟨"畜禽养殖污染防治，", .coordination, "统筹", "考虑生态环境保护与畜禽养殖业健康发展的需要"⟩
theorem rule_52fbd9d273eb_3 (e : Evidence) :
    review check_52fbd9d273eb_3 e = .met ↔ fulfilled check_52fbd9d273eb_3 e :=
  met_iff check_52fbd9d273eb_3 e
example : tests check_52fbd9d273eb_3 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《葫芦岛市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
原文节选
第十条（节选）　畜牧业发展规划应当统筹环境承载能力以及畜禽养殖污染防治要求，
统筹职责核对
-/
def check_52fbd9d273eb_10 : Rule := ⟨"畜牧业发展规划", .coordination, "统筹", "环境承载能力以及畜禽养殖污染防治要求"⟩
theorem rule_52fbd9d273eb_10 (e : Evidence) :
    review check_52fbd9d273eb_10 e = .met ↔ fulfilled check_52fbd9d273eb_10 e :=
  met_iff check_52fbd9d273eb_10 e
example : tests check_52fbd9d273eb_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
