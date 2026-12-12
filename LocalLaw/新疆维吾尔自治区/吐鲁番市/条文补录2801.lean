import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第十一条（节选）　预备会议前，各代表团应当组织代表审议市人民代表大会常务委员会提出的主席团和秘书长名单草案，
组织职责核对
-/
def check_e0cec71978f7_11 : Rule := ⟨"预备会议前，各代表团", .coordination, "组织", "代表审议市人民代表大会常务委员会提出的主席团和秘书长名单草案"⟩
theorem rule_e0cec71978f7_11 (e : Evidence) :
    review check_e0cec71978f7_11 e = .met ↔ fulfilled check_e0cec71978f7_11 e :=
  met_iff check_e0cec71978f7_11 e
example : tests check_e0cec71978f7_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第三十五条（节选）　财政经济委员会进行初步审查时，应当邀请有关代表、专门委员会、常务委员会工作机构参加，
邀请职责核对
-/
def check_e0cec71978f7_35 : Rule := ⟨"财政经济委员会进行初步审查时，", .procedure, "邀请", "有关代表、专门委员会、常务委员会工作机构参加"⟩
theorem rule_e0cec71978f7_35 (e : Evidence) :
    review check_e0cec71978f7_35 e = .met ↔ fulfilled check_e0cec71978f7_35 e :=
  met_iff check_e0cec71978f7_35 e
example : tests check_e0cec71978f7_35 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第四十二条（节选）　列入常务委员会会议议程的地方性法规案，法制委员会、有关专门委员会和常务委员会工作机构应当听取市人民代表大会代表、区县人民代表大会常务委员会和其他有关方面的意见。
听取职责核对
-/
def check_6a70113aa015_42 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，法制委员会、有关专门委员会和常务委员会工作机构", .procedure, "听取", "市人民代表大会代表、区县人民代表大会常务委员会和其他有关方面的意见"⟩
theorem rule_6a70113aa015_42 (e : Evidence) :
    review check_6a70113aa015_42 e = .met ↔ fulfilled check_6a70113aa015_42 e :=
  met_iff check_6a70113aa015_42 e
example : tests check_6a70113aa015_42 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吐鲁番市地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13f478c40e50
原文节选
第十九条（节选）　市、区（县）人民政府应当鼓励发展节水农业，
鼓励职责核对
-/
def check_ae5f29ab3957_19 : Rule := ⟨"市、区（县）人民政府", .promotion, "鼓励", "发展节水农业"⟩
theorem rule_ae5f29ab3957_19 (e : Evidence) :
    review check_ae5f29ab3957_19 e = .met ↔ fulfilled check_ae5f29ab3957_19 e :=
  met_iff check_ae5f29ab3957_19 e
example : tests check_ae5f29ab3957_19 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吐鲁番市大风灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd402a71007ed
原文节选
第十二条（节选）　市、区（县）人民政府应当组织协调有关部门建立大风灾害道路交通工作联动机制和信息共享机制，
组织协调职责核对
-/
def check_afc1b4cfc2f7_12 : Rule := ⟨"市、区（县）人民政府", .combined, "组织协调", "有关部门建立大风灾害道路交通工作联动机制和信息共享机制"⟩
theorem rule_afc1b4cfc2f7_12 (e : Evidence) :
    review check_afc1b4cfc2f7_12 e = .met ↔ fulfilled check_afc1b4cfc2f7_12 e :=
  met_iff check_afc1b4cfc2f7_12 e
example : tests check_afc1b4cfc2f7_12 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吐鲁番市百里风区公路极端天气防范应对规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8e813ca4c64
原文节选
第十四条（节选）　百里风区公路极端天气引发重大灾害时，吐鲁番市人民政府、哈密市人民政府应当统筹消防救援、专业应急救援、社会应急救援队伍等力量，
统筹职责核对
-/
def check_7881e297d18d_14 : Rule := ⟨"百里风区公路极端天气引发重大灾害时，吐鲁番市人民政府、哈密市人民政府", .coordination, "统筹", "消防救援、专业应急救援、社会应急救援队伍等力量"⟩
theorem rule_7881e297d18d_14 (e : Evidence) :
    review check_7881e297d18d_14 e = .met ↔ fulfilled check_7881e297d18d_14 e :=
  met_iff check_7881e297d18d_14 e
example : tests check_7881e297d18d_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吐鲁番市艾丁湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc3187084ab8
原文节选
第十三条（节选）　市、县（区）人民政府应当推进节水型社会建设，
推进职责核对
-/
def check_32a54ee923d0_13 : Rule := ⟨"市、县（区）人民政府", .promotion, "推进", "节水型社会建设"⟩
theorem rule_32a54ee923d0_13 (e : Evidence) :
    review check_32a54ee923d0_13 e = .met ↔ fulfilled check_32a54ee923d0_13 e :=
  met_iff check_32a54ee923d0_13 e
example : tests check_32a54ee923d0_13 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
