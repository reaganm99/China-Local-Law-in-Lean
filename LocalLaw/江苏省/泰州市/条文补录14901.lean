import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文节选
第三十七条（节选）　卫生健康、体育主管部门应当推行体卫融合的疾病管理和健康服务模式，普及健康体检和体质监测相结合的检查方式，为公众提供运动处方和科学健身指导服务，发挥全民健身在体质增强、健康促进、慢性病预防和康复等方面的作用。
明示主体的整句履行义务
-/
def check_213cdfb1590b_37 : Rule :=
  ⟨"卫生健康、体育主管部门", "卫生健康、体育主管部门", "", "推行体卫融合的疾病管理和健康服务模式，普及健康体检和体质监测相结合的检查方式，为公众提供运动处方和科学健身指导服务，发挥全民健身在体质增强、健康促进、慢性病预防和康复等方面的作用", .duty⟩
theorem rule_213cdfb1590b_37 (e : Evidence) :
    review check_213cdfb1590b_37 e = outcome check_213cdfb1590b_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_213cdfb1590b_37.context = .yes ∧ e.party check_213cdfb1590b_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_213cdfb1590b_37.action = .yes ∧ qualification check_213cdfb1590b_37 e = .yes :=
  review_iff check_213cdfb1590b_37 e
example : tests check_213cdfb1590b_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第三十一条（节选）　市、县级市（区）人民政府应当综合考虑经济社会发展水平、资金筹集能力和保障需求等因素，组织推进长期护理保险工作，为符合条件的长期失能老年人的基本生活照料和与基本生活密切相关的医疗护理提供资金或者服务保障。
明示主体的整句履行义务
-/
def check_7ba8c41acfe3_31 : Rule :=
  ⟨"市、县级市（区）人民政府", "市、县级市（区）人民政府", "", "综合考虑经济社会发展水平、资金筹集能力和保障需求等因素，组织推进长期护理保险工作，为符合条件的长期失能老年人的基本生活照料和与基本生活密切相关的医疗护理提供资金或者服务保障", .duty⟩
theorem rule_7ba8c41acfe3_31 (e : Evidence) :
    review check_7ba8c41acfe3_31 e = outcome check_7ba8c41acfe3_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_7ba8c41acfe3_31.context = .yes ∧ e.party check_7ba8c41acfe3_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7ba8c41acfe3_31.action = .yes ∧ qualification check_7ba8c41acfe3_31 e = .yes :=
  review_iff check_7ba8c41acfe3_31 e
example : tests check_7ba8c41acfe3_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
