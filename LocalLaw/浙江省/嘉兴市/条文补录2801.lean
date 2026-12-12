import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《嘉兴市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f3ba4db0936d3
原文节选
第十三条（节选）　市、县（市、区）人民政府应当推动普惠托育服务体系建设，
推动职责核对
-/
def check_7c267787f2b9_13 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "推动", "普惠托育服务体系建设"⟩
theorem rule_7c267787f2b9_13 (e : Evidence) :
    review check_7c267787f2b9_13 e = .met ↔ fulfilled check_7c267787f2b9_13 e :=
  met_iff check_7c267787f2b9_13 e
example : tests check_7c267787f2b9_13 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《嘉兴市全民健身服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881e4f3ff04ff8
原文节选
第十八条（节选）　市、县（市、区）人民政府应当统筹智慧体育村（社区）建设，
统筹职责核对
-/
def check_fa5b38d0eb39_18 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "统筹", "智慧体育村（社区）建设"⟩
theorem rule_fa5b38d0eb39_18 (e : Evidence) :
    review check_fa5b38d0eb39_18 e = .met ↔ fulfilled check_fa5b38d0eb39_18 e :=
  met_iff check_fa5b38d0eb39_18 e
example : tests check_fa5b38d0eb39_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《嘉兴市公共文化服务均衡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449be89040717
原文节选
第十六条（节选）　教育主管部门应当指导学校利用公共文化设施开展素质教育，
指导职责核对
-/
def check_261dd8764af0_16 : Rule := ⟨"教育主管部门", .assistance, "指导", "学校利用公共文化设施开展素质教育"⟩
theorem rule_261dd8764af0_16 (e : Evidence) :
    review check_261dd8764af0_16 e = .met ↔ fulfilled check_261dd8764af0_16 e :=
  met_iff check_261dd8764af0_16 e
example : tests check_261dd8764af0_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《嘉兴市公共文化服务均衡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449be89040717
原文节选
第十七条（节选）　市、县（市、区）人民政府应当支持以行业联盟、馆际合作等形式，
支持职责核对
-/
def check_261dd8764af0_17 : Rule := ⟨"市、县（市、区）人民政府", .assistance, "支持", "以行业联盟、馆际合作等形式"⟩
theorem rule_261dd8764af0_17 (e : Evidence) :
    review check_261dd8764af0_17 e = .met ↔ fulfilled check_261dd8764af0_17 e :=
  met_iff check_261dd8764af0_17 e
example : tests check_261dd8764af0_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第十三条（节选）　专门委员会和常务委员会工作机构开展立法调研，应当邀请有关的市人民代表大会代表参加。
邀请职责核对
-/
def check_75f964af02f9_13 : Rule := ⟨"专门委员会和常务委员会工作机构开展立法调研，", .procedure, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_75f964af02f9_13 (e : Evidence) :
    review check_75f964af02f9_13 e = .met ↔ fulfilled check_75f964af02f9_13 e :=
  met_iff check_75f964af02f9_13 e
example : tests check_75f964af02f9_13 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第十五条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_75f964af02f9_15 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_75f964af02f9_15 (e : Evidence) :
    review check_75f964af02f9_15 e = .met ↔ fulfilled check_75f964af02f9_15 e :=
  met_iff check_75f964af02f9_15 e
example : tests check_75f964af02f9_15 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第三十三条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_75f964af02f9_33 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_75f964af02f9_33 (e : Evidence) :
    review check_75f964af02f9_33 e = .met ↔ fulfilled check_75f964af02f9_33 e :=
  met_iff check_75f964af02f9_33 e
example : tests check_75f964af02f9_33 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第三十四条（节选）　常务委员会会议审议地方性法规案，应当邀请有关的市人民代表大会代表列席会议；
邀请职责核对
-/
def check_75f964af02f9_34 : Rule := ⟨"常务委员会会议审议地方性法规案，", .procedure, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_75f964af02f9_34 (e : Evidence) :
    review check_75f964af02f9_34 e = .met ↔ fulfilled check_75f964af02f9_34 e :=
  met_iff check_75f964af02f9_34 e
example : tests check_75f964af02f9_34 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《嘉兴市南湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e064ea35ba1
原文节选
第四条（节选）　南湖区人民政府以及有关街道办事处应当协同做好南湖保护工作。
协同职责核对
-/
def check_44e3c0022ed4_4 : Rule := ⟨"南湖区人民政府以及有关街道办事处", .coordination, "协同", "做好南湖保护工作"⟩
theorem rule_44e3c0022ed4_4 (e : Evidence) :
    review check_44e3c0022ed4_4 e = .met ↔ fulfilled check_44e3c0022ed4_4 e :=
  met_iff check_44e3c0022ed4_4 e
example : tests check_44e3c0022ed4_4 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《嘉兴市科创金融促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1f0240776b
原文节选
第十七条（节选）　市、县（市、区）人民政府及其有关部门、金融机构和地方金融组织等，应当加强科创金融工作宣传，
加强工作力度核对
-/
def check_5af9795e48ed_17 : Rule := ⟨"市、县（市、区）人民政府及其有关部门、金融机构和地方金融组织等，", .strengthen, "加强", "科创金融工作宣传"⟩
theorem rule_5af9795e48ed_17 (e : Evidence) :
    review check_5af9795e48ed_17 e = .met ↔ fulfilled check_5af9795e48ed_17 e :=
  met_iff check_5af9795e48ed_17 e
example : tests check_5af9795e48ed_17 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《嘉兴市综合查一次若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8980cf46ca
原文节选
第十二条（节选）　行政机关之间应当加强综合查一次协作配合，
加强工作力度核对
-/
def check_67aa02b4bbb1_12 : Rule := ⟨"行政机关之间", .strengthen, "加强", "综合查一次协作配合"⟩
theorem rule_67aa02b4bbb1_12 (e : Evidence) :
    review check_67aa02b4bbb1_12 e = .met ↔ fulfilled check_67aa02b4bbb1_12 e :=
  met_iff check_67aa02b4bbb1_12 e
example : tests check_67aa02b4bbb1_12 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
