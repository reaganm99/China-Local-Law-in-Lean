import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第三十六条（节选）　创业投资主管部门应当会同有关部门推动创业投资企业与各类金融机构建立长期性、市场化合作机制。
会同职责核对
-/
def check_5f37970b3d5d_36 : Rule := ⟨"创业投资主管部门", .coordination, "会同有关部门", "推动创业投资企业与各类金融机构建立长期性、市场化合作机制"⟩
theorem rule_5f37970b3d5d_36 (e : Evidence) :
    review check_5f37970b3d5d_36 e = .met ↔ fulfilled check_5f37970b3d5d_36 e :=
  met_iff check_5f37970b3d5d_36 e
example : tests check_5f37970b3d5d_36 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第三十五条（节选）　各代表团审议地方性法规案时，提案人应当派人到会听取意见，
派员职责核对
-/
def check_8f14e4ea4198_35 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_8f14e4ea4198_35 (e : Evidence) :
    review check_8f14e4ea4198_35 e = .met ↔ fulfilled check_8f14e4ea4198_35 e :=
  met_iff check_8f14e4ea4198_35 e
example : tests check_8f14e4ea4198_35 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第五十五条（节选）　常务委员会分组会议审议地方性法规案，提案人应当派人到会听取意见，
派员职责核对
-/
def check_8f14e4ea4198_55 : Rule := ⟨"常务委员会分组会议审议地方性法规案，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_8f14e4ea4198_55 (e : Evidence) :
    review check_8f14e4ea4198_55 e = .met ↔ fulfilled check_8f14e4ea4198_55 e :=
  met_iff check_8f14e4ea4198_55 e
example : tests check_8f14e4ea4198_55 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第五十九条（节选）　列入常务委员会会议议程的地方性法规案，法制委员会、有关专门委员会和常务委员会工作机构应当听取各方面的意见。
听取职责核对
-/
def check_8f14e4ea4198_59 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，法制委员会、有关专门委员会和常务委员会工作机构", .procedure, "听取", "各方面的意见"⟩
theorem rule_8f14e4ea4198_59 (e : Evidence) :
    review check_8f14e4ea4198_59 e = .met ↔ fulfilled check_8f14e4ea4198_59 e :=
  met_iff check_8f14e4ea4198_59 e
example : tests check_8f14e4ea4198_59 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第四条（节选）　市、区人民政府（管委会）应当加强对市容和环境卫生工作的领导，
加强工作力度核对
-/
def check_da9342de2aa1_4 : Rule := ⟨"市、区人民政府（管委会）", .strengthen, "加强", "对市容和环境卫生工作的领导"⟩
theorem rule_da9342de2aa1_4 (e : Evidence) :
    review check_da9342de2aa1_4 e = .met ↔ fulfilled check_da9342de2aa1_4 e :=
  met_iff check_da9342de2aa1_4 e
example : tests check_da9342de2aa1_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第七条（节选）　市、区人民政府（管委会）应当加强市容和环境卫生法律、法规和科学知识的宣传，
加强工作力度核对
-/
def check_da9342de2aa1_7 : Rule := ⟨"市、区人民政府（管委会）", .strengthen, "加强", "市容和环境卫生法律、法规和科学知识的宣传"⟩
theorem rule_da9342de2aa1_7 (e : Evidence) :
    review check_da9342de2aa1_7 e = .met ↔ fulfilled check_da9342de2aa1_7 e :=
  met_iff check_da9342de2aa1_7 e
example : tests check_da9342de2aa1_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第八条（节选）　市、区人民政府（管委会）应当鼓励、支持市容和环境卫生的科学技术研究，
鼓励支持职责核对
-/
def check_da9342de2aa1_8 : Rule := ⟨"市、区人民政府（管委会）", .combined, "鼓励、支持", "市容和环境卫生的科学技术研究"⟩
theorem rule_da9342de2aa1_8 (e : Evidence) :
    review check_da9342de2aa1_8 e = .met ↔ fulfilled check_da9342de2aa1_8 e :=
  met_iff check_da9342de2aa1_8 e
example : tests check_da9342de2aa1_8 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湛江市鹤地水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdb362cd5270
原文节选
第七条（节选）　市人民政府及生态环境主管部门、鹤地水库管理机构，廉江市人民政府、石角镇人民政府、河唇镇人民政府应当加强鹤地水库饮用水水源保护的宣传教育，
加强工作力度核对
-/
def check_ee0619a55864_7 : Rule := ⟨"市人民政府及生态环境主管部门、鹤地水库管理机构，廉江市人民政府、石角镇人民政府、河唇镇人民政府", .strengthen, "加强", "鹤地水库饮用水水源保护的宣传教育"⟩
theorem rule_ee0619a55864_7 (e : Evidence) :
    review check_ee0619a55864_7 e = .met ↔ fulfilled check_ee0619a55864_7 e :=
  met_iff check_ee0619a55864_7 e
example : tests check_ee0619a55864_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湛江市鹤地水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdb362cd5270
原文节选
第二十八条（节选）　市生态环境主管部门应当会同鹤地水库管理机构及相关主管部门建立联防联治工作机制，
会同职责核对
-/
def check_ee0619a55864_28 : Rule := ⟨"市生态环境主管部门", .coordination, "会同", "鹤地水库管理机构及相关主管部门建立联防联治工作机制"⟩
theorem rule_ee0619a55864_28 (e : Evidence) :
    review check_ee0619a55864_28 e = .met ↔ fulfilled check_ee0619a55864_28 e :=
  met_iff check_ee0619a55864_28 e
example : tests check_ee0619a55864_28 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
