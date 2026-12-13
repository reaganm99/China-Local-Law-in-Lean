import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《三沙市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a
原文节选
第五条（节选）　市人民政府发展改革、自然资源、交通运输、应急执法、公安等部门应当按照职责分工，共同做好海洋环境保护工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_461eca087b79_5 : Rule :=
  ⟨"市人民政府发展改革、自然资源、交通运输、应急执法、公安等部门", "市人民政府发展改革、自然资源、交通运输、应急执法、公安等部门", "", "按照职责分工，共同做好海洋环境保护工作", .duty⟩
theorem rule_461eca087b79_5 (e : Evidence) :
    review check_461eca087b79_5 e = outcome check_461eca087b79_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_461eca087b79_5.context = .yes ∧ e.party check_461eca087b79_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_461eca087b79_5.action = .yes ∧ qualification check_461eca087b79_5 e = .yes :=
  review_iff check_461eca087b79_5 e
example : tests check_461eca087b79_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《三沙市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a
原文节选
第十一条（节选）　市人民政府海洋主管部门定期组织对本市管辖海域进行海洋生物资源调查，内容应当包括海洋初级生产力、海洋生物多样性、重要渔业资源等基本状况。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_461eca087b79_11 : Rule :=
  ⟨"市人民政府海洋主管部门定期组织对本市管辖海域进行海洋生物资源调查", "内容", "", "包括海洋初级生产力、海洋生物多样性、重要渔业资源等基本状况", .duty⟩
theorem rule_461eca087b79_11 (e : Evidence) :
    review check_461eca087b79_11 e = outcome check_461eca087b79_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_461eca087b79_11.context = .yes ∧ e.party check_461eca087b79_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_461eca087b79_11.action = .yes ∧ qualification check_461eca087b79_11 e = .yes :=
  review_iff check_461eca087b79_11 e
example : tests check_461eca087b79_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《三沙市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a
原文节选
第十三条（节选）　船舶发生事故造成或者可能造成海洋环境污染损害的，当事人应当立即采取措施减轻或者消除危害，及时向可能受到危害者通报，并向依照本规定行使海洋环境监督管理权的部门和机构报告，接受调查处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_461eca087b79_13 : Rule :=
  ⟨"船舶发生事故造成或者可能造成海洋环境污染损害的", "当事人", "立即", "采取措施减轻或者消除危害，及时向可能受到危害者通报，并向依照本规定行使海洋环境监督管理权的部门和机构报告，接受调查处理", .duty⟩
theorem rule_461eca087b79_13 (e : Evidence) :
    review check_461eca087b79_13 e = outcome check_461eca087b79_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_461eca087b79_13.context = .yes ∧ e.party check_461eca087b79_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_461eca087b79_13.action = .yes ∧ qualification check_461eca087b79_13 e = .yes :=
  review_iff check_461eca087b79_13 e
example : tests check_461eca087b79_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《三沙市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a
原文节选
第二十八条（节选）　引进海洋动植物物种，应当进行科学论证，避免对海洋生态系统造成危害。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_461eca087b79_28 : Rule :=
  ⟨"引进海洋动植物物种，", "本分句依上下文确定的适用主体", "", "进行科学论证，避免对海洋生态系统造成危害", .duty⟩
theorem rule_461eca087b79_28 (e : Evidence) :
    review check_461eca087b79_28 e = outcome check_461eca087b79_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_461eca087b79_28.context = .yes ∧ e.party check_461eca087b79_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_461eca087b79_28.action = .yes ∧ qualification check_461eca087b79_28 e = .yes :=
  review_iff check_461eca087b79_28 e
example : tests check_461eca087b79_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《三沙市西沙群岛爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d263fc73980
原文节选
第二十一条（节选）　养犬人应当经公安机关进行登记，取得养犬登记证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_42d0ff8b8187_21 : Rule :=
  ⟨"养犬人", "本分句依上下文确定的适用主体", "", "经公安机关进行登记，取得养犬登记证", .duty⟩
theorem rule_42d0ff8b8187_21 (e : Evidence) :
    review check_42d0ff8b8187_21 e = outcome check_42d0ff8b8187_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_42d0ff8b8187_21.context = .yes ∧ e.party check_42d0ff8b8187_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42d0ff8b8187_21.action = .yes ∧ qualification check_42d0ff8b8187_21 e = .yes :=
  review_iff check_42d0ff8b8187_21 e
example : tests check_42d0ff8b8187_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
