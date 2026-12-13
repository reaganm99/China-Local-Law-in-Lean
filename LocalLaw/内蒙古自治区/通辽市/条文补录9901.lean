import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文节选
第三条（节选）　市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和自治区的地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规。
可选行为记录
-/
def check_a8ecf7dec67f_3 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和自治区的地方性法规相抵触的前提下，", "对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规", .ordinary⟩
theorem rule_a8ecf7dec67f_3 (e : Evidence) :
    (review check_a8ecf7dec67f_3 e = success check_a8ecf7dec67f_3.mode ↔
      e.scope check_a8ecf7dec67f_3.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a8ecf7dec67f_3 e = .yes ∧ e.actionRecord check_a8ecf7dec67f_3.action = .yes) ∧
    (review check_a8ecf7dec67f_3 e = .unused ↔
      e.scope check_a8ecf7dec67f_3.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a8ecf7dec67f_3 e, unused_iff check_a8ecf7dec67f_3 e⟩
example : tests check_a8ecf7dec67f_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文节选
第四十二条（节选）　地方性法规案经常务委员会会议第二次或者第三次审议后仍有重大问题需要进一步研究的，经常务委员会主任会议决定，可以暂不付表决，交法制委员会和有关的专门委员会或者常务委员会有关工作机构进一步研究。
暂缓表决记录
-/
def check_a8ecf7dec67f_42 : Rule :=
  ⟨"地方性法规案经常务委员会会议第二次或者第三次审议后仍有重大问题需要进一步研究的，经常务委员会主任会议决定，", "暂不付表决，交法制委员会和有关的专门委员会或者常务委员会有关工作机构进一步研究", .deferVote⟩
theorem rule_a8ecf7dec67f_42 (e : Evidence) :
    (review check_a8ecf7dec67f_42 e = success check_a8ecf7dec67f_42.mode ↔
      e.scope check_a8ecf7dec67f_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a8ecf7dec67f_42 e = .yes ∧ e.actionRecord check_a8ecf7dec67f_42.action = .yes) ∧
    (review check_a8ecf7dec67f_42 e = .unused ↔
      e.scope check_a8ecf7dec67f_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a8ecf7dec67f_42 e, unused_iff check_a8ecf7dec67f_42 e⟩
example : tests check_a8ecf7dec67f_42 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《通辽市移风易俗条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a641243e42e3d
原文节选
第十九条（节选）　行政机关、事业单位、嘎查村民委员会、居民委员会在不违背国家有关规定的情况下，可以将个人遵守移风易俗相关情况作为申请和享受有关优惠政策等事项的评定参考。
可选行为记录
-/
def check_bb92fda25d60_19 : Rule :=
  ⟨"行政机关、事业单位、嘎查村民委员会、居民委员会在不违背国家有关规定的情况下，", "将个人遵守移风易俗相关情况作为申请和享受有关优惠政策等事项的评定参考", .ordinary⟩
theorem rule_bb92fda25d60_19 (e : Evidence) :
    (review check_bb92fda25d60_19 e = success check_bb92fda25d60_19.mode ↔
      e.scope check_bb92fda25d60_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_bb92fda25d60_19 e = .yes ∧ e.actionRecord check_bb92fda25d60_19.action = .yes) ∧
    (review check_bb92fda25d60_19 e = .unused ↔
      e.scope check_bb92fda25d60_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_bb92fda25d60_19 e, unused_iff check_bb92fda25d60_19 e⟩
example : tests check_bb92fda25d60_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
