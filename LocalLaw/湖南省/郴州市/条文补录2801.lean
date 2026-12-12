import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《郴州市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565
原文节选
第十条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_a4f0c10d137c_10 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_a4f0c10d137c_10 (e : Evidence) :
    review check_a4f0c10d137c_10 e = .met ↔ fulfilled check_a4f0c10d137c_10 e :=
  met_iff check_a4f0c10d137c_10 e
example : tests check_a4f0c10d137c_10 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《郴州市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565
原文节选
第二十条（节选）　常务委员会会议审议地方性法规案，应当邀请有关的人大代表列席会议。
邀请职责核对
-/
def check_a4f0c10d137c_20 : Rule := ⟨"常务委员会会议审议地方性法规案，", .procedure, "邀请", "有关的人大代表列席会议"⟩
theorem rule_a4f0c10d137c_20 (e : Evidence) :
    review check_a4f0c10d137c_20 e = .met ↔ fulfilled check_a4f0c10d137c_20 e :=
  met_iff check_a4f0c10d137c_20 e
example : tests check_a4f0c10d137c_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《郴州市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565
原文节选
第二十三条（节选）　市人民代表大会常务委员会审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_a4f0c10d137c_23 : Rule := ⟨"市人民代表大会常务委员会审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_a4f0c10d137c_23 (e : Evidence) :
    review check_a4f0c10d137c_23 e = .met ↔ fulfilled check_a4f0c10d137c_23 e :=
  met_iff check_a4f0c10d137c_23 e
example : tests check_a4f0c10d137c_23 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《郴州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f96938740390
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门，乡镇人民政府、街道办事处，村民委员会应当加强规划、土地、耕地保护相关法律、法规、规章和政策的宣传。
加强工作力度核对
-/
def check_52d8074c8eb8_8 : Rule := ⟨"市、县（市、区）人民政府及其有关部门，乡镇人民政府、街道办事处，村民委员会", .strengthen, "加强", "规划、土地、耕地保护相关法律、法规、规章和政策的宣传"⟩
theorem rule_52d8074c8eb8_8 (e : Evidence) :
    review check_52d8074c8eb8_8 e = .met ↔ fulfilled check_52d8074c8eb8_8 e :=
  met_iff check_52d8074c8eb8_8 e
example : tests check_52d8074c8eb8_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《郴州市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1edb0efae7c23
原文节选
第五条（节选）　各级人民政府及其市容环境卫生工作相关部门，应当加强市容环境卫生管理法律、法规和环境卫生等知识的宣传教育，
加强工作力度核对
-/
def check_0b8f22303edb_5 : Rule := ⟨"各级人民政府及其市容环境卫生工作相关部门，", .strengthen, "加强", "市容环境卫生管理法律、法规和环境卫生等知识的宣传教育"⟩
theorem rule_0b8f22303edb_5 (e : Evidence) :
    review check_0b8f22303edb_5 e = .met ↔ fulfilled check_0b8f22303edb_5 e :=
  met_iff check_0b8f22303edb_5 e
example : tests check_0b8f22303edb_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文节选
第三十九条（节选）　按照合同的约定受委托承担房屋安全巡查责任的物业服务企业应当加强对房屋的日常安全巡查，
加强工作力度核对
-/
def check_f75dcba1fc6f_39 : Rule := ⟨"按照合同的约定受委托承担房屋安全巡查责任的物业服务企业", .strengthen, "加强", "对房屋的日常安全巡查"⟩
theorem rule_f75dcba1fc6f_39 (e : Evidence) :
    review check_f75dcba1fc6f_39 e = .met ↔ fulfilled check_f75dcba1fc6f_39 e :=
  met_iff check_f75dcba1fc6f_39 e
example : tests check_f75dcba1fc6f_39 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
