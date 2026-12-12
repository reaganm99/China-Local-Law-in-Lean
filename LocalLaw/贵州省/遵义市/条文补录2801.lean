import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第三十六条（节选）　市、县级人民政府应当推动数字化技术在重点文物的信息采集、建档管理、保真修复、传承展示中的运用。
推动职责核对
-/
def check_44cd8f29d895_36 : Rule := ⟨"市、县级人民政府", .promotion, "推动", "数字化技术在重点文物的信息采集、建档管理、保真修复、传承展示中的运用"⟩
theorem rule_44cd8f29d895_36 (e : Evidence) :
    review check_44cd8f29d895_36 e = .met ↔ fulfilled check_44cd8f29d895_36 e :=
  met_iff check_44cd8f29d895_36 e
example : tests check_44cd8f29d895_36 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《遵义市凤凰山国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee714d1a37de
原文节选
第八条（节选）　相关人民政府和林业、退役军人事务等部门以及广播、电视、报纸等媒体，应当加强凤凰山公园保护宣传，
加强工作力度核对
-/
def check_7f17e2c29315_8 : Rule := ⟨"相关人民政府和林业、退役军人事务等部门以及广播、电视、报纸等媒体，", .strengthen, "加强", "凤凰山公园保护宣传"⟩
theorem rule_7f17e2c29315_8 (e : Evidence) :
    review check_7f17e2c29315_8 e = .met ↔ fulfilled check_7f17e2c29315_8 e :=
  met_iff check_7f17e2c29315_8 e
example : tests check_7f17e2c29315_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第十八条（节选）　审议时，提案人应当派人听取意见，
派员职责核对
-/
def check_125278d274f5_18 : Rule := ⟨"审议时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_125278d274f5_18 (e : Evidence) :
    review check_125278d274f5_18 e = .met ↔ fulfilled check_125278d274f5_18 e :=
  met_iff check_125278d274f5_18 e
example : tests check_125278d274f5_18 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第三十三条（节选）　常务委员会分组审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_125278d274f5_33 : Rule := ⟨"常务委员会分组审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_125278d274f5_33 (e : Evidence) :
    review check_125278d274f5_33 e = .met ↔ fulfilled check_125278d274f5_33 e :=
  met_iff check_125278d274f5_33 e
example : tests check_125278d274f5_33 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《遵义市城市文明建设若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ea152a0177
原文节选
第八条（节选）　报刊、广播、电视、网络等媒体应当加强城市文明建设的舆论宣传。
加强工作力度核对
-/
def check_8df35d46570e_8 : Rule := ⟨"报刊、广播、电视、网络等媒体", .strengthen, "加强", "城市文明建设的舆论宣传"⟩
theorem rule_8df35d46570e_8 (e : Evidence) :
    review check_8df35d46570e_8 e = .met ↔ fulfilled check_8df35d46570e_8 e :=
  met_iff check_8df35d46570e_8 e
example : tests check_8df35d46570e_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《遵义市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862ee6cb092b52
原文节选
第八条（节选）　机关、企业事业单位、新闻媒体应当加强城市绿化保护的宣传，
加强工作力度核对
-/
def check_1ee5a8e4eebe_8 : Rule := ⟨"机关、企业事业单位、新闻媒体", .strengthen, "加强", "城市绿化保护的宣传"⟩
theorem rule_1ee5a8e4eebe_8 (e : Evidence) :
    review check_1ee5a8e4eebe_8 e = .met ↔ fulfilled check_1ee5a8e4eebe_8 e :=
  met_iff check_1ee5a8e4eebe_8 e
example : tests check_1ee5a8e4eebe_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《遵义市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c7e10180260
原文节选
第九条（节选）　广播、电视、报刊、网络等新闻媒体应当加强对居家养老服务的公益宣传。
加强工作力度核对
-/
def check_512b1c21eed5_9 : Rule := ⟨"广播、电视、报刊、网络等新闻媒体", .strengthen, "加强", "对居家养老服务的公益宣传"⟩
theorem rule_512b1c21eed5_9 (e : Evidence) :
    review check_512b1c21eed5_9 e = .met ↔ fulfilled check_512b1c21eed5_9 e :=
  met_iff check_512b1c21eed5_9 e
example : tests check_512b1c21eed5_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第八条（节选）　市人民政府生态环境行政主管部门应当会同其他有关部门将湘江水污染防治纳入水生态环境保护规划。
会同职责核对
-/
def check_1c72648fcff6_8 : Rule := ⟨"市人民政府生态环境行政主管部门", .coordination, "会同", "其他有关部门将湘江水污染防治纳入水生态环境保护规划"⟩
theorem rule_1c72648fcff6_8 (e : Evidence) :
    review check_1c72648fcff6_8 e = .met ↔ fulfilled check_1c72648fcff6_8 e :=
  met_iff check_1c72648fcff6_8 e
example : tests check_1c72648fcff6_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
