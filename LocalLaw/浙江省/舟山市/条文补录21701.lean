import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第二十一条（节选）　单位和个人应当对网格化服务管理工作给予协助和配合,不得阻碍网格化服务管理人员依法履职。
局部规范明示行为与前置范围
-/
def check_17ccaf099dbb_21 : Rule :=
  ⟨"本条适用范围与共同条件", "单位和个人", "", "对网格化服务管理工作给予协助和配合", .duty⟩
theorem rule_17ccaf099dbb_21 (e : Evidence) :
    review check_17ccaf099dbb_21 e = outcome check_17ccaf099dbb_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_17ccaf099dbb_21.context = .yes ∧ e.party check_17ccaf099dbb_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17ccaf099dbb_21.action = .yes ∧ qualification check_17ccaf099dbb_21 e = .yes :=
  review_iff check_17ccaf099dbb_21 e
example : tests check_17ccaf099dbb_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第三十三条（节选）　网格化工作机构应当建立健全网格化服务管理信息安全保障体系,建立和实施信息使用管理分级准入授权制度,不得擅自移交数据资源实际控制权、管理权、使用权,保障数据及服务管理对象个人信息安全。
局部规范明示行为与前置范围
-/
def check_17ccaf099dbb_33 : Rule :=
  ⟨"本条适用范围与共同条件", "网格化工作机构", "", "建立健全网格化服务管理信息安全保障体系,建立和实施信息使用管理分级准入授权制度", .duty⟩
theorem rule_17ccaf099dbb_33 (e : Evidence) :
    review check_17ccaf099dbb_33 e = outcome check_17ccaf099dbb_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_17ccaf099dbb_33.context = .yes ∧ e.party check_17ccaf099dbb_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17ccaf099dbb_33.action = .yes ∧ qualification check_17ccaf099dbb_33 e = .yes :=
  review_iff check_17ccaf099dbb_33 e
example : tests check_17ccaf099dbb_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
