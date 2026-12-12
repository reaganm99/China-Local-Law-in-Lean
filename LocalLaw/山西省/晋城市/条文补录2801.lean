import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第十条（节选）　市、县（市、区）人民政府有关部门编制相关规划时，应当征求同级文化和旅游主管部门意见，
征求职责核对
-/
def check_97b272618250_10 : Rule := ⟨"市、县（市、区）人民政府有关部门编制相关规划时，", .procedure, "征求", "同级文化和旅游主管部门意见"⟩
theorem rule_97b272618250_10 (e : Evidence) :
    review check_97b272618250_10 e = .met ↔ fulfilled check_97b272618250_10 e :=
  met_iff check_97b272618250_10 e
example : tests check_97b272618250_10 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第十四条（节选）　市、县（市、区）人民政府应当鼓励和支持利用生态资源、医药资源，
鼓励支持职责核对
-/
def check_97b272618250_14 : Rule := ⟨"市、县（市、区）人民政府", .combined, "鼓励和支持", "利用生态资源、医药资源"⟩
theorem rule_97b272618250_14 (e : Evidence) :
    review check_97b272618250_14 e = .met ↔ fulfilled check_97b272618250_14 e :=
  met_iff check_97b272618250_14 e
example : tests check_97b272618250_14 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文节选
第五条（节选）　市、县（市、区）人民政府是公共交通发展的责任主体，应当加强公共交通规划和建设，
加强工作力度核对
-/
def check_efc1c5e5ae5d_5 : Rule := ⟨"市、县（市、区）人民政府是公共交通发展的责任主体，", .strengthen, "加强", "公共交通规划和建设"⟩
theorem rule_efc1c5e5ae5d_5 (e : Evidence) :
    review check_efc1c5e5ae5d_5 e = .met ↔ fulfilled check_efc1c5e5ae5d_5 e :=
  met_iff check_efc1c5e5ae5d_5 e
example : tests check_efc1c5e5ae5d_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第七条（节选）　广播、电视、报刊、网络等媒体应当加强对养老服务的公益宣传。
加强工作力度核对
-/
def check_63739f6a5d7f_7 : Rule := ⟨"广播、电视、报刊、网络等媒体", .strengthen, "加强", "对养老服务的公益宣传"⟩
theorem rule_63739f6a5d7f_7 (e : Evidence) :
    review check_63739f6a5d7f_7 e = .met ↔ fulfilled check_63739f6a5d7f_7 e :=
  met_iff check_63739f6a5d7f_7 e
example : tests check_63739f6a5d7f_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文节选
第三十二条（节选）　县（市、区）人民政府住房和城乡建设主管部门应当会同乡（镇）人民政府、街道办事处建立农村建筑工匠培训制度，
会同职责核对
-/
def check_f22978287496_32 : Rule := ⟨"县（市、区）人民政府住房和城乡建设主管部门", .coordination, "会同", "乡（镇）人民政府、街道办事处建立农村建筑工匠培训制度"⟩
theorem rule_f22978287496_32 (e : Evidence) :
    review check_f22978287496_32 e = .met ↔ fulfilled check_f22978287496_32 e :=
  met_iff check_f22978287496_32 e
example : tests check_f22978287496_32 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第五十二条（节选）　常务委员会会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_a4984693d1e8_52 : Rule := ⟨"常务委员会会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_a4984693d1e8_52 (e : Evidence) :
    review check_a4984693d1e8_52 e = .met ↔ fulfilled check_a4984693d1e8_52 e :=
  met_iff check_a4984693d1e8_52 e
example : tests check_a4984693d1e8_52 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文节选
第十四条（节选）　新建、改建、扩建工程项目涉及城市供水工程的，用水建设方案应当征求城市供水、卫生健康、水行政部门及公共供水单位的意见。
征求职责核对
-/
def check_5800c291cb21_14 : Rule := ⟨"新建、改建、扩建工程项目涉及城市供水工程的，用水建设方案", .procedure, "征求", "城市供水、卫生健康、水行政部门及公共供水单位的意见"⟩
theorem rule_5800c291cb21_14 (e : Evidence) :
    review check_5800c291cb21_14 e = .met ↔ fulfilled check_5800c291cb21_14 e :=
  met_iff check_5800c291cb21_14 e
example : tests check_5800c291cb21_14 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《晋城市基层医疗卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a510063219eb
原文节选
第七条（节选）　市、县（市、区）人民政府应当支持有条件的乡镇卫生院创建县域医疗卫生服务次中心，
支持职责核对
-/
def check_e566fd6e885a_7 : Rule := ⟨"市、县（市、区）人民政府", .assistance, "支持", "有条件的乡镇卫生院创建县域医疗卫生服务次中心"⟩
theorem rule_e566fd6e885a_7 (e : Evidence) :
    review check_e566fd6e885a_7 e = .met ↔ fulfilled check_e566fd6e885a_7 e :=
  met_iff check_e566fd6e885a_7 e
example : tests check_e566fd6e885a_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《晋城市民宿促进与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196ad88f07f354b
原文节选
第九条（节选）　市、县（市、区）人民政府应当统筹完善基础设施和公共服务设施，
统筹职责核对
-/
def check_2f93ba61a67d_9 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "统筹", "完善基础设施和公共服务设施"⟩
theorem rule_2f93ba61a67d_9 (e : Evidence) :
    review check_2f93ba61a67d_9 e = .met ↔ fulfilled check_2f93ba61a67d_9 e :=
  met_iff check_2f93ba61a67d_9 e
example : tests check_2f93ba61a67d_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第四十九条（节选）　街道办事处、乡（镇）人民政府应当组织指导辖区内物业服务人的选聘工作，
组织职责核对
-/
def check_c1de956f4ed7_49 : Rule := ⟨"街道办事处、乡（镇）人民政府", .coordination, "组织", "指导辖区内物业服务人的选聘工作"⟩
theorem rule_c1de956f4ed7_49 (e : Evidence) :
    review check_c1de956f4ed7_49 e = .met ↔ fulfilled check_c1de956f4ed7_49 e :=
  met_iff check_c1de956f4ed7_49 e
example : tests check_c1de956f4ed7_49 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文节选
第三十条（节选）　市、县（市、区）人民政府应当组织有关部门科学规划城乡道路，
组织职责核对
-/
def check_148d9875ddd9_30 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "组织", "有关部门科学规划城乡道路"⟩
theorem rule_148d9875ddd9_30 (e : Evidence) :
    review check_148d9875ddd9_30 e = .met ↔ fulfilled check_148d9875ddd9_30 e :=
  met_iff check_148d9875ddd9_30 e
example : tests check_148d9875ddd9_30 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
