import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《青岛市个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284682eb05a0
原文节选
第九条（节选）　个体工商户和私营企业享有自主经营权,可以依法自主选择生产经营行业和项目,在核准登记的范围内自主经营。
可选行为记录
-/
def check_f5bed2c6b44f_9 : Rule :=
  ⟨"个体工商户和私营企业享有自主经营权,", "依法自主选择生产经营行业和项目,在核准登记的范围内自主经营", .ordinary⟩
theorem rule_f5bed2c6b44f_9 (e : Evidence) :
    (review check_f5bed2c6b44f_9 e = success check_f5bed2c6b44f_9.mode ↔
      e.scope check_f5bed2c6b44f_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f5bed2c6b44f_9 e = .yes ∧ e.actionRecord check_f5bed2c6b44f_9.action = .yes) ∧
    (review check_f5bed2c6b44f_9 e = .unused ↔
      e.scope check_f5bed2c6b44f_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f5bed2c6b44f_9 e, unused_iff check_f5bed2c6b44f_9 e⟩
example : tests check_f5bed2c6b44f_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文节选
第三十三条（节选）　地方性法规案经常务委员会会议两次或者三次审议后，仍有重大问题需要进一步研究的，由主任会议提出，经联组会议或者全体会议同意，可以暂不付表决，交法制委员会和有关的专门委员会进一步审议。
暂缓表决记录
-/
def check_031b63057dbd_33 : Rule :=
  ⟨"地方性法规案经常务委员会会议两次或者三次审议后，仍有重大问题需要进一步研究的，由主任会议提出，经联组会议或者全体会议同意，", "暂不付表决，交法制委员会和有关的专门委员会进一步审议", .deferVote⟩
theorem rule_031b63057dbd_33 (e : Evidence) :
    (review check_031b63057dbd_33 e = success check_031b63057dbd_33.mode ↔
      e.scope check_031b63057dbd_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_031b63057dbd_33 e = .yes ∧ e.actionRecord check_031b63057dbd_33.action = .yes) ∧
    (review check_031b63057dbd_33 e = .unused ↔
      e.scope check_031b63057dbd_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_031b63057dbd_33 e, unused_iff check_031b63057dbd_33 e⟩
example : tests check_031b63057dbd_33 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《青岛市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284844170754
原文节选
第十七条（节选）　房地产开发企业支付的土地使用权出让金、项目前期支出费用、金融机构存款等凭据可以作为资本金缴存证明。
可选行为记录
-/
def check_3758a3a7b6e2_17 : Rule :=
  ⟨"房地产开发企业支付的土地使用权出让金、项目前期支出费用、金融机构存款等凭据", "作为资本金缴存证明", .ordinary⟩
theorem rule_3758a3a7b6e2_17 (e : Evidence) :
    (review check_3758a3a7b6e2_17 e = success check_3758a3a7b6e2_17.mode ↔
      e.scope check_3758a3a7b6e2_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3758a3a7b6e2_17 e = .yes ∧ e.actionRecord check_3758a3a7b6e2_17.action = .yes) ∧
    (review check_3758a3a7b6e2_17 e = .unused ↔
      e.scope check_3758a3a7b6e2_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3758a3a7b6e2_17 e, unused_iff check_3758a3a7b6e2_17 e⟩
example : tests check_3758a3a7b6e2_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第十五条（节选）　职业学校开展技术服务和社会培训所得收入，可以按照一定比例纳入学校绩效工资分配。
可选行为记录
-/
def check_7b4a8b7eb0a5_15 : Rule :=
  ⟨"职业学校开展技术服务和社会培训所得收入，", "按照一定比例纳入学校绩效工资分配", .ordinary⟩
theorem rule_7b4a8b7eb0a5_15 (e : Evidence) :
    (review check_7b4a8b7eb0a5_15 e = success check_7b4a8b7eb0a5_15.mode ↔
      e.scope check_7b4a8b7eb0a5_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7b4a8b7eb0a5_15 e = .yes ∧ e.actionRecord check_7b4a8b7eb0a5_15.action = .yes) ∧
    (review check_7b4a8b7eb0a5_15 e = .unused ↔
      e.scope check_7b4a8b7eb0a5_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7b4a8b7eb0a5_15 e, unused_iff check_7b4a8b7eb0a5_15 e⟩
example : tests check_7b4a8b7eb0a5_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
