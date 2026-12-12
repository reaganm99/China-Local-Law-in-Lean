import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《拉萨市中心城区水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8506580d68a2
原文节选
第十六条（节选）　水行政主管部门在办理建设项目施工降排水取水许可时，建设项目施工降排水退水排入水系的，应当征求拉鲁湿地管理机构的意见。
征求职责核对
-/
def check_235a1e614333_16 : Rule := ⟨"水行政主管部门在办理建设项目施工降排水取水许可时，建设项目施工降排水退水排入水系的，", .procedure, "征求", "拉鲁湿地管理机构的意见"⟩
theorem rule_235a1e614333_16 (e : Evidence) :
    review check_235a1e614333_16 e = .met ↔ fulfilled check_235a1e614333_16 e :=
  met_iff check_235a1e614333_16 e
example : tests check_235a1e614333_16 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第十六条（节选）　列入常务委员会会议议程的议案，提案人应当派人到会作说明。
派员职责核对
-/
def check_53f650789672_16 : Rule := ⟨"列入常务委员会会议议程的议案，提案人", .delegation, "派人", "到会作说明"⟩
theorem rule_53f650789672_16 (e : Evidence) :
    review check_53f650789672_16 e = .met ↔ fulfilled check_53f650789672_16 e :=
  met_iff check_53f650789672_16 e
example : tests check_53f650789672_16 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第三十四条（节选）　财政经济委员会进行初步审查时，应当邀请市人民代表大会代表参加，
邀请职责核对
-/
def check_ebd26707a46a_34 : Rule := ⟨"财政经济委员会进行初步审查时，", .procedure, "邀请", "市人民代表大会代表参加"⟩
theorem rule_ebd26707a46a_34 (e : Evidence) :
    review check_ebd26707a46a_34 e = .met ↔ fulfilled check_ebd26707a46a_34 e :=
  met_iff check_ebd26707a46a_34 e
example : tests check_ebd26707a46a_34 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第八条（节选）　市、县（区）人民政府及其有关部门应当推动本地市场融入全国统一大市场，
推动职责核对
-/
def check_d487ee24f5d7_8 : Rule := ⟨"市、县（区）人民政府及其有关部门", .promotion, "推动", "本地市场融入全国统一大市场"⟩
theorem rule_d487ee24f5d7_8 (e : Evidence) :
    review check_d487ee24f5d7_8 e = .met ↔ fulfilled check_d487ee24f5d7_8 e :=
  met_iff check_d487ee24f5d7_8 e
example : tests check_d487ee24f5d7_8 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第二十六条（节选）　市、县（区）人民政府及其有关部门应当支持市场主体依法参与数字化、智能化共性技术研发和数据要素市场建设，
支持职责核对
-/
def check_d487ee24f5d7_26 : Rule := ⟨"市、县（区）人民政府及其有关部门", .assistance, "支持", "市场主体依法参与数字化、智能化共性技术研发和数据要素市场建设"⟩
theorem rule_d487ee24f5d7_26 (e : Evidence) :
    review check_d487ee24f5d7_26 e = .met ↔ fulfilled check_d487ee24f5d7_26 e :=
  met_iff check_d487ee24f5d7_26 e
example : tests check_d487ee24f5d7_26 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第三十五条（节选）　市、县（区）人民政府应当加大对全域旅游发展的资金投入力度，
加强工作力度核对
-/
def check_f15b0f499e32_35 : Rule := ⟨"市、县（区）人民政府", .strengthen, "加大", "对全域旅游发展的资金投入力度"⟩
theorem rule_f15b0f499e32_35 (e : Evidence) :
    review check_f15b0f499e32_35 e = .met ↔ fulfilled check_f15b0f499e32_35 e :=
  met_iff check_f15b0f499e32_35 e
example : tests check_f15b0f499e32_35 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第二十五条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_44fe35306cd6_25 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_44fe35306cd6_25 (e : Evidence) :
    review check_44fe35306cd6_25 e = .met ↔ fulfilled check_44fe35306cd6_25 e :=
  met_iff check_44fe35306cd6_25 e
example : tests check_44fe35306cd6_25 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第三十八条（节选）　市人民代表大会常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_44fe35306cd6_38 : Rule := ⟨"市人民代表大会常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_44fe35306cd6_38 (e : Evidence) :
    review check_44fe35306cd6_38 e = .met ↔ fulfilled check_44fe35306cd6_38 e :=
  met_iff check_44fe35306cd6_38 e
example : tests check_44fe35306cd6_38 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文节选
第八条（节选）　市、县（区）人民政府及其城市管理、园林绿化等主管部门，应当加强对城市管理工作的宣传教育，
加强工作力度核对
-/
def check_4cba56d63f79_8 : Rule := ⟨"市、县（区）人民政府及其城市管理、园林绿化等主管部门，", .strengthen, "加强", "对城市管理工作的宣传教育"⟩
theorem rule_4cba56d63f79_8 (e : Evidence) :
    review check_4cba56d63f79_8 e = .met ↔ fulfilled check_4cba56d63f79_8 e :=
  met_iff check_4cba56d63f79_8 e
example : tests check_4cba56d63f79_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第七条（节选）　市政市容、广播电视、教育、文化、卫生等部门，应当加强市容环境卫生宣传教育，
加强工作力度核对
-/
def check_bd5b83cfad63_7 : Rule := ⟨"市政市容、广播电视、教育、文化、卫生等部门，", .strengthen, "加强", "市容环境卫生宣传教育"⟩
theorem rule_bd5b83cfad63_7 (e : Evidence) :
    review check_bd5b83cfad63_7 e = .met ↔ fulfilled check_bd5b83cfad63_7 e :=
  met_iff check_bd5b83cfad63_7 e
example : tests check_bd5b83cfad63_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《拉萨市民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b134d27a44b89
原文节选
第十九条（节选）　市、县（区）人民政府应当推进巩固拓展脱贫攻坚成果与乡村振兴有效衔接，
推进职责核对
-/
def check_aab9b8466081_19 : Rule := ⟨"市、县（区）人民政府", .promotion, "推进", "巩固拓展脱贫攻坚成果与乡村振兴有效衔接"⟩
theorem rule_aab9b8466081_19 (e : Evidence) :
    review check_aab9b8466081_19 e = .met ↔ fulfilled check_aab9b8466081_19 e :=
  met_iff check_aab9b8466081_19 e
example : tests check_aab9b8466081_19 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《拉萨市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bed196a812ba
原文节选
第十一条（节选）　市、县（区）人民政府应当推进农（集）贸市场标准化建设，
推进职责核对
-/
def check_89b5bd1e1f8d_11 : Rule := ⟨"市、县（区）人民政府", .promotion, "推进", "农（集）贸市场标准化建设"⟩
theorem rule_89b5bd1e1f8d_11 (e : Evidence) :
    review check_89b5bd1e1f8d_11 e = .met ↔ fulfilled check_89b5bd1e1f8d_11 e :=
  met_iff check_89b5bd1e1f8d_11 e
example : tests check_89b5bd1e1f8d_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第十二条（节选）　配套设施不齐全的老旧住宅小区，专业经营单位应当配合市、县（区）人民政府采取措施逐步改造，
配合职责核对
-/
def check_6ce3c5d2fad8_12 : Rule := ⟨"配套设施不齐全的老旧住宅小区，专业经营单位", .assistance, "配合", "市、县（区）人民政府采取措施逐步改造"⟩
theorem rule_6ce3c5d2fad8_12 (e : Evidence) :
    review check_6ce3c5d2fad8_12 e = .met ↔ fulfilled check_6ce3c5d2fad8_12 e :=
  met_iff check_6ce3c5d2fad8_12 e
example : tests check_6ce3c5d2fad8_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第八条（节选）　机关、学校、企事业单位和新闻媒体应当加强绿化宣传教育，
加强工作力度核对
-/
def check_e4e2300e5ea0_8 : Rule := ⟨"机关、学校、企事业单位和新闻媒体", .strengthen, "加强", "绿化宣传教育"⟩
theorem rule_e4e2300e5ea0_8 (e : Evidence) :
    review check_e4e2300e5ea0_8 e = .met ↔ fulfilled check_e4e2300e5ea0_8 e :=
  met_iff check_e4e2300e5ea0_8 e
example : tests check_e4e2300e5ea0_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
