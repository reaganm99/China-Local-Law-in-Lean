import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第二十六条（节选）　出租汽车客运经营者应对车辆定期进行维护和检测，确保车辆技术等级达到二级（GB18344）以上。
局部规范明示行为与前置范围
-/
def check_4f130a964b2d_26 : Rule :=
  ⟨"本条适用范围与共同条件", "出租汽车客运经营者", "", "对车辆定期进行维护和检测，确保车辆技术等级达到二级（GB18344）以上", .duty⟩
theorem rule_4f130a964b2d_26 (e : Evidence) :
    review check_4f130a964b2d_26 e = outcome check_4f130a964b2d_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f130a964b2d_26.context = .yes ∧ e.party check_4f130a964b2d_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f130a964b2d_26.action = .yes ∧ qualification check_4f130a964b2d_26 e = .yes :=
  review_iff check_4f130a964b2d_26 e
example : tests check_4f130a964b2d_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第四十七条（节选）　被监督检查的单位和个人应接受依法实施的监督检查，如实提供有关资料或情况。
局部规范明示行为与前置范围
-/
def check_4f130a964b2d_47 : Rule :=
  ⟨"本条适用范围与共同条件", "被监督检查的单位和个人", "", "接受依法实施的监督检查", .duty⟩
theorem rule_4f130a964b2d_47 (e : Evidence) :
    review check_4f130a964b2d_47 e = outcome check_4f130a964b2d_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f130a964b2d_47.context = .yes ∧ e.party check_4f130a964b2d_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f130a964b2d_47.action = .yes ∧ qualification check_4f130a964b2d_47 e = .yes :=
  review_iff check_4f130a964b2d_47 e
example : tests check_4f130a964b2d_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第五十七条（节选）　报请批准的地方性法规，省人民代表大会常务委员会会议审议后退回要求修改的，应当由市人大法制委员会，根据省人民代表大会常务委员会提出的修改意见进行审议，由主任会议决定提请常务委员会会议审议或者由常务委员会授权主任会议审议通过后，再报请省人民代表大会常务委员会批准。
局部规范明示行为与前置范围
-/
def check_9c707c404940_57 : Rule :=
  ⟨"报请批准的地方性法规，省人民代表大会常务委员会会议审议后退回要求修改的，", "本分句依上下文确定的适用主体", "", "由市人大法制委员会，根据省人民代表大会常务委员会提出的修改意见进行审议", .duty⟩
theorem rule_9c707c404940_57 (e : Evidence) :
    review check_9c707c404940_57 e = outcome check_9c707c404940_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c707c404940_57.context = .yes ∧ e.party check_9c707c404940_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c707c404940_57.action = .yes ∧ qualification check_9c707c404940_57 e = .yes :=
  review_iff check_9c707c404940_57 e
example : tests check_9c707c404940_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
