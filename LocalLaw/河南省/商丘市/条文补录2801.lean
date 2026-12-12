import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《商丘市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
原文节选
第四条（节选）　乡镇人民政府、街道办事处及村（居）民委员会应当协助做好本辖区中小学校、幼儿园的土地征收、供应等规划建设工作。
协助职责核对
-/
def check_66a9bb86ca12_4 : Rule := ⟨"乡镇人民政府、街道办事处及村（居）民委员会", .assistance, "协助", "做好本辖区中小学校、幼儿园的土地征收、供应等规划建设工作"⟩
theorem rule_66a9bb86ca12_4 (e : Evidence) :
    review check_66a9bb86ca12_4 e = .met ↔ fulfilled check_66a9bb86ca12_4 e :=
  met_iff check_66a9bb86ca12_4 e
example : tests check_66a9bb86ca12_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《商丘市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
原文节选
第十五条（节选）　自然资源和规划部门在编制和实施国土空间详细规划时，应当加强统筹和空间管控，
加强工作力度核对
-/
def check_66a9bb86ca12_15 : Rule := ⟨"自然资源和规划部门在编制和实施国土空间详细规划时，", .strengthen, "加强", "统筹和空间管控"⟩
theorem rule_66a9bb86ca12_15 (e : Evidence) :
    review check_66a9bb86ca12_15 e = .met ↔ fulfilled check_66a9bb86ca12_15 e :=
  met_iff check_66a9bb86ca12_15 e
example : tests check_66a9bb86ca12_15 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《商丘市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623fb53f5b89
原文节选
第五条（节选）　市、县（市）、区人大常委会和乡镇人大主席团、人大街道工委应当加强人大代表联络站的宣传工作，
加强工作力度核对
-/
def check_b7bcab7ca50f_5 : Rule := ⟨"市、县（市）、区人大常委会和乡镇人大主席团、人大街道工委", .strengthen, "加强", "人大代表联络站的宣传工作"⟩
theorem rule_b7bcab7ca50f_5 (e : Evidence) :
    review check_b7bcab7ca50f_5 e = .met ↔ fulfilled check_b7bcab7ca50f_5 e :=
  met_iff check_b7bcab7ca50f_5 e
example : tests check_b7bcab7ca50f_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《商丘市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623fb53f5b89
原文节选
第十二条（节选）　市、县（市）、区人大常委会应当推进人大代表联络站数字化建设，
推进职责核对
-/
def check_b7bcab7ca50f_12 : Rule := ⟨"市、县（市）、区人大常委会", .promotion, "推进", "人大代表联络站数字化建设"⟩
theorem rule_b7bcab7ca50f_12 (e : Evidence) :
    review check_b7bcab7ca50f_12 e = .met ↔ fulfilled check_b7bcab7ca50f_12 e :=
  met_iff check_b7bcab7ca50f_12 e
example : tests check_b7bcab7ca50f_12 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文节选
第十九条（节选）　市、县（市、区）人民政府及其有关部门应当引导市场主体恪守社会公德和商业道德，
引导职责核对
-/
def check_fb1d9cc573bc_19 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .promotion, "引导", "市场主体恪守社会公德和商业道德"⟩
theorem rule_fb1d9cc573bc_19 (e : Evidence) :
    review check_fb1d9cc573bc_19 e = .met ↔ fulfilled check_fb1d9cc573bc_19 e :=
  met_iff check_fb1d9cc573bc_19 e
example : tests check_fb1d9cc573bc_19 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文节选
第六条（节选）　市、县（市）、区市容环境卫生行政主管部门和文化广电新闻出版、教育体育、卫生计生等部门，以及街道办事处、公共场所的经营单位和管理单位，应当加强城市市容和环境卫生法律、法规和科学知识的宣传教育，
加强工作力度核对
-/
def check_a6c9aa1e22f1_6 : Rule := ⟨"市、县（市）、区市容环境卫生行政主管部门和文化广电新闻出版、教育体育、卫生计生等部门，以及街道办事处、公共场所的经营单位和管理单位，", .strengthen, "加强", "城市市容和环境卫生法律、法规和科学知识的宣传教育"⟩
theorem rule_a6c9aa1e22f1_6 (e : Evidence) :
    review check_a6c9aa1e22f1_6 e = .met ↔ fulfilled check_a6c9aa1e22f1_6 e :=
  met_iff check_a6c9aa1e22f1_6 e
example : tests check_a6c9aa1e22f1_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第三十二条（节选）　市、县（市、区）教育体育部门应当推动淮海战役红色文化进校园，
推动职责核对
-/
def check_797cf8e6ff6f_32 : Rule := ⟨"市、县（市、区）教育体育部门", .promotion, "推动", "淮海战役红色文化进校园"⟩
theorem rule_797cf8e6ff6f_32 (e : Evidence) :
    review check_797cf8e6ff6f_32 e = .met ↔ fulfilled check_797cf8e6ff6f_32 e :=
  met_iff check_797cf8e6ff6f_32 e
example : tests check_797cf8e6ff6f_32 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
