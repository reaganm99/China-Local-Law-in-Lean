import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第四十三条（节选）　自然保护区的林木，禁止采伐。
局部禁止事项与适用对象
-/
def check_3dc273cf44ae_43 : Rule :=
  ⟨"自然保护区的林木，", "本分句依上下文确定的适用主体", "", "采伐", .ban⟩
theorem rule_3dc273cf44ae_43 (e : Evidence) :
    review check_3dc273cf44ae_43 e = outcome check_3dc273cf44ae_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_3dc273cf44ae_43.context = .yes ∧ e.party check_3dc273cf44ae_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3dc273cf44ae_43.action = .yes ∧ qualification check_3dc273cf44ae_43 e = .yes :=
  review_iff check_3dc273cf44ae_43 e
example : tests check_3dc273cf44ae_43 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4e77113ed
原文节选
第六条（节选）　航道部门进行与水利水电有关的航道工程设计时，应征求水利电力部门的意见；
局部规范明示行为与前置范围
-/
def check_07285a1726b2_6 : Rule :=
  ⟨"航道部门进行与水利水电有关的航道工程设计时，", "本分句依上下文确定的适用主体", "", "征求水利电力部门的意见", .duty⟩
theorem rule_07285a1726b2_6 (e : Evidence) :
    review check_07285a1726b2_6 e = outcome check_07285a1726b2_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_07285a1726b2_6.context = .yes ∧ e.party check_07285a1726b2_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07285a1726b2_6.action = .yes ∧ qualification check_07285a1726b2_6 e = .yes :=
  review_iff check_07285a1726b2_6 e
example : tests check_07285a1726b2_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第三十一条（节选）　计算机信息系统安全等级测评机构等安全服务机构和从事计算机信息系统安全保护工作的人员应当保守用户秘密,不得擅自向第三方泄露用户信息，不得非法占有、使用用户的信息资源。
局部规范明示行为与前置范围
-/
def check_ff0f08617738_31 : Rule :=
  ⟨"本条适用范围与共同条件", "计算机信息系统安全等级测评机构等安全服务机构和从事计算机信息系统安全保护工作的人员", "", "保守用户秘密", .duty⟩
theorem rule_ff0f08617738_31 (e : Evidence) :
    review check_ff0f08617738_31 e = outcome check_ff0f08617738_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff0f08617738_31.context = .yes ∧ e.party check_ff0f08617738_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff0f08617738_31.action = .yes ∧ qualification check_ff0f08617738_31 e = .yes :=
  review_iff check_ff0f08617738_31 e
example : tests check_ff0f08617738_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
