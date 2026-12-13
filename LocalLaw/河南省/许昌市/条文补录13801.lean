import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《许昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6891105646
原文节选
第十条（节选）　市、县（市、区）人民政府有关部门、街道办事处和乡镇人民政府、居（村）民委员会、相关行业协会、建筑及装饰装修企业、新闻媒体等应当加强建筑垃圾分类处理、源头减量、综合利用方面的宣传教育和科学普及，增强公众建筑垃圾分类、回收利用、保护环境的意识。
适用语境与履行义务
-/
def check_8a509f1694d2_10 : Rule :=
  ⟨"市、县（市、区）人民政府有关部门、街道办事处和乡镇人民政府、居（村）民委员会、相关行业协会、建筑及装饰装修企业、新闻媒体等", "市、县（市、区）人民政府有关部门、街道办事处和乡镇人民政府、居（村）民委员会、相关行业协会、建筑及装饰装修企业、新闻媒体等", "", "加强建筑垃圾分类处理、源头减量、综合利用方面的宣传教育和科学普及，增强公众建筑垃圾分类、回收利用、保护环境的意识", .duty⟩
theorem rule_8a509f1694d2_10 (e : Evidence) :
    review check_8a509f1694d2_10 e = outcome check_8a509f1694d2_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_8a509f1694d2_10.context = .yes ∧ e.party check_8a509f1694d2_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8a509f1694d2_10.action = .yes ∧ qualification check_8a509f1694d2_10 e = .yes :=
  review_iff check_8a509f1694d2_10 e
example : tests check_8a509f1694d2_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《许昌市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42
原文节选
第四条（节选）　政务服务工作应当坚持人民至上、用心服务的理念，遵循依法规范、公开公正、便民高效、安全共享、廉洁诚信的原则，培育“赢商莲城、许君以昌”的营商环境品牌，营造文明热情、真诚友善、和谐包容的政务服务环境。
适用语境与履行义务
-/
def check_c8ebe208d210_4 : Rule :=
  ⟨"政务服务工作", "政务服务工作", "", "坚持人民至上、用心服务的理念，遵循依法规范、公开公正、便民高效、安全共享、廉洁诚信的原则，培育“赢商莲城、许君以昌”的营商环境品牌，营造文明热情、真诚友善、和谐包容的政务服务环境", .duty⟩
theorem rule_c8ebe208d210_4 (e : Evidence) :
    review check_c8ebe208d210_4 e = outcome check_c8ebe208d210_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8ebe208d210_4.context = .yes ∧ e.party check_c8ebe208d210_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8ebe208d210_4.action = .yes ∧ qualification check_c8ebe208d210_4 e = .yes :=
  review_iff check_c8ebe208d210_4 e
example : tests check_c8ebe208d210_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
