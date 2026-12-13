import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第十一条（节选）　化州柚良种繁育基地应当制定和执行种苗生产技术规程，建立产品质量保证制度，对本基地种苗生产、初加工等各环节进行质量控制。
适用语境与履行义务
-/
def check_b07f33457eb2_11 : Rule :=
  ⟨"化州柚良种繁育基地", "化州柚良种繁育基地", "", "制定和执行种苗生产技术规程，建立产品质量保证制度，对本基地种苗生产、初加工等各环节进行质量控制", .duty⟩
theorem rule_b07f33457eb2_11 (e : Evidence) :
    review check_b07f33457eb2_11 e = outcome check_b07f33457eb2_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_b07f33457eb2_11.context = .yes ∧ e.party check_b07f33457eb2_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b07f33457eb2_11.action = .yes ∧ qualification check_b07f33457eb2_11 e = .yes :=
  review_iff check_b07f33457eb2_11 e
example : tests check_b07f33457eb2_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文节选
第十二条（节选）　编制村庄规划，应当以国土空间规划为依据，从村庄实际出发，与水利、林业等专项规划相衔接，统筹村庄发展目标、生态保护修复、耕地和永久基本农田保护、历史文化传承与保护、基础设施和基本公共服务设施布局、产业发展空间、农房布局、村庄安全和防灾减灾，明确规划近期实施项目。
适用语境与履行义务
-/
def check_666a5303770d_12 : Rule :=
  ⟨"编制村庄规划", "编制村庄规划", "", "以国土空间规划为依据，从村庄实际出发，与水利、林业等专项规划相衔接，统筹村庄发展目标、生态保护修复、耕地和永久基本农田保护、历史文化传承与保护、基础设施和基本公共服务设施布局、产业发展空间、农房布局、村庄安全和防灾减灾，明确规划近期实施项目", .duty⟩
theorem rule_666a5303770d_12 (e : Evidence) :
    review check_666a5303770d_12 e = outcome check_666a5303770d_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_666a5303770d_12.context = .yes ∧ e.party check_666a5303770d_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_666a5303770d_12.action = .yes ∧ qualification check_666a5303770d_12 e = .yes :=
  review_iff check_666a5303770d_12 e
example : tests check_666a5303770d_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《茂名市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8
原文节选
第十五条（节选）　市、区（县级市）人民政府应当组织气象主管机构等部门确定气象灾害防御重点单位名录，定期更新，并向社会公布。
适用语境与履行义务
-/
def check_ed55f0012df8_15 : Rule :=
  ⟨"市、区（县级市）人民政府", "市、区（县级市）人民政府", "", "组织气象主管机构等部门确定气象灾害防御重点单位名录，定期更新，并向社会公布", .duty⟩
theorem rule_ed55f0012df8_15 (e : Evidence) :
    review check_ed55f0012df8_15 e = outcome check_ed55f0012df8_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed55f0012df8_15.context = .yes ∧ e.party check_ed55f0012df8_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed55f0012df8_15.action = .yes ∧ qualification check_ed55f0012df8_15 e = .yes :=
  review_iff check_ed55f0012df8_15 e
example : tests check_ed55f0012df8_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文节选
第十二条（节选）　市城市管理和综合执法部门应当根据本市实际情况，依法组织制定生活垃圾分类指导目录，并向社会公布。
适用语境与履行义务
-/
def check_c7d9b1925f80_12 : Rule :=
  ⟨"市城市管理和综合执法部门", "市城市管理和综合执法部门", "", "根据本市实际情况，依法组织制定生活垃圾分类指导目录，并向社会公布", .duty⟩
theorem rule_c7d9b1925f80_12 (e : Evidence) :
    review check_c7d9b1925f80_12 e = outcome check_c7d9b1925f80_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7d9b1925f80_12.context = .yes ∧ e.party check_c7d9b1925f80_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7d9b1925f80_12.action = .yes ∧ qualification check_c7d9b1925f80_12 e = .yes :=
  review_iff check_c7d9b1925f80_12 e
example : tests check_c7d9b1925f80_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文节选
第二十二条（节选）　生活垃圾收集、运输单位应当每天定时收集、运输生活垃圾。
适用语境与履行义务
-/
def check_c7d9b1925f80_22 : Rule :=
  ⟨"生活垃圾收集、运输单位", "生活垃圾收集、运输单位", "", "每天定时收集、运输生活垃圾", .duty⟩
theorem rule_c7d9b1925f80_22 (e : Evidence) :
    review check_c7d9b1925f80_22 e = outcome check_c7d9b1925f80_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7d9b1925f80_22.context = .yes ∧ e.party check_c7d9b1925f80_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7d9b1925f80_22.action = .yes ∧ qualification check_c7d9b1925f80_22 e = .yes :=
  review_iff check_c7d9b1925f80_22 e
example : tests check_c7d9b1925f80_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
