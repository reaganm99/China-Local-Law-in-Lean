import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文节选
第十九条（节选）　用人单位与劳动者协商一致，可以依法解除劳动合同。
可选行为记录
-/
def check_2dff372d98cb_19 : Rule :=
  ⟨"用人单位与劳动者协商一致，", "依法解除劳动合同", .ordinary⟩
theorem rule_2dff372d98cb_19 (e : Evidence) :
    (review check_2dff372d98cb_19 e = success check_2dff372d98cb_19.mode ↔
      e.scope check_2dff372d98cb_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2dff372d98cb_19 e = .yes ∧ e.actionRecord check_2dff372d98cb_19.action = .yes) ∧
    (review check_2dff372d98cb_19 e = .unused ↔
      e.scope check_2dff372d98cb_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2dff372d98cb_19 e, unused_iff check_2dff372d98cb_19 e⟩
example : tests check_2dff372d98cb_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文节选
第二十九条（节选）　劳动者一方与用人单位通过平等协商，可以就工资分配、工资支付等劳动报酬事项，签订工资专项集体合同。
可选行为记录
-/
def check_2dff372d98cb_29 : Rule :=
  ⟨"劳动者一方与用人单位通过平等协商，", "就工资分配、工资支付等劳动报酬事项，签订工资专项集体合同", .ordinary⟩
theorem rule_2dff372d98cb_29 (e : Evidence) :
    (review check_2dff372d98cb_29 e = success check_2dff372d98cb_29.mode ↔
      e.scope check_2dff372d98cb_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2dff372d98cb_29 e = .yes ∧ e.actionRecord check_2dff372d98cb_29.action = .yes) ∧
    (review check_2dff372d98cb_29 e = .unused ↔
      e.scope check_2dff372d98cb_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2dff372d98cb_29 e, unused_iff check_2dff372d98cb_29 e⟩
example : tests check_2dff372d98cb_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的地方性法规案经各代表团审议后，各方面意见比较一致的，由法制委员会根据各代表团和有关专门委员会的审议意见，可以向主席团直接提出审议结果的报告和地方性法规草案表决稿。
可选行为记录
-/
def check_c00845561029_26 : Rule :=
  ⟨"列入市人民代表大会会议议程的地方性法规案经各代表团审议后，各方面意见比较一致的，由法制委员会根据各代表团和有关专门委员会的审议意见，", "向主席团直接提出审议结果的报告和地方性法规草案表决稿", .ordinary⟩
theorem rule_c00845561029_26 (e : Evidence) :
    (review check_c00845561029_26 e = success check_c00845561029_26.mode ↔
      e.scope check_c00845561029_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c00845561029_26 e = .yes ∧ e.actionRecord check_c00845561029_26.action = .yes) ∧
    (review check_c00845561029_26 e = .unused ↔
      e.scope check_c00845561029_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c00845561029_26 e, unused_iff check_c00845561029_26 e⟩
example : tests check_c00845561029_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《郑州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399
原文节选
第三十七条（节选）　人民政府和企业、事业单位、机关，每年可以给工会一定的经费补助，用于工会组织职工开展活动。
可选行为记录
-/
def check_f4fa7755f77a_37 : Rule :=
  ⟨"人民政府和企业、事业单位、机关，每年", "给工会一定的经费补助，用于工会组织职工开展活动", .ordinary⟩
theorem rule_f4fa7755f77a_37 (e : Evidence) :
    (review check_f4fa7755f77a_37 e = success check_f4fa7755f77a_37.mode ↔
      e.scope check_f4fa7755f77a_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f4fa7755f77a_37 e = .yes ∧ e.actionRecord check_f4fa7755f77a_37.action = .yes) ∧
    (review check_f4fa7755f77a_37 e = .unused ↔
      e.scope check_f4fa7755f77a_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f4fa7755f77a_37 e, unused_iff check_f4fa7755f77a_37 e⟩
example : tests check_f4fa7755f77a_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
