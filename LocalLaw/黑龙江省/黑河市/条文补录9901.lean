import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第四十六条（节选）　法规案的调整事项比较单一或者只作部分修改，且各方面意见比较一致，或者遇到紧急情形的，经主任会议决定，可以经过一次常务委员会会议审议即交付表决。
可选行为记录
-/
def check_d1e809aaf680_46 : Rule :=
  ⟨"法规案的调整事项比较单一或者只作部分修改，且各方面意见比较一致，或者遇到紧急情形的，经主任会议决定，", "经过一次常务委员会会议审议即交付表决", .ordinary⟩
theorem rule_d1e809aaf680_46 (e : Evidence) :
    (review check_d1e809aaf680_46 e = success check_d1e809aaf680_46.mode ↔
      e.scope check_d1e809aaf680_46.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d1e809aaf680_46 e = .yes ∧ e.actionRecord check_d1e809aaf680_46.action = .yes) ∧
    (review check_d1e809aaf680_46 e = .unused ↔
      e.scope check_d1e809aaf680_46.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d1e809aaf680_46 e, unused_iff check_d1e809aaf680_46 e⟩
example : tests check_d1e809aaf680_46 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第九条（节选）　临时召集的会议，可以临时通知。
可选行为记录
-/
def check_b1cd00625b3f_9 : Rule :=
  ⟨"临时召集的会议，", "临时通知", .ordinary⟩
theorem rule_b1cd00625b3f_9 (e : Evidence) :
    (review check_b1cd00625b3f_9 e = success check_b1cd00625b3f_9.mode ↔
      e.scope check_b1cd00625b3f_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b1cd00625b3f_9 e = .yes ∧ e.actionRecord check_b1cd00625b3f_9.action = .yes) ∧
    (review check_b1cd00625b3f_9 e = .unused ↔
      e.scope check_b1cd00625b3f_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b1cd00625b3f_9 e, unused_iff check_b1cd00625b3f_9 e⟩
example : tests check_b1cd00625b3f_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第二十五条（节选）　提议案的机关的负责人可以在常务委员会全体会议、联组会议上对议案作补充说明。
可选行为记录
-/
def check_b1cd00625b3f_25 : Rule :=
  ⟨"提议案的机关的负责人", "在常务委员会全体会议、联组会议上对议案作补充说明", .ordinary⟩
theorem rule_b1cd00625b3f_25 (e : Evidence) :
    (review check_b1cd00625b3f_25 e = success check_b1cd00625b3f_25.mode ↔
      e.scope check_b1cd00625b3f_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b1cd00625b3f_25 e = .yes ∧ e.actionRecord check_b1cd00625b3f_25.action = .yes) ∧
    (review check_b1cd00625b3f_25 e = .unused ↔
      e.scope check_b1cd00625b3f_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b1cd00625b3f_25 e, unused_iff check_b1cd00625b3f_25 e⟩
example : tests check_b1cd00625b3f_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第二十七条（节选）　议案在审议中有重大问题需要进一步研究的，经主任或者主任会议提出，联组会议或者全体会议同意，可以暂不付表决，交有关的专门委员会进一步审议，提出审议报告。
暂缓表决记录
-/
def check_b1cd00625b3f_27 : Rule :=
  ⟨"议案在审议中有重大问题需要进一步研究的，经主任或者主任会议提出，联组会议或者全体会议同意，", "暂不付表决，交有关的专门委员会进一步审议，提出审议报告", .deferVote⟩
theorem rule_b1cd00625b3f_27 (e : Evidence) :
    (review check_b1cd00625b3f_27 e = success check_b1cd00625b3f_27.mode ↔
      e.scope check_b1cd00625b3f_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b1cd00625b3f_27 e = .yes ∧ e.actionRecord check_b1cd00625b3f_27.action = .yes) ∧
    (review check_b1cd00625b3f_27 e = .unused ↔
      e.scope check_b1cd00625b3f_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b1cd00625b3f_27 e, unused_iff check_b1cd00625b3f_27 e⟩
example : tests check_b1cd00625b3f_27 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第四十二条（节选）　根据常务委员会工作安排或者受主任会议委托，专门委员会可以就有关问题开展调研询问，并提出开展调研询问情况的报告。
可选行为记录
-/
def check_b1cd00625b3f_42 : Rule :=
  ⟨"根据常务委员会工作安排或者受主任会议委托，专门委员会", "就有关问题开展调研询问，并提出开展调研询问情况的报告", .ordinary⟩
theorem rule_b1cd00625b3f_42 (e : Evidence) :
    (review check_b1cd00625b3f_42 e = success check_b1cd00625b3f_42.mode ↔
      e.scope check_b1cd00625b3f_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b1cd00625b3f_42 e = .yes ∧ e.actionRecord check_b1cd00625b3f_42.action = .yes) ∧
    (review check_b1cd00625b3f_42 e = .unused ↔
      e.scope check_b1cd00625b3f_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b1cd00625b3f_42 e, unused_iff check_b1cd00625b3f_42 e⟩
example : tests check_b1cd00625b3f_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第五十一条（节选）　任免案、撤职案逐人表决，根据情况也可以合并表决。
可选行为记录
-/
def check_b1cd00625b3f_51 : Rule :=
  ⟨"任免案、撤职案逐人表决，根据情况也", "合并表决", .ordinary⟩
theorem rule_b1cd00625b3f_51 (e : Evidence) :
    (review check_b1cd00625b3f_51 e = success check_b1cd00625b3f_51.mode ↔
      e.scope check_b1cd00625b3f_51.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b1cd00625b3f_51 e = .yes ∧ e.actionRecord check_b1cd00625b3f_51.action = .yes) ∧
    (review check_b1cd00625b3f_51 e = .unused ↔
      e.scope check_b1cd00625b3f_51.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b1cd00625b3f_51 e, unused_iff check_b1cd00625b3f_51 e⟩
example : tests check_b1cd00625b3f_51 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑河市城市供热用热办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a33047c5253d
原文节选
第二十三条（节选）　经济开发区、工业园区和乡镇等的集中供热用热活动，可以参照本办法执行。
可选行为记录
-/
def check_1ea02266a5bf_23 : Rule :=
  ⟨"经济开发区、工业园区和乡镇等的集中供热用热活动，", "参照本办法执行", .ordinary⟩
theorem rule_1ea02266a5bf_23 (e : Evidence) :
    (review check_1ea02266a5bf_23 e = success check_1ea02266a5bf_23.mode ↔
      e.scope check_1ea02266a5bf_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1ea02266a5bf_23 e = .yes ∧ e.actionRecord check_1ea02266a5bf_23.action = .yes) ∧
    (review check_1ea02266a5bf_23 e = .unused ↔
      e.scope check_1ea02266a5bf_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1ea02266a5bf_23 e, unused_iff check_1ea02266a5bf_23 e⟩
example : tests check_1ea02266a5bf_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
