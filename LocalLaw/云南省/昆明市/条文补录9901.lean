import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第二十九条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议对地方性法规案中的重要问题进行审议。
可选行为记录
-/
def check_ad2f08168a05_29 : Rule :=
  ⟨"常务委员会审议地方性法规案时，根据需要，", "召开联组会议对地方性法规案中的重要问题进行审议", .ordinary⟩
theorem rule_ad2f08168a05_29 (e : Evidence) :
    (review check_ad2f08168a05_29 e = success check_ad2f08168a05_29.mode ↔
      e.scope check_ad2f08168a05_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ad2f08168a05_29 e = .yes ∧ e.actionRecord check_ad2f08168a05_29.action = .yes) ∧
    (review check_ad2f08168a05_29 e = .unused ↔
      e.scope check_ad2f08168a05_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ad2f08168a05_29 e, unused_iff check_ad2f08168a05_29 e⟩
example : tests check_ad2f08168a05_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第十三条（节选）　市人民代表大会常务委员会主任会议根据各代表团提出的意见，可以对会议议程草案、主席团和秘书长名单草案以及关于会议的其他准备事项提出调整意见，提请预备会议审议决定。
可选行为记录
-/
def check_2a43a59234a9_13 : Rule :=
  ⟨"市人民代表大会常务委员会主任会议根据各代表团提出的意见，", "对会议议程草案、主席团和秘书长名单草案以及关于会议的其他准备事项提出调整意见，提请预备会议审议决定", .ordinary⟩
theorem rule_2a43a59234a9_13 (e : Evidence) :
    (review check_2a43a59234a9_13 e = success check_2a43a59234a9_13.mode ↔
      e.scope check_2a43a59234a9_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2a43a59234a9_13 e = .yes ∧ e.actionRecord check_2a43a59234a9_13.action = .yes) ∧
    (review check_2a43a59234a9_13 e = .unused ↔
      e.scope check_2a43a59234a9_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2a43a59234a9_13 e, unused_iff check_2a43a59234a9_13 e⟩
example : tests check_2a43a59234a9_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第四十条（节选）　凡不符合基本条件的议案，大会秘书处可以建议提案人进行修改、完善，或者改作代表建议、批评和意见提出。
可选行为记录
-/
def check_2a43a59234a9_40 : Rule :=
  ⟨"凡不符合基本条件的议案，大会秘书处", "建议提案人进行修改、完善，或者改作代表建议、批评和意见提出", .ordinary⟩
theorem rule_2a43a59234a9_40 (e : Evidence) :
    (review check_2a43a59234a9_40 e = success check_2a43a59234a9_40.mode ↔
      e.scope check_2a43a59234a9_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2a43a59234a9_40 e = .yes ∧ e.actionRecord check_2a43a59234a9_40.action = .yes) ∧
    (review check_2a43a59234a9_40 e = .unused ↔
      e.scope check_2a43a59234a9_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2a43a59234a9_40 e, unused_iff check_2a43a59234a9_40 e⟩
example : tests check_2a43a59234a9_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第六十八条（节选）　市人民代表大会认为有必要的时候，可以组织关于特定问题的调查委员会。
可选行为记录
-/
def check_2a43a59234a9_68 : Rule :=
  ⟨"市人民代表大会认为有必要的时候，", "组织关于特定问题的调查委员会", .ordinary⟩
theorem rule_2a43a59234a9_68 (e : Evidence) :
    (review check_2a43a59234a9_68 e = success check_2a43a59234a9_68.mode ↔
      e.scope check_2a43a59234a9_68.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2a43a59234a9_68 e = .yes ∧ e.actionRecord check_2a43a59234a9_68.action = .yes) ∧
    (review check_2a43a59234a9_68 e = .unused ↔
      e.scope check_2a43a59234a9_68.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2a43a59234a9_68 e, unused_iff check_2a43a59234a9_68 e⟩
example : tests check_2a43a59234a9_68 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第十四条（节选）　用人单位确因生产经营困难，资金周转受到影响，暂时无法按时支付工资的，经与本单位工会或者劳动者代表协商一致，可以延期在30日内支付劳动者工资，并报人力资源社会保障部门备案。
可选行为记录
-/
def check_3aa9a383fe68_14 : Rule :=
  ⟨"用人单位确因生产经营困难，资金周转受到影响，暂时无法按时支付工资的，经与本单位工会或者劳动者代表协商一致，", "延期在30日内支付劳动者工资，并报人力资源社会保障部门备案", .ordinary⟩
theorem rule_3aa9a383fe68_14 (e : Evidence) :
    (review check_3aa9a383fe68_14 e = success check_3aa9a383fe68_14.mode ↔
      e.scope check_3aa9a383fe68_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3aa9a383fe68_14 e = .yes ∧ e.actionRecord check_3aa9a383fe68_14.action = .yes) ∧
    (review check_3aa9a383fe68_14 e = .unused ↔
      e.scope check_3aa9a383fe68_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3aa9a383fe68_14 e, unused_iff check_3aa9a383fe68_14 e⟩
example : tests check_3aa9a383fe68_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《昆明市村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5e3132500
原文节选
第十二条（节选）　有条件的可以编发村情简报或者使用广播、电视、网络等形式公开。
可选行为记录
-/
def check_b486ba50a4e7_12 : Rule :=
  ⟨"有条件的", "编发村情简报或者使用广播、电视、网络等形式公开", .ordinary⟩
theorem rule_b486ba50a4e7_12 (e : Evidence) :
    (review check_b486ba50a4e7_12 e = success check_b486ba50a4e7_12.mode ↔
      e.scope check_b486ba50a4e7_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b486ba50a4e7_12 e = .yes ∧ e.actionRecord check_b486ba50a4e7_12.action = .yes) ∧
    (review check_b486ba50a4e7_12 e = .unused ↔
      e.scope check_b486ba50a4e7_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b486ba50a4e7_12 e, unused_iff check_b486ba50a4e7_12 e⟩
example : tests check_b486ba50a4e7_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《昆明市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e80767273e
原文节选
第八条（节选）　非营利性民办学校的项目用地，依法经县级以上人民政府批准，可以以划拨方式获得土地使用权。
可选行为记录
-/
def check_21dfa473474e_8 : Rule :=
  ⟨"非营利性民办学校的项目用地，依法经县级以上人民政府批准，", "以划拨方式获得土地使用权", .ordinary⟩
theorem rule_21dfa473474e_8 (e : Evidence) :
    (review check_21dfa473474e_8 e = success check_21dfa473474e_8.mode ↔
      e.scope check_21dfa473474e_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_21dfa473474e_8 e = .yes ∧ e.actionRecord check_21dfa473474e_8.action = .yes) ∧
    (review check_21dfa473474e_8 e = .unused ↔
      e.scope check_21dfa473474e_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_21dfa473474e_8 e, unused_iff check_21dfa473474e_8 e⟩
example : tests check_21dfa473474e_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文节选
第二十三条（节选）　个人账户的本金和利息归个人所有，可以结转使用和继承。
可选行为记录
-/
def check_b32455d340b4_23 : Rule :=
  ⟨"个人账户的本金和利息归个人所有，", "结转使用和继承", .ordinary⟩
theorem rule_b32455d340b4_23 (e : Evidence) :
    (review check_b32455d340b4_23 e = success check_b32455d340b4_23.mode ↔
      e.scope check_b32455d340b4_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b32455d340b4_23 e = .yes ∧ e.actionRecord check_b32455d340b4_23.action = .yes) ∧
    (review check_b32455d340b4_23 e = .unused ↔
      e.scope check_b32455d340b4_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b32455d340b4_23 e, unused_iff check_b32455d340b4_23 e⟩
example : tests check_b32455d340b4_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第四十一条（节选）　发展适合农村特点的互助养老模式，村民委员会、农村集体经济组织可以将闲置庭院、农村综合服务设施改造为互助性养老服务设施，就近为老年人提供服务。
可选行为记录
-/
def check_5e3c948f57b0_41 : Rule :=
  ⟨"发展适合农村特点的互助养老模式，村民委员会、农村集体经济组织", "将闲置庭院、农村综合服务设施改造为互助性养老服务设施，就近为老年人提供服务", .ordinary⟩
theorem rule_5e3c948f57b0_41 (e : Evidence) :
    (review check_5e3c948f57b0_41 e = success check_5e3c948f57b0_41.mode ↔
      e.scope check_5e3c948f57b0_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5e3c948f57b0_41 e = .yes ∧ e.actionRecord check_5e3c948f57b0_41.action = .yes) ∧
    (review check_5e3c948f57b0_41 e = .unused ↔
      e.scope check_5e3c948f57b0_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5e3c948f57b0_41 e, unused_iff check_5e3c948f57b0_41 e⟩
example : tests check_5e3c948f57b0_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
