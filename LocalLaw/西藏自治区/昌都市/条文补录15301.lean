import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第十二条（节选）　市容环境卫生主管部门应当将划分和确定的责任区书面告知责任人。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aca150766727_12 : Rule :=
  ⟨"市容环境卫生主管部门", "市容环境卫生主管部门", "", "将划分和确定的责任区书面告知责任人", .duty⟩
theorem rule_aca150766727_12 (e : Evidence) :
    review check_aca150766727_12 e = outcome check_aca150766727_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_aca150766727_12.context = .yes ∧ e.party check_aca150766727_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aca150766727_12.action = .yes ∧ qualification check_aca150766727_12 e = .yes :=
  review_iff check_aca150766727_12 e
example : tests check_aca150766727_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第四十三条（节选）　市、县（区）人民政府应当建立由公安、工商、农牧、卫生、城管等行政部门组成的养犬管理协调工作机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aca150766727_43 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "建立由公安、工商、农牧、卫生、城管等行政部门组成的养犬管理协调工作机制", .duty⟩
theorem rule_aca150766727_43 (e : Evidence) :
    review check_aca150766727_43 e = outcome check_aca150766727_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_aca150766727_43.context = .yes ∧ e.party check_aca150766727_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aca150766727_43.action = .yes ∧ qualification check_aca150766727_43 e = .yes :=
  review_iff check_aca150766727_43 e
example : tests check_aca150766727_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌都市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f
原文节选
第二十条（节选）　在饮用水水源二级保护区内从事网箱养殖、旅游、餐饮、放养畜禽等活动的，应当按照规定采取措施，防止污染饮用水水体。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a12d7e6b2700_20 : Rule :=
  ⟨"在饮用水水源二级保护区内从事网箱养殖、旅游、餐饮、放养畜禽等活动的，", "本分句依上下文确定的适用主体", "", "按照规定采取措施，防止污染饮用水水体", .duty⟩
theorem rule_a12d7e6b2700_20 (e : Evidence) :
    review check_a12d7e6b2700_20 e = outcome check_a12d7e6b2700_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_a12d7e6b2700_20.context = .yes ∧ e.party check_a12d7e6b2700_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a12d7e6b2700_20.action = .yes ∧ qualification check_a12d7e6b2700_20 e = .yes :=
  review_iff check_a12d7e6b2700_20 e
example : tests check_a12d7e6b2700_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
