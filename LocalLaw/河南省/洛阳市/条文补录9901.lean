import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第二十八条（节选）　全民所有制的博物馆，经市文物行政管理部门批准，可以征集与本馆性质相符的散存文物。
可选行为记录
-/
def check_12c9344db151_28 : Rule :=
  ⟨"全民所有制的博物馆，经市文物行政管理部门批准，", "征集与本馆性质相符的散存文物", .ordinary⟩
theorem rule_12c9344db151_28 (e : Evidence) :
    (review check_12c9344db151_28 e = success check_12c9344db151_28.mode ↔
      e.scope check_12c9344db151_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_12c9344db151_28 e = .yes ∧ e.actionRecord check_12c9344db151_28.action = .yes) ∧
    (review check_12c9344db151_28 e = .unused ↔
      e.scope check_12c9344db151_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_12c9344db151_28 e, unused_iff check_12c9344db151_28 e⟩
example : tests check_12c9344db151_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《洛阳市人民代表大会及其常务委员会地方立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8
原文节选
第十一条（节选）　如果主任会议认为地方性法规案有重大问题需要进一步研究，可以建议提案人修改完善后再向常务委员会提出。
可选行为记录
-/
def check_16dfab14d359_11 : Rule :=
  ⟨"如果主任会议认为地方性法规案有重大问题需要进一步研究，", "建议提案人修改完善后再向常务委员会提出", .ordinary⟩
theorem rule_16dfab14d359_11 (e : Evidence) :
    (review check_16dfab14d359_11 e = success check_16dfab14d359_11.mode ↔
      e.scope check_16dfab14d359_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_16dfab14d359_11 e = .yes ∧ e.actionRecord check_16dfab14d359_11.action = .yes) ∧
    (review check_16dfab14d359_11 e = .unused ↔
      e.scope check_16dfab14d359_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_16dfab14d359_11 e, unused_iff check_16dfab14d359_11 e⟩
example : tests check_16dfab14d359_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《洛阳市人民代表大会及其常务委员会地方立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8
原文节选
第二十条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，就地方性法规案中的重大问题听取各代表团的审议意见，进行讨论，并将讨论的情况和意见向主席团报告。
可选行为记录
-/
def check_16dfab14d359_20 : Rule :=
  ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", "召开各代表团团长会议，就地方性法规案中的重大问题听取各代表团的审议意见，进行讨论，并将讨论的情况和意见向主席团报告", .ordinary⟩
theorem rule_16dfab14d359_20 (e : Evidence) :
    (review check_16dfab14d359_20 e = success check_16dfab14d359_20.mode ↔
      e.scope check_16dfab14d359_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_16dfab14d359_20 e = .yes ∧ e.actionRecord check_16dfab14d359_20.action = .yes) ∧
    (review check_16dfab14d359_20 e = .unused ↔
      e.scope check_16dfab14d359_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_16dfab14d359_20 e, unused_iff check_16dfab14d359_20 e⟩
example : tests check_16dfab14d359_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《洛阳市人民代表大会及其常务委员会地方立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8
原文节选
第三十五条（节选）　列入常务委员会会议议程的重要的地方性法规案，经主任会议决定，可以将地方性法规草案公布，征求意见。
可选行为记录
-/
def check_16dfab14d359_35 : Rule :=
  ⟨"列入常务委员会会议议程的重要的地方性法规案，经主任会议决定，", "将地方性法规草案公布，征求意见", .ordinary⟩
theorem rule_16dfab14d359_35 (e : Evidence) :
    (review check_16dfab14d359_35 e = success check_16dfab14d359_35.mode ↔
      e.scope check_16dfab14d359_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_16dfab14d359_35 e = .yes ∧ e.actionRecord check_16dfab14d359_35.action = .yes) ∧
    (review check_16dfab14d359_35 e = .unused ↔
      e.scope check_16dfab14d359_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_16dfab14d359_35 e, unused_iff check_16dfab14d359_35 e⟩
example : tests check_16dfab14d359_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第十四条（节选）　业主委员会由业主大会会议依法选举产生，由主任、副主任以及委员组成，一般为五至十一人的单数，每届任期三至五年，可以连选连任。
可选行为记录
-/
def check_f5f9713e0230_14 : Rule :=
  ⟨"业主委员会由业主大会会议依法选举产生，由主任、副主任以及委员组成，一般为五至十一人的单数，每届任期三至五年，", "连选连任", .ordinary⟩
theorem rule_f5f9713e0230_14 (e : Evidence) :
    (review check_f5f9713e0230_14 e = success check_f5f9713e0230_14.mode ↔
      e.scope check_f5f9713e0230_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f5f9713e0230_14 e = .yes ∧ e.actionRecord check_f5f9713e0230_14.action = .yes) ∧
    (review check_f5f9713e0230_14 e = .unused ↔
      e.scope check_f5f9713e0230_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f5f9713e0230_14 e, unused_iff check_f5f9713e0230_14 e⟩
example : tests check_f5f9713e0230_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
