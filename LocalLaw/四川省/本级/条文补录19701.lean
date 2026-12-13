import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文节选
第三十六条（节选）　执法部门收缴的罚款、没收违法所得以及没收非法财物变卖、拍卖获得的款项，应当按规定的程序和级次缴入国库。
分句前提与独立义务核查
-/
def check_4e3d0b87b23a_36 : Rule :=
  ⟨"执法部门收缴的罚款、没收违法所得以及没收非法财物变卖、拍卖获得的款项，", "本分句依上下文确定的适用主体", "", "按规定的程序和级次缴入国库", .duty⟩
theorem rule_4e3d0b87b23a_36 (e : Evidence) :
    review check_4e3d0b87b23a_36 e = outcome check_4e3d0b87b23a_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_4e3d0b87b23a_36.context = .yes ∧ e.party check_4e3d0b87b23a_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4e3d0b87b23a_36.action = .yes ∧ qualification check_4e3d0b87b23a_36 e = .yes :=
  review_iff check_4e3d0b87b23a_36 e
example : tests check_4e3d0b87b23a_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第三十三条（节选）　宗教活动场所应当加强对常住、暂住人员的日常管理，建立人员入住登记制度。
分句前提与独立义务核查
-/
def check_41b71eea06fb_33 : Rule :=
  ⟨"本条适用范围与共同条件", "宗教活动场所", "", "加强对常住、暂住人员的日常管理", .duty⟩
theorem rule_41b71eea06fb_33 (e : Evidence) :
    review check_41b71eea06fb_33 e = outcome check_41b71eea06fb_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_41b71eea06fb_33.context = .yes ∧ e.party check_41b71eea06fb_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41b71eea06fb_33.action = .yes ∧ qualification check_41b71eea06fb_33 e = .yes :=
  review_iff check_41b71eea06fb_33 e
example : tests check_41b71eea06fb_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文节选
第十八条（节选）　人力资源社会保障部门、残疾人联合会等应当协助兵役机关核查本行政区域内适龄公民残疾情况，卫生健康部门应当协助兵役机关核查本行政区域内适龄公民病史情况，其他有关部门按照职责分工协助兵役机关核查相关情况。
分句前提与独立义务核查
-/
def check_426e0aff018a_18 : Rule :=
  ⟨"人力资源社会保障部门、残疾人联合会等", "本分句依上下文确定的适用主体", "", "协助兵役机关核查本行政区域内适龄公民残疾情况", .duty⟩
theorem rule_426e0aff018a_18 (e : Evidence) :
    review check_426e0aff018a_18 e = outcome check_426e0aff018a_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_426e0aff018a_18.context = .yes ∧ e.party check_426e0aff018a_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_426e0aff018a_18.action = .yes ∧ qualification check_426e0aff018a_18 e = .yes :=
  review_iff check_426e0aff018a_18 e
example : tests check_426e0aff018a_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第三十二条（节选）　村镇供水单位的提水、净水、水质检验、管道维修等岗位的工作人员应当身体健康，并经村镇供水专业培训合格后，持证上岗。
分句前提与独立义务核查
-/
def check_1bf635de57c3_32 : Rule :=
  ⟨"本条适用范围与共同条件", "村镇供水单位的提水、净水、水质检验、管道维修等岗位的工作人员", "", "身体健康", .duty⟩
theorem rule_1bf635de57c3_32 (e : Evidence) :
    review check_1bf635de57c3_32 e = outcome check_1bf635de57c3_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bf635de57c3_32.context = .yes ∧ e.party check_1bf635de57c3_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bf635de57c3_32.action = .yes ∧ qualification check_1bf635de57c3_32 e = .yes :=
  review_iff check_1bf635de57c3_32 e
example : tests check_1bf635de57c3_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第二十六条（节选）　埋葬骨灰的墓位用地面积不得超过1平方米，埋葬遗体的墓位用地面积不得超过3平方米。
分句前提与独立禁止事项核查
-/
def check_9ebfc8ee6000_26 : Rule :=
  ⟨"埋葬骨灰的墓位用地面积", "本分句依上下文确定的适用主体", "", "超过1平方米", .ban⟩
theorem rule_9ebfc8ee6000_26 (e : Evidence) :
    review check_9ebfc8ee6000_26 e = outcome check_9ebfc8ee6000_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ebfc8ee6000_26.context = .yes ∧ e.party check_9ebfc8ee6000_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ebfc8ee6000_26.action = .yes ∧ qualification check_9ebfc8ee6000_26 e = .yes :=
  review_iff check_9ebfc8ee6000_26 e
example : tests check_9ebfc8ee6000_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b21d4453ed0
原文节选
第三十六条（节选）　任何单位和个人发现侵占、损毁、拆除、擅自移动水文监测设施或者危害水文监测设施安全的行为，有权劝阻和向设施所在地乡（镇）人民政府、街道办事处或者县级以上地方人民政府水行政主管部门投诉和举报。
分句前提与独立行权核查
-/
def check_4a58e0a5b1a2_36 : Rule :=
  ⟨"任何单位和个人发现侵占、损毁、拆除、擅自移动水文监测设施或者危害水文监测设施安全的行为，", "本分句依上下文确定的适用主体", "", "劝阻和向设施所在地乡（镇）人民政府、街道办事处或者县级以上地方人民政府水行政主管部门投诉和举报", .right⟩
theorem rule_4a58e0a5b1a2_36 (e : Evidence) :
    review check_4a58e0a5b1a2_36 e = outcome check_4a58e0a5b1a2_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a58e0a5b1a2_36.context = .yes ∧ e.party check_4a58e0a5b1a2_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a58e0a5b1a2_36.action = .yes ∧ qualification check_4a58e0a5b1a2_36 e = .yes :=
  review_iff check_4a58e0a5b1a2_36 e
example : tests check_4a58e0a5b1a2_36 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第十九条（节选）　没有委托物业服务人的居民住宅区，村民委员会、居民委员会应当组织业主、物业使用人签订防火协议，明确消防安全管理责任。
分句前提与独立义务核查
-/
def check_f0d06874fe7c_19 : Rule :=
  ⟨"没有委托物业服务人的居民住宅区", "村民委员会、居民委员会", "", "组织业主、物业使用人签订防火协议", .duty⟩
theorem rule_f0d06874fe7c_19 (e : Evidence) :
    review check_f0d06874fe7c_19 e = outcome check_f0d06874fe7c_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0d06874fe7c_19.context = .yes ∧ e.party check_f0d06874fe7c_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0d06874fe7c_19.action = .yes ∧ qualification check_f0d06874fe7c_19 e = .yes :=
  review_iff check_f0d06874fe7c_19 e
example : tests check_f0d06874fe7c_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文节选
第四十条（节选）　对被解除强制隔离戒毒的人员，强制隔离戒毒的决定机关可以责令其接受社区康复，并出具责令社区康复决定书，送达本人及其家属，通知社区康复执行地乡镇人民政府、街道办事处。
分句前提与独立选择许可核查
-/
def check_7458e3c7f8a3_40 : Rule :=
  ⟨"对被解除强制隔离戒毒的人员", "强制隔离戒毒的决定机关", "", "责令其接受社区康复", .choice⟩
theorem rule_7458e3c7f8a3_40 (e : Evidence) :
    review check_7458e3c7f8a3_40 e = outcome check_7458e3c7f8a3_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_7458e3c7f8a3_40.context = .yes ∧ e.party check_7458e3c7f8a3_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7458e3c7f8a3_40.action = .yes ∧ qualification check_7458e3c7f8a3_40 e = .yes :=
  review_iff check_7458e3c7f8a3_40 e
example : tests check_7458e3c7f8a3_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873395b3130
原文节选
第二十九条（节选）　符合国家职称评审条件的科普工作者按规定参加专业技术职务评审时，其科普工作业绩、科普著作、论文和直接参与指导的科普竞赛成绩以及获得的科普奖励，可以作为取得相应专业技术职称的依据之一。
分句前提与独立选择许可核查
-/
def check_25cf2ed37aa3_29 : Rule :=
  ⟨"符合国家职称评审条件的科普工作者按规定参加专业技术职务评审时，其科普工作业绩、科普著作、论文和直接参与指导的科普竞赛成绩以及获得的科普奖励，", "本分句依上下文确定的适用主体", "", "作为取得相应专业技术职称的依据之一", .choice⟩
theorem rule_25cf2ed37aa3_29 (e : Evidence) :
    review check_25cf2ed37aa3_29 e = outcome check_25cf2ed37aa3_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_25cf2ed37aa3_29.context = .yes ∧ e.party check_25cf2ed37aa3_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25cf2ed37aa3_29.action = .yes ∧ qualification check_25cf2ed37aa3_29 e = .yes :=
  review_iff check_25cf2ed37aa3_29 e
example : tests check_25cf2ed37aa3_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
