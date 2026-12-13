import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《衢州市南孔文化传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
原文节选
第四条（节选）　南孔文化的传承发展应当高举中国特色社会主义伟大旗帜，坚持中国共产党的领导，以社会主义核心价值观为引领，发展社会主义先进文化，铸牢中华民族共同体意识，传承中华优秀传统文化，围绕忠诚爱国、与时俱进、仁爱为本、经世致用、崇学尚礼、化礼成俗等内容，守正创新、开放包容，促进南孔文化创造性转化、创新性发展。
适用语境与履行义务
-/
def check_a7216d840af1_4 : Rule :=
  ⟨"南孔文化的传承发展", "南孔文化的传承发展", "", "高举中国特色社会主义伟大旗帜，坚持中国共产党的领导，以社会主义核心价值观为引领，发展社会主义先进文化，铸牢中华民族共同体意识，传承中华优秀传统文化，围绕忠诚爱国、与时俱进、仁爱为本、经世致用、崇学尚礼、化礼成俗等内容，守正创新、开放包容，促进南孔文化创造性转化、创新性发展", .duty⟩
theorem rule_a7216d840af1_4 (e : Evidence) :
    review check_a7216d840af1_4 e = outcome check_a7216d840af1_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_a7216d840af1_4.context = .yes ∧ e.party check_a7216d840af1_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a7216d840af1_4.action = .yes ∧ qualification check_a7216d840af1_4 e = .yes :=
  review_iff check_a7216d840af1_4 e
example : tests check_a7216d840af1_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衢州市南孔文化传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
原文节选
第二十五条（节选）　9月28日举行祭孔大典（南孔祭典）的，应当坚持“当代人祭孔”，融合优秀传统文化与时代背景，合理确定参祭群体、祭祀形式，通过多种途径和方式扩大祭孔大典（南孔祭典）的影响。
适用语境与履行义务
-/
def check_a7216d840af1_25 : Rule :=
  ⟨"9月28日举行祭孔大典（南孔祭典）的", "9月28日举行祭孔大典（南孔祭典）的", "", "坚持“当代人祭孔”，融合优秀传统文化与时代背景，合理确定参祭群体、祭祀形式，通过多种途径和方式扩大祭孔大典（南孔祭典）的影响", .duty⟩
theorem rule_a7216d840af1_25 (e : Evidence) :
    review check_a7216d840af1_25 e = outcome check_a7216d840af1_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_a7216d840af1_25.context = .yes ∧ e.party check_a7216d840af1_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a7216d840af1_25.action = .yes ∧ qualification check_a7216d840af1_25 e = .yes :=
  review_iff check_a7216d840af1_25 e
example : tests check_a7216d840af1_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衢州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a828a5b2a9b
原文节选
第十条（节选）　市、县（市、区）有关部门、单位应当为网格工作事项的开展提供必要的教育培训、业务指导、工作条件、信息支持等帮助。
适用语境与履行义务
-/
def check_5846782de0c8_10 : Rule :=
  ⟨"市、县（市、区）有关部门、单位", "市、县（市、区）有关部门、单位", "", "为网格工作事项的开展提供必要的教育培训、业务指导、工作条件、信息支持等帮助", .duty⟩
theorem rule_5846782de0c8_10 (e : Evidence) :
    review check_5846782de0c8_10 e = outcome check_5846782de0c8_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_5846782de0c8_10.context = .yes ∧ e.party check_5846782de0c8_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5846782de0c8_10.action = .yes ∧ qualification check_5846782de0c8_10 e = .yes :=
  review_iff check_5846782de0c8_10 e
example : tests check_5846782de0c8_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文节选
第三十五条（节选）　护理照料时间应当通过用人单位与职工平等协商或者用人单位制定相关制度等形式予以确定。
适用语境与履行义务
-/
def check_e7d352b9b692_35 : Rule :=
  ⟨"护理照料时间", "护理照料时间", "", "通过用人单位与职工平等协商或者用人单位制定相关制度等形式予以确定", .duty⟩
theorem rule_e7d352b9b692_35 (e : Evidence) :
    review check_e7d352b9b692_35 e = outcome check_e7d352b9b692_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7d352b9b692_35.context = .yes ∧ e.party check_e7d352b9b692_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7d352b9b692_35.action = .yes ∧ qualification check_e7d352b9b692_35 e = .yes :=
  review_iff check_e7d352b9b692_35 e
example : tests check_e7d352b9b692_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衢州市市区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e
原文节选
第二十五条（节选）　电动自行车应当在指定停放场所有序停放。
适用语境与履行义务
-/
def check_1fa2ea23285b_25 : Rule :=
  ⟨"电动自行车", "电动自行车", "", "在指定停放场所有序停放", .duty⟩
theorem rule_1fa2ea23285b_25 (e : Evidence) :
    review check_1fa2ea23285b_25 e = outcome check_1fa2ea23285b_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_1fa2ea23285b_25.context = .yes ∧ e.party check_1fa2ea23285b_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1fa2ea23285b_25.action = .yes ∧ qualification check_1fa2ea23285b_25 e = .yes :=
  review_iff check_1fa2ea23285b_25 e
example : tests check_1fa2ea23285b_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衢州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e
原文节选
第十条（节选）　企业事业单位和群团组织应当落实矛盾纠纷预防和化解工作机制，开展内部矛盾纠纷风险排查，及时预防和化解内部矛盾纠纷。
适用语境与履行义务
-/
def check_f84fb5fab109_10 : Rule :=
  ⟨"企业事业单位和群团组织", "企业事业单位和群团组织", "", "落实矛盾纠纷预防和化解工作机制，开展内部矛盾纠纷风险排查，及时预防和化解内部矛盾纠纷", .duty⟩
theorem rule_f84fb5fab109_10 (e : Evidence) :
    review check_f84fb5fab109_10 e = outcome check_f84fb5fab109_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_f84fb5fab109_10.context = .yes ∧ e.party check_f84fb5fab109_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f84fb5fab109_10.action = .yes ∧ qualification check_f84fb5fab109_10 e = .yes :=
  review_iff check_f84fb5fab109_10 e
example : tests check_f84fb5fab109_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
