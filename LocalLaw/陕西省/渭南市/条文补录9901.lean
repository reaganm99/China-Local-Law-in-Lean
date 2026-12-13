import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第二十五条（节选）　调整的事项较为单一、部分修改或者废止、解释的法规案，经常务委员会会议审议各方面意见比较一致，或者遇有紧急情况的，可以经一次常务委员会会议审议即交付表决。
可选行为记录
-/
def check_c2820e8b8453_25 : Rule :=
  ⟨"调整的事项较为单一、部分修改或者废止、解释的法规案，经常务委员会会议审议各方面意见比较一致，或者遇有紧急情况的，", "经一次常务委员会会议审议即交付表决", .ordinary⟩
theorem rule_c2820e8b8453_25 (e : Evidence) :
    (review check_c2820e8b8453_25 e = success check_c2820e8b8453_25.mode ↔
      e.scope check_c2820e8b8453_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c2820e8b8453_25 e = .yes ∧ e.actionRecord check_c2820e8b8453_25.action = .yes) ∧
    (review check_c2820e8b8453_25 e = .unused ↔
      e.scope check_c2820e8b8453_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c2820e8b8453_25 e, unused_iff check_c2820e8b8453_25 e⟩
example : tests check_c2820e8b8453_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《渭南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd665827038a5
原文节选
第十七条（节选）　任何单位和个人发现有关负有监督管理职责的行政机关在饮用水水源地保护中存在违法行使职权或者不作为情形，可以向检察机关、法律规定的其他机关提出环境公益诉讼的建议。
可选行为记录
-/
def check_a51a1a7c7a97_17 : Rule :=
  ⟨"任何单位和个人发现有关负有监督管理职责的行政机关在饮用水水源地保护中存在违法行使职权或者不作为情形，", "向检察机关、法律规定的其他机关提出环境公益诉讼的建议", .ordinary⟩
theorem rule_a51a1a7c7a97_17 (e : Evidence) :
    (review check_a51a1a7c7a97_17 e = success check_a51a1a7c7a97_17.mode ↔
      e.scope check_a51a1a7c7a97_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a51a1a7c7a97_17 e = .yes ∧ e.actionRecord check_a51a1a7c7a97_17.action = .yes) ∧
    (review check_a51a1a7c7a97_17 e = .unused ↔
      e.scope check_a51a1a7c7a97_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a51a1a7c7a97_17 e, unused_iff check_a51a1a7c7a97_17 e⟩
example : tests check_a51a1a7c7a97_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
