import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第三条（节选）　自治州立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，完整准确全面贯彻新时代党的治疆方略，聚焦社会稳定和长治久安总目标，结合自治州实际，依法行使地方立法权，为推动经济社会高质量发展提供法治保障。
适用语境与履行义务
-/
def check_5618bb46c001_3 : Rule :=
  ⟨"自治州立法", "自治州立法", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，完整准确全面贯彻新时代党的治疆方略，聚焦社会稳定和长治久安总目标，结合自治州实际，依法行使地方立法权，为推动经济社会高质量发展提供法治保障", .duty⟩
theorem rule_5618bb46c001_3 (e : Evidence) :
    review check_5618bb46c001_3 e = outcome check_5618bb46c001_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_5618bb46c001_3.context = .yes ∧ e.party check_5618bb46c001_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5618bb46c001_3.action = .yes ∧ qualification check_5618bb46c001_3 e = .yes :=
  review_iff check_5618bb46c001_3 e
example : tests check_5618bb46c001_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州全民参与公益活动条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9b0b4087bc5
原文节选
第二十五条（节选）　在不违反社会团体管理法律法规的前提下，民政部门可以放宽公益组织登记条件，简化手续。
适用语境与选择办理
-/
def check_503b1aa3c4d5_25 : Rule :=
  ⟨"在不违反社会团体管理法律法规的前提下", "民政部门", "", "放宽公益组织登记条件，简化手续", .choice⟩
theorem rule_503b1aa3c4d5_25 (e : Evidence) :
    review check_503b1aa3c4d5_25 e = outcome check_503b1aa3c4d5_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_503b1aa3c4d5_25.context = .yes ∧ e.party check_503b1aa3c4d5_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_503b1aa3c4d5_25.action = .yes ∧ qualification check_503b1aa3c4d5_25 e = .yes :=
  review_iff check_503b1aa3c4d5_25 e
example : tests check_503b1aa3c4d5_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
