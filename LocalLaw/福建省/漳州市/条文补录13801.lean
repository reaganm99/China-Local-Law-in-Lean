import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《“漳州110”发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a060495179f4
原文节选
第七条（节选）　公民、法人和其他组织有权对歪曲、丑化、亵渎“漳州110”形象的行为进行劝阻和举报。
适用语境与行使权利
-/
def check_9710be20c4a0_7 : Rule :=
  ⟨"公民、法人和其他组织", "公民、法人和其他组织", "", "对歪曲、丑化、亵渎“漳州110”形象的行为进行劝阻和举报", .right⟩
theorem rule_9710be20c4a0_7 (e : Evidence) :
    review check_9710be20c4a0_7 e = outcome check_9710be20c4a0_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_9710be20c4a0_7.context = .yes ∧ e.party check_9710be20c4a0_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9710be20c4a0_7.action = .yes ∧ qualification check_9710be20c4a0_7 e = .yes :=
  review_iff check_9710be20c4a0_7 e
example : tests check_9710be20c4a0_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第六十条（节选）　市监察委员会、市中级人民法院、市人民检察院、县（区）人民代表大会常务委员会认为规章存在第五十九条所列情形之一的，可以向市人民代表大会常务委员会书面提出审查的要求。
适用语境与选择办理
-/
def check_a97c2fdcdf8b_60 : Rule :=
  ⟨"市监察委员会、市中级人民法院、市人民检察院、县（区）人民代表大会常务委员会认为规章存在第五十九条所列情形之一的", "市监察委员会、市中级人民法院、市人民检察院、县（区）人民代表大会常务委员会认为规章存在第五十九条所列情形之一的", "", "向市人民代表大会常务委员会书面提出审查的要求", .choice⟩
theorem rule_a97c2fdcdf8b_60 (e : Evidence) :
    review check_a97c2fdcdf8b_60 e = outcome check_a97c2fdcdf8b_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_a97c2fdcdf8b_60.context = .yes ∧ e.party check_a97c2fdcdf8b_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a97c2fdcdf8b_60.action = .yes ∧ qualification check_a97c2fdcdf8b_60 e = .yes :=
  review_iff check_a97c2fdcdf8b_60 e
example : tests check_a97c2fdcdf8b_60 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《漳州市城市公共停车管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5910835306f
原文节选
第十二条（节选）　待建土地、空闲厂区、未移交道路等场所闲置的，可以由市、县（市、区）人民政府负责组织协调，作为临时停车使用。
适用语境与选择办理
-/
def check_9d8a6119fcd8_12 : Rule :=
  ⟨"待建土地、空闲厂区、未移交道路等场所闲置的", "待建土地、空闲厂区、未移交道路等场所闲置的", "", "由市、县（市、区）人民政府负责组织协调，作为临时停车使用", .choice⟩
theorem rule_9d8a6119fcd8_12 (e : Evidence) :
    review check_9d8a6119fcd8_12 e = outcome check_9d8a6119fcd8_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d8a6119fcd8_12.context = .yes ∧ e.party check_9d8a6119fcd8_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d8a6119fcd8_12.action = .yes ∧ qualification check_9d8a6119fcd8_12 e = .yes :=
  review_iff check_9d8a6119fcd8_12 e
example : tests check_9d8a6119fcd8_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《漳州市城市公共停车管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5910835306f
原文节选
第十五条（节选）　共享机动车运营企业应当做好共享机动车停放秩序的管理。
适用语境与履行义务
-/
def check_9d8a6119fcd8_15 : Rule :=
  ⟨"共享机动车运营企业", "共享机动车运营企业", "", "做好共享机动车停放秩序的管理", .duty⟩
theorem rule_9d8a6119fcd8_15 (e : Evidence) :
    review check_9d8a6119fcd8_15 e = outcome check_9d8a6119fcd8_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d8a6119fcd8_15.context = .yes ∧ e.party check_9d8a6119fcd8_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d8a6119fcd8_15.action = .yes ∧ qualification check_9d8a6119fcd8_15 e = .yes :=
  review_iff check_9d8a6119fcd8_15 e
example : tests check_9d8a6119fcd8_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文节选
第二十三条（节选）　生态环境主管部门应当会同交通运输、住房和城乡建设、农业农村、水利、城市管理等有关部门，加大对在用非道路移动机械超标排放的联合执法力度。
适用语境与履行义务
-/
def check_63f46cd41419_23 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "", "会同交通运输、住房和城乡建设、农业农村、水利、城市管理等有关部门，加大对在用非道路移动机械超标排放的联合执法力度", .duty⟩
theorem rule_63f46cd41419_23 (e : Evidence) :
    review check_63f46cd41419_23 e = outcome check_63f46cd41419_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_63f46cd41419_23.context = .yes ∧ e.party check_63f46cd41419_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63f46cd41419_23.action = .yes ∧ qualification check_63f46cd41419_23 e = .yes :=
  review_iff check_63f46cd41419_23 e
example : tests check_63f46cd41419_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
