import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
原文节选
第十一条（节选）　县（市、区）人民政府环境卫生主管部门应当统筹安排农村生活垃圾的收运处置工作。
统筹职责核对
-/
def check_863980df5f08_11 : Rule := ⟨"县（市、区）人民政府环境卫生主管部门", .coordination, "统筹", "安排农村生活垃圾的收运处置工作"⟩
theorem rule_863980df5f08_11 (e : Evidence) :
    review check_863980df5f08_11 e = .met ↔ fulfilled check_863980df5f08_11 e :=
  met_iff check_863980df5f08_11 e
example : tests check_863980df5f08_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
原文节选
第二十六条（节选）　县（市、区）人民政府有关主管部门、乡（镇）人民政府、街道办事处应当加强对传统村落、历史文化名村名镇和文物古迹的保护利用，
加强工作力度核对
-/
def check_863980df5f08_26 : Rule := ⟨"县（市、区）人民政府有关主管部门、乡（镇）人民政府、街道办事处", .strengthen, "加强", "对传统村落、历史文化名村名镇和文物古迹的保护利用"⟩
theorem rule_863980df5f08_26 (e : Evidence) :
    review check_863980df5f08_26 e = .met ↔ fulfilled check_863980df5f08_26 e :=
  met_iff check_863980df5f08_26 e
example : tests check_863980df5f08_26 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
原文节选
第二十八条（节选）　各级人民政府应当统筹推进村内道路硬化工程，
统筹推进职责核对
-/
def check_863980df5f08_28 : Rule := ⟨"各级人民政府", .combined, "统筹推进", "村内道路硬化工程"⟩
theorem rule_863980df5f08_28 (e : Evidence) :
    review check_863980df5f08_28 e = .met ↔ fulfilled check_863980df5f08_28 e :=
  met_iff check_863980df5f08_28 e
example : tests check_863980df5f08_28 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门应当引导公众有序参与市容和环境卫生管理，
引导职责核对
-/
def check_7b42560fa6aa_8 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .promotion, "引导", "公众有序参与市容和环境卫生管理"⟩
theorem rule_7b42560fa6aa_8 (e : Evidence) :
    review check_7b42560fa6aa_8 e = .met ↔ fulfilled check_7b42560fa6aa_8 e :=
  met_iff check_7b42560fa6aa_8 e
example : tests check_7b42560fa6aa_8 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文节选
第六条（节选）　经营快递业务的企业应当加强服务质量管理、健全规章制度、完善安全保障措施，
加强工作力度核对
-/
def check_f974640b952f_6 : Rule := ⟨"经营快递业务的企业", .strengthen, "加强", "服务质量管理、健全规章制度、完善安全保障措施"⟩
theorem rule_f974640b952f_6 (e : Evidence) :
    review check_f974640b952f_6 e = .met ↔ fulfilled check_f974640b952f_6 e :=
  met_iff check_f974640b952f_6 e
example : tests check_f974640b952f_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《廊坊市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019642c6191b6b16
原文节选
第十四条（节选）　发展改革、自然资源和规划部门开展配套建设教育设施建设项目初步设计审查、设计方案审查，应当征求教育行政部门的意见。
征求职责核对
-/
def check_e347f538f52d_14 : Rule := ⟨"发展改革、自然资源和规划部门开展配套建设教育设施建设项目初步设计审查、设计方案审查，", .procedure, "征求", "教育行政部门的意见"⟩
theorem rule_e347f538f52d_14 (e : Evidence) :
    review check_e347f538f52d_14 e = .met ↔ fulfilled check_e347f538f52d_14 e :=
  met_iff check_e347f538f52d_14 e
example : tests check_e347f538f52d_14 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《廊坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
原文节选
第八条（节选）　报刊杂志、广播电视、网络平台等大众传播媒介应当加强正面引导，
加强工作力度核对
-/
def check_f0b9aacd1562_8 : Rule := ⟨"报刊杂志、广播电视、网络平台等大众传播媒介", .strengthen, "加强", "正面引导"⟩
theorem rule_f0b9aacd1562_8 (e : Evidence) :
    review check_f0b9aacd1562_8 e = .met ↔ fulfilled check_f0b9aacd1562_8 e :=
  met_iff check_f0b9aacd1562_8 e
example : tests check_f0b9aacd1562_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
