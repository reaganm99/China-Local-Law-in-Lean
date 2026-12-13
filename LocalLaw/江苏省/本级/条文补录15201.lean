import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第四十四条（节选）　宅基地使用权及房屋所有权登记应当平等保护妇女、老年人、未成年人、残疾人以及少数民族的合法权益。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_4b6702646b86_44 : Rule :=
  ⟨"宅基地使用权及房屋所有权登记", "宅基地使用权及房屋所有权登记", "", "平等保护妇女、老年人、未成年人、残疾人以及少数民族的合法权益", .duty⟩
theorem rule_4b6702646b86_44 (e : Evidence) :
    review check_4b6702646b86_44 e = outcome check_4b6702646b86_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_44.context = .yes ∧ e.party check_4b6702646b86_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_44.action = .yes ∧ qualification check_4b6702646b86_44 e = .yes :=
  review_iff check_4b6702646b86_44 e
example : tests check_4b6702646b86_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第五十四条（节选）　因承包经营的土地灭失、被依法转为建设用地、承包经营权人丧失承包资格或者放弃承包经营权等情形申请土地承包经营权注销登记的，承包方应当提供不动产权属证书和相关材料。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_4b6702646b86_54 : Rule :=
  ⟨"因承包经营的土地灭失、被依法转为建设用地、承包经营权人丧失承包资格或者放弃承包经营权等情形申请土地承包经营权注销登记的", "承包方", "", "提供不动产权属证书和相关材料", .duty⟩
theorem rule_4b6702646b86_54 (e : Evidence) :
    review check_4b6702646b86_54 e = outcome check_4b6702646b86_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_54.context = .yes ∧ e.party check_4b6702646b86_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_54.action = .yes ∧ qualification check_4b6702646b86_54 e = .yes :=
  review_iff check_4b6702646b86_54 e
example : tests check_4b6702646b86_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第六十三条（节选）　因围垦、填海项目导致海域灭失的，申请人应当在围垦、填海项目竣工之日起三个月内，依法申请国有土地使用权登记，并办理海域使用权注销登记。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_4b6702646b86_63 : Rule :=
  ⟨"因围垦、填海项目导致海域灭失的", "申请人", "", "在围垦、填海项目竣工之日起三个月内，依法申请国有土地使用权登记，并办理海域使用权注销登记", .duty⟩
theorem rule_4b6702646b86_63 (e : Evidence) :
    review check_4b6702646b86_63 e = outcome check_4b6702646b86_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_63.context = .yes ∧ e.party check_4b6702646b86_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_63.action = .yes ∧ qualification check_4b6702646b86_63 e = .yes :=
  review_iff check_4b6702646b86_63 e
example : tests check_4b6702646b86_63 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
