import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第三十四条（节选）　调解组织根据需要，征得当事人同意，可以邀请有关行政机关、社会组织、人民代表大会代表、政治协商会议委员、具有专门知识或者特定经验的人员，以及当事人的亲属、邻里、同事等参与调解。
可选行为记录
-/
def check_9c7edd3960be_34 : Rule :=
  ⟨"调解组织根据需要，征得当事人同意，", "邀请有关行政机关、社会组织、人民代表大会代表、政治协商会议委员、具有专门知识或者特定经验的人员，以及当事人的亲属、邻里、同事等参与调解", .ordinary⟩
theorem rule_9c7edd3960be_34 (e : Evidence) :
    (review check_9c7edd3960be_34 e = success check_9c7edd3960be_34.mode ↔
      e.scope check_9c7edd3960be_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9c7edd3960be_34 e = .yes ∧ e.actionRecord check_9c7edd3960be_34.action = .yes) ∧
    (review check_9c7edd3960be_34 e = .unused ↔
      e.scope check_9c7edd3960be_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9c7edd3960be_34 e, unused_iff check_9c7edd3960be_34 e⟩
example : tests check_9c7edd3960be_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第十九条（节选）　用户对交寄的给据邮件和交汇的汇款，可以在国家规定的时间内持据向收寄、收汇的邮政企业查询。
可选行为记录
-/
def check_e6384622f691_19 : Rule :=
  ⟨"用户对交寄的给据邮件和交汇的汇款，", "在国家规定的时间内持据向收寄、收汇的邮政企业查询", .ordinary⟩
theorem rule_e6384622f691_19 (e : Evidence) :
    (review check_e6384622f691_19 e = success check_e6384622f691_19.mode ↔
      e.scope check_e6384622f691_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e6384622f691_19 e = .yes ∧ e.actionRecord check_e6384622f691_19.action = .yes) ∧
    (review check_e6384622f691_19 e = .unused ↔
      e.scope check_e6384622f691_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e6384622f691_19 e, unused_iff check_e6384622f691_19 e⟩
example : tests check_e6384622f691_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
