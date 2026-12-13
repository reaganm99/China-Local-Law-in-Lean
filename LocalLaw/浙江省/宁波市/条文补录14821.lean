import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁波市台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173137d4e792ae4
原文节选
第三条（节选）　台湾同胞投资者必须遵守法律、法规和本条例。
适用语境与履行义务
-/
def check_3009c9eba3c9_3 : Rule :=
  ⟨"台湾同胞投资者", "台湾同胞投资者", "", "遵守法律、法规和本条例", .duty⟩
theorem rule_3009c9eba3c9_3 (e : Evidence) :
    review check_3009c9eba3c9_3 e = outcome check_3009c9eba3c9_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_3009c9eba3c9_3.context = .yes ∧ e.party check_3009c9eba3c9_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3009c9eba3c9_3.action = .yes ∧ qualification check_3009c9eba3c9_3 e = .yes :=
  review_iff check_3009c9eba3c9_3 e
example : tests check_3009c9eba3c9_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173137d4e792ae4
原文节选
第九条（节选）　台湾同胞投资者可以按照规定在宁波市举办的各种展览中设立台湾产品展位，或在宁波市举办台湾产品展览、展销活动。
适用语境与选择办理
-/
def check_3009c9eba3c9_9 : Rule :=
  ⟨"台湾同胞投资者", "台湾同胞投资者", "", "按照规定在宁波市举办的各种展览中设立台湾产品展位，或在宁波市举办台湾产品展览、展销活动", .choice⟩
theorem rule_3009c9eba3c9_9 (e : Evidence) :
    review check_3009c9eba3c9_9 e = outcome check_3009c9eba3c9_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_3009c9eba3c9_9.context = .yes ∧ e.party check_3009c9eba3c9_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3009c9eba3c9_9.action = .yes ∧ qualification check_3009c9eba3c9_9 e = .yes :=
  review_iff check_3009c9eba3c9_9 e
example : tests check_3009c9eba3c9_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁波市台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173137d4e792ae4
原文节选
第十六条（节选）　台湾同胞投资企业依照法律、法规和企业章程的规定进行经营管理，其依法享有的经营管理自主权，任何单位和个人不得干涉。
适用语境与禁止行为
-/
def check_3009c9eba3c9_16 : Rule :=
  ⟨"台湾同胞投资企业依照法律、法规和企业章程的规定进行经营管理，其依法享有的经营管理自主权", "任何单位和个人", "", "干涉", .ban⟩
theorem rule_3009c9eba3c9_16 (e : Evidence) :
    review check_3009c9eba3c9_16 e = outcome check_3009c9eba3c9_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_3009c9eba3c9_16.context = .yes ∧ e.party check_3009c9eba3c9_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3009c9eba3c9_16.action = .yes ∧ qualification check_3009c9eba3c9_16 e = .yes :=
  review_iff check_3009c9eba3c9_16 e
example : tests check_3009c9eba3c9_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁波市台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173137d4e792ae4
原文节选
第二十一条（节选）　台湾同胞投资者投资能源、交通等基础设施建设项目的，可以按照规定取得该项目的经营特许权或与该项目相配套的、补偿性的项目经营权。
适用语境与选择办理
-/
def check_3009c9eba3c9_21 : Rule :=
  ⟨"台湾同胞投资者投资能源、交通等基础设施建设项目的", "台湾同胞投资者投资能源、交通等基础设施建设项目的", "", "按照规定取得该项目的经营特许权或与该项目相配套的、补偿性的项目经营权", .choice⟩
theorem rule_3009c9eba3c9_21 (e : Evidence) :
    review check_3009c9eba3c9_21 e = outcome check_3009c9eba3c9_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_3009c9eba3c9_21.context = .yes ∧ e.party check_3009c9eba3c9_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3009c9eba3c9_21.action = .yes ∧ qualification check_3009c9eba3c9_21 e = .yes :=
  review_iff check_3009c9eba3c9_21 e
example : tests check_3009c9eba3c9_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第三十八条（节选）　非住宅用房的装修费用应当予以补偿。
适用语境与履行义务
-/
def check_1c9aab94460e_38 : Rule :=
  ⟨"非住宅用房的装修费用", "非住宅用房的装修费用", "", "予以补偿", .duty⟩
theorem rule_1c9aab94460e_38 (e : Evidence) :
    review check_1c9aab94460e_38 e = outcome check_1c9aab94460e_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c9aab94460e_38.context = .yes ∧ e.party check_1c9aab94460e_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c9aab94460e_38.action = .yes ∧ qualification check_1c9aab94460e_38 e = .yes :=
  review_iff check_1c9aab94460e_38 e
example : tests check_1c9aab94460e_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1e327f3224fe
原文节选
第二十七条（节选）　市和有关区县（市）人民政府及其相关部门，应当加强对大运河遗产以及具有历史文化价值的有关水利工程遗存和设施的保护，依法确定不可移动文物和可移动文物，建立相关档案，定期开展监测、巡查，并对涉及河道的非物质文化遗产进行挖掘、整理、传承、宣传，保护和弘扬河道历史文化。
适用语境与履行义务
-/
def check_4b613b7f200e_27 : Rule :=
  ⟨"市和有关区县（市）人民政府及其相关部门", "市和有关区县（市）人民政府及其相关部门", "", "加强对大运河遗产以及具有历史文化价值的有关水利工程遗存和设施的保护，依法确定不可移动文物和可移动文物，建立相关档案，定期开展监测、巡查，并对涉及河道的非物质文化遗产进行挖掘、整理、传承、宣传，保护和弘扬河道历史文化", .duty⟩
theorem rule_4b613b7f200e_27 (e : Evidence) :
    review check_4b613b7f200e_27 e = outcome check_4b613b7f200e_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b613b7f200e_27.context = .yes ∧ e.party check_4b613b7f200e_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b613b7f200e_27.action = .yes ∧ qualification check_4b613b7f200e_27 e = .yes :=
  review_iff check_4b613b7f200e_27 e
example : tests check_4b613b7f200e_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
