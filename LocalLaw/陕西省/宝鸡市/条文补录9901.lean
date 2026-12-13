import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《宝鸡市人民代表大会常务委员会规范性文件备案审查实施办法》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971e706e1ade
原文节选
第二十条（节选）　市人大常委会及备案审查机构根据需要，可以对涉及法律制定或者修改、社会公共利益等方面的规范性文件组织开展集中清理，督促制定机关及时修改或者废止不符合、不衔接、不适应法律规定、中央精神、时代要求的规定，并及时制定配套规定。
可选行为记录
-/
def check_f87f02e04862_20 : Rule :=
  ⟨"市人大常委会及备案审查机构根据需要，", "对涉及法律制定或者修改、社会公共利益等方面的规范性文件组织开展集中清理，督促制定机关及时修改或者废止不符合、不衔接、不适应法律规定、中央精神、时代要求的规定，并及时制定配套规定", .ordinary⟩
theorem rule_f87f02e04862_20 (e : Evidence) :
    (review check_f87f02e04862_20 e = success check_f87f02e04862_20.mode ↔
      e.scope check_f87f02e04862_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f87f02e04862_20 e = .yes ∧ e.actionRecord check_f87f02e04862_20.action = .yes) ∧
    (review check_f87f02e04862_20 e = .unused ↔
      e.scope check_f87f02e04862_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f87f02e04862_20 e, unused_iff check_f87f02e04862_20 e⟩
example : tests check_f87f02e04862_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第二十六条（节选）　调整事项较为单一、部分修改或者废止、解释的法规案，经常务委员会会议审议各方面的意见比较一致，或者遇有紧急情况的，可以经一次常务委员会会议审议即交付表决。
可选行为记录
-/
def check_b74a5cc24ea3_26 : Rule :=
  ⟨"调整事项较为单一、部分修改或者废止、解释的法规案，经常务委员会会议审议各方面的意见比较一致，或者遇有紧急情况的，", "经一次常务委员会会议审议即交付表决", .ordinary⟩
theorem rule_b74a5cc24ea3_26 (e : Evidence) :
    (review check_b74a5cc24ea3_26 e = success check_b74a5cc24ea3_26.mode ↔
      e.scope check_b74a5cc24ea3_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b74a5cc24ea3_26 e = .yes ∧ e.actionRecord check_b74a5cc24ea3_26.action = .yes) ∧
    (review check_b74a5cc24ea3_26 e = .unused ↔
      e.scope check_b74a5cc24ea3_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b74a5cc24ea3_26 e, unused_iff check_b74a5cc24ea3_26 e⟩
example : tests check_b74a5cc24ea3_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
