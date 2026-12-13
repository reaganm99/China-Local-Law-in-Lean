import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第十二条（节选）　市人民代表大会常务委员会主任会议根据各代表团提出的意见，可以对主席团和秘书长名单草案、会议议程草案以及会议的其他准备事项提出调整意见，提请预备会议审议。
可选行为记录
-/
def check_f5f90def05f0_12 : Rule :=
  ⟨"市人民代表大会常务委员会主任会议根据各代表团提出的意见，", "对主席团和秘书长名单草案、会议议程草案以及会议的其他准备事项提出调整意见，提请预备会议审议", .ordinary⟩
theorem rule_f5f90def05f0_12 (e : Evidence) :
    (review check_f5f90def05f0_12 e = success check_f5f90def05f0_12.mode ↔
      e.scope check_f5f90def05f0_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f5f90def05f0_12 e = .yes ∧ e.actionRecord check_f5f90def05f0_12.action = .yes) ∧
    (review check_f5f90def05f0_12 e = .unused ↔
      e.scope check_f5f90def05f0_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f5f90def05f0_12 e, unused_iff check_f5f90def05f0_12 e⟩
example : tests check_f5f90def05f0_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第三条（节选）　市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和本省的地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规。
可选行为记录
-/
def check_e18200e5f990_3 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和本省的地方性法规相抵触的前提下，", "对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规", .ordinary⟩
theorem rule_e18200e5f990_3 (e : Evidence) :
    (review check_e18200e5f990_3 e = success check_e18200e5f990_3.mode ↔
      e.scope check_e18200e5f990_3.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e18200e5f990_3 e = .yes ∧ e.actionRecord check_e18200e5f990_3.action = .yes) ∧
    (review check_e18200e5f990_3 e = .unused ↔
      e.scope check_e18200e5f990_3.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e18200e5f990_3 e, unused_iff check_e18200e5f990_3 e⟩
example : tests check_e18200e5f990_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
原文节选
第九条（节选）　举办者可以以资金、实物、以有偿方式取得的国有土地使用权、知识产权以及其他资产作为办学出资。
可选行为记录
-/
def check_a3f4c0a03ef0_9 : Rule :=
  ⟨"举办者", "以资金、实物、以有偿方式取得的国有土地使用权、知识产权以及其他资产作为办学出资", .ordinary⟩
theorem rule_a3f4c0a03ef0_9 (e : Evidence) :
    (review check_a3f4c0a03ef0_9 e = success check_a3f4c0a03ef0_9.mode ↔
      e.scope check_a3f4c0a03ef0_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a3f4c0a03ef0_9 e = .yes ∧ e.actionRecord check_a3f4c0a03ef0_9.action = .yes) ∧
    (review check_a3f4c0a03ef0_9 e = .unused ↔
      e.scope check_a3f4c0a03ef0_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a3f4c0a03ef0_9 e, unused_iff check_a3f4c0a03ef0_9 e⟩
example : tests check_a3f4c0a03ef0_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
原文节选
第十八条（节选）　民办学校根据实际需要可以依法自主确定专业技术职务岗位，聘任相应岗位的教师。
可选行为记录
-/
def check_a3f4c0a03ef0_18 : Rule :=
  ⟨"民办学校根据实际需要", "依法自主确定专业技术职务岗位，聘任相应岗位的教师", .ordinary⟩
theorem rule_a3f4c0a03ef0_18 (e : Evidence) :
    (review check_a3f4c0a03ef0_18 e = success check_a3f4c0a03ef0_18.mode ↔
      e.scope check_a3f4c0a03ef0_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a3f4c0a03ef0_18 e = .yes ∧ e.actionRecord check_a3f4c0a03ef0_18.action = .yes) ∧
    (review check_a3f4c0a03ef0_18 e = .unused ↔
      e.scope check_a3f4c0a03ef0_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a3f4c0a03ef0_18 e, unused_iff check_a3f4c0a03ef0_18 e⟩
example : tests check_a3f4c0a03ef0_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第十九条（节选）　根据工作需要，可以聘请1名执行秘书。
可选行为记录
-/
def check_eb7a7c354e0f_19 : Rule :=
  ⟨"根据工作需要，", "聘请1名执行秘书", .ordinary⟩
theorem rule_eb7a7c354e0f_19 (e : Evidence) :
    (review check_eb7a7c354e0f_19 e = success check_eb7a7c354e0f_19.mode ↔
      e.scope check_eb7a7c354e0f_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_eb7a7c354e0f_19 e = .yes ∧ e.actionRecord check_eb7a7c354e0f_19.action = .yes) ∧
    (review check_eb7a7c354e0f_19 e = .unused ↔
      e.scope check_eb7a7c354e0f_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_eb7a7c354e0f_19 e, unused_iff check_eb7a7c354e0f_19 e⟩
example : tests check_eb7a7c354e0f_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第二十四条（节选）　业主大会会议、业主委员会活动所需经费、必要的日常办公费用、有关人员津贴等，经业主大会会议通过，可以在物业服务合同中约定或者物业共用部位、共用设施设备经营收益中列支。
可选行为记录
-/
def check_eb7a7c354e0f_24 : Rule :=
  ⟨"业主大会会议、业主委员会活动所需经费、必要的日常办公费用、有关人员津贴等，经业主大会会议通过，", "在物业服务合同中约定或者物业共用部位、共用设施设备经营收益中列支", .ordinary⟩
theorem rule_eb7a7c354e0f_24 (e : Evidence) :
    (review check_eb7a7c354e0f_24 e = success check_eb7a7c354e0f_24.mode ↔
      e.scope check_eb7a7c354e0f_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_eb7a7c354e0f_24 e = .yes ∧ e.actionRecord check_eb7a7c354e0f_24.action = .yes) ∧
    (review check_eb7a7c354e0f_24 e = .unused ↔
      e.scope check_eb7a7c354e0f_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_eb7a7c354e0f_24 e, unused_iff check_eb7a7c354e0f_24 e⟩
example : tests check_eb7a7c354e0f_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
