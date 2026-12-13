import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第十七条（节选）　住房和城乡建设主管部门及消防救援机构应当按照各自职责加强公共消火栓的日常管理。
明示主体的整句履行义务
-/
def check_d905177eea96_17 : Rule :=
  ⟨"住房和城乡建设主管部门及消防救援机构", "住房和城乡建设主管部门及消防救援机构", "", "按照各自职责加强公共消火栓的日常管理", .duty⟩
theorem rule_d905177eea96_17 (e : Evidence) :
    review check_d905177eea96_17 e = outcome check_d905177eea96_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_d905177eea96_17.context = .yes ∧ e.party check_d905177eea96_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d905177eea96_17.action = .yes ∧ qualification check_d905177eea96_17 e = .yes :=
  review_iff check_d905177eea96_17 e
example : tests check_d905177eea96_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第四条（节选）　市、区县（市）人民政府应当履行平安建设职责，加强社会治安综合治理基础建设，将平安建设纳入国民经济和社会发展规划，平安建设工作经费由同级财政予以统筹保障。
明示主体的整句履行义务
-/
def check_0031ec4127a1_4 : Rule :=
  ⟨"市、区县（市）人民政府", "市、区县（市）人民政府", "", "履行平安建设职责，加强社会治安综合治理基础建设，将平安建设纳入国民经济和社会发展规划，平安建设工作经费由同级财政予以统筹保障", .duty⟩
theorem rule_0031ec4127a1_4 (e : Evidence) :
    review check_0031ec4127a1_4 e = outcome check_0031ec4127a1_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_0031ec4127a1_4.context = .yes ∧ e.party check_0031ec4127a1_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0031ec4127a1_4.action = .yes ∧ qualification check_0031ec4127a1_4 e = .yes :=
  review_iff check_0031ec4127a1_4 e
example : tests check_0031ec4127a1_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907
原文节选
第五条（节选）　机关、企事业单位、社会团体、新闻媒体、居（村）民委员会应当开展医疗急救知识公益宣传，提高公众急救意识。
明示主体的整句履行义务
-/
def check_83b81b3316f7_5 : Rule :=
  ⟨"机关、企事业单位、社会团体、新闻媒体、居（村）民委员会", "机关、企事业单位、社会团体、新闻媒体、居（村）民委员会", "", "开展医疗急救知识公益宣传，提高公众急救意识", .duty⟩
theorem rule_83b81b3316f7_5 (e : Evidence) :
    review check_83b81b3316f7_5 e = outcome check_83b81b3316f7_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_83b81b3316f7_5.context = .yes ∧ e.party check_83b81b3316f7_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83b81b3316f7_5.action = .yes ∧ qualification check_83b81b3316f7_5 e = .yes :=
  review_iff check_83b81b3316f7_5 e
example : tests check_83b81b3316f7_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907
原文节选
第二十六条（节选）　区人民政府应当安排经费，用于院前医疗急救有关事项。
明示主体的整句履行义务
-/
def check_83b81b3316f7_26 : Rule :=
  ⟨"区人民政府", "区人民政府", "", "安排经费，用于院前医疗急救有关事项", .duty⟩
theorem rule_83b81b3316f7_26 (e : Evidence) :
    review check_83b81b3316f7_26 e = outcome check_83b81b3316f7_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_83b81b3316f7_26.context = .yes ∧ e.party check_83b81b3316f7_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83b81b3316f7_26.action = .yes ∧ qualification check_83b81b3316f7_26 e = .yes :=
  review_iff check_83b81b3316f7_26 e
example : tests check_83b81b3316f7_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
