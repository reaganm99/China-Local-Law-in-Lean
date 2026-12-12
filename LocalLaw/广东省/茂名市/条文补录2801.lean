import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第三十条（节选）　各代表团审议地方性法规案时，提案人应当派人到会听取意见，
派员职责核对
-/
def check_ef6133525b40_30 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_ef6133525b40_30 (e : Evidence) :
    review check_ef6133525b40_30 e = .met ↔ fulfilled check_ef6133525b40_30 e :=
  met_iff check_ef6133525b40_30 e
example : tests check_ef6133525b40_30 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第四十七条（节选）　常务委员会分组会议审议地方性法规案，提案人应当派人到会听取意见，
派员职责核对
-/
def check_ef6133525b40_47 : Rule := ⟨"常务委员会分组会议审议地方性法规案，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_ef6133525b40_47 (e : Evidence) :
    review check_ef6133525b40_47 e = .met ↔ fulfilled check_ef6133525b40_47 e :=
  met_iff check_ef6133525b40_47 e
example : tests check_ef6133525b40_47 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第五十条（节选）　列入常务委员会会议议程的地方性法规案，市人民代表大会法制委员会、有关的专门委员会和常务委员会有关的工作机构应当听取各方面的意见。
听取职责核对
-/
def check_ef6133525b40_50 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，市人民代表大会法制委员会、有关的专门委员会和常务委员会有关的工作机构", .procedure, "听取", "各方面的意见"⟩
theorem rule_ef6133525b40_50 (e : Evidence) :
    review check_ef6133525b40_50 e = .met ↔ fulfilled check_ef6133525b40_50 e :=
  met_iff check_ef6133525b40_50 e
example : tests check_ef6133525b40_50 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第四十一条（节选）　市、化州市市场监督管理主管部门应当推进化橘红地理标志的信用体系建设，
推进职责核对
-/
def check_b07f33457eb2_41 : Rule := ⟨"市、化州市市场监督管理主管部门", .promotion, "推进", "化橘红地理标志的信用体系建设"⟩
theorem rule_b07f33457eb2_41 (e : Evidence) :
    review check_b07f33457eb2_41 e = .met ↔ fulfilled check_b07f33457eb2_41 e :=
  met_iff check_b07f33457eb2_41 e
example : tests check_b07f33457eb2_41 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第二十八条（节选）　共享自行车的运营人应当加强共享自行车的日常管理，
加强工作力度核对
-/
def check_7b314c82ae9d_28 : Rule := ⟨"共享自行车的运营人", .strengthen, "加强", "共享自行车的日常管理"⟩
theorem rule_7b314c82ae9d_28 (e : Evidence) :
    review check_7b314c82ae9d_28 e = .met ↔ fulfilled check_7b314c82ae9d_28 e :=
  met_iff check_7b314c82ae9d_28 e
example : tests check_7b314c82ae9d_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文节选
第三条（节选）　畜禽养殖污染防治，应当统筹考虑生态环境保护与畜禽养殖业发展的需要，
统筹职责核对
-/
def check_4f70fd66c3ac_3 : Rule := ⟨"畜禽养殖污染防治，", .coordination, "统筹", "考虑生态环境保护与畜禽养殖业发展的需要"⟩
theorem rule_4f70fd66c3ac_3 (e : Evidence) :
    review check_4f70fd66c3ac_3 e = .met ↔ fulfilled check_4f70fd66c3ac_3 e :=
  met_iff check_4f70fd66c3ac_3 e
example : tests check_4f70fd66c3ac_3 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文节选
第十四条（节选）　畜牧业发展规划应当统筹环境承载能力以及畜禽养殖污染防治、茂名市地方畜禽品种养殖发展要求，
统筹职责核对
-/
def check_4f70fd66c3ac_14 : Rule := ⟨"畜牧业发展规划", .coordination, "统筹", "环境承载能力以及畜禽养殖污染防治、茂名市地方畜禽品种养殖发展要求"⟩
theorem rule_4f70fd66c3ac_14 (e : Evidence) :
    review check_4f70fd66c3ac_14 e = .met ↔ fulfilled check_4f70fd66c3ac_14 e :=
  met_iff check_4f70fd66c3ac_14 e
example : tests check_4f70fd66c3ac_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《茂名市露天矿生态公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb
原文节选
第四十五条（节选）　公馆、新坡、金塘等镇人民政府和露天矿街道办事处应当加强环境综合整治，
加强工作力度核对
-/
def check_1bec510dfbeb_45 : Rule := ⟨"公馆、新坡、金塘等镇人民政府和露天矿街道办事处", .strengthen, "加强", "环境综合整治"⟩
theorem rule_1bec510dfbeb_45 (e : Evidence) :
    review check_1bec510dfbeb_45 e = .met ↔ fulfilled check_1bec510dfbeb_45 e :=
  met_iff check_1bec510dfbeb_45 e
example : tests check_1bec510dfbeb_45 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
原文节选
第二十六条（节选）　市人民政府、高州市人民政府和水库保护区所在镇人民政府应当鼓励引进资金和技术，
鼓励职责核对
-/
def check_a7ad57ee3bcb_26 : Rule := ⟨"市人民政府、高州市人民政府和水库保护区所在镇人民政府", .promotion, "鼓励", "引进资金和技术"⟩
theorem rule_a7ad57ee3bcb_26 (e : Evidence) :
    review check_a7ad57ee3bcb_26 e = .met ↔ fulfilled check_a7ad57ee3bcb_26 e :=
  met_iff check_a7ad57ee3bcb_26 e
example : tests check_a7ad57ee3bcb_26 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
