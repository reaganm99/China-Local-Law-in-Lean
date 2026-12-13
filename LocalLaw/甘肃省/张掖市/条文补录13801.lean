import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《张掖七彩丹霞保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a041023f5c5714
原文节选
第二十条（节选）　对已建成并可能对七彩丹霞造成污染或者破坏的设施，应当限期治理或者停业外迁。
适用语境与履行义务
-/
def check_b7e42252e9a9_20 : Rule :=
  ⟨"对已建成并可能对七彩丹霞造成污染或者破坏的设施", "对已建成并可能对七彩丹霞造成污染或者破坏的设施", "", "限期治理或者停业外迁", .duty⟩
theorem rule_b7e42252e9a9_20 (e : Evidence) :
    review check_b7e42252e9a9_20 e = outcome check_b7e42252e9a9_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7e42252e9a9_20.context = .yes ∧ e.party check_b7e42252e9a9_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7e42252e9a9_20.action = .yes ∧ qualification check_b7e42252e9a9_20 e = .yes :=
  review_iff check_b7e42252e9a9_20 e
example : tests check_b7e42252e9a9_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《张掖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9b0168556c0
原文节选
第四条（节选）　县（区）人民政府应当加强乡镇人民政府综合执法机构建设，动态调整完善城市管理赋权事项，实施常态化、精细化管理。
适用语境与履行义务
-/
def check_bdbdb847ecdf_4 : Rule :=
  ⟨"县（区）人民政府", "县（区）人民政府", "", "加强乡镇人民政府综合执法机构建设，动态调整完善城市管理赋权事项，实施常态化、精细化管理", .duty⟩
theorem rule_bdbdb847ecdf_4 (e : Evidence) :
    review check_bdbdb847ecdf_4 e = outcome check_bdbdb847ecdf_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_bdbdb847ecdf_4.context = .yes ∧ e.party check_bdbdb847ecdf_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bdbdb847ecdf_4.action = .yes ∧ qualification check_bdbdb847ecdf_4 e = .yes :=
  review_iff check_bdbdb847ecdf_4 e
example : tests check_bdbdb847ecdf_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《张掖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9b0168556c0
原文节选
第十八条（节选）　生态环境主管部门应当会同有关部门在噪声敏感建筑物周边布设噪声自动监测设施，定期公示声环境监测数据。
适用语境与履行义务
-/
def check_bdbdb847ecdf_18 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "", "会同有关部门在噪声敏感建筑物周边布设噪声自动监测设施，定期公示声环境监测数据", .duty⟩
theorem rule_bdbdb847ecdf_18 (e : Evidence) :
    review check_bdbdb847ecdf_18 e = outcome check_bdbdb847ecdf_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_bdbdb847ecdf_18.context = .yes ∧ e.party check_bdbdb847ecdf_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bdbdb847ecdf_18.action = .yes ∧ qualification check_bdbdb847ecdf_18 e = .yes :=
  review_iff check_bdbdb847ecdf_18 e
example : tests check_bdbdb847ecdf_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第十八条（节选）　出租车应当在临时停靠站点停车候客。
适用语境与履行义务
-/
def check_36941edfa4e5_18 : Rule :=
  ⟨"出租车", "出租车", "", "在临时停靠站点停车候客", .duty⟩
theorem rule_36941edfa4e5_18 (e : Evidence) :
    review check_36941edfa4e5_18 e = outcome check_36941edfa4e5_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_36941edfa4e5_18.context = .yes ∧ e.party check_36941edfa4e5_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36941edfa4e5_18.action = .yes ∧ qualification check_36941edfa4e5_18 e = .yes :=
  review_iff check_36941edfa4e5_18 e
example : tests check_36941edfa4e5_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第四十四条（节选）　信用主体有权知晓自身社会信用信息的采集、归集、披露、使用情况，并享有查询自身社会信用信息的权利。
适用语境与行使权利
-/
def check_409d5a319aa2_44 : Rule :=
  ⟨"信用主体", "信用主体", "", "知晓自身社会信用信息的采集、归集、披露、使用情况，并享有查询自身社会信用信息的权利", .right⟩
theorem rule_409d5a319aa2_44 (e : Evidence) :
    review check_409d5a319aa2_44 e = outcome check_409d5a319aa2_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_409d5a319aa2_44.context = .yes ∧ e.party check_409d5a319aa2_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_409d5a319aa2_44.action = .yes ∧ qualification check_409d5a319aa2_44 e = .yes :=
  review_iff check_409d5a319aa2_44 e
example : tests check_409d5a319aa2_44 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
