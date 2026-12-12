import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《本溪市制定地方性法规程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801648d42de
原文节选
第十条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_d80fd827f5dc_10 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_d80fd827f5dc_10 (e : Evidence) :
    review check_d80fd827f5dc_10 e = .met ↔ fulfilled check_d80fd827f5dc_10 e :=
  met_iff check_d80fd827f5dc_10 e
example : tests check_d80fd827f5dc_10 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《本溪市制定地方性法规程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801648d42de
原文节选
第二十六条（节选）　列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会工作机构应当听取各方面的意见，
听取职责核对
-/
def check_d80fd827f5dc_26 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会工作机构", .procedure, "听取", "各方面的意见"⟩
theorem rule_d80fd827f5dc_26 (e : Evidence) :
    review check_d80fd827f5dc_26 e = .met ↔ fulfilled check_d80fd827f5dc_26 e :=
  met_iff check_d80fd827f5dc_26 e
example : tests check_d80fd827f5dc_26 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《本溪市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b22753b421a0b
原文节选
第十条（节选）　城乡规划行政主管部门在审批建设工程规划许可证时，建设项目因原建筑主体改造、原道路维修改造或受客观条件限制达不到附属绿化用地标准的，应当征求城市绿化行政主管部门的意见。
征求职责核对
-/
def check_ccc165c7283c_10 : Rule := ⟨"城乡规划行政主管部门在审批建设工程规划许可证时，建设项目因原建筑主体改造、原道路维修改造或受客观条件限制达不到附属绿化用地标准的，", .procedure, "征求", "城市绿化行政主管部门的意见"⟩
theorem rule_ccc165c7283c_10 (e : Evidence) :
    review check_ccc165c7283c_10 e = .met ↔ fulfilled check_ccc165c7283c_10 e :=
  met_iff check_ccc165c7283c_10 e
example : tests check_ccc165c7283c_10 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文节选
第七条（节选）　乡镇人民政府、街道办事处和居民委员会、村民委员会应当配合有关部门做好就业政策宣传、本辖区内劳动者的就业失业登记、就业岗位信息发布和就业失业情况统计等促进就业的基础性工作。
配合职责核对
-/
def check_95bc22e31300_7 : Rule := ⟨"乡镇人民政府、街道办事处和居民委员会、村民委员会", .assistance, "配合", "有关部门做好就业政策宣传、本辖区内劳动者的就业失业登记、就业岗位信息发布和就业失业情况统计等促进就业的基础性工作"⟩
theorem rule_95bc22e31300_7 (e : Evidence) :
    review check_95bc22e31300_7 e = .met ↔ fulfilled check_95bc22e31300_7 e :=
  met_iff check_95bc22e31300_7 e
example : tests check_95bc22e31300_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《本溪市森林采伐更新管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d763892b84d6a
原文节选
第二十一条（节选）　森林更新后，核发林木采伐许可证的部门应当组织更新单位对更新面积和质量进行检查验收，
组织职责核对
-/
def check_fcf47e6b22a1_21 : Rule := ⟨"森林更新后，核发林木采伐许可证的部门", .coordination, "组织", "更新单位对更新面积和质量进行检查验收"⟩
theorem rule_fcf47e6b22a1_21 (e : Evidence) :
    review check_fcf47e6b22a1_21 e = .met ↔ fulfilled check_fcf47e6b22a1_21 e :=
  met_iff check_fcf47e6b22a1_21 e
example : tests check_fcf47e6b22a1_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《本溪市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
原文节选
第九条（节选）　市、县（区）人民政府应当组织各相关部门对本行政区域内发生的气象灾害情况开展气象灾害普查，
组织职责核对
-/
def check_85c3ef75d930_9 : Rule := ⟨"市、县（区）人民政府", .coordination, "组织", "各相关部门对本行政区域内发生的气象灾害情况开展气象灾害普查"⟩
theorem rule_85c3ef75d930_9 (e : Evidence) :
    review check_85c3ef75d930_9 e = .met ↔ fulfilled check_85c3ef75d930_9 e :=
  met_iff check_85c3ef75d930_9 e
example : tests check_85c3ef75d930_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第六条（节选）　市、县（区）人民政府应当加强水环境保护的宣传教育，
加强工作力度核对
-/
def check_cc71a3922a2c_6 : Rule := ⟨"市、县（区）人民政府", .strengthen, "加强", "水环境保护的宣传教育"⟩
theorem rule_cc71a3922a2c_6 (e : Evidence) :
    review check_cc71a3922a2c_6 e = .met ↔ fulfilled check_cc71a3922a2c_6 e :=
  met_iff check_cc71a3922a2c_6 e
example : tests check_cc71a3922a2c_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第四条（节选）　市、自治县、区人民政府（含高新区管委会，下同）应当促进物业管理向社会化、专业化发展，
促进职责核对
-/
def check_aebbb4524b01_4 : Rule := ⟨"市、自治县、区人民政府（含高新区管委会，下同）", .promotion, "促进", "物业管理向社会化、专业化发展"⟩
theorem rule_aebbb4524b01_4 (e : Evidence) :
    review check_aebbb4524b01_4 e = .met ↔ fulfilled check_aebbb4524b01_4 e :=
  met_iff check_aebbb4524b01_4 e
example : tests check_aebbb4524b01_4 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《本溪市红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f72f1726118
原文节选
第二十条（节选）　展览展示内容和解说词应当征求宣传、党史研究等部门意见；
征求职责核对
-/
def check_1358dffe842e_20 : Rule := ⟨"展览展示内容和解说词", .procedure, "征求", "宣传、党史研究等部门意见"⟩
theorem rule_1358dffe842e_20 (e : Evidence) :
    review check_1358dffe842e_20 e = .met ↔ fulfilled check_1358dffe842e_20 e :=
  met_iff check_1358dffe842e_20 e
example : tests check_1358dffe842e_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
