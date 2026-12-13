import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第三十七条（节选）　对专业性较强的法规，主任会议可以决定由有关专门委员会或者工作委员会组织起草单位向常务委员会组成人员介绍专业知识、解读法规草案。
可选行为记录
-/
def check_4bf95396d49a_37 : Rule :=
  ⟨"对专业性较强的法规，主任会议", "决定由有关专门委员会或者工作委员会组织起草单位向常务委员会组成人员介绍专业知识、解读法规草案", .ordinary⟩
theorem rule_4bf95396d49a_37 (e : Evidence) :
    (review check_4bf95396d49a_37 e = success check_4bf95396d49a_37.mode ↔
      e.scope check_4bf95396d49a_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4bf95396d49a_37 e = .yes ∧ e.actionRecord check_4bf95396d49a_37.action = .yes) ∧
    (review check_4bf95396d49a_37 e = .unused ↔
      e.scope check_4bf95396d49a_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4bf95396d49a_37 e, unused_iff check_4bf95396d49a_37 e⟩
example : tests check_4bf95396d49a_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第四十条（节选）　调整事项较为单一的法规案、部分修改的法规案或者废止的法规案，各方面意见比较一致，或者遇有紧急情形的，也可以经一次常务委员会会议审议即交付表决。
可选行为记录
-/
def check_4bf95396d49a_40 : Rule :=
  ⟨"调整事项较为单一的法规案、部分修改的法规案或者废止的法规案，各方面意见比较一致，或者遇有紧急情形的，也", "经一次常务委员会会议审议即交付表决", .ordinary⟩
theorem rule_4bf95396d49a_40 (e : Evidence) :
    (review check_4bf95396d49a_40 e = success check_4bf95396d49a_40.mode ↔
      e.scope check_4bf95396d49a_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4bf95396d49a_40 e = .yes ∧ e.actionRecord check_4bf95396d49a_40.action = .yes) ∧
    (review check_4bf95396d49a_40 e = .unused ↔
      e.scope check_4bf95396d49a_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4bf95396d49a_40 e, unused_iff check_4bf95396d49a_40 e⟩
example : tests check_4bf95396d49a_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文节选
第十二条（节选）　在港澳地区办理船舶登记的游艇，可以在不注销已办理的船舶登记的条件下，向海事机构申请办理临时船舶国籍证书。
可选行为记录
-/
def check_3c4dcfe661fa_12 : Rule :=
  ⟨"在港澳地区办理船舶登记的游艇，", "在不注销已办理的船舶登记的条件下，向海事机构申请办理临时船舶国籍证书", .ordinary⟩
theorem rule_3c4dcfe661fa_12 (e : Evidence) :
    (review check_3c4dcfe661fa_12 e = success check_3c4dcfe661fa_12.mode ↔
      e.scope check_3c4dcfe661fa_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3c4dcfe661fa_12 e = .yes ∧ e.actionRecord check_3c4dcfe661fa_12.action = .yes) ∧
    (review check_3c4dcfe661fa_12 e = .unused ↔
      e.scope check_3c4dcfe661fa_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3c4dcfe661fa_12 e, unused_iff check_3c4dcfe661fa_12 e⟩
example : tests check_3c4dcfe661fa_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文节选
第二十八条（节选）　政府投资建成的港口设施也可以通过招标等方式确定经营人。
可选行为记录
-/
def check_4ad8bd349c7e_28 : Rule :=
  ⟨"政府投资建成的港口设施也", "通过招标等方式确定经营人", .ordinary⟩
theorem rule_4ad8bd349c7e_28 (e : Evidence) :
    (review check_4ad8bd349c7e_28 e = success check_4ad8bd349c7e_28.mode ↔
      e.scope check_4ad8bd349c7e_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4ad8bd349c7e_28 e = .yes ∧ e.actionRecord check_4ad8bd349c7e_28.action = .yes) ∧
    (review check_4ad8bd349c7e_28 e = .unused ↔
      e.scope check_4ad8bd349c7e_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4ad8bd349c7e_28 e, unused_iff check_4ad8bd349c7e_28 e⟩
example : tests check_4ad8bd349c7e_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
