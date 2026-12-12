import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《洛阳市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d438cb134e
原文节选
第七条（节选）　市、县（市、区）人民政府应当组织学校办理学生伤害事故校方责任保险，
组织职责核对
-/
def check_86f0be16c33f_7 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "组织", "学校办理学生伤害事故校方责任保险"⟩
theorem rule_86f0be16c33f_7 (e : Evidence) :
    review check_86f0be16c33f_7 e = .met ↔ fulfilled check_86f0be16c33f_7 e :=
  met_iff check_86f0be16c33f_7 e
example : tests check_86f0be16c33f_7 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《洛阳市二里头遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018382ff2f364c8d
原文节选
第九条（节选）　编制二里头遗址保护规划、报批与二里头遗址有关的建设工程等重大事项，应当征求专家意见。
征求职责核对
-/
def check_025ef944d995_9 : Rule := ⟨"编制二里头遗址保护规划、报批与二里头遗址有关的建设工程等重大事项，", .procedure, "征求", "专家意见"⟩
theorem rule_025ef944d995_9 (e : Evidence) :
    review check_025ef944d995_9 e = .met ↔ fulfilled check_025ef944d995_9 e :=
  met_iff check_025ef944d995_9 e
example : tests check_025ef944d995_9 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《洛阳市人民代表大会及其常务委员会地方立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8
原文节选
第三十四条（节选）　列入常务委员会会议议程的地方性法规案，有关的专门委员会、常务委员会工作机构或办事机构应当听取各方面的意见。
听取职责核对
-/
def check_16dfab14d359_34 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，有关的专门委员会、常务委员会工作机构或办事机构", .procedure, "听取", "各方面的意见"⟩
theorem rule_16dfab14d359_34 (e : Evidence) :
    review check_16dfab14d359_34 e = .met ↔ fulfilled check_16dfab14d359_34 e :=
  met_iff check_16dfab14d359_34 e
example : tests check_16dfab14d359_34 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文节选
第十四条（节选）　老旧住宅小区实施改造等城市更新活动，应当统筹考虑公共停车设施建设、改造。
统筹职责核对
-/
def check_baf0b35fe86c_14 : Rule := ⟨"老旧住宅小区实施改造等城市更新活动，", .coordination, "统筹", "考虑公共停车设施建设、改造"⟩
theorem rule_baf0b35fe86c_14 (e : Evidence) :
    review check_baf0b35fe86c_14 e = .met ↔ fulfilled check_baf0b35fe86c_14 e :=
  met_iff check_baf0b35fe86c_14 e
example : tests check_baf0b35fe86c_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文节选
第三十七条（节选）　沿街单位和商户应当加强自我管理，
加强工作力度核对
-/
def check_baf0b35fe86c_37 : Rule := ⟨"沿街单位和商户", .strengthen, "加强", "自我管理"⟩
theorem rule_baf0b35fe86c_37 (e : Evidence) :
    review check_baf0b35fe86c_37 e = .met ↔ fulfilled check_baf0b35fe86c_37 e :=
  met_iff check_baf0b35fe86c_37 e
example : tests check_baf0b35fe86c_37 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第九条（节选）　市、县（市、区）、乡（镇）人民政府、街道办事处应当加强历史文化名城保护的宣传教育，
加强工作力度核对
-/
def check_1729a8f7a203_9 : Rule := ⟨"市、县（市、区）、乡（镇）人民政府、街道办事处", .strengthen, "加强", "历史文化名城保护的宣传教育"⟩
theorem rule_1729a8f7a203_9 (e : Evidence) :
    review check_1729a8f7a203_9 e = .met ↔ fulfilled check_1729a8f7a203_9 e :=
  met_iff check_1729a8f7a203_9 e
example : tests check_1729a8f7a203_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第四条（节选）　城乡规划制定、修改和实施中的重大事项，应当听取专家和社会公众意见。
听取职责核对
-/
def check_a3a759068a4b_4 : Rule := ⟨"城乡规划制定、修改和实施中的重大事项，", .procedure, "听取", "专家和社会公众意见"⟩
theorem rule_a3a759068a4b_4 (e : Evidence) :
    review check_a3a759068a4b_4 e = .met ↔ fulfilled check_a3a759068a4b_4 e :=
  met_iff check_a3a759068a4b_4 e
example : tests check_a3a759068a4b_4 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第四十八条（节选）　市、县人民政府及其城乡规划主管部门，应当加强对城乡规划编制、审批、实施、修改的监督检查。
加强工作力度核对
-/
def check_a3a759068a4b_48 : Rule := ⟨"市、县人民政府及其城乡规划主管部门，", .strengthen, "加强", "对城乡规划编制、审批、实施、修改的监督检查"⟩
theorem rule_a3a759068a4b_48 (e : Evidence) :
    review check_a3a759068a4b_48 e = .met ↔ fulfilled check_a3a759068a4b_48 e :=
  met_iff check_a3a759068a4b_48 e
example : tests check_a3a759068a4b_48 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《洛阳市民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efad10c35a43
原文节选
第二十七条（节选）　市人大常委会应当听取和审议市人民政府民宿业发展专项工作报告。
听取审议职责核对
-/
def check_b15aa76890a7_27 : Rule := ⟨"市人大常委会", .combined, "听取和审议", "市人民政府民宿业发展专项工作报告"⟩
theorem rule_b15aa76890a7_27 (e : Evidence) :
    review check_b15aa76890a7_27 e = .met ↔ fulfilled check_b15aa76890a7_27 e :=
  met_iff check_b15aa76890a7_27 e
example : tests check_b15aa76890a7_27 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《洛阳市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3fc191322
原文节选
第十四条（节选）　工会、共青团、妇联等人民团体及其他社会团体和组织，应当加强对职工、青少年、妇女等对象的法制宣传教育。
加强工作力度核对
-/
def check_745bc3093c10_14 : Rule := ⟨"工会、共青团、妇联等人民团体及其他社会团体和组织，", .strengthen, "加强", "对职工、青少年、妇女等对象的法制宣传教育"⟩
theorem rule_745bc3093c10_14 (e : Evidence) :
    review check_745bc3093c10_14 e = .met ↔ fulfilled check_745bc3093c10_14 e :=
  met_iff check_745bc3093c10_14 e
example : tests check_745bc3093c10_14 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第八条（节选）　市、县、区人民政府应当统筹牡丹种植、观赏等工作，
统筹职责核对
-/
def check_7028c42ba2d4_8 : Rule := ⟨"市、县、区人民政府", .coordination, "统筹", "牡丹种植、观赏等工作"⟩
theorem rule_7028c42ba2d4_8 (e : Evidence) :
    review check_7028c42ba2d4_8 e = .met ↔ fulfilled check_7028c42ba2d4_8 e :=
  met_iff check_7028c42ba2d4_8 e
example : tests check_7028c42ba2d4_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第十条（节选）　市林业部门、市农林科学院应当加强牡丹种质资源保护、新品种研发培育，
加强工作力度核对
-/
def check_7028c42ba2d4_10 : Rule := ⟨"市林业部门、市农林科学院", .strengthen, "加强", "牡丹种质资源保护、新品种研发培育"⟩
theorem rule_7028c42ba2d4_10 (e : Evidence) :
    review check_7028c42ba2d4_10 e = .met ↔ fulfilled check_7028c42ba2d4_10 e :=
  met_iff check_7028c42ba2d4_10 e
example : tests check_7028c42ba2d4_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《洛阳市环境保护教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4203296785
原文节选
第十条（节选）　在环境保护教育宣传周期间，生态环境主管部门应当组织开展环境保护教育宣传，
组织开展职责核对
-/
def check_bc61a6a7e48a_10 : Rule := ⟨"在环境保护教育宣传周期间，生态环境主管部门", .combined, "组织开展", "环境保护教育宣传"⟩
theorem rule_bc61a6a7e48a_10 (e : Evidence) :
    review check_bc61a6a7e48a_10 e = .met ↔ fulfilled check_bc61a6a7e48a_10 e :=
  met_iff check_bc61a6a7e48a_10 e
example : tests check_bc61a6a7e48a_10 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《洛阳市陆浑水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e3f837b6754
原文节选
第八条（节选）　市人民政府和嵩县、栾川县人民政府及其新闻媒体应当加强陆浑水库饮用水水源保护的宣传教育工作，
加强工作力度核对
-/
def check_3cf0aa85e823_8 : Rule := ⟨"市人民政府和嵩县、栾川县人民政府及其新闻媒体", .strengthen, "加强", "陆浑水库饮用水水源保护的宣传教育工作"⟩
theorem rule_3cf0aa85e823_8 (e : Evidence) :
    review check_3cf0aa85e823_8 e = .met ↔ fulfilled check_3cf0aa85e823_8 e :=
  met_iff check_3cf0aa85e823_8 e
example : tests check_3cf0aa85e823_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《洛阳市龙门石窟保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d68aad1582
原文节选
第二十二条（节选）　龙门管委会应当加强龙门景区旅游基础设施、安全和保护设施的管理、建设与改造提升，
加强工作力度核对
-/
def check_6b80aebe99ad_22 : Rule := ⟨"龙门管委会", .strengthen, "加强", "龙门景区旅游基础设施、安全和保护设施的管理、建设与改造提升"⟩
theorem rule_6b80aebe99ad_22 (e : Evidence) :
    review check_6b80aebe99ad_22 e = .met ↔ fulfilled check_6b80aebe99ad_22 e :=
  met_iff check_6b80aebe99ad_22 e
example : tests check_6b80aebe99ad_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《洛阳市龙门石窟保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d68aad1582
原文节选
第二十三条（节选）　应当加强对专职讲解人员的培训，
加强工作力度核对
-/
def check_6b80aebe99ad_23 : Rule := ⟨"", .strengthen, "加强", "对专职讲解人员的培训"⟩
theorem rule_6b80aebe99ad_23 (e : Evidence) :
    review check_6b80aebe99ad_23 e = .met ↔ fulfilled check_6b80aebe99ad_23 e :=
  met_iff check_6b80aebe99ad_23 e
example : tests check_6b80aebe99ad_23 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
