import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文节选
第八条（节选）　学校不得举行或者变相举行与入学相关的考试、测试,不得将各种竞赛成绩、获奖情况、考级证书和捐助作为入学的条件和编班的依据。
局部禁止事项与适用对象
-/
def check_605d6b3b40ef_8 : Rule :=
  ⟨"本条适用范围与共同条件", "学校", "", "举行或者变相举行与入学相关的考试、测试", .ban⟩
theorem rule_605d6b3b40ef_8 (e : Evidence) :
    review check_605d6b3b40ef_8 e = outcome check_605d6b3b40ef_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_605d6b3b40ef_8.context = .yes ∧ e.party check_605d6b3b40ef_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_605d6b3b40ef_8.action = .yes ∧ qualification check_605d6b3b40ef_8 e = .yes :=
  review_iff check_605d6b3b40ef_8 e
example : tests check_605d6b3b40ef_8 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文节选
第二十八条（节选）　学校不得违反国家规定收取费用,不得向学生推销或者变相推销商品、服务,不得组织学生参加商业性演出、庆典等活动,不得强制或者变相强制学生参加商业保险。
局部禁止事项与适用对象
-/
def check_605d6b3b40ef_28 : Rule :=
  ⟨"本条适用范围与共同条件", "学校", "", "违反国家规定收取费用", .ban⟩
theorem rule_605d6b3b40ef_28 (e : Evidence) :
    review check_605d6b3b40ef_28 e = outcome check_605d6b3b40ef_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_605d6b3b40ef_28.context = .yes ∧ e.party check_605d6b3b40ef_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_605d6b3b40ef_28.action = .yes ∧ qualification check_605d6b3b40ef_28 e = .yes :=
  review_iff check_605d6b3b40ef_28 e
example : tests check_605d6b3b40ef_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第二十二条（节选）　县级以上渔业行政主管部门应对其管理的渔业水域统一规划，采取措施，增殖渔业资源，并向受益的单位和个人依法征收渔业资源增殖保护费。
局部规范明示行为与前置范围
-/
def check_9fa4ccb2e777_22 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上渔业行政主管部门", "", "对其管理的渔业水域统一规划，采取措施，增殖渔业资源，并向受益的单位和个人依法征收渔业资源增殖保护费", .duty⟩
theorem rule_9fa4ccb2e777_22 (e : Evidence) :
    review check_9fa4ccb2e777_22 e = outcome check_9fa4ccb2e777_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fa4ccb2e777_22.context = .yes ∧ e.party check_9fa4ccb2e777_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fa4ccb2e777_22.action = .yes ∧ qualification check_9fa4ccb2e777_22 e = .yes :=
  review_iff check_9fa4ccb2e777_22 e
example : tests check_9fa4ccb2e777_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省企业技术创新条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823f8fe6624
原文节选
第十九条（节选）　对产业发展有重大促进作用、有重大公共利益、政府资助资金投入较大的技术创新项目，省人民政府企业技术创新主管部门应采用招标方式确定项目承担单位。
局部规范明示行为与前置范围
-/
def check_6672fb9fa0a5_19 : Rule :=
  ⟨"对产业发展有重大促进作用、有重大公共利益、政府资助资金投入较大的技术创新项目", "省人民政府企业技术创新主管部门", "", "采用招标方式确定项目承担单位", .duty⟩
theorem rule_6672fb9fa0a5_19 (e : Evidence) :
    review check_6672fb9fa0a5_19 e = outcome check_6672fb9fa0a5_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_6672fb9fa0a5_19.context = .yes ∧ e.party check_6672fb9fa0a5_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6672fb9fa0a5_19.action = .yes ∧ qualification check_6672fb9fa0a5_19 e = .yes :=
  review_iff check_6672fb9fa0a5_19 e
example : tests check_6672fb9fa0a5_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第二十一条（节选）　各级人民政府应依法做好天然林火灾的预防、扑救工作。
局部规范明示行为与前置范围
-/
def check_0b15e21c1158_21 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "依法", "做好天然林火灾的预防、扑救工作", .duty⟩
theorem rule_0b15e21c1158_21 (e : Evidence) :
    review check_0b15e21c1158_21 e = outcome check_0b15e21c1158_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b15e21c1158_21.context = .yes ∧ e.party check_0b15e21c1158_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b15e21c1158_21.action = .yes ∧ qualification check_0b15e21c1158_21 e = .yes :=
  review_iff check_0b15e21c1158_21 e
example : tests check_0b15e21c1158_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第二十二条（节选）　上级人民政府应对下级人民政府天然林保护规划实施情况进行监督检查。
局部规范明示行为与前置范围
-/
def check_0b15e21c1158_22 : Rule :=
  ⟨"本条适用范围与共同条件", "上级人民政府", "", "对下级人民政府天然林保护规划实施情况进行监督检查", .duty⟩
theorem rule_0b15e21c1158_22 (e : Evidence) :
    review check_0b15e21c1158_22 e = outcome check_0b15e21c1158_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b15e21c1158_22.context = .yes ∧ e.party check_0b15e21c1158_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b15e21c1158_22.action = .yes ∧ qualification check_0b15e21c1158_22 e = .yes :=
  review_iff check_0b15e21c1158_22 e
example : tests check_0b15e21c1158_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第二十四条（节选）　县级以上林业主管部门应对天然林资源进行监测，并将监测结果报同级人民政府和上级林业主管部门。
局部规范明示行为与前置范围
-/
def check_0b15e21c1158_24 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上林业主管部门", "", "对天然林资源进行监测", .duty⟩
theorem rule_0b15e21c1158_24 (e : Evidence) :
    review check_0b15e21c1158_24 e = outcome check_0b15e21c1158_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b15e21c1158_24.context = .yes ∧ e.party check_0b15e21c1158_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b15e21c1158_24.action = .yes ∧ qualification check_0b15e21c1158_24 e = .yes :=
  review_iff check_0b15e21c1158_24 e
example : tests check_0b15e21c1158_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第三十二条（节选）　在四川省行政区域内举办广播电视节目集中交流、交易活动，应当经具有相应审批权限的广播电视行政部门批准，并由指定的单位承办。
局部规范明示行为与前置范围
-/
def check_e334d9eded5e_32 : Rule :=
  ⟨"在四川省行政区域内举办广播电视节目集中交流、交易活动，", "本分句依上下文确定的适用主体", "", "经具有相应审批权限的广播电视行政部门批准", .duty⟩
theorem rule_e334d9eded5e_32 (e : Evidence) :
    review check_e334d9eded5e_32 e = outcome check_e334d9eded5e_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_e334d9eded5e_32.context = .yes ∧ e.party check_e334d9eded5e_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e334d9eded5e_32.action = .yes ∧ qualification check_e334d9eded5e_32 e = .yes :=
  review_iff check_e334d9eded5e_32 e
example : tests check_e334d9eded5e_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第二十九条（节选）　必要时可以复检。
局部规范选项与范围
-/
def check_e3255757ff90_29 : Rule :=
  ⟨"必要时", "本分句依上下文确定的适用主体", "", "复检", .choice⟩
theorem rule_e3255757ff90_29 (e : Evidence) :
    review check_e3255757ff90_29 e = outcome check_e3255757ff90_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3255757ff90_29.context = .yes ∧ e.party check_e3255757ff90_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3255757ff90_29.action = .yes ∧ qualification check_e3255757ff90_29 e = .yes :=
  review_iff check_e3255757ff90_29 e
example : tests check_e3255757ff90_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
