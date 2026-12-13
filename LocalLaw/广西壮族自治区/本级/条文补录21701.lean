import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第四十五条（节选）　代表建议、批评和意见的办理情况报告，应当公开。
局部规范明示行为与前置范围
-/
def check_0dc394c97bb9_45 : Rule :=
  ⟨"代表建议、批评和意见的办理情况报告，", "本分句依上下文确定的适用主体", "", "公开", .duty⟩
theorem rule_0dc394c97bb9_45 (e : Evidence) :
    review check_0dc394c97bb9_45 e = outcome check_0dc394c97bb9_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_0dc394c97bb9_45.context = .yes ∧ e.party check_0dc394c97bb9_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0dc394c97bb9_45.action = .yes ∧ qualification check_0dc394c97bb9_45 e = .yes :=
  review_iff check_0dc394c97bb9_45 e
example : tests check_0dc394c97bb9_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第六条（节选）　村（居）民委员会应当做好农村供水用水有关协调工作,可以通过组织成立农民用水合作组织或者其他方式负责农村小型集中供水工程运行管护。
局部规范明示行为与前置范围
-/
def check_a762b80d8c52_6 : Rule :=
  ⟨"本条适用范围与共同条件", "村（居）民委员会", "", "做好农村供水用水有关协调工作", .duty⟩
theorem rule_a762b80d8c52_6 (e : Evidence) :
    review check_a762b80d8c52_6 e = outcome check_a762b80d8c52_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_a762b80d8c52_6.context = .yes ∧ e.party check_a762b80d8c52_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a762b80d8c52_6.action = .yes ∧ qualification check_a762b80d8c52_6 e = .yes :=
  review_iff check_a762b80d8c52_6 e
example : tests check_a762b80d8c52_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第四十二条（节选）　在本条例第三十七条规定的植被保护的重点区域内养殖山羊应当圈养，禁止放养，防止破坏植被。
局部规范明示行为与前置范围
-/
def check_43f787d9297f_42 : Rule :=
  ⟨"在本条例第三十七条规定的植被保护的重点区域内养殖山羊", "本分句依上下文确定的适用主体", "", "圈养", .duty⟩
theorem rule_43f787d9297f_42 (e : Evidence) :
    review check_43f787d9297f_42 e = outcome check_43f787d9297f_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_43f787d9297f_42.context = .yes ∧ e.party check_43f787d9297f_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43f787d9297f_42.action = .yes ∧ qualification check_43f787d9297f_42 e = .yes :=
  review_iff check_43f787d9297f_42 e
example : tests check_43f787d9297f_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
