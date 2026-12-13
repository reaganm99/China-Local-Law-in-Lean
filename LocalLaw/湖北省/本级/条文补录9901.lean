import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第九条（节选）　片区管理机构根据需要，可以提出行使省级、市级管理权限的目录，依照法定程序报省、市人民政府批准后实施，并向社会公布。
可选行为记录
-/
def check_42a3bf1a96dd_9 : Rule :=
  ⟨"片区管理机构根据需要，", "提出行使省级、市级管理权限的目录，依照法定程序报省、市人民政府批准后实施，并向社会公布", .ordinary⟩
theorem rule_42a3bf1a96dd_9 (e : Evidence) :
    (review check_42a3bf1a96dd_9 e = success check_42a3bf1a96dd_9.mode ↔
      e.scope check_42a3bf1a96dd_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_42a3bf1a96dd_9 e = .yes ∧ e.actionRecord check_42a3bf1a96dd_9.action = .yes) ∧
    (review check_42a3bf1a96dd_9 e = .unused ↔
      e.scope check_42a3bf1a96dd_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_42a3bf1a96dd_9 e, unused_iff check_42a3bf1a96dd_9 e⟩
example : tests check_42a3bf1a96dd_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171245662d83392
原文节选
第五十九条（节选）　农村承包土地经营权可以依法向金融机构融资担保、入股从事农业产业化经营。
可选行为记录
-/
def check_e980e999d395_59 : Rule :=
  ⟨"农村承包土地经营权", "依法向金融机构融资担保、入股从事农业产业化经营", .ordinary⟩
theorem rule_e980e999d395_59 (e : Evidence) :
    (review check_e980e999d395_59 e = success check_e980e999d395_59.mode ↔
      e.scope check_e980e999d395_59.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e980e999d395_59 e = .yes ∧ e.actionRecord check_e980e999d395_59.action = .yes) ∧
    (review check_e980e999d395_59 e = .unused ↔
      e.scope check_e980e999d395_59.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e980e999d395_59 e, unused_iff check_e980e999d395_59 e⟩
example : tests check_e980e999d395_59 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171245662d83392
原文节选
第六十一条（节选）　农村集体经济组织在农民自愿前提下，可以依法将有偿收回的闲置宅基地、废弃的集体公益性建设用地转变为集体经营性建设用地入市。
可选行为记录
-/
def check_e980e999d395_61 : Rule :=
  ⟨"农村集体经济组织在农民自愿前提下，", "依法将有偿收回的闲置宅基地、废弃的集体公益性建设用地转变为集体经营性建设用地入市", .ordinary⟩
theorem rule_e980e999d395_61 (e : Evidence) :
    (review check_e980e999d395_61 e = success check_e980e999d395_61.mode ↔
      e.scope check_e980e999d395_61.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e980e999d395_61 e = .yes ∧ e.actionRecord check_e980e999d395_61.action = .yes) ∧
    (review check_e980e999d395_61 e = .unused ↔
      e.scope check_e980e999d395_61.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e980e999d395_61 e, unused_iff check_e980e999d395_61 e⟩
example : tests check_e980e999d395_61 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第三十一条（节选）　常委会在必要时可以临时通知省人民政府及其所属工作部门、省高级人民法院、省人民检察院就有关事项报告工作。
可选行为记录
-/
def check_38997af1f283_31 : Rule :=
  ⟨"常委会在必要时", "临时通知省人民政府及其所属工作部门、省高级人民法院、省人民检察院就有关事项报告工作", .ordinary⟩
theorem rule_38997af1f283_31 (e : Evidence) :
    (review check_38997af1f283_31 e = success check_38997af1f283_31.mode ↔
      e.scope check_38997af1f283_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_38997af1f283_31 e = .yes ∧ e.actionRecord check_38997af1f283_31.action = .yes) ∧
    (review check_38997af1f283_31 e = .unused ↔
      e.scope check_38997af1f283_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_38997af1f283_31 e, unused_iff check_38997af1f283_31 e⟩
example : tests check_38997af1f283_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第八条（节选）　在省人民代表大会会议举行前，常务委员会可以组织代表研读讨论拟提请审议的法规草案，征求代表的意见，并通报会议拟讨论的主要事项的有关情况。
可选行为记录
-/
def check_84590a6880d3_8 : Rule :=
  ⟨"在省人民代表大会会议举行前，常务委员会", "组织代表研读讨论拟提请审议的法规草案，征求代表的意见，并通报会议拟讨论的主要事项的有关情况", .ordinary⟩
theorem rule_84590a6880d3_8 (e : Evidence) :
    (review check_84590a6880d3_8 e = success check_84590a6880d3_8.mode ↔
      e.scope check_84590a6880d3_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_84590a6880d3_8 e = .yes ∧ e.actionRecord check_84590a6880d3_8.action = .yes) ∧
    (review check_84590a6880d3_8 e = .unused ↔
      e.scope check_84590a6880d3_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_84590a6880d3_8 e, unused_iff check_84590a6880d3_8 e⟩
example : tests check_84590a6880d3_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第十五条（节选）　上级工会根据国家有关规定和企业的需要，经与企业协商，可以向区域性、行业性基层工会联合会推荐工会主席、副主席候选人或者推荐工会专职工作人员。
可选行为记录
-/
def check_a5e0560f81e7_15 : Rule :=
  ⟨"上级工会根据国家有关规定和企业的需要，经与企业协商，", "向区域性、行业性基层工会联合会推荐工会主席、副主席候选人或者推荐工会专职工作人员", .ordinary⟩
theorem rule_a5e0560f81e7_15 (e : Evidence) :
    (review check_a5e0560f81e7_15 e = success check_a5e0560f81e7_15.mode ↔
      e.scope check_a5e0560f81e7_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a5e0560f81e7_15 e = .yes ∧ e.actionRecord check_a5e0560f81e7_15.action = .yes) ∧
    (review check_a5e0560f81e7_15 e = .unused ↔
      e.scope check_a5e0560f81e7_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a5e0560f81e7_15 e, unused_iff check_a5e0560f81e7_15 e⟩
example : tests check_a5e0560f81e7_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1fbd254cb
原文节选
第九条（节选）　职工代表任期与职工代表大会届期一致，可以连选连任。
可选行为记录
-/
def check_b9e68fa0a43b_9 : Rule :=
  ⟨"职工代表任期与职工代表大会届期一致，", "连选连任", .ordinary⟩
theorem rule_b9e68fa0a43b_9 (e : Evidence) :
    (review check_b9e68fa0a43b_9 e = success check_b9e68fa0a43b_9.mode ↔
      e.scope check_b9e68fa0a43b_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b9e68fa0a43b_9 e = .yes ∧ e.actionRecord check_b9e68fa0a43b_9.action = .yes) ∧
    (review check_b9e68fa0a43b_9 e = .unused ↔
      e.scope check_b9e68fa0a43b_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b9e68fa0a43b_9 e, unused_iff check_b9e68fa0a43b_9 e⟩
example : tests check_b9e68fa0a43b_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1fbd254cb
原文节选
第二十五条（节选）　其他有限责任公司和股份有限公司董事会成员中可以有职工代表。
可选行为记录
-/
def check_b9e68fa0a43b_25 : Rule :=
  ⟨"其他有限责任公司和股份有限公司董事会成员中", "有职工代表", .ordinary⟩
theorem rule_b9e68fa0a43b_25 (e : Evidence) :
    (review check_b9e68fa0a43b_25 e = success check_b9e68fa0a43b_25.mode ↔
      e.scope check_b9e68fa0a43b_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b9e68fa0a43b_25 e = .yes ∧ e.actionRecord check_b9e68fa0a43b_25.action = .yes) ∧
    (review check_b9e68fa0a43b_25 e = .unused ↔
      e.scope check_b9e68fa0a43b_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b9e68fa0a43b_25 e, unused_iff check_b9e68fa0a43b_25 e⟩
example : tests check_b9e68fa0a43b_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文节选
第十五条（节选）　其他农村公路建设项目，可以由县级人民政府交通主管部门组织进行监理。
可选行为记录
-/
def check_d1ff492bedb4_15 : Rule :=
  ⟨"其他农村公路建设项目，", "由县级人民政府交通主管部门组织进行监理", .ordinary⟩
theorem rule_d1ff492bedb4_15 (e : Evidence) :
    (review check_d1ff492bedb4_15 e = success check_d1ff492bedb4_15.mode ↔
      e.scope check_d1ff492bedb4_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d1ff492bedb4_15 e = .yes ∧ e.actionRecord check_d1ff492bedb4_15.action = .yes) ∧
    (review check_d1ff492bedb4_15 e = .unused ↔
      e.scope check_d1ff492bedb4_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d1ff492bedb4_15 e, unused_iff check_d1ff492bedb4_15 e⟩
example : tests check_d1ff492bedb4_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第三十八条（节选）　在土地承包经营权流转期间，因国家政策重大调整的，经双方协商可以对合同的有关条款作相应修改，或者依法解除合同。
可选行为记录
-/
def check_5f82e110aae9_38 : Rule :=
  ⟨"在土地承包经营权流转期间，因国家政策重大调整的，经双方协商", "对合同的有关条款作相应修改，或者依法解除合同", .ordinary⟩
theorem rule_5f82e110aae9_38 (e : Evidence) :
    (review check_5f82e110aae9_38 e = success check_5f82e110aae9_38.mode ↔
      e.scope check_5f82e110aae9_38.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5f82e110aae9_38 e = .yes ∧ e.actionRecord check_5f82e110aae9_38.action = .yes) ∧
    (review check_5f82e110aae9_38 e = .unused ↔
      e.scope check_5f82e110aae9_38.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5f82e110aae9_38 e, unused_iff check_5f82e110aae9_38 e⟩
example : tests check_5f82e110aae9_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第二十一条（节选）　合理调整贫困地区基本农田保有指标，贫困地区的城乡建设用地增减挂钩指标可以在全省范围内使用。
可选行为记录
-/
def check_26c40f5c1c83_21 : Rule :=
  ⟨"合理调整贫困地区基本农田保有指标，贫困地区的城乡建设用地增减挂钩指标", "在全省范围内使用", .ordinary⟩
theorem rule_26c40f5c1c83_21 (e : Evidence) :
    (review check_26c40f5c1c83_21 e = success check_26c40f5c1c83_21.mode ↔
      e.scope check_26c40f5c1c83_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_26c40f5c1c83_21 e = .yes ∧ e.actionRecord check_26c40f5c1c83_21.action = .yes) ∧
    (review check_26c40f5c1c83_21 e = .unused ↔
      e.scope check_26c40f5c1c83_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_26c40f5c1c83_21 e, unused_iff check_26c40f5c1c83_21 e⟩
example : tests check_26c40f5c1c83_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第十六条（节选）　聚居的少数民族多或者人口居住分散的县、自治县、乡、民族乡，经省人民代表大会常务委员会决定，代表名额可以另加百分之五。
可选行为记录
-/
def check_1baae04b3e56_16 : Rule :=
  ⟨"聚居的少数民族多或者人口居住分散的县、自治县、乡、民族乡，经省人民代表大会常务委员会决定，代表名额", "另加百分之五", .ordinary⟩
theorem rule_1baae04b3e56_16 (e : Evidence) :
    (review check_1baae04b3e56_16 e = success check_1baae04b3e56_16.mode ↔
      e.scope check_1baae04b3e56_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1baae04b3e56_16 e = .yes ∧ e.actionRecord check_1baae04b3e56_16.action = .yes) ∧
    (review check_1baae04b3e56_16 e = .unused ↔
      e.scope check_1baae04b3e56_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1baae04b3e56_16 e, unused_iff check_1baae04b3e56_16 e⟩
example : tests check_1baae04b3e56_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第二十一条（节选）　选区设立选民登记站，办理选民登记，也可以由选举工作人员到选民中进行登记。
可选行为记录
-/
def check_1baae04b3e56_21 : Rule :=
  ⟨"选区设立选民登记站，办理选民登记，也", "由选举工作人员到选民中进行登记", .ordinary⟩
theorem rule_1baae04b3e56_21 (e : Evidence) :
    (review check_1baae04b3e56_21 e = success check_1baae04b3e56_21.mode ↔
      e.scope check_1baae04b3e56_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1baae04b3e56_21 e = .yes ∧ e.actionRecord check_1baae04b3e56_21.action = .yes) ∧
    (review check_1baae04b3e56_21 e = .unused ↔
      e.scope check_1baae04b3e56_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1baae04b3e56_21 e, unused_iff check_1baae04b3e56_21 e⟩
example : tests check_1baae04b3e56_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文节选
第三十七条（节选）　实行阶梯式水价和超定额加价的地区，可以在合理核定各级水量基数的情况下，适当扩大各级水量间的差价，促进节约用水。
可选行为记录
-/
def check_8d89cff50cae_37 : Rule :=
  ⟨"实行阶梯式水价和超定额加价的地区，", "在合理核定各级水量基数的情况下，适当扩大各级水量间的差价，促进节约用水", .ordinary⟩
theorem rule_8d89cff50cae_37 (e : Evidence) :
    (review check_8d89cff50cae_37 e = success check_8d89cff50cae_37.mode ↔
      e.scope check_8d89cff50cae_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8d89cff50cae_37 e = .yes ∧ e.actionRecord check_8d89cff50cae_37.action = .yes) ∧
    (review check_8d89cff50cae_37 e = .unused ↔
      e.scope check_8d89cff50cae_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8d89cff50cae_37 e, unused_iff check_8d89cff50cae_37 e⟩
example : tests check_8d89cff50cae_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第二十五条（节选）　宗教活动场所内可以经销宗教用品、宗教艺术品和宗教出版物，并遵守国家对经销商品、出版物方面的有关规定。
可选行为记录
-/
def check_eb60720ae008_25 : Rule :=
  ⟨"宗教活动场所内", "经销宗教用品、宗教艺术品和宗教出版物，并遵守国家对经销商品、出版物方面的有关规定", .ordinary⟩
theorem rule_eb60720ae008_25 (e : Evidence) :
    (review check_eb60720ae008_25 e = success check_eb60720ae008_25.mode ↔
      e.scope check_eb60720ae008_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_eb60720ae008_25 e = .yes ∧ e.actionRecord check_eb60720ae008_25.action = .yes) ∧
    (review check_eb60720ae008_25 e = .unused ↔
      e.scope check_eb60720ae008_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_eb60720ae008_25 e, unused_iff check_eb60720ae008_25 e⟩
example : tests check_eb60720ae008_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第三十一条（节选）　根据安排，省、设区的市、自治州的人民代表大会代表也可以在本行政区域内跨原选举单位开展专题调研。
可选行为记录
-/
def check_8ce4bcdbcd26_31 : Rule :=
  ⟨"根据安排，省、设区的市、自治州的人民代表大会代表也", "在本行政区域内跨原选举单位开展专题调研", .ordinary⟩
theorem rule_8ce4bcdbcd26_31 (e : Evidence) :
    (review check_8ce4bcdbcd26_31 e = success check_8ce4bcdbcd26_31.mode ↔
      e.scope check_8ce4bcdbcd26_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8ce4bcdbcd26_31 e = .yes ∧ e.actionRecord check_8ce4bcdbcd26_31.action = .yes) ∧
    (review check_8ce4bcdbcd26_31 e = .unused ↔
      e.scope check_8ce4bcdbcd26_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8ce4bcdbcd26_31 e, unused_iff check_8ce4bcdbcd26_31 e⟩
example : tests check_8ce4bcdbcd26_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128060c5b47ba
原文节选
第十九条（节选）　台湾同胞投资者可以获得各级人民政府和有关团体颁发的荣誉证书和授予的荣誉称号。
可选行为记录
-/
def check_fad502b8d07c_19 : Rule :=
  ⟨"台湾同胞投资者", "获得各级人民政府和有关团体颁发的荣誉证书和授予的荣誉称号", .ordinary⟩
theorem rule_fad502b8d07c_19 (e : Evidence) :
    (review check_fad502b8d07c_19 e = success check_fad502b8d07c_19.mode ↔
      e.scope check_fad502b8d07c_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_fad502b8d07c_19 e = .yes ∧ e.actionRecord check_fad502b8d07c_19.action = .yes) ∧
    (review check_fad502b8d07c_19 e = .unused ↔
      e.scope check_fad502b8d07c_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_fad502b8d07c_19 e, unused_iff check_fad502b8d07c_19 e⟩
example : tests check_fad502b8d07c_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb251bc6c0924
原文节选
第三条（节选）　家属聚居区也可以单独成立家属委员会，承担居民委员会的工作。
可选行为记录
-/
def check_8fce6ce59e44_3 : Rule :=
  ⟨"家属聚居区也", "单独成立家属委员会，承担居民委员会的工作", .ordinary⟩
theorem rule_8fce6ce59e44_3 (e : Evidence) :
    (review check_8fce6ce59e44_3 e = success check_8fce6ce59e44_3.mode ↔
      e.scope check_8fce6ce59e44_3.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8fce6ce59e44_3 e = .yes ∧ e.actionRecord check_8fce6ce59e44_3.action = .yes) ∧
    (review check_8fce6ce59e44_3 e = .unused ↔
      e.scope check_8fce6ce59e44_3.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8fce6ce59e44_3 e, unused_iff check_8fce6ce59e44_3 e⟩
example : tests check_8fce6ce59e44_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612070f502b9
原文节选
第十二条（节选）　老年人可以与其近亲属、其他愿意担任监护人的个人或者组织事先协商，以书面形式确定自己的监护人。
可选行为记录
-/
def check_ae7d3f2562ee_12 : Rule :=
  ⟨"老年人", "与其近亲属、其他愿意担任监护人的个人或者组织事先协商，以书面形式确定自己的监护人", .ordinary⟩
theorem rule_ae7d3f2562ee_12 (e : Evidence) :
    (review check_ae7d3f2562ee_12 e = success check_ae7d3f2562ee_12.mode ↔
      e.scope check_ae7d3f2562ee_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ae7d3f2562ee_12 e = .yes ∧ e.actionRecord check_ae7d3f2562ee_12.action = .yes) ∧
    (review check_ae7d3f2562ee_12 e = .unused ↔
      e.scope check_ae7d3f2562ee_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ae7d3f2562ee_12 e, unused_iff check_ae7d3f2562ee_12 e⟩
example : tests check_ae7d3f2562ee_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第四十一条（节选）　县级以上人民政府征兵办公室可以根据需要，按照国家和省有关规定采取政府购买服务的方式开展征兵辅助工作。
可选行为记录
-/
def check_968c326561c4_41 : Rule :=
  ⟨"县级以上人民政府征兵办公室", "根据需要，按照国家和省有关规定采取政府购买服务的方式开展征兵辅助工作", .ordinary⟩
theorem rule_968c326561c4_41 (e : Evidence) :
    (review check_968c326561c4_41 e = success check_968c326561c4_41.mode ↔
      e.scope check_968c326561c4_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_968c326561c4_41 e = .yes ∧ e.actionRecord check_968c326561c4_41.action = .yes) ∧
    (review check_968c326561c4_41 e = .unused ↔
      e.scope check_968c326561c4_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_968c326561c4_41 e, unused_iff check_968c326561c4_41 e⟩
example : tests check_968c326561c4_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省林业管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d37cb345b9
原文节选
第五条（节选）　个人所有的林木，可以依法继承、转让和抵押。
可选行为记录
-/
def check_f689939c800a_5 : Rule :=
  ⟨"个人所有的林木，", "依法继承、转让和抵押", .ordinary⟩
theorem rule_f689939c800a_5 (e : Evidence) :
    (review check_f689939c800a_5 e = success check_f689939c800a_5.mode ↔
      e.scope check_f689939c800a_5.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f689939c800a_5 e = .yes ∧ e.actionRecord check_f689939c800a_5.action = .yes) ∧
    (review check_f689939c800a_5 e = .unused ↔
      e.scope check_f689939c800a_5.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f689939c800a_5 e, unused_iff check_f689939c800a_5 e⟩
example : tests check_f689939c800a_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee5e0a0e511b2
原文节选
第三十六条（节选）　国家高新技术产业开发区支持科学技术人才创新创业的奖金，可以以省人民政府名义统一发放。
可选行为记录
-/
def check_b5e8166d7f08_36 : Rule :=
  ⟨"国家高新技术产业开发区支持科学技术人才创新创业的奖金，", "以省人民政府名义统一发放", .ordinary⟩
theorem rule_b5e8166d7f08_36 (e : Evidence) :
    (review check_b5e8166d7f08_36 e = success check_b5e8166d7f08_36.mode ↔
      e.scope check_b5e8166d7f08_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b5e8166d7f08_36 e = .yes ∧ e.actionRecord check_b5e8166d7f08_36.action = .yes) ∧
    (review check_b5e8166d7f08_36 e = .unused ↔
      e.scope check_b5e8166d7f08_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b5e8166d7f08_36 e, unused_iff check_b5e8166d7f08_36 e⟩
example : tests check_b5e8166d7f08_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b59fe12d62134
原文节选
第九条（节选）　红十字会可以吸收自愿参与红十字事业的社会各界人士为志愿者，协助红十字会开展工作。
可选行为记录
-/
def check_0bf31ff8f023_9 : Rule :=
  ⟨"红十字会", "吸收自愿参与红十字事业的社会各界人士为志愿者，协助红十字会开展工作", .ordinary⟩
theorem rule_0bf31ff8f023_9 (e : Evidence) :
    (review check_0bf31ff8f023_9 e = success check_0bf31ff8f023_9.mode ↔
      e.scope check_0bf31ff8f023_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0bf31ff8f023_9 e = .yes ∧ e.actionRecord check_0bf31ff8f023_9.action = .yes) ∧
    (review check_0bf31ff8f023_9 e = .unused ↔
      e.scope check_0bf31ff8f023_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0bf31ff8f023_9 e, unused_iff check_0bf31ff8f023_9 e⟩
example : tests check_0bf31ff8f023_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文节选
第三十三条（节选）　集体合同期限届满前九十日内，任何一方均可以向另一方书面提出续订或者重新签订的协商要求。
可选行为记录
-/
def check_a22c73038ed0_33 : Rule :=
  ⟨"集体合同期限届满前九十日内，任何一方均", "向另一方书面提出续订或者重新签订的协商要求", .ordinary⟩
theorem rule_a22c73038ed0_33 (e : Evidence) :
    (review check_a22c73038ed0_33 e = success check_a22c73038ed0_33.mode ↔
      e.scope check_a22c73038ed0_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a22c73038ed0_33 e = .yes ∧ e.actionRecord check_a22c73038ed0_33.action = .yes) ∧
    (review check_a22c73038ed0_33 e = .unused ↔
      e.scope check_a22c73038ed0_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a22c73038ed0_33 e, unused_iff check_a22c73038ed0_33 e⟩
example : tests check_a22c73038ed0_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第二十九条（节选）　县级以上人民政府文化主管部门对本级人民政府批准公布的非物质文化遗产代表性项目，可以认定代表性传承人和保护单位。
可选行为记录
-/
def check_2bdfbe7f95fd_29 : Rule :=
  ⟨"县级以上人民政府文化主管部门对本级人民政府批准公布的非物质文化遗产代表性项目，", "认定代表性传承人和保护单位", .ordinary⟩
theorem rule_2bdfbe7f95fd_29 (e : Evidence) :
    (review check_2bdfbe7f95fd_29 e = success check_2bdfbe7f95fd_29.mode ↔
      e.scope check_2bdfbe7f95fd_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2bdfbe7f95fd_29 e = .yes ∧ e.actionRecord check_2bdfbe7f95fd_29.action = .yes) ∧
    (review check_2bdfbe7f95fd_29 e = .unused ↔
      e.scope check_2bdfbe7f95fd_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2bdfbe7f95fd_29 e, unused_iff check_2bdfbe7f95fd_29 e⟩
example : tests check_2bdfbe7f95fd_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第三十五条（节选）　在不影响安全的情况下，高速公路桥梁桥下空间可以用于绿化和绿道建设等公益用途。
可选行为记录
-/
def check_b3ba3e7c2f82_35 : Rule :=
  ⟨"在不影响安全的情况下，高速公路桥梁桥下空间", "用于绿化和绿道建设等公益用途", .ordinary⟩
theorem rule_b3ba3e7c2f82_35 (e : Evidence) :
    (review check_b3ba3e7c2f82_35 e = success check_b3ba3e7c2f82_35.mode ↔
      e.scope check_b3ba3e7c2f82_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b3ba3e7c2f82_35 e = .yes ∧ e.actionRecord check_b3ba3e7c2f82_35.action = .yes) ∧
    (review check_b3ba3e7c2f82_35 e = .unused ↔
      e.scope check_b3ba3e7c2f82_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b3ba3e7c2f82_35 e, unused_iff check_b3ba3e7c2f82_35 e⟩
example : tests check_b3ba3e7c2f82_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
