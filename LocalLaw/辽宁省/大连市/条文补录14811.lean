import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文节选
第七条（节选）　国家机关、人民团体、企事业单位、基层群众性自治组织和其他社会组织，应当支持和宣传殡葬改革，普及殡葬法律法规，传递文明殡葬理念。
适用语境与履行义务
-/
def check_e2dbbb55ca39_7 : Rule :=
  ⟨"国家机关、人民团体、企事业单位、基层群众性自治组织和其他社会组织", "国家机关、人民团体、企事业单位、基层群众性自治组织和其他社会组织", "", "支持和宣传殡葬改革，普及殡葬法律法规，传递文明殡葬理念", .duty⟩
theorem rule_e2dbbb55ca39_7 (e : Evidence) :
    review check_e2dbbb55ca39_7 e = outcome check_e2dbbb55ca39_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2dbbb55ca39_7.context = .yes ∧ e.party check_e2dbbb55ca39_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2dbbb55ca39_7.action = .yes ∧ qualification check_e2dbbb55ca39_7 e = .yes :=
  review_iff check_e2dbbb55ca39_7 e
example : tests check_e2dbbb55ca39_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第三十六条（节选）　收集容器的颜色、图文标识应当统一规范、清晰醒目、易于辨识。
适用语境与履行义务
-/
def check_4f9a76a581cd_36 : Rule :=
  ⟨"收集容器的颜色、图文标识", "收集容器的颜色、图文标识", "", "统一规范、清晰醒目、易于辨识", .duty⟩
theorem rule_4f9a76a581cd_36 (e : Evidence) :
    review check_4f9a76a581cd_36 e = outcome check_4f9a76a581cd_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f9a76a581cd_36.context = .yes ∧ e.party check_4f9a76a581cd_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f9a76a581cd_36.action = .yes ∧ qualification check_4f9a76a581cd_36 e = .yes :=
  review_iff check_4f9a76a581cd_36 e
example : tests check_4f9a76a581cd_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市经营主体服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943f6ebda35ef0
原文节选
第二十七条（节选）　市、区（市）县人民政府及其有关部门制定与经营主体生产经营活动密切相关的政策措施时，应当充分听取经营主体和行业协会、商会意见。
适用语境与履行义务
-/
def check_7ac28435bc4a_27 : Rule :=
  ⟨"市、区（市）县人民政府及其有关部门制定与经营主体生产经营活动密切相关的政策措施时", "市、区（市）县人民政府及其有关部门制定与经营主体生产经营活动密切相关的政策措施时", "", "充分听取经营主体和行业协会、商会意见", .duty⟩
theorem rule_7ac28435bc4a_27 (e : Evidence) :
    review check_7ac28435bc4a_27 e = outcome check_7ac28435bc4a_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_7ac28435bc4a_27.context = .yes ∧ e.party check_7ac28435bc4a_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7ac28435bc4a_27.action = .yes ∧ qualification check_7ac28435bc4a_27 e = .yes :=
  review_iff check_7ac28435bc4a_27 e
example : tests check_7ac28435bc4a_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
