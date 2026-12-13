import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《福建省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878aa143642
原文节选
第十条（节选）　继续教育内容应具有针对性、实用性和先进性，应根据本单位长远规划和近期工作需要以及专业技术人员的知识结构、业务水平的实际情况确定。
局部规范明示行为与前置范围
-/
def check_60835743f05b_10 : Rule :=
  ⟨"继续教育内容应具有针对性、实用性和先进性，", "本分句依上下文确定的适用主体", "", "根据本单位长远规划和近期工作需要以及专业技术人员的知识结构、业务水平的实际情况确定", .duty⟩
theorem rule_60835743f05b_10 (e : Evidence) :
    review check_60835743f05b_10 e = outcome check_60835743f05b_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_60835743f05b_10.context = .yes ∧ e.party check_60835743f05b_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60835743f05b_10.action = .yes ∧ qualification check_60835743f05b_10 e = .yes :=
  review_iff check_60835743f05b_10 e
example : tests check_60835743f05b_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第三十二条（节选）　机动车不得违反道路交通安全法律、法规规定，在非机动车道或者人行道上行驶。
局部禁止事项与适用对象
-/
def check_cfc84faa2a5f_32 : Rule :=
  ⟨"机动车", "本分句依上下文确定的适用主体", "", "违反道路交通安全法律、法规规定，在非机动车道或者人行道上行驶", .ban⟩
theorem rule_cfc84faa2a5f_32 (e : Evidence) :
    review check_cfc84faa2a5f_32 e = outcome check_cfc84faa2a5f_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfc84faa2a5f_32.context = .yes ∧ e.party check_cfc84faa2a5f_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfc84faa2a5f_32.action = .yes ∧ qualification check_cfc84faa2a5f_32 e = .yes :=
  review_iff check_cfc84faa2a5f_32 e
example : tests check_cfc84faa2a5f_32 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福建省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427f6044548f
原文节选
第二十四条（节选）　接受专门教育、专门矫治教育、社区矫正以及决定不起诉、免予刑事处罚、刑满释放的未成年人，在复学、升学、就业等方面依法享有与其他未成年人同等权利，任何单位和个人不得歧视。
局部禁止事项与适用对象
-/
def check_9e5c80193a1b_24 : Rule :=
  ⟨"接受专门教育、专门矫治教育、社区矫正以及决定不起诉、免予刑事处罚、刑满释放的未成年人，在复学、升学、就业等方面依法享有与其他未成年人同等权利", "任何单位和个人", "", "歧视", .ban⟩
theorem rule_9e5c80193a1b_24 (e : Evidence) :
    review check_9e5c80193a1b_24 e = outcome check_9e5c80193a1b_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e5c80193a1b_24.context = .yes ∧ e.party check_9e5c80193a1b_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e5c80193a1b_24.action = .yes ∧ qualification check_9e5c80193a1b_24 e = .yes :=
  review_iff check_9e5c80193a1b_24 e
example : tests check_9e5c80193a1b_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
