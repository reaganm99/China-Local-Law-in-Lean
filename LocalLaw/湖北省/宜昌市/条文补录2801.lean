import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文节选
第十五条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_661ebb005e7d_15 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_661ebb005e7d_15 (e : Evidence) :
    review check_661ebb005e7d_15 e = .met ↔ fulfilled check_661ebb005e7d_15 e :=
  met_iff check_661ebb005e7d_15 e
example : tests check_661ebb005e7d_15 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文节选
第二十七条（节选）　常务委员会审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_661ebb005e7d_27 : Rule := ⟨"常务委员会审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_661ebb005e7d_27 (e : Evidence) :
    review check_661ebb005e7d_27 e = .met ↔ fulfilled check_661ebb005e7d_27 e :=
  met_iff check_661ebb005e7d_27 e
example : tests check_661ebb005e7d_27 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文节选
第三十四条（节选）　常务委员会会议审议法规案，应当邀请有关的市人民代表大会代表列席会议，
邀请职责核对
-/
def check_661ebb005e7d_34 : Rule := ⟨"常务委员会会议审议法规案，", .procedure, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_661ebb005e7d_34 (e : Evidence) :
    review check_661ebb005e7d_34 e = .met ↔ fulfilled check_661ebb005e7d_34 e :=
  met_iff check_661ebb005e7d_34 e
example : tests check_661ebb005e7d_34 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文节选
第四十二条（节选）　对配套设施设备不齐全的老旧住宅区，县级以上人民政府应当加大资金投入，
加强工作力度核对
-/
def check_e2d60c21cc54_42 : Rule := ⟨"对配套设施设备不齐全的老旧住宅区，县级以上人民政府", .strengthen, "加大", "资金投入"⟩
theorem rule_e2d60c21cc54_42 (e : Evidence) :
    review check_e2d60c21cc54_42 e = .met ↔ fulfilled check_e2d60c21cc54_42 e :=
  met_iff check_e2d60c21cc54_42 e
example : tests check_e2d60c21cc54_42 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宜昌市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca9af52a54
原文节选
第八条（节选）　各级人民政府和各类媒体应当加强对扬尘污染防治法律法规和科学知识的宣传，
加强工作力度核对
-/
def check_31de57e66cc9_8 : Rule := ⟨"各级人民政府和各类媒体", .strengthen, "加强", "对扬尘污染防治法律法规和科学知识的宣传"⟩
theorem rule_31de57e66cc9_8 (e : Evidence) :
    review check_31de57e66cc9_8 e = .met ↔ fulfilled check_31de57e66cc9_8 e :=
  met_iff check_31de57e66cc9_8 e
example : tests check_31de57e66cc9_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宜昌市黄柏河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a032c903c81527
原文节选
第十条（节选）　流域内各级人民政府、各社会团体和企业事业单位应当加强流域保护宣传教育，
加强工作力度核对
-/
def check_97c124674c42_10 : Rule := ⟨"流域内各级人民政府、各社会团体和企业事业单位", .strengthen, "加强", "流域保护宣传教育"⟩
theorem rule_97c124674c42_10 (e : Evidence) :
    review check_97c124674c42_10 e = .met ↔ fulfilled check_97c124674c42_10 e :=
  met_iff check_97c124674c42_10 e
example : tests check_97c124674c42_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宜昌市黄柏河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a032c903c81527
原文节选
第十一条（节选）　广播、电视、报刊、互联网等新闻媒体应当加强对流域保护情况的舆论监督和宣传报道，
加强工作力度核对
-/
def check_97c124674c42_11 : Rule := ⟨"广播、电视、报刊、互联网等新闻媒体", .strengthen, "加强", "对流域保护情况的舆论监督和宣传报道"⟩
theorem rule_97c124674c42_11 (e : Evidence) :
    review check_97c124674c42_11 e = .met ↔ fulfilled check_97c124674c42_11 e :=
  met_iff check_97c124674c42_11 e
example : tests check_97c124674c42_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宜昌市黄柏河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a032c903c81527
原文节选
第二十条（节选）　市人民政府应当组织拟定严于国家标准的流域地方水污染物排放标准，
组织职责核对
-/
def check_97c124674c42_20 : Rule := ⟨"市人民政府", .coordination, "组织", "拟定严于国家标准的流域地方水污染物排放标准"⟩
theorem rule_97c124674c42_20 (e : Evidence) :
    review check_97c124674c42_20 e = .met ↔ fulfilled check_97c124674c42_20 e :=
  met_iff check_97c124674c42_20 e
example : tests check_97c124674c42_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
