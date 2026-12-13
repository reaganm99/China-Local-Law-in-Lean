import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第二十六条（节选）　调整事项较为单一、部分修改或者废止、解释的法规案，经常务委员会会议审议各方面的意见比较一致，或者遇有紧急情况的，可以经一次常务委员会会议审议即交付表决。
可选行为记录
-/
def check_3ecba978946f_26 : Rule :=
  ⟨"调整事项较为单一、部分修改或者废止、解释的法规案，经常务委员会会议审议各方面的意见比较一致，或者遇有紧急情况的，", "经一次常务委员会会议审议即交付表决", .ordinary⟩
theorem rule_3ecba978946f_26 (e : Evidence) :
    (review check_3ecba978946f_26 e = success check_3ecba978946f_26.mode ↔
      e.scope check_3ecba978946f_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3ecba978946f_26 e = .yes ∧ e.actionRecord check_3ecba978946f_26.action = .yes) ∧
    (review check_3ecba978946f_26 e = .unused ↔
      e.scope check_3ecba978946f_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3ecba978946f_26 e, unused_iff check_3ecba978946f_26 e⟩
example : tests check_3ecba978946f_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文节选
第二十六条（节选）　火车站、机场、汽车站等交通枢纽的停车场可以适当缩减车辆免费停放时长。
可选行为记录
-/
def check_70263bde4585_26 : Rule :=
  ⟨"火车站、机场、汽车站等交通枢纽的停车场", "适当缩减车辆免费停放时长", .ordinary⟩
theorem rule_70263bde4585_26 (e : Evidence) :
    (review check_70263bde4585_26 e = success check_70263bde4585_26.mode ↔
      e.scope check_70263bde4585_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_70263bde4585_26 e = .yes ∧ e.actionRecord check_70263bde4585_26.action = .yes) ∧
    (review check_70263bde4585_26 e = .unused ↔
      e.scope check_70263bde4585_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_70263bde4585_26 e, unused_iff check_70263bde4585_26 e⟩
example : tests check_70263bde4585_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安康市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db90a54aa7b36
原文节选
第二十三条（节选）　安康高新区管委会可以参照本规定开展居民议事活动。
可选行为记录
-/
def check_f027bfb22b4c_23 : Rule :=
  ⟨"安康高新区管委会", "参照本规定开展居民议事活动", .ordinary⟩
theorem rule_f027bfb22b4c_23 (e : Evidence) :
    (review check_f027bfb22b4c_23 e = success check_f027bfb22b4c_23.mode ↔
      e.scope check_f027bfb22b4c_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f027bfb22b4c_23 e = .yes ∧ e.actionRecord check_f027bfb22b4c_23.action = .yes) ∧
    (review check_f027bfb22b4c_23 e = .unused ↔
      e.scope check_f027bfb22b4c_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f027bfb22b4c_23 e, unused_iff check_f027bfb22b4c_23 e⟩
example : tests check_f027bfb22b4c_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
