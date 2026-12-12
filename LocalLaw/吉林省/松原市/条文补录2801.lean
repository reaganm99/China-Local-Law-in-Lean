import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第十九条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_d308f6e77b95_19 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_d308f6e77b95_19 (e : Evidence) :
    review check_d308f6e77b95_19 e = .met ↔ fulfilled check_d308f6e77b95_19 e :=
  met_iff check_d308f6e77b95_19 e
example : tests check_d308f6e77b95_19 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《松原市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
原文节选
第二十二条（节选）　突发公共卫生事件期间，城市市容环境卫生行政部门应当组织环境卫生专业服务单位，
组织职责核对
-/
def check_aa906319a45d_22 : Rule := ⟨"突发公共卫生事件期间，城市市容环境卫生行政部门", .coordination, "组织", "环境卫生专业服务单位"⟩
theorem rule_aa906319a45d_22 (e : Evidence) :
    review check_aa906319a45d_22 e = .met ↔ fulfilled check_aa906319a45d_22 e :=
  met_iff check_aa906319a45d_22 e
example : tests check_aa906319a45d_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《松原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b77feb34a3f
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当鼓励开展文明城市、文明村镇、文明单位、文明校园、文明家庭等群众性精神文明创建活动，
鼓励职责核对
-/
def check_6158e2e1cca6_27 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "鼓励", "开展文明城市、文明村镇、文明单位、文明校园、文明家庭等群众性精神文明创建活动"⟩
theorem rule_6158e2e1cca6_27 (e : Evidence) :
    review check_6158e2e1cca6_27 e = .met ↔ fulfilled check_6158e2e1cca6_27 e :=
  met_iff check_6158e2e1cca6_27 e
example : tests check_6158e2e1cca6_27 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《松原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
原文节选
第十四条（节选）　建设单位应当组织设计、施工、监理等相关参与单位，
组织职责核对
-/
def check_cf90b48eede3_14 : Rule := ⟨"建设单位", .coordination, "组织", "设计、施工、监理等相关参与单位"⟩
theorem rule_cf90b48eede3_14 (e : Evidence) :
    review check_cf90b48eede3_14 e = .met ↔ fulfilled check_cf90b48eede3_14 e :=
  met_iff check_cf90b48eede3_14 e
example : tests check_cf90b48eede3_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《松原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
原文节选
第二十七条（节选）　市、县（市、区）人民政府、园区管委会应当鼓励、支持海绵城市建设的科技研究和创新，
鼓励支持职责核对
-/
def check_cf90b48eede3_27 : Rule := ⟨"市、县（市、区）人民政府、园区管委会", .combined, "鼓励、支持", "海绵城市建设的科技研究和创新"⟩
theorem rule_cf90b48eede3_27 (e : Evidence) :
    review check_cf90b48eede3_27 e = .met ↔ fulfilled check_cf90b48eede3_27 e :=
  met_iff check_cf90b48eede3_27 e
example : tests check_cf90b48eede3_27 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《松原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
原文节选
第二十八条（节选）　市、县（市、区）人民政府、园区管委会应当加强海绵城市建设成效的宣传报道，
加强工作力度核对
-/
def check_cf90b48eede3_28 : Rule := ⟨"市、县（市、区）人民政府、园区管委会", .strengthen, "加强", "海绵城市建设成效的宣传报道"⟩
theorem rule_cf90b48eede3_28 (e : Evidence) :
    review check_cf90b48eede3_28 e = .met ↔ fulfilled check_cf90b48eede3_28 e :=
  met_iff check_cf90b48eede3_28 e
example : tests check_cf90b48eede3_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
