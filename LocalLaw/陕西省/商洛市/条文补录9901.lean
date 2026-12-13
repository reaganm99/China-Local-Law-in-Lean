import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第三十二条（节选）　经业主共同决定，可以对业主委员会成员或者物业管理委员会中的业主代表成员发放工作津贴。
可选行为记录
-/
def check_fce4f4cb8ec2_32 : Rule :=
  ⟨"经业主共同决定，", "对业主委员会成员或者物业管理委员会中的业主代表成员发放工作津贴", .ordinary⟩
theorem rule_fce4f4cb8ec2_32 (e : Evidence) :
    (review check_fce4f4cb8ec2_32 e = success check_fce4f4cb8ec2_32.mode ↔
      e.scope check_fce4f4cb8ec2_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_fce4f4cb8ec2_32 e = .yes ∧ e.actionRecord check_fce4f4cb8ec2_32.action = .yes) ∧
    (review check_fce4f4cb8ec2_32 e = .unused ↔
      e.scope check_fce4f4cb8ec2_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_fce4f4cb8ec2_32 e, unused_iff check_fce4f4cb8ec2_32 e⟩
example : tests check_fce4f4cb8ec2_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第六十四条（节选）　业主或者物业使用人也可以委托物业服务企业进行维修养护，并承担相应的费用。
可选委托记录
-/
def check_fce4f4cb8ec2_64 : Rule :=
  ⟨"业主或者物业使用人也", "委托物业服务企业进行维修养护，并承担相应的费用", .delegate⟩
theorem rule_fce4f4cb8ec2_64 (e : Evidence) :
    (review check_fce4f4cb8ec2_64 e = success check_fce4f4cb8ec2_64.mode ↔
      e.scope check_fce4f4cb8ec2_64.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_fce4f4cb8ec2_64 e = .yes ∧ e.actionRecord check_fce4f4cb8ec2_64.action = .yes) ∧
    (review check_fce4f4cb8ec2_64 e = .unused ↔
      e.scope check_fce4f4cb8ec2_64.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_fce4f4cb8ec2_64 e, unused_iff check_fce4f4cb8ec2_64 e⟩
example : tests check_fce4f4cb8ec2_64 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第二十六条（节选）　常务委员会审议法规案时，根据需要，可以召开联组会议或者全体会议，对法规案中的主要问题进行讨论。
可选行为记录
-/
def check_00137d7bc0d4_26 : Rule :=
  ⟨"常务委员会审议法规案时，根据需要，", "召开联组会议或者全体会议，对法规案中的主要问题进行讨论", .ordinary⟩
theorem rule_00137d7bc0d4_26 (e : Evidence) :
    (review check_00137d7bc0d4_26 e = success check_00137d7bc0d4_26.mode ↔
      e.scope check_00137d7bc0d4_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_00137d7bc0d4_26 e = .yes ∧ e.actionRecord check_00137d7bc0d4_26.action = .yes) ∧
    (review check_00137d7bc0d4_26 e = .unused ↔
      e.scope check_00137d7bc0d4_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_00137d7bc0d4_26 e, unused_iff check_00137d7bc0d4_26 e⟩
example : tests check_00137d7bc0d4_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第二十七条（节选）　调整事项较为单一、部分修改或者废止、解释的法规案，经常务委员会会议审议各方面的意见比较一致，或者遇有紧急情况的，可以经一次常务委员会会议审议即交付表决。
可选行为记录
-/
def check_00137d7bc0d4_27 : Rule :=
  ⟨"调整事项较为单一、部分修改或者废止、解释的法规案，经常务委员会会议审议各方面的意见比较一致，或者遇有紧急情况的，", "经一次常务委员会会议审议即交付表决", .ordinary⟩
theorem rule_00137d7bc0d4_27 (e : Evidence) :
    (review check_00137d7bc0d4_27 e = success check_00137d7bc0d4_27.mode ↔
      e.scope check_00137d7bc0d4_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_00137d7bc0d4_27 e = .yes ∧ e.actionRecord check_00137d7bc0d4_27.action = .yes) ∧
    (review check_00137d7bc0d4_27 e = .unused ↔
      e.scope check_00137d7bc0d4_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_00137d7bc0d4_27 e, unused_iff check_00137d7bc0d4_27 e⟩
example : tests check_00137d7bc0d4_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
