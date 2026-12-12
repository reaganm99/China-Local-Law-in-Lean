import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第二十四条（节选）　在国家全民健身日、体育宣传周和省全民健身月期间，市、县（区）人民政府及其有关部门、体育社会组织应当加强全民健身宣传，
加强工作力度核对
-/
def check_0bd4a23a317b_24 : Rule := ⟨"在国家全民健身日、体育宣传周和省全民健身月期间，市、县（区）人民政府及其有关部门、体育社会组织", .strengthen, "加强", "全民健身宣传"⟩
theorem rule_0bd4a23a317b_24 (e : Evidence) :
    review check_0bd4a23a317b_24 e = .met ↔ fulfilled check_0bd4a23a317b_24 e :=
  met_iff check_0bd4a23a317b_24 e
example : tests check_0bd4a23a317b_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文节选
第九条（节选）　广播、电视、报刊、网站等新闻媒体应当加强对文明养犬知识的公益宣传，
加强工作力度核对
-/
def check_9ef7b94ca5c5_9 : Rule := ⟨"广播、电视、报刊、网站等新闻媒体", .strengthen, "加强", "对文明养犬知识的公益宣传"⟩
theorem rule_9ef7b94ca5c5_9 (e : Evidence) :
    review check_9ef7b94ca5c5_9 e = .met ↔ fulfilled check_9ef7b94ca5c5_9 e :=
  met_iff check_9ef7b94ca5c5_9 e
example : tests check_9ef7b94ca5c5_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第二十二条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_797c8ad1598d_22 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_797c8ad1598d_22 (e : Evidence) :
    review check_797c8ad1598d_22 e = .met ↔ fulfilled check_797c8ad1598d_22 e :=
  met_iff check_797c8ad1598d_22 e
example : tests check_797c8ad1598d_22 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第三十七条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_797c8ad1598d_37 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_797c8ad1598d_37 (e : Evidence) :
    review check_797c8ad1598d_37 e = .met ↔ fulfilled check_797c8ad1598d_37 e :=
  met_iff check_797c8ad1598d_37 e
example : tests check_797c8ad1598d_37 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第十条（节选）　市场监督管理部门应当会同生态环境主管部门通过委托监测、监督抽查、专项检查等方式加大对大气环境监测机构的监督管理。
会同职责核对
-/
def check_68710c08cc61_10 : Rule := ⟨"市场监督管理部门", .coordination, "会同", "生态环境主管部门通过委托监测、监督抽查、专项检查等方式加大对大气环境监测机构的监督管理"⟩
theorem rule_68710c08cc61_10 (e : Evidence) :
    review check_68710c08cc61_10 e = .met ↔ fulfilled check_68710c08cc61_10 e :=
  met_iff check_68710c08cc61_10 e
example : tests check_68710c08cc61_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第三十四条（节选）　对通航安全可能构成重大影响的海洋开发作业活动，海事管理机构应当组织进行技术评审，
组织职责核对
-/
def check_2e3bed6c48d0_34 : Rule := ⟨"对通航安全可能构成重大影响的海洋开发作业活动，海事管理机构", .coordination, "组织", "进行技术评审"⟩
theorem rule_2e3bed6c48d0_34 (e : Evidence) :
    review check_2e3bed6c48d0_34 e = .met ↔ fulfilled check_2e3bed6c48d0_34 e :=
  met_iff check_2e3bed6c48d0_34 e
example : tests check_2e3bed6c48d0_34 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文节选
第五条（节选）　市、沿海县（区）人民政府应当加强对海岸带保护、利用与管理工作的组织领导和统筹协调，
加强工作力度核对
-/
def check_1613ce2759a8_5 : Rule := ⟨"市、沿海县（区）人民政府", .strengthen, "加强", "对海岸带保护、利用与管理工作的组织领导和统筹协调"⟩
theorem rule_1613ce2759a8_5 (e : Evidence) :
    review check_1613ce2759a8_5 e = .met ↔ fulfilled check_1613ce2759a8_5 e :=
  met_iff check_1613ce2759a8_5 e
example : tests check_1613ce2759a8_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文节选
第八条（节选）　市、县（区）人民政府及有关部门应当加强海岸带保护知识的宣传教育，
加强工作力度核对
-/
def check_1613ce2759a8_8 : Rule := ⟨"市、县（区）人民政府及有关部门", .strengthen, "加强", "海岸带保护知识的宣传教育"⟩
theorem rule_1613ce2759a8_8 (e : Evidence) :
    review check_1613ce2759a8_8 e = .met ↔ fulfilled check_1613ce2759a8_8 e :=
  met_iff check_1613ce2759a8_8 e
example : tests check_1613ce2759a8_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东营市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4
原文节选
第二十六条（节选）　占用一般湿地，应当征求市、县（区）林业主管部门和相关部门的意见。
征求职责核对
-/
def check_68bcc2768834_26 : Rule := ⟨"占用一般湿地，", .procedure, "征求", "市、县（区）林业主管部门和相关部门的意见"⟩
theorem rule_68bcc2768834_26 (e : Evidence) :
    review check_68bcc2768834_26 e = .met ↔ fulfilled check_68bcc2768834_26 e :=
  met_iff check_68bcc2768834_26 e
example : tests check_68bcc2768834_26 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东营市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf65b28c2854
原文节选
第二十六条（节选）　市、县（区）人民政府应当组织制定和实施城乡饮用水安全保障规划，
组织职责核对
-/
def check_43baf589ed49_26 : Rule := ⟨"市、县（区）人民政府", .coordination, "组织", "制定和实施城乡饮用水安全保障规划"⟩
theorem rule_43baf589ed49_26 (e : Evidence) :
    review check_43baf589ed49_26 e = .met ↔ fulfilled check_43baf589ed49_26 e :=
  met_iff check_43baf589ed49_26 e
example : tests check_43baf589ed49_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东营市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186351945311c04
原文节选
第二十六条（节选）　各级人民政府及其相关部门、新闻媒体应当加强网格化服务管理宣传，
加强工作力度核对
-/
def check_cec95c5852a0_26 : Rule := ⟨"各级人民政府及其相关部门、新闻媒体", .strengthen, "加强", "网格化服务管理宣传"⟩
theorem rule_cec95c5852a0_26 (e : Evidence) :
    review check_cec95c5852a0_26 e = .met ↔ fulfilled check_cec95c5852a0_26 e :=
  met_iff check_cec95c5852a0_26 e
example : tests check_cec95c5852a0_26 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东营市节水控水管理办法》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11838474f82
原文节选
第十八条（节选）　市、县（区）人民政府应当推进工业企业向园区集聚，
推进职责核对
-/
def check_106482520aac_18 : Rule := ⟨"市、县（区）人民政府", .promotion, "推进", "工业企业向园区集聚"⟩
theorem rule_106482520aac_18 (e : Evidence) :
    review check_106482520aac_18 e = .met ↔ fulfilled check_106482520aac_18 e :=
  met_iff check_106482520aac_18 e
example : tests check_106482520aac_18 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第十二条（节选）　编制生态保护与修复规划应当组织专家论证，
组织职责核对
-/
def check_5658314f30bb_12 : Rule := ⟨"编制生态保护与修复规划", .coordination, "组织", "专家论证"⟩
theorem rule_5658314f30bb_12 (e : Evidence) :
    review check_5658314f30bb_12 e = .met ↔ fulfilled check_5658314f30bb_12 e :=
  met_iff check_5658314f30bb_12 e
example : tests check_5658314f30bb_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
