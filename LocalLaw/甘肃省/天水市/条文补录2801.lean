import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第二十条（节选）　地方性法规文本起草工作启动时，市人民代表大会常务委员会应当组织召开法规起草开题会，
组织职责核对
-/
def check_ff11cf0aafc1_20 : Rule := ⟨"地方性法规文本起草工作启动时，市人民代表大会常务委员会", .coordination, "组织", "召开法规起草开题会"⟩
theorem rule_ff11cf0aafc1_20 (e : Evidence) :
    review check_ff11cf0aafc1_20 e = .met ↔ fulfilled check_ff11cf0aafc1_20 e :=
  met_iff check_ff11cf0aafc1_20 e
example : tests check_ff11cf0aafc1_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第三十二条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_ff11cf0aafc1_32 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_ff11cf0aafc1_32 (e : Evidence) :
    review check_ff11cf0aafc1_32 e = .met ↔ fulfilled check_ff11cf0aafc1_32 e :=
  met_iff check_ff11cf0aafc1_32 e
example : tests check_ff11cf0aafc1_32 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第四十四条（节选）　市人民代表大会常务委员会会议审议地方性法规案，应当邀请有关市人民代表大会代表列席会议，
邀请职责核对
-/
def check_ff11cf0aafc1_44 : Rule := ⟨"市人民代表大会常务委员会会议审议地方性法规案，", .procedure, "邀请", "有关市人民代表大会代表列席会议"⟩
theorem rule_ff11cf0aafc1_44 (e : Evidence) :
    review check_ff11cf0aafc1_44 e = .met ↔ fulfilled check_ff11cf0aafc1_44 e :=
  met_iff check_ff11cf0aafc1_44 e
example : tests check_ff11cf0aafc1_44 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天水市大地湾遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a449edd2d51
原文节选
第十一条（节选）　市人民政府、秦安县人民政府的文物行政部门以及有关镇人民政府，应当加强大地湾遗址保护的宣传教育工作，
加强工作力度核对
-/
def check_a1631e0166f2_11 : Rule := ⟨"市人民政府、秦安县人民政府的文物行政部门以及有关镇人民政府，", .strengthen, "加强", "大地湾遗址保护的宣传教育工作"⟩
theorem rule_a1631e0166f2_11 (e : Evidence) :
    review check_a1631e0166f2_11 e = .met ↔ fulfilled check_a1631e0166f2_11 e :=
  met_iff check_a1631e0166f2_11 e
example : tests check_a1631e0166f2_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天水市大地湾遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a449edd2d51
原文节选
第二十二条（节选）　市人民政府、秦安县人民政府文物行政部门应当组织制定大地湾遗址保护应急预案，
组织职责核对
-/
def check_a1631e0166f2_22 : Rule := ⟨"市人民政府、秦安县人民政府文物行政部门", .coordination, "组织", "制定大地湾遗址保护应急预案"⟩
theorem rule_a1631e0166f2_22 (e : Evidence) :
    review check_a1631e0166f2_22 e = .met ↔ fulfilled check_a1631e0166f2_22 e :=
  met_iff check_a1631e0166f2_22 e
example : tests check_a1631e0166f2_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天水市大地湾遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a449edd2d51
原文节选
第二十五条（节选）　市人民政府、秦安县人民政府应当支持大地湾考古遗址公园和博物馆等建设，
支持职责核对
-/
def check_a1631e0166f2_25 : Rule := ⟨"市人民政府、秦安县人民政府", .assistance, "支持", "大地湾考古遗址公园和博物馆等建设"⟩
theorem rule_a1631e0166f2_25 (e : Evidence) :
    review check_a1631e0166f2_25 e = .met ↔ fulfilled check_a1631e0166f2_25 e :=
  met_iff check_a1631e0166f2_25 e
example : tests check_a1631e0166f2_25 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天水市大地湾遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a449edd2d51
原文节选
第二十七条（节选）　市人民政府、秦安县人民政府文物行政部门以及大地湾遗址保护管理机构，应当推进数字化展示传播，
推进职责核对
-/
def check_a1631e0166f2_27 : Rule := ⟨"市人民政府、秦安县人民政府文物行政部门以及大地湾遗址保护管理机构，", .promotion, "推进", "数字化展示传播"⟩
theorem rule_a1631e0166f2_27 (e : Evidence) :
    review check_a1631e0166f2_27 e = .met ↔ fulfilled check_a1631e0166f2_27 e :=
  met_iff check_a1631e0166f2_27 e
example : tests check_a1631e0166f2_27 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天水市大地湾遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a449edd2d51
原文节选
第三十二条（节选）　市人民政府、秦安县人民政府文物、知识产权等部门以及大地湾遗址保护管理机构，应当加强对大地湾遗址相关的名称、标识、文化品牌的建设和传播工作，
加强工作力度核对
-/
def check_a1631e0166f2_32 : Rule := ⟨"市人民政府、秦安县人民政府文物、知识产权等部门以及大地湾遗址保护管理机构，", .strengthen, "加强", "对大地湾遗址相关的名称、标识、文化品牌的建设和传播工作"⟩
theorem rule_a1631e0166f2_32 (e : Evidence) :
    review check_a1631e0166f2_32 e = .met ↔ fulfilled check_a1631e0166f2_32 e :=
  met_iff check_a1631e0166f2_32 e
example : tests check_a1631e0166f2_32 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第五十六条（节选）　市、县（区）人民政府应当强化生态环境、水资源等约束和城镇开发边界管控，
加强工作力度核对
-/
def check_0deb042d1e21_56 : Rule := ⟨"市、县（区）人民政府", .strengthen, "强化", "生态环境、水资源等约束和城镇开发边界管控"⟩
theorem rule_0deb042d1e21_56 (e : Evidence) :
    review check_0deb042d1e21_56 e = .met ↔ fulfilled check_0deb042d1e21_56 e :=
  met_iff check_0deb042d1e21_56 e
example : tests check_0deb042d1e21_56 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第五十九条（节选）　市、县（区）人民政府应当推进农业供给侧结构性改革，
推进职责核对
-/
def check_0deb042d1e21_59 : Rule := ⟨"市、县（区）人民政府", .promotion, "推进", "农业供给侧结构性改革"⟩
theorem rule_0deb042d1e21_59 (e : Evidence) :
    review check_0deb042d1e21_59 e = .met ↔ fulfilled check_0deb042d1e21_59 e :=
  met_iff check_0deb042d1e21_59 e
example : tests check_0deb042d1e21_59 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
