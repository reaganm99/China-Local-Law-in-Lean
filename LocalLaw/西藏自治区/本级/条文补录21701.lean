import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第三条（节选）　未成年人依法平等享有各项权利，任何组织和个人不得侵犯。
局部禁止事项与适用对象
-/
def check_4bf38e4a815f_3 : Rule :=
  ⟨"未成年人依法平等享有各项权利", "任何组织和个人", "", "侵犯", .ban⟩
theorem rule_4bf38e4a815f_3 (e : Evidence) :
    review check_4bf38e4a815f_3 e = outcome check_4bf38e4a815f_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_4bf38e4a815f_3.context = .yes ∧ e.party check_4bf38e4a815f_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4bf38e4a815f_3.action = .yes ∧ qualification check_4bf38e4a815f_3 e = .yes :=
  review_iff check_4bf38e4a815f_3 e
example : tests check_4bf38e4a815f_3 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第三十四条（节选）　更新草原、建立人工草地，应按照自治区有关部门制定的人工草地区划，经充分论证后进行。
局部规范明示行为与前置范围
-/
def check_8d22e6f31869_34 : Rule :=
  ⟨"更新草原、建立人工草地，", "本分句依上下文确定的适用主体", "", "按照自治区有关部门制定的人工草地区划，经充分论证后进行", .duty⟩
theorem rule_8d22e6f31869_34 (e : Evidence) :
    review check_8d22e6f31869_34 e = outcome check_8d22e6f31869_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d22e6f31869_34.context = .yes ∧ e.party check_8d22e6f31869_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d22e6f31869_34.action = .yes ∧ qualification check_8d22e6f31869_34 e = .yes :=
  review_iff check_8d22e6f31869_34 e
example : tests check_8d22e6f31869_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
