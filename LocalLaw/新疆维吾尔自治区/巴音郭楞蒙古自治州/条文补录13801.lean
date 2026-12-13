import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第三条（节选）　自治州立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，完整准确全面贯彻新时代党的治疆方略，聚焦社会稳定和长治久安总目标，为推进中国式现代化巴州实践提供法治保障。
适用语境与履行义务
-/
def check_995ca5643240_3 : Rule :=
  ⟨"自治州立法", "自治州立法", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，完整准确全面贯彻新时代党的治疆方略，聚焦社会稳定和长治久安总目标，为推进中国式现代化巴州实践提供法治保障", .duty⟩
theorem rule_995ca5643240_3 (e : Evidence) :
    review check_995ca5643240_3 e = outcome check_995ca5643240_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_995ca5643240_3.context = .yes ∧ e.party check_995ca5643240_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_995ca5643240_3.action = .yes ∧ qualification check_995ca5643240_3 e = .yes :=
  review_iff check_995ca5643240_3 e
example : tests check_995ca5643240_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州塔里木胡杨国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f221a975f0246
原文节选
第七条（节选）　保护区管理机构按照规划，在核心区、缓冲区、实验区设立标牌，予以公告，任何单位和个人不得移动或毁坏。
适用语境与禁止行为
-/
def check_587681fe5ce2_7 : Rule :=
  ⟨"保护区管理机构按照规划，在核心区、缓冲区、实验区设立标牌，予以公告", "任何单位和个人", "", "移动或毁坏", .ban⟩
theorem rule_587681fe5ce2_7 (e : Evidence) :
    review check_587681fe5ce2_7 e = outcome check_587681fe5ce2_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_587681fe5ce2_7.context = .yes ∧ e.party check_587681fe5ce2_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_587681fe5ce2_7.action = .yes ∧ qualification check_587681fe5ce2_7 e = .yes :=
  review_iff check_587681fe5ce2_7 e
example : tests check_587681fe5ce2_7 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
