import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文节选
第四十六条（节选）　省人民代表大会常务委员会作出重大事项决定，听取和审议省人民政府、省高级人民法院和省人民检察院的专项工作报告，组织对有关法律、法规实施情况进行执法检查，可以根据代表建议、批评和意见中集中反映的问题确定议题。
可选行为记录
-/
def check_3cdd77cc9c63_46 : Rule :=
  ⟨"省人民代表大会常务委员会作出重大事项决定，听取和审议省人民政府、省高级人民法院和省人民检察院的专项工作报告，组织对有关法律、法规实施情况进行执法检查，", "根据代表建议、批评和意见中集中反映的问题确定议题", .ordinary⟩
theorem rule_3cdd77cc9c63_46 (e : Evidence) :
    (review check_3cdd77cc9c63_46 e = success check_3cdd77cc9c63_46.mode ↔
      e.scope check_3cdd77cc9c63_46.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3cdd77cc9c63_46 e = .yes ∧ e.actionRecord check_3cdd77cc9c63_46.action = .yes) ∧
    (review check_3cdd77cc9c63_46 e = .unused ↔
      e.scope check_3cdd77cc9c63_46.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3cdd77cc9c63_46 e, unused_iff check_3cdd77cc9c63_46 e⟩
example : tests check_3cdd77cc9c63_46 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第十九条（节选）　常务委员会表决人事任免案时逐人表决，视情况也可以合并表决。
可选行为记录
-/
def check_8e9e37f1adf5_19 : Rule :=
  ⟨"常务委员会表决人事任免案时逐人表决，视情况也", "合并表决", .ordinary⟩
theorem rule_8e9e37f1adf5_19 (e : Evidence) :
    (review check_8e9e37f1adf5_19 e = success check_8e9e37f1adf5_19.mode ↔
      e.scope check_8e9e37f1adf5_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8e9e37f1adf5_19 e = .yes ∧ e.actionRecord check_8e9e37f1adf5_19.action = .yes) ∧
    (review check_8e9e37f1adf5_19 e = .unused ↔
      e.scope check_8e9e37f1adf5_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8e9e37f1adf5_19 e, unused_iff check_8e9e37f1adf5_19 e⟩
example : tests check_8e9e37f1adf5_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第三十六条（节选）　副主任受主任的委托，可以代行主任的部分职权。
可选行为记录
-/
def check_091aa65d4696_36 : Rule :=
  ⟨"副主任受主任的委托，", "代行主任的部分职权", .ordinary⟩
theorem rule_091aa65d4696_36 (e : Evidence) :
    (review check_091aa65d4696_36 e = success check_091aa65d4696_36.mode ↔
      e.scope check_091aa65d4696_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_091aa65d4696_36 e = .yes ∧ e.actionRecord check_091aa65d4696_36.action = .yes) ∧
    (review check_091aa65d4696_36 e = .unused ↔
      e.scope check_091aa65d4696_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_091aa65d4696_36 e, unused_iff check_091aa65d4696_36 e⟩
example : tests check_091aa65d4696_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第二十七条（节选）　拟提请常务委员会全体会议表决的议案，如果组成人员意见分歧较大，主任会议可以决定该议案暂不交付表决。
可选行为记录
-/
def check_b7c33371cae0_27 : Rule :=
  ⟨"拟提请常务委员会全体会议表决的议案，如果组成人员意见分歧较大，主任会议", "决定该议案暂不交付表决", .ordinary⟩
theorem rule_b7c33371cae0_27 (e : Evidence) :
    (review check_b7c33371cae0_27 e = success check_b7c33371cae0_27.mode ↔
      e.scope check_b7c33371cae0_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b7c33371cae0_27 e = .yes ∧ e.actionRecord check_b7c33371cae0_27.action = .yes) ∧
    (review check_b7c33371cae0_27 e = .unused ↔
      e.scope check_b7c33371cae0_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b7c33371cae0_27 e, unused_iff check_b7c33371cae0_27 e⟩
example : tests check_b7c33371cae0_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第三十六条（节选）　常务委员会全体会议听取报告后，召开分组会议对报告进行审议，也可以召开联组会议或者全体会议进行审议。
可选行为记录
-/
def check_b7c33371cae0_36 : Rule :=
  ⟨"常务委员会全体会议听取报告后，召开分组会议对报告进行审议，也", "召开联组会议或者全体会议进行审议", .ordinary⟩
theorem rule_b7c33371cae0_36 (e : Evidence) :
    (review check_b7c33371cae0_36 e = success check_b7c33371cae0_36.mode ↔
      e.scope check_b7c33371cae0_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b7c33371cae0_36 e = .yes ∧ e.actionRecord check_b7c33371cae0_36.action = .yes) ∧
    (review check_b7c33371cae0_36 e = .unused ↔
      e.scope check_b7c33371cae0_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b7c33371cae0_36 e, unused_iff check_b7c33371cae0_36 e⟩
example : tests check_b7c33371cae0_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第五十条（节选）　人事任免案逐人表决，根据情况也可以合并表决。
可选行为记录
-/
def check_b7c33371cae0_50 : Rule :=
  ⟨"人事任免案逐人表决，根据情况也", "合并表决", .ordinary⟩
theorem rule_b7c33371cae0_50 (e : Evidence) :
    (review check_b7c33371cae0_50 e = success check_b7c33371cae0_50.mode ↔
      e.scope check_b7c33371cae0_50.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b7c33371cae0_50 e = .yes ∧ e.actionRecord check_b7c33371cae0_50.action = .yes) ∧
    (review check_b7c33371cae0_50 e = .unused ↔
      e.scope check_b7c33371cae0_50.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b7c33371cae0_50 e, unused_iff check_b7c33371cae0_50 e⟩
example : tests check_b7c33371cae0_50 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文节选
第三十一条（节选）　在合同有效期内，经双方协商一致，可以变更或者解除工资集体合同。
可选行为记录
-/
def check_fa111cf5f5b2_31 : Rule :=
  ⟨"在合同有效期内，经双方协商一致，", "变更或者解除工资集体合同", .ordinary⟩
theorem rule_fa111cf5f5b2_31 (e : Evidence) :
    (review check_fa111cf5f5b2_31 e = success check_fa111cf5f5b2_31.mode ↔
      e.scope check_fa111cf5f5b2_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_fa111cf5f5b2_31 e = .yes ∧ e.actionRecord check_fa111cf5f5b2_31.action = .yes) ∧
    (review check_fa111cf5f5b2_31 e = .unused ↔
      e.scope check_fa111cf5f5b2_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_fa111cf5f5b2_31 e, unused_iff check_fa111cf5f5b2_31 e⟩
example : tests check_fa111cf5f5b2_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d4d517067d
原文节选
第二十三条（节选）　养老机构、居家养老服务组织、老年大学等可以结合自身条件，将老年人阅读纳入服务内容，组织开展阅读活动。
可选行为记录
-/
def check_62cb0aeb1fbb_23 : Rule :=
  ⟨"养老机构、居家养老服务组织、老年大学等", "结合自身条件，将老年人阅读纳入服务内容，组织开展阅读活动", .ordinary⟩
theorem rule_62cb0aeb1fbb_23 (e : Evidence) :
    (review check_62cb0aeb1fbb_23 e = success check_62cb0aeb1fbb_23.mode ↔
      e.scope check_62cb0aeb1fbb_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_62cb0aeb1fbb_23 e = .yes ∧ e.actionRecord check_62cb0aeb1fbb_23.action = .yes) ∧
    (review check_62cb0aeb1fbb_23 e = .unused ↔
      e.scope check_62cb0aeb1fbb_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_62cb0aeb1fbb_23 e, unused_iff check_62cb0aeb1fbb_23 e⟩
example : tests check_62cb0aeb1fbb_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765d47c2f0fac
原文节选
第十七条（节选）　支持农业生产、农业基础设施建设、农业装备保障能力建设和农村社会事业发展的有关财政资金项目和中央预算内投资项目，可以委托和安排有条件的农民专业合作社实施。
可选委托记录
-/
def check_ea300d78147b_17 : Rule :=
  ⟨"支持农业生产、农业基础设施建设、农业装备保障能力建设和农村社会事业发展的有关财政资金项目和中央预算内投资项目，", "委托和安排有条件的农民专业合作社实施", .delegate⟩
theorem rule_ea300d78147b_17 (e : Evidence) :
    (review check_ea300d78147b_17 e = success check_ea300d78147b_17.mode ↔
      e.scope check_ea300d78147b_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ea300d78147b_17 e = .yes ∧ e.actionRecord check_ea300d78147b_17.action = .yes) ∧
    (review check_ea300d78147b_17 e = .unused ↔
      e.scope check_ea300d78147b_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ea300d78147b_17 e, unused_iff check_ea300d78147b_17 e⟩
example : tests check_ea300d78147b_17 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第十八条（节选）　选举乡、镇人民代表大会代表的选区，可以按行政村、社区、机关、团体、学校、企业事业单位单独或者联合划分选区。
可选行为记录
-/
def check_4d4f4eb0ccae_18 : Rule :=
  ⟨"选举乡、镇人民代表大会代表的选区，", "按行政村、社区、机关、团体、学校、企业事业单位单独或者联合划分选区", .ordinary⟩
theorem rule_4d4f4eb0ccae_18 (e : Evidence) :
    (review check_4d4f4eb0ccae_18 e = success check_4d4f4eb0ccae_18.mode ↔
      e.scope check_4d4f4eb0ccae_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4d4f4eb0ccae_18 e = .yes ∧ e.actionRecord check_4d4f4eb0ccae_18.action = .yes) ∧
    (review check_4d4f4eb0ccae_18 e = .unused ↔
      e.scope check_4d4f4eb0ccae_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4d4f4eb0ccae_18 e, unused_iff check_4d4f4eb0ccae_18 e⟩
example : tests check_4d4f4eb0ccae_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c
原文节选
第二十一条（节选）　设区的市、县级人民政府依据城市更新专项规划和片区策划，可以将区域综合性城市更新项目或者多个城市更新项目划定为一个城市更新实施单元，统一规划、统筹实施，并确定与实施单元范围相适应的主体作为实施单元统筹主体。
可选行为记录
-/
def check_4f5332f62436_21 : Rule :=
  ⟨"设区的市、县级人民政府依据城市更新专项规划和片区策划，", "将区域综合性城市更新项目或者多个城市更新项目划定为一个城市更新实施单元，统一规划、统筹实施，并确定与实施单元范围相适应的主体作为实施单元统筹主体", .ordinary⟩
theorem rule_4f5332f62436_21 (e : Evidence) :
    (review check_4f5332f62436_21 e = success check_4f5332f62436_21.mode ↔
      e.scope check_4f5332f62436_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4f5332f62436_21 e = .yes ∧ e.actionRecord check_4f5332f62436_21.action = .yes) ∧
    (review check_4f5332f62436_21 e = .unused ↔
      e.scope check_4f5332f62436_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4f5332f62436_21 e, unused_iff check_4f5332f62436_21 e⟩
example : tests check_4f5332f62436_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e0fd3504
原文节选
第十三条（节选）　居民委员会成员的候选人由18周岁以上的居民10人以上或户代表、居民小组代表5人以上联合提名，也可以由居民代表会议推荐。
可选行为记录
-/
def check_01a905e14c02_13 : Rule :=
  ⟨"居民委员会成员的候选人由18周岁以上的居民10人以上或户代表、居民小组代表5人以上联合提名，也", "由居民代表会议推荐", .ordinary⟩
theorem rule_01a905e14c02_13 (e : Evidence) :
    (review check_01a905e14c02_13 e = success check_01a905e14c02_13.mode ↔
      e.scope check_01a905e14c02_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_01a905e14c02_13 e = .yes ∧ e.actionRecord check_01a905e14c02_13.action = .yes) ∧
    (review check_01a905e14c02_13 e = .unused ↔
      e.scope check_01a905e14c02_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_01a905e14c02_13 e, unused_iff check_01a905e14c02_13 e⟩
example : tests check_01a905e14c02_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b
原文节选
第十四条（节选）　村民代表的任期与村民委员会相同，可以连选连任。
可选行为记录
-/
def check_496b186005d9_14 : Rule :=
  ⟨"村民代表的任期与村民委员会相同，", "连选连任", .ordinary⟩
theorem rule_496b186005d9_14 (e : Evidence) :
    (review check_496b186005d9_14 e = success check_496b186005d9_14.mode ↔
      e.scope check_496b186005d9_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_496b186005d9_14 e = .yes ∧ e.actionRecord check_496b186005d9_14.action = .yes) ∧
    (review check_496b186005d9_14 e = .unused ↔
      e.scope check_496b186005d9_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_496b186005d9_14 e, unused_iff check_496b186005d9_14 e⟩
example : tests check_496b186005d9_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第十二条（节选）　农村集体所有的森林资源，由农村集体经济组织经营，也可以依法实行股份制经营或者承包经营。
可选行为记录
-/
def check_06e6f8ea9e51_12 : Rule :=
  ⟨"农村集体所有的森林资源，由农村集体经济组织经营，也", "依法实行股份制经营或者承包经营", .ordinary⟩
theorem rule_06e6f8ea9e51_12 (e : Evidence) :
    (review check_06e6f8ea9e51_12 e = success check_06e6f8ea9e51_12.mode ↔
      e.scope check_06e6f8ea9e51_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_06e6f8ea9e51_12 e = .yes ∧ e.actionRecord check_06e6f8ea9e51_12.action = .yes) ∧
    (review check_06e6f8ea9e51_12 e = .unused ↔
      e.scope check_06e6f8ea9e51_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_06e6f8ea9e51_12 e, unused_iff check_06e6f8ea9e51_12 e⟩
example : tests check_06e6f8ea9e51_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第三十二条（节选）　国家所有和集体所有的宜林荒山荒地可以由集体或者个人承包造林。
可选行为记录
-/
def check_06e6f8ea9e51_32 : Rule :=
  ⟨"国家所有和集体所有的宜林荒山荒地", "由集体或者个人承包造林", .ordinary⟩
theorem rule_06e6f8ea9e51_32 (e : Evidence) :
    (review check_06e6f8ea9e51_32 e = success check_06e6f8ea9e51_32.mode ↔
      e.scope check_06e6f8ea9e51_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_06e6f8ea9e51_32 e = .yes ∧ e.actionRecord check_06e6f8ea9e51_32.action = .yes) ∧
    (review check_06e6f8ea9e51_32 e = .unused ↔
      e.scope check_06e6f8ea9e51_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_06e6f8ea9e51_32 e, unused_iff check_06e6f8ea9e51_32 e⟩
example : tests check_06e6f8ea9e51_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第十九条（节选）　成年人驾驶自行车可以载1名12周岁以下儿童。
可选行为记录
-/
def check_4729a5747ba5_19 : Rule :=
  ⟨"成年人驾驶自行车", "载1名12周岁以下儿童", .ordinary⟩
theorem rule_4729a5747ba5_19 (e : Evidence) :
    (review check_4729a5747ba5_19 e = success check_4729a5747ba5_19.mode ↔
      e.scope check_4729a5747ba5_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4729a5747ba5_19 e = .yes ∧ e.actionRecord check_4729a5747ba5_19.action = .yes) ∧
    (review check_4729a5747ba5_19 e = .unused ↔
      e.scope check_4729a5747ba5_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4729a5747ba5_19 e, unused_iff check_4729a5747ba5_19 e⟩
example : tests check_4729a5747ba5_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941
原文节选
第二十八条（节选）　县级以上人民政府监察机关对有关行政监督部门在工程建设项目招标投标活动中的执法行为实施监察，可以对工程建设项目招标投标活动现场监督、检查。
可选行为记录
-/
def check_18b91f7b3923_28 : Rule :=
  ⟨"县级以上人民政府监察机关对有关行政监督部门在工程建设项目招标投标活动中的执法行为实施监察，", "对工程建设项目招标投标活动现场监督、检查", .ordinary⟩
theorem rule_18b91f7b3923_28 (e : Evidence) :
    (review check_18b91f7b3923_28 e = success check_18b91f7b3923_28.mode ↔
      e.scope check_18b91f7b3923_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_18b91f7b3923_28 e = .yes ∧ e.actionRecord check_18b91f7b3923_28.action = .yes) ∧
    (review check_18b91f7b3923_28 e = .unused ↔
      e.scope check_18b91f7b3923_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_18b91f7b3923_28 e, unused_iff check_18b91f7b3923_28 e⟩
example : tests check_18b91f7b3923_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c417cd591ba3
原文节选
第十一条（节选）　从事教育督导的工作量以及工作实绩，可以作为督学晋升专业技术职称的业绩成果。
可选行为记录
-/
def check_27bb3d4d71c2_11 : Rule :=
  ⟨"从事教育督导的工作量以及工作实绩，", "作为督学晋升专业技术职称的业绩成果", .ordinary⟩
theorem rule_27bb3d4d71c2_11 (e : Evidence) :
    (review check_27bb3d4d71c2_11 e = success check_27bb3d4d71c2_11.mode ↔
      e.scope check_27bb3d4d71c2_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_27bb3d4d71c2_11 e = .yes ∧ e.actionRecord check_27bb3d4d71c2_11.action = .yes) ∧
    (review check_27bb3d4d71c2_11 e = .unused ↔
      e.scope check_27bb3d4d71c2_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_27bb3d4d71c2_11 e, unused_iff check_27bb3d4d71c2_11 e⟩
example : tests check_27bb3d4d71c2_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第四条（节选）　村民委员会主任、副主任和委员，由本村选民直接选举产生，可以连选连任。
可选行为记录
-/
def check_f0dd1ae32a6b_4 : Rule :=
  ⟨"村民委员会主任、副主任和委员，由本村选民直接选举产生，", "连选连任", .ordinary⟩
theorem rule_f0dd1ae32a6b_4 (e : Evidence) :
    (review check_f0dd1ae32a6b_4 e = success check_f0dd1ae32a6b_4.mode ↔
      e.scope check_f0dd1ae32a6b_4.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f0dd1ae32a6b_4 e = .yes ∧ e.actionRecord check_f0dd1ae32a6b_4.action = .yes) ∧
    (review check_f0dd1ae32a6b_4 e = .unused ↔
      e.scope check_f0dd1ae32a6b_4.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f0dd1ae32a6b_4 e, unused_iff check_f0dd1ae32a6b_4 e⟩
example : tests check_f0dd1ae32a6b_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省永久性生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9
原文节选
第二十六条（节选）　设区的市人民政府、县级人民政府设立的森林生态效益补偿资金，可以配套用于永久性生态公益林的保护。
可选行为记录
-/
def check_52ff6c746df4_26 : Rule :=
  ⟨"设区的市人民政府、县级人民政府设立的森林生态效益补偿资金，", "配套用于永久性生态公益林的保护", .ordinary⟩
theorem rule_52ff6c746df4_26 (e : Evidence) :
    (review check_52ff6c746df4_26 e = success check_52ff6c746df4_26.mode ↔
      e.scope check_52ff6c746df4_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_52ff6c746df4_26 e = .yes ∧ e.actionRecord check_52ff6c746df4_26.action = .yes) ∧
    (review check_52ff6c746df4_26 e = .unused ↔
      e.scope check_52ff6c746df4_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_52ff6c746df4_26 e, unused_iff check_52ff6c746df4_26 e⟩
example : tests check_52ff6c746df4_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6f9470b0
原文节选
第十条（节选）　高等学校、研究开发机构在编制计划内，可以自主设定科研岗位，自主公开招聘各类科技创新人才。
可选行为记录
-/
def check_e0be0ffad8fe_10 : Rule :=
  ⟨"高等学校、研究开发机构在编制计划内，", "自主设定科研岗位，自主公开招聘各类科技创新人才", .ordinary⟩
theorem rule_e0be0ffad8fe_10 (e : Evidence) :
    (review check_e0be0ffad8fe_10 e = success check_e0be0ffad8fe_10.mode ↔
      e.scope check_e0be0ffad8fe_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e0be0ffad8fe_10 e = .yes ∧ e.actionRecord check_e0be0ffad8fe_10.action = .yes) ∧
    (review check_e0be0ffad8fe_10 e = .unused ↔
      e.scope check_e0be0ffad8fe_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e0be0ffad8fe_10 e, unused_iff check_e0be0ffad8fe_10 e⟩
example : tests check_e0be0ffad8fe_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6f9470b0
原文节选
第十四条（节选）　科技资源管理单位对外提供开放共享服务，可以按照成本补偿和非盈利性原则收取适当费用，并纳入单位预算统一管理。
可选行为记录
-/
def check_e0be0ffad8fe_14 : Rule :=
  ⟨"科技资源管理单位对外提供开放共享服务，", "按照成本补偿和非盈利性原则收取适当费用，并纳入单位预算统一管理", .ordinary⟩
theorem rule_e0be0ffad8fe_14 (e : Evidence) :
    (review check_e0be0ffad8fe_14 e = success check_e0be0ffad8fe_14.mode ↔
      e.scope check_e0be0ffad8fe_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e0be0ffad8fe_14 e = .yes ∧ e.actionRecord check_e0be0ffad8fe_14.action = .yes) ∧
    (review check_e0be0ffad8fe_14 e = .unused ↔
      e.scope check_e0be0ffad8fe_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e0be0ffad8fe_14 e, unused_iff check_e0be0ffad8fe_14 e⟩
example : tests check_e0be0ffad8fe_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6f9470b0
原文节选
第二十六条（节选）　高等学校、研究开发机构和企业可以采取知识产权入股、科技成果折股、收益分成或者股权奖励等方式，对完成职务成果的科研人员进行奖励。
可选行为记录
-/
def check_e0be0ffad8fe_26 : Rule :=
  ⟨"高等学校、研究开发机构和企业", "采取知识产权入股、科技成果折股、收益分成或者股权奖励等方式，对完成职务成果的科研人员进行奖励", .ordinary⟩
theorem rule_e0be0ffad8fe_26 (e : Evidence) :
    (review check_e0be0ffad8fe_26 e = success check_e0be0ffad8fe_26.mode ↔
      e.scope check_e0be0ffad8fe_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e0be0ffad8fe_26 e = .yes ∧ e.actionRecord check_e0be0ffad8fe_26.action = .yes) ∧
    (review check_e0be0ffad8fe_26 e = .unused ↔
      e.scope check_e0be0ffad8fe_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e0be0ffad8fe_26 e, unused_iff check_e0be0ffad8fe_26 e⟩
example : tests check_e0be0ffad8fe_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
