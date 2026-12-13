import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《湖北省人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c25aaf
原文节选
第十五条（节选）　人体器官捐献志愿登记者可以通过登记信息系统查阅或者修改本人登记信息，随时有权变更或者撤销本人捐献意愿。
相邻行为分别核对可选行为与权利
-/
def check_f66958f37e39_15 : Rule :=
  ⟨⟨"人体器官捐献志愿登记者", .option, "通过登记信息系统查阅或者修改本人登记信息"⟩, ⟨"随时", .right, "变更或者撤销本人捐献意愿"⟩⟩
theorem rule_f66958f37e39_15 (a b : Evidence) :
    review check_f66958f37e39_15 a b =
      (interpret check_f66958f37e39_15.first.mode .yes, interpret check_f66958f37e39_15.second.mode .yes) ↔
      (a.applies check_f66958f37e39_15.first = .yes ∧ a.occurrence check_f66958f37e39_15.first = .yes) ∧
      (b.applies check_f66958f37e39_15.second = .yes ∧ b.occurrence check_f66958f37e39_15.second = .yes) :=
  review_iff check_f66958f37e39_15 a b
example : tests check_f66958f37e39_15 =
    [.chosen, .notExercised, .unused, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .chosen] := by rfl

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第二十五条（节选）　对企业无正当理由拒绝签订劳动合同或者非法解除劳动合同的，有权提出纠正意见，企业应当听取工会的意见，并给予书面答复。
相邻行为分别核对权利与义务
-/
def check_a5e0560f81e7_25 : Rule :=
  ⟨⟨"对企业无正当理由拒绝签订劳动合同或者非法解除劳动合同的，", .right, "提出纠正意见"⟩, ⟨"企业", .duty, "听取工会的意见，并给予书面答复"⟩⟩
theorem rule_a5e0560f81e7_25 (a b : Evidence) :
    review check_a5e0560f81e7_25 a b =
      (interpret check_a5e0560f81e7_25.first.mode .yes, interpret check_a5e0560f81e7_25.second.mode .yes) ↔
      (a.applies check_a5e0560f81e7_25.first = .yes ∧ a.occurrence check_a5e0560f81e7_25.first = .yes) ∧
      (b.applies check_a5e0560f81e7_25.second = .yes ∧ b.occurrence check_a5e0560f81e7_25.second = .yes) :=
  review_iff check_a5e0560f81e7_25 a b
example : tests check_a5e0560f81e7_25 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《湖北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb148bd8260fb
原文节选
第十一条（节选）　协商不成的，可以由人民政府处理，也可以直接向人民法院起诉。
相邻行为分别核对可选行为与可选行为
-/
def check_bf2ee9bb75b2_11 : Rule :=
  ⟨⟨"协商不成的，", .option, "由人民政府处理"⟩, ⟨"也", .option, "直接向人民法院起诉"⟩⟩
theorem rule_bf2ee9bb75b2_11 (a b : Evidence) :
    review check_bf2ee9bb75b2_11 a b =
      (interpret check_bf2ee9bb75b2_11.first.mode .yes, interpret check_bf2ee9bb75b2_11.second.mode .yes) ↔
      (a.applies check_bf2ee9bb75b2_11.first = .yes ∧ a.occurrence check_bf2ee9bb75b2_11.first = .yes) ∧
      (b.applies check_bf2ee9bb75b2_11.second = .yes ∧ b.occurrence check_bf2ee9bb75b2_11.second = .yes) :=
  review_iff check_bf2ee9bb75b2_11 a b
example : tests check_bf2ee9bb75b2_11 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第二十五条（节选）　对于重大生产安全事故隐患，安全总监有权直接向负有安全生产监督管理职责的部门报告，生产经营单位不得干涉其依法履行职责。
相邻行为分别核对权利与禁止
-/
def check_aada10e7d458_25 : Rule :=
  ⟨⟨"对于重大生产安全事故隐患，安全总监", .right, "直接向负有安全生产监督管理职责的部门报告"⟩, ⟨"生产经营单位", .ban, "干涉其依法履行职责"⟩⟩
theorem rule_aada10e7d458_25 (a b : Evidence) :
    review check_aada10e7d458_25 a b =
      (interpret check_aada10e7d458_25.first.mode .yes, interpret check_aada10e7d458_25.second.mode .yes) ↔
      (a.applies check_aada10e7d458_25.first = .yes ∧ a.occurrence check_aada10e7d458_25.first = .yes) ∧
      (b.applies check_aada10e7d458_25.second = .yes ∧ b.occurrence check_aada10e7d458_25.second = .yes) :=
  review_iff check_aada10e7d458_25 a b
example : tests check_aada10e7d458_25 =
    [.exercised, .notSeen, .notExercised, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .exercised] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第三十四条（节选）　县级以上的地方各级人民代表大会代表可以应邀列席本级人民代表大会常务委员会会议、本级人民代表大会各专门委员会会议，并可以应邀参加本级人民代表大会常务委员会、各专门委员会和常务委员会办事机构、工作机构组织的有关会议；
相邻行为分别核对可选行为与可选行为
-/
def check_8ce4bcdbcd26_34 : Rule :=
  ⟨⟨"县级以上的地方各级人民代表大会代表", .option, "应邀列席本级人民代表大会常务委员会会议、本级人民代表大会各专门委员会会议"⟩, ⟨"并", .option, "应邀参加本级人民代表大会常务委员会、各专门委员会和常务委员会办事机构、工作机构组织的有关会议"⟩⟩
theorem rule_8ce4bcdbcd26_34 (a b : Evidence) :
    review check_8ce4bcdbcd26_34 a b =
      (interpret check_8ce4bcdbcd26_34.first.mode .yes, interpret check_8ce4bcdbcd26_34.second.mode .yes) ↔
      (a.applies check_8ce4bcdbcd26_34.first = .yes ∧ a.occurrence check_8ce4bcdbcd26_34.first = .yes) ∧
      (b.applies check_8ce4bcdbcd26_34.second = .yes ∧ b.occurrence check_8ce4bcdbcd26_34.second = .yes) :=
  review_iff check_8ce4bcdbcd26_34 a b
example : tests check_8ce4bcdbcd26_34 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《湖北省实施《中华人民共和国广告法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e9dcef0dee
原文节选
第十三条（节选）　经批准发布的广告，除广播可以不播发广告批准文号外，其他应当同时发布广告批准文号；
相邻行为分别核对可选行为与义务
-/
def check_926344260f0c_13 : Rule :=
  ⟨⟨"经批准发布的广告，除广播", .option, "不播发广告批准文号外"⟩, ⟨"其他", .duty, "同时发布广告批准文号"⟩⟩
theorem rule_926344260f0c_13 (a b : Evidence) :
    review check_926344260f0c_13 a b =
      (interpret check_926344260f0c_13.first.mode .yes, interpret check_926344260f0c_13.second.mode .yes) ↔
      (a.applies check_926344260f0c_13.first = .yes ∧ a.occurrence check_926344260f0c_13.first = .yes) ∧
      (b.applies check_926344260f0c_13.second = .yes ∧ b.occurrence check_926344260f0c_13.second = .yes) :=
  review_iff check_926344260f0c_13 a b
example : tests check_926344260f0c_13 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文节选
第二十一条（节选）　遇有危及国家安全、公共安全、生命财产安全的紧急情况或者为了保障重大社会活动的特殊需要，可以不经批准临时设置、使用无线电台（站），但是应当按照国家规定向无线电管理机构报告，并在紧急情况消除或者重大社会活动结束后及时关闭。
相邻行为分别核对可选行为与义务
-/
def check_f4f7a9a06d81_21 : Rule :=
  ⟨⟨"遇有危及国家安全、公共安全、生命财产安全的紧急情况或者为了保障重大社会活动的特殊需要，", .option, "不经批准临时设置、使用无线电台（站）"⟩, ⟨"但是", .duty, "按照国家规定向无线电管理机构报告，并在紧急情况消除或者重大社会活动结束后及时关闭"⟩⟩
theorem rule_f4f7a9a06d81_21 (a b : Evidence) :
    review check_f4f7a9a06d81_21 a b =
      (interpret check_f4f7a9a06d81_21.first.mode .yes, interpret check_f4f7a9a06d81_21.second.mode .yes) ↔
      (a.applies check_f4f7a9a06d81_21.first = .yes ∧ a.occurrence check_f4f7a9a06d81_21.first = .yes) ∧
      (b.applies check_f4f7a9a06d81_21.second = .yes ∧ b.occurrence check_f4f7a9a06d81_21.second = .yes) :=
  review_iff check_f4f7a9a06d81_21 a b
example : tests check_f4f7a9a06d81_21 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《湖北省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb155d8aa63e8
原文节选
第十条（节选）　必须安装防雷装置的新建、扩建、改建的建（构）筑物、场所和设施，建设单位应当将防雷装置的建设纳入计划，与主体工程或者整体项目同时设计、同时施工、同时投入使用。
相邻行为分别核对义务与义务
-/
def check_0be4e1b69f9a_10 : Rule :=
  ⟨⟨"", .duty, "安装防雷装置的新建、扩建、改建的建（构）筑物、场所和设施"⟩, ⟨"建设单位", .duty, "将防雷装置的建设纳入计划，与主体工程或者整体项目同时设计、同时施工、同时投入使用"⟩⟩
theorem rule_0be4e1b69f9a_10 (a b : Evidence) :
    review check_0be4e1b69f9a_10 a b =
      (interpret check_0be4e1b69f9a_10.first.mode .yes, interpret check_0be4e1b69f9a_10.second.mode .yes) ↔
      (a.applies check_0be4e1b69f9a_10.first = .yes ∧ a.occurrence check_0be4e1b69f9a_10.first = .yes) ∧
      (b.applies check_0be4e1b69f9a_10.second = .yes ∧ b.occurrence check_0be4e1b69f9a_10.second = .yes) :=
  review_iff check_0be4e1b69f9a_10 a b
example : tests check_0be4e1b69f9a_10 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
