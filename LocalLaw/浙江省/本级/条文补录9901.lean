import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文节选
第三十四条（节选）　具备条件的乡镇可以设乡镇人民代表大会办事机构，或者与乡镇相关综合办事机构合署办公，并配备专职工作人员。
可选行为记录
-/
def check_9b4fa6d2f573_34 : Rule :=
  ⟨"具备条件的乡镇", "设乡镇人民代表大会办事机构，或者与乡镇相关综合办事机构合署办公，并配备专职工作人员", .ordinary⟩
theorem rule_9b4fa6d2f573_34 (e : Evidence) :
    (review check_9b4fa6d2f573_34 e = success check_9b4fa6d2f573_34.mode ↔
      e.scope check_9b4fa6d2f573_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9b4fa6d2f573_34 e = .yes ∧ e.actionRecord check_9b4fa6d2f573_34.action = .yes) ∧
    (review check_9b4fa6d2f573_34 e = .unused ↔
      e.scope check_9b4fa6d2f573_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9b4fa6d2f573_34 e, unused_iff check_9b4fa6d2f573_34 e⟩
example : tests check_9b4fa6d2f573_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdf31a3f09
原文节选
第十条（节选）　符合议案基本条件，准备成熟的，也可以在大会闭会期间提出。
可选行为记录
-/
def check_e3cb0d9b003f_10 : Rule :=
  ⟨"符合议案基本条件，准备成熟的，也", "在大会闭会期间提出", .ordinary⟩
theorem rule_e3cb0d9b003f_10 (e : Evidence) :
    (review check_e3cb0d9b003f_10 e = success check_e3cb0d9b003f_10.mode ↔
      e.scope check_e3cb0d9b003f_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e3cb0d9b003f_10 e = .yes ∧ e.actionRecord check_e3cb0d9b003f_10.action = .yes) ∧
    (review check_e3cb0d9b003f_10 e = .unused ↔
      e.scope check_e3cb0d9b003f_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e3cb0d9b003f_10 e, unused_iff check_e3cb0d9b003f_10 e⟩
example : tests check_e3cb0d9b003f_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第二十一条（节选）　省人民代表大会有关专门委员会受主任会议委托，可以就有关议案进行审议，并向主任会议或者常务委员会提出审议报告。
可选行为记录
-/
def check_47248d851c8c_21 : Rule :=
  ⟨"省人民代表大会有关专门委员会受主任会议委托，", "就有关议案进行审议，并向主任会议或者常务委员会提出审议报告", .ordinary⟩
theorem rule_47248d851c8c_21 (e : Evidence) :
    (review check_47248d851c8c_21 e = success check_47248d851c8c_21.mode ↔
      e.scope check_47248d851c8c_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_47248d851c8c_21 e = .yes ∧ e.actionRecord check_47248d851c8c_21.action = .yes) ∧
    (review check_47248d851c8c_21 e = .unused ↔
      e.scope check_47248d851c8c_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_47248d851c8c_21 e, unused_iff check_47248d851c8c_21 e⟩
example : tests check_47248d851c8c_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第二十二条（节选）　提案人可以在常务委员会全体会议、联组会议或者专门委员会会议上对议案作补充说明。
可选行为记录
-/
def check_47248d851c8c_22 : Rule :=
  ⟨"提案人", "在常务委员会全体会议、联组会议或者专门委员会会议上对议案作补充说明", .ordinary⟩
theorem rule_47248d851c8c_22 (e : Evidence) :
    (review check_47248d851c8c_22 e = success check_47248d851c8c_22.mode ↔
      e.scope check_47248d851c8c_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_47248d851c8c_22 e = .yes ∧ e.actionRecord check_47248d851c8c_22.action = .yes) ∧
    (review check_47248d851c8c_22 e = .unused ↔
      e.scope check_47248d851c8c_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_47248d851c8c_22 e, unused_iff check_47248d851c8c_22 e⟩
example : tests check_47248d851c8c_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第十一条（节选）　根据各代表团提出的意见，省人民代表大会常务委员会主任会议可以对会议议程草案、主席团和秘书长名单草案以及其他准备事项提出调整意见，提请预备会议表决。
可选行为记录
-/
def check_c378060d1ceb_11 : Rule :=
  ⟨"根据各代表团提出的意见，省人民代表大会常务委员会主任会议", "对会议议程草案、主席团和秘书长名单草案以及其他准备事项提出调整意见，提请预备会议表决", .ordinary⟩
theorem rule_c378060d1ceb_11 (e : Evidence) :
    (review check_c378060d1ceb_11 e = success check_c378060d1ceb_11.mode ↔
      e.scope check_c378060d1ceb_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c378060d1ceb_11 e = .yes ∧ e.actionRecord check_c378060d1ceb_11.action = .yes) ∧
    (review check_c378060d1ceb_11 e = .unused ↔
      e.scope check_c378060d1ceb_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c378060d1ceb_11 e, unused_iff check_c378060d1ceb_11 e⟩
example : tests check_c378060d1ceb_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第十八条（节选）　秘书处由秘书长和副秘书长若干人组成，可以下设若干工作机构。
可选行为记录
-/
def check_c378060d1ceb_18 : Rule :=
  ⟨"秘书处由秘书长和副秘书长若干人组成，", "下设若干工作机构", .ordinary⟩
theorem rule_c378060d1ceb_18 (e : Evidence) :
    (review check_c378060d1ceb_18 e = success check_c378060d1ceb_18.mode ↔
      e.scope check_c378060d1ceb_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c378060d1ceb_18 e = .yes ∧ e.actionRecord check_c378060d1ceb_18.action = .yes) ∧
    (review check_c378060d1ceb_18 e = .unused ↔
      e.scope check_c378060d1ceb_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c378060d1ceb_18 e, unused_iff check_c378060d1ceb_18 e⟩
example : tests check_c378060d1ceb_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第五十八条（节选）　省人民代表大会认为必要的时候，可以组织关于特定问题的调查委员会。
可选行为记录
-/
def check_c378060d1ceb_58 : Rule :=
  ⟨"省人民代表大会认为必要的时候，", "组织关于特定问题的调查委员会", .ordinary⟩
theorem rule_c378060d1ceb_58 (e : Evidence) :
    (review check_c378060d1ceb_58 e = success check_c378060d1ceb_58.mode ↔
      e.scope check_c378060d1ceb_58.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c378060d1ceb_58 e = .yes ∧ e.actionRecord check_c378060d1ceb_58.action = .yes) ∧
    (review check_c378060d1ceb_58 e = .unused ↔
      e.scope check_c378060d1ceb_58.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c378060d1ceb_58 e, unused_iff check_c378060d1ceb_58 e⟩
example : tests check_c378060d1ceb_58 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第六十三条（节选）　在进行大会发言的省人民代表大会全体会议上，每一代表可以发言两次，第一次不超过十五分钟，第二次不超过五分钟。
可选行为记录
-/
def check_c378060d1ceb_63 : Rule :=
  ⟨"在进行大会发言的省人民代表大会全体会议上，每一代表", "发言两次，第一次不超过十五分钟，第二次不超过五分钟", .ordinary⟩
theorem rule_c378060d1ceb_63 (e : Evidence) :
    (review check_c378060d1ceb_63 e = success check_c378060d1ceb_63.mode ↔
      e.scope check_c378060d1ceb_63.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c378060d1ceb_63 e = .yes ∧ e.actionRecord check_c378060d1ceb_63.action = .yes) ∧
    (review check_c378060d1ceb_63 e = .unused ↔
      e.scope check_c378060d1ceb_63.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c378060d1ceb_63 e, unused_iff check_c378060d1ceb_63 e⟩
example : tests check_c378060d1ceb_63 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第二十条（节选）　对设立后未开业企业和无债权债务企业的注销，可以按照简易程序减少环节、优化流程、缩短时限。
可选行为记录
-/
def check_75335300d542_20 : Rule :=
  ⟨"对设立后未开业企业和无债权债务企业的注销，", "按照简易程序减少环节、优化流程、缩短时限", .ordinary⟩
theorem rule_75335300d542_20 (e : Evidence) :
    (review check_75335300d542_20 e = success check_75335300d542_20.mode ↔
      e.scope check_75335300d542_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_75335300d542_20 e = .yes ∧ e.actionRecord check_75335300d542_20.action = .yes) ∧
    (review check_75335300d542_20 e = .unused ↔
      e.scope check_75335300d542_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_75335300d542_20 e, unused_iff check_75335300d542_20 e⟩
example : tests check_75335300d542_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第二十二条（节选）　对区域评估事项可以实行多评合一、联合评估。
可选行为记录
-/
def check_75335300d542_22 : Rule :=
  ⟨"对区域评估事项", "实行多评合一、联合评估", .ordinary⟩
theorem rule_75335300d542_22 (e : Evidence) :
    (review check_75335300d542_22 e = success check_75335300d542_22.mode ↔
      e.scope check_75335300d542_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_75335300d542_22 e = .yes ∧ e.actionRecord check_75335300d542_22.action = .yes) ∧
    (review check_75335300d542_22 e = .unused ↔
      e.scope check_75335300d542_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_75335300d542_22 e, unused_iff check_75335300d542_22 e⟩
example : tests check_75335300d542_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第四十一条（节选）　申请人可以通过综合管理服务平台一次性递交监管部门需要的标准化电子信息，监管部门通过平台反馈处理结果。
可选行为记录
-/
def check_75335300d542_41 : Rule :=
  ⟨"申请人", "通过综合管理服务平台一次性递交监管部门需要的标准化电子信息，监管部门通过平台反馈处理结果", .ordinary⟩
theorem rule_75335300d542_41 (e : Evidence) :
    (review check_75335300d542_41 e = success check_75335300d542_41.mode ↔
      e.scope check_75335300d542_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_75335300d542_41 e = .yes ∧ e.actionRecord check_75335300d542_41.action = .yes) ∧
    (review check_75335300d542_41 e = .unused ↔
      e.scope check_75335300d542_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_75335300d542_41 e, unused_iff check_75335300d542_41 e⟩
example : tests check_75335300d542_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文节选
第十五条（节选）　简单劳动争议案件可以由一名仲裁员独任仲裁。
可选行为记录
-/
def check_ab03911eb670_15 : Rule :=
  ⟨"简单劳动争议案件", "由一名仲裁员独任仲裁", .ordinary⟩
theorem rule_ab03911eb670_15 (e : Evidence) :
    (review check_ab03911eb670_15 e = success check_ab03911eb670_15.mode ↔
      e.scope check_ab03911eb670_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ab03911eb670_15 e = .yes ∧ e.actionRecord check_ab03911eb670_15.action = .yes) ∧
    (review check_ab03911eb670_15 e = .unused ↔
      e.scope check_ab03911eb670_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ab03911eb670_15 e, unused_iff check_ab03911eb670_15 e⟩
example : tests check_ab03911eb670_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e92c05506e7
原文节选
第七条（节选）　捐赠人可以委托或者指定有关单位或者个人对其捐赠财产的使用、管理进行监督。
可选委托记录
-/
def check_2e8ccd247d08_7 : Rule :=
  ⟨"捐赠人", "委托或者指定有关单位或者个人对其捐赠财产的使用、管理进行监督", .delegate⟩
theorem rule_2e8ccd247d08_7 (e : Evidence) :
    (review check_2e8ccd247d08_7 e = success check_2e8ccd247d08_7.mode ↔
      e.scope check_2e8ccd247d08_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2e8ccd247d08_7 e = .yes ∧ e.actionRecord check_2e8ccd247d08_7.action = .yes) ∧
    (review check_2e8ccd247d08_7 e = .unused ↔
      e.scope check_2e8ccd247d08_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2e8ccd247d08_7 e, unused_iff check_2e8ccd247d08_7 e⟩
example : tests check_2e8ccd247d08_7 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《浙江省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887
原文节选
第十五条（节选）　华侨在本省依法投资经营获得的合法收益和企业清算后的个人资金，可以依法汇往境外。
可选行为记录
-/
def check_eeb3a9097f59_15 : Rule :=
  ⟨"华侨在本省依法投资经营获得的合法收益和企业清算后的个人资金，", "依法汇往境外", .ordinary⟩
theorem rule_eeb3a9097f59_15 (e : Evidence) :
    (review check_eeb3a9097f59_15 e = success check_eeb3a9097f59_15.mode ↔
      e.scope check_eeb3a9097f59_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_eeb3a9097f59_15 e = .yes ∧ e.actionRecord check_eeb3a9097f59_15.action = .yes) ∧
    (review check_eeb3a9097f59_15 e = .unused ↔
      e.scope check_eeb3a9097f59_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_eeb3a9097f59_15 e, unused_iff check_eeb3a9097f59_15 e⟩
example : tests check_eeb3a9097f59_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887
原文节选
第三十条（节选）　受省级以上人民政府表彰的华侨，可以获邀参加省人民政府举行的重大庆典或者文化、教育、科技、经贸等活动，并在出入境时给予便利。
可选行为记录
-/
def check_eeb3a9097f59_30 : Rule :=
  ⟨"受省级以上人民政府表彰的华侨，", "获邀参加省人民政府举行的重大庆典或者文化、教育、科技、经贸等活动，并在出入境时给予便利", .ordinary⟩
theorem rule_eeb3a9097f59_30 (e : Evidence) :
    (review check_eeb3a9097f59_30 e = success check_eeb3a9097f59_30.mode ↔
      e.scope check_eeb3a9097f59_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_eeb3a9097f59_30 e = .yes ∧ e.actionRecord check_eeb3a9097f59_30.action = .yes) ∧
    (review check_eeb3a9097f59_30 e = .unused ↔
      e.scope check_eeb3a9097f59_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_eeb3a9097f59_30 e, unused_iff check_eeb3a9097f59_30 e⟩
example : tests check_eeb3a9097f59_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第三十八条（节选）　国有历史建筑可以约定由使用人负责维护和修缮。
可选行为记录
-/
def check_40b7dda35bc5_38 : Rule :=
  ⟨"国有历史建筑", "约定由使用人负责维护和修缮", .ordinary⟩
theorem rule_40b7dda35bc5_38 (e : Evidence) :
    (review check_40b7dda35bc5_38 e = success check_40b7dda35bc5_38.mode ↔
      e.scope check_40b7dda35bc5_38.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_40b7dda35bc5_38 e = .yes ∧ e.actionRecord check_40b7dda35bc5_38.action = .yes) ∧
    (review check_40b7dda35bc5_38 e = .unused ↔
      e.scope check_40b7dda35bc5_38.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_40b7dda35bc5_38 e, unused_iff check_40b7dda35bc5_38 e⟩
example : tests check_40b7dda35bc5_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第十九条（节选）　散居的少数民族应选当地人民代表大会的代表，每一代表所代表的人口数可以少于当地人民代表大会每一代表所代表的人口数。
可选行为记录
-/
def check_9ec180083ac7_19 : Rule :=
  ⟨"散居的少数民族应选当地人民代表大会的代表，每一代表所代表的人口数", "少于当地人民代表大会每一代表所代表的人口数", .ordinary⟩
theorem rule_9ec180083ac7_19 (e : Evidence) :
    (review check_9ec180083ac7_19 e = success check_9ec180083ac7_19.mode ↔
      e.scope check_9ec180083ac7_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9ec180083ac7_19 e = .yes ∧ e.actionRecord check_9ec180083ac7_19.action = .yes) ∧
    (review check_9ec180083ac7_19 e = .unused ↔
      e.scope check_9ec180083ac7_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9ec180083ac7_19 e, unused_iff check_9ec180083ac7_19 e⟩
example : tests check_9ec180083ac7_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文节选
第十八条（节选）　特殊情况下，经省司法行政部门批准，司法鉴定机构可以就某一特定问题聘请其他鉴定机构的鉴定人员，进行司法鉴定活动。
可选行为记录
-/
def check_e4ea9ff0f7c0_18 : Rule :=
  ⟨"特殊情况下，经省司法行政部门批准，司法鉴定机构", "就某一特定问题聘请其他鉴定机构的鉴定人员，进行司法鉴定活动", .ordinary⟩
theorem rule_e4ea9ff0f7c0_18 (e : Evidence) :
    (review check_e4ea9ff0f7c0_18 e = success check_e4ea9ff0f7c0_18.mode ↔
      e.scope check_e4ea9ff0f7c0_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e4ea9ff0f7c0_18 e = .yes ∧ e.actionRecord check_e4ea9ff0f7c0_18.action = .yes) ∧
    (review check_e4ea9ff0f7c0_18 e = .unused ↔
      e.scope check_e4ea9ff0f7c0_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e4ea9ff0f7c0_18 e, unused_iff check_e4ea9ff0f7c0_18 e⟩
example : tests check_e4ea9ff0f7c0_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第六十四条（节选）　省人民政府授权的机构可以约谈被督察的人民政府有关负责人，对发现的违法问题依法移交有关机关处理。
可选行为记录
-/
def check_e17812b3f9ad_64 : Rule :=
  ⟨"省人民政府授权的机构", "约谈被督察的人民政府有关负责人，对发现的违法问题依法移交有关机关处理", .ordinary⟩
theorem rule_e17812b3f9ad_64 (e : Evidence) :
    (review check_e17812b3f9ad_64 e = success check_e17812b3f9ad_64.mode ↔
      e.scope check_e17812b3f9ad_64.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e17812b3f9ad_64 e = .yes ∧ e.actionRecord check_e17812b3f9ad_64.action = .yes) ∧
    (review check_e17812b3f9ad_64 e = .unused ↔
      e.scope check_e17812b3f9ad_64.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e17812b3f9ad_64 e, unused_iff check_e17812b3f9ad_64 e⟩
example : tests check_e17812b3f9ad_64 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第八十四条（节选）　各方还可以就区域协同立法项目以外的其他立法项目采取相互征求意见、共同研究论证等方式开展立法协作。
可选行为记录
-/
def check_c36d7bfedabb_84 : Rule :=
  ⟨"各方还", "就区域协同立法项目以外的其他立法项目采取相互征求意见、共同研究论证等方式开展立法协作", .ordinary⟩
theorem rule_c36d7bfedabb_84 (e : Evidence) :
    (review check_c36d7bfedabb_84 e = success check_c36d7bfedabb_84.mode ↔
      e.scope check_c36d7bfedabb_84.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c36d7bfedabb_84 e = .yes ∧ e.actionRecord check_c36d7bfedabb_84.action = .yes) ∧
    (review check_c36d7bfedabb_84 e = .unused ↔
      e.scope check_c36d7bfedabb_84.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c36d7bfedabb_84 e, unused_iff check_c36d7bfedabb_84 e⟩
example : tests check_c36d7bfedabb_84 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第五十一条（节选）　省人民政府和省地方金融监督管理部门可以依据法律、行政法规、中央金融管理部门监督管理规则以及本条例规定，就各类地方金融组织的监督管理、重大金融风险判定标准等制定实施细则。
可选行为记录
-/
def check_2aa226d2ee0f_51 : Rule :=
  ⟨"省人民政府和省地方金融监督管理部门", "依据法律、行政法规、中央金融管理部门监督管理规则以及本条例规定，就各类地方金融组织的监督管理、重大金融风险判定标准等制定实施细则", .ordinary⟩
theorem rule_2aa226d2ee0f_51 (e : Evidence) :
    (review check_2aa226d2ee0f_51 e = success check_2aa226d2ee0f_51.mode ↔
      e.scope check_2aa226d2ee0f_51.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2aa226d2ee0f_51 e = .yes ∧ e.actionRecord check_2aa226d2ee0f_51.action = .yes) ∧
    (review check_2aa226d2ee0f_51 e = .unused ↔
      e.scope check_2aa226d2ee0f_51.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2aa226d2ee0f_51 e, unused_iff check_2aa226d2ee0f_51 e⟩
example : tests check_2aa226d2ee0f_51 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文节选
第十三条（节选）　省人民政府根据本省失业保险基金收支情况及社会基本生活费用水平等因素，经国务院批准，可以适当调整失业保险费的费率。
可选行为记录
-/
def check_42b2993ab379_13 : Rule :=
  ⟨"省人民政府根据本省失业保险基金收支情况及社会基本生活费用水平等因素，经国务院批准，", "适当调整失业保险费的费率", .ordinary⟩
theorem rule_42b2993ab379_13 (e : Evidence) :
    (review check_42b2993ab379_13 e = success check_42b2993ab379_13.mode ↔
      e.scope check_42b2993ab379_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_42b2993ab379_13 e = .yes ∧ e.actionRecord check_42b2993ab379_13.action = .yes) ∧
    (review check_42b2993ab379_13 e = .unused ↔
      e.scope check_42b2993ab379_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_42b2993ab379_13 e, unused_iff check_42b2993ab379_13 e⟩
example : tests check_42b2993ab379_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文节选
第五十条（节选）　国有企业根据需要可以按照国家和省有关内部审计的规定，建立和实施总审计师制度，完善与内部审计全覆盖、常态化审计监督相适应的内部审计工作体系。
可选行为记录
-/
def check_0c47ceb99515_50 : Rule :=
  ⟨"国有企业根据需要", "按照国家和省有关内部审计的规定，建立和实施总审计师制度，完善与内部审计全覆盖、常态化审计监督相适应的内部审计工作体系", .ordinary⟩
theorem rule_0c47ceb99515_50 (e : Evidence) :
    (review check_0c47ceb99515_50 e = success check_0c47ceb99515_50.mode ↔
      e.scope check_0c47ceb99515_50.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0c47ceb99515_50 e = .yes ∧ e.actionRecord check_0c47ceb99515_50.action = .yes) ∧
    (review check_0c47ceb99515_50 e = .unused ↔
      e.scope check_0c47ceb99515_50.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0c47ceb99515_50 e, unused_iff check_0c47ceb99515_50 e⟩
example : tests check_0c47ceb99515_50 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
原文节选
第九条（节选）　家政服务用户可以通过家政服务机构码和家政服务人员码对其服务质量予以评价。
可选行为记录
-/
def check_78ffd45f68da_9 : Rule :=
  ⟨"家政服务用户", "通过家政服务机构码和家政服务人员码对其服务质量予以评价", .ordinary⟩
theorem rule_78ffd45f68da_9 (e : Evidence) :
    (review check_78ffd45f68da_9 e = success check_78ffd45f68da_9.mode ↔
      e.scope check_78ffd45f68da_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_78ffd45f68da_9 e = .yes ∧ e.actionRecord check_78ffd45f68da_9.action = .yes) ∧
    (review check_78ffd45f68da_9 e = .unused ↔
      e.scope check_78ffd45f68da_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_78ffd45f68da_9 e, unused_iff check_78ffd45f68da_9 e⟩
example : tests check_78ffd45f68da_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77
原文节选
第三十五条（节选）　自治县录用、聘用国家工作人员，采取公开考试、严格考察、平等竞争、择优录取的办法，并依照法律和有关规定，对少数民族报考者予以适当照顾，可以通过定岗定向等方式录用、聘用。
可选行为记录
-/
def check_adda88e9c657_35 : Rule :=
  ⟨"自治县录用、聘用国家工作人员，采取公开考试、严格考察、平等竞争、择优录取的办法，并依照法律和有关规定，对少数民族报考者予以适当照顾，", "通过定岗定向等方式录用、聘用", .ordinary⟩
theorem rule_adda88e9c657_35 (e : Evidence) :
    (review check_adda88e9c657_35 e = success check_adda88e9c657_35.mode ↔
      e.scope check_adda88e9c657_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_adda88e9c657_35 e = .yes ∧ e.actionRecord check_adda88e9c657_35.action = .yes) ∧
    (review check_adda88e9c657_35 e = .unused ↔
      e.scope check_adda88e9c657_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_adda88e9c657_35 e, unused_iff check_adda88e9c657_35 e⟩
example : tests check_adda88e9c657_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183e4b755cb2a5d
原文节选
第十三条（节选）　长三角区域社会保障卡持卡人可以持社会保障卡享受公共图书馆入馆阅览、公共博物馆入馆参观、旅游景区入园游览等便利服务。
可选行为记录
-/
def check_5b730631ccdc_13 : Rule :=
  ⟨"长三角区域社会保障卡持卡人", "持社会保障卡享受公共图书馆入馆阅览、公共博物馆入馆参观、旅游景区入园游览等便利服务", .ordinary⟩
theorem rule_5b730631ccdc_13 (e : Evidence) :
    (review check_5b730631ccdc_13 e = success check_5b730631ccdc_13.mode ↔
      e.scope check_5b730631ccdc_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5b730631ccdc_13 e = .yes ∧ e.actionRecord check_5b730631ccdc_13.action = .yes) ∧
    (review check_5b730631ccdc_13 e = .unused ↔
      e.scope check_5b730631ccdc_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5b730631ccdc_13 e, unused_iff check_5b730631ccdc_13 e⟩
example : tests check_5b730631ccdc_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第七条（节选）　文物保护事业可以吸纳社会资金投入，具体办法由省人民政府规定。
可选行为记录
-/
def check_50e39c7537f2_7 : Rule :=
  ⟨"文物保护事业", "吸纳社会资金投入，具体办法由省人民政府规定", .ordinary⟩
theorem rule_50e39c7537f2_7 (e : Evidence) :
    (review check_50e39c7537f2_7 e = success check_50e39c7537f2_7.mode ↔
      e.scope check_50e39c7537f2_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_50e39c7537f2_7 e = .yes ∧ e.actionRecord check_50e39c7537f2_7.action = .yes) ∧
    (review check_50e39c7537f2_7 e = .unused ↔
      e.scope check_50e39c7537f2_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_50e39c7537f2_7 e, unused_iff check_50e39c7537f2_7 e⟩
example : tests check_50e39c7537f2_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省机关运行保障工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6c41028c1d6b
原文节选
第二十六条（节选）　各级机关在确保正常工作秩序和安全的前提下，可以结合实际，推进机关公共设施便民利用。
可选行为记录
-/
def check_85e494e48f28_26 : Rule :=
  ⟨"各级机关在确保正常工作秩序和安全的前提下，", "结合实际，推进机关公共设施便民利用", .ordinary⟩
theorem rule_85e494e48f28_26 (e : Evidence) :
    (review check_85e494e48f28_26 e = success check_85e494e48f28_26.mode ↔
      e.scope check_85e494e48f28_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_85e494e48f28_26 e = .yes ∧ e.actionRecord check_85e494e48f28_26.action = .yes) ∧
    (review check_85e494e48f28_26 e = .unused ↔
      e.scope check_85e494e48f28_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_85e494e48f28_26 e, unused_iff check_85e494e48f28_26 e⟩
example : tests check_85e494e48f28_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文节选
第二十三条（节选）　社管会成员由社员大会选举产生，社长可以由社管会在其成员中选举产生。
可选行为记录
-/
def check_edb23f184acc_23 : Rule :=
  ⟨"社管会成员由社员大会选举产生，社长", "由社管会在其成员中选举产生", .ordinary⟩
theorem rule_edb23f184acc_23 (e : Evidence) :
    (review check_edb23f184acc_23 e = success check_edb23f184acc_23.mode ↔
      e.scope check_edb23f184acc_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_edb23f184acc_23 e = .yes ∧ e.actionRecord check_edb23f184acc_23.action = .yes) ∧
    (review check_edb23f184acc_23 e = .unused ↔
      e.scope check_edb23f184acc_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_edb23f184acc_23 e, unused_iff check_edb23f184acc_23 e⟩
example : tests check_edb23f184acc_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文节选
第二十五条（节选）　社管会成员、社监会成员每届任期五年，可以连选连任。
可选行为记录
-/
def check_edb23f184acc_25 : Rule :=
  ⟨"社管会成员、社监会成员每届任期五年，", "连选连任", .ordinary⟩
theorem rule_edb23f184acc_25 (e : Evidence) :
    (review check_edb23f184acc_25 e = success check_edb23f184acc_25.mode ↔
      e.scope check_edb23f184acc_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_edb23f184acc_25 e = .yes ∧ e.actionRecord check_edb23f184acc_25.action = .yes) ∧
    (review check_edb23f184acc_25 e = .unused ↔
      e.scope check_edb23f184acc_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_edb23f184acc_25 e, unused_iff check_edb23f184acc_25 e⟩
example : tests check_edb23f184acc_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e49a292a4353
原文节选
第十五条（节选）　大会主席团会议听取人大代表审议民生实事候选项目情况的汇报，根据人大代表提出的审议意见，可以对民生实事候选项目的具体内容作相应修改完善。
可选行为记录
-/
def check_c7aa86c76a68_15 : Rule :=
  ⟨"大会主席团会议听取人大代表审议民生实事候选项目情况的汇报，根据人大代表提出的审议意见，", "对民生实事候选项目的具体内容作相应修改完善", .ordinary⟩
theorem rule_c7aa86c76a68_15 (e : Evidence) :
    (review check_c7aa86c76a68_15 e = success check_c7aa86c76a68_15.mode ↔
      e.scope check_c7aa86c76a68_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c7aa86c76a68_15 e = .yes ∧ e.actionRecord check_c7aa86c76a68_15.action = .yes) ∧
    (review check_c7aa86c76a68_15 e = .unused ↔
      e.scope check_c7aa86c76a68_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c7aa86c76a68_15 e, unused_iff check_c7aa86c76a68_15 e⟩
example : tests check_c7aa86c76a68_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文节选
第二十五条（节选）　必要时，水行政主管部门也可以按照监督管理权限，直接报请本级人民政府批准。
可选行为记录
-/
def check_5235ea733c1f_25 : Rule :=
  ⟨"必要时，水行政主管部门也", "按照监督管理权限，直接报请本级人民政府批准", .ordinary⟩
theorem rule_5235ea733c1f_25 (e : Evidence) :
    (review check_5235ea733c1f_25 e = success check_5235ea733c1f_25.mode ↔
      e.scope check_5235ea733c1f_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5235ea733c1f_25 e = .yes ∧ e.actionRecord check_5235ea733c1f_25.action = .yes) ∧
    (review check_5235ea733c1f_25 e = .unused ↔
      e.scope check_5235ea733c1f_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5235ea733c1f_25 e, unused_iff check_5235ea733c1f_25 e⟩
example : tests check_5235ea733c1f_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第十九条（节选）　受灾地区人民政府可以采取就地安置与异地安置、政府安置与自行安置相结合的方式，对住房损毁严重的受灾人员进行过渡性安置，并发放过渡期生活补助或者生活必需品，保障受灾人员基本生活。
可选行为记录
-/
def check_f99aa438d81a_19 : Rule :=
  ⟨"受灾地区人民政府", "采取就地安置与异地安置、政府安置与自行安置相结合的方式，对住房损毁严重的受灾人员进行过渡性安置，并发放过渡期生活补助或者生活必需品，保障受灾人员基本生活", .ordinary⟩
theorem rule_f99aa438d81a_19 (e : Evidence) :
    (review check_f99aa438d81a_19 e = success check_f99aa438d81a_19.mode ↔
      e.scope check_f99aa438d81a_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f99aa438d81a_19 e = .yes ∧ e.actionRecord check_f99aa438d81a_19.action = .yes) ∧
    (review check_f99aa438d81a_19 e = .unused ↔
      e.scope check_f99aa438d81a_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f99aa438d81a_19 e, unused_iff check_f99aa438d81a_19 e⟩
example : tests check_f99aa438d81a_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第十六条（节选）　在城镇建成区范围内行驶的公共汽车可以设立站立乘员席。
可选行为记录
-/
def check_d5b278273081_16 : Rule :=
  ⟨"在城镇建成区范围内行驶的公共汽车", "设立站立乘员席", .ordinary⟩
theorem rule_d5b278273081_16 (e : Evidence) :
    (review check_d5b278273081_16 e = success check_d5b278273081_16.mode ↔
      e.scope check_d5b278273081_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d5b278273081_16 e = .yes ∧ e.actionRecord check_d5b278273081_16.action = .yes) ∧
    (review check_d5b278273081_16 e = .unused ↔
      e.scope check_d5b278273081_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d5b278273081_16 e, unused_iff check_d5b278273081_16 e⟩
example : tests check_d5b278273081_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文节选
第九条（节选）　县级以下行业集聚或者小企业相对集中的区域，行业工会或者区域工会代表劳动者一方，行业协会、商会或者企业家协会、工商联等企业代表组织代表用人单位一方，任何一方均可以向另一方提出进行行业性或者区域性集体协商的要求。
可选行为记录
-/
def check_b368bf21137f_9 : Rule :=
  ⟨"县级以下行业集聚或者小企业相对集中的区域，行业工会或者区域工会代表劳动者一方，行业协会、商会或者企业家协会、工商联等企业代表组织代表用人单位一方，任何一方均", "向另一方提出进行行业性或者区域性集体协商的要求", .ordinary⟩
theorem rule_b368bf21137f_9 (e : Evidence) :
    (review check_b368bf21137f_9 e = success check_b368bf21137f_9.mode ↔
      e.scope check_b368bf21137f_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b368bf21137f_9 e = .yes ∧ e.actionRecord check_b368bf21137f_9.action = .yes) ∧
    (review check_b368bf21137f_9 e = .unused ↔
      e.scope check_b368bf21137f_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b368bf21137f_9 e, unused_iff check_b368bf21137f_9 e⟩
example : tests check_b368bf21137f_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文节选
第二十五条（节选）　县级以下行业集聚或者小企业比较集中的区域，可以由行业工会或者区域工会代表劳动者一方，行业协会、商会或者企业家协会、工商联等企业代表组织代表用人单位一方，就劳动报酬、工作时间、休息休假、劳动安全与卫生、社会保险与福利等事项进行集体协商，签订行业性、区域性集体合同。
可选行为记录
-/
def check_b368bf21137f_25 : Rule :=
  ⟨"县级以下行业集聚或者小企业比较集中的区域，", "由行业工会或者区域工会代表劳动者一方，行业协会、商会或者企业家协会、工商联等企业代表组织代表用人单位一方，就劳动报酬、工作时间、休息休假、劳动安全与卫生、社会保险与福利等事项进行集体协商，签订行业性、区域性集体合同", .ordinary⟩
theorem rule_b368bf21137f_25 (e : Evidence) :
    (review check_b368bf21137f_25 e = success check_b368bf21137f_25.mode ↔
      e.scope check_b368bf21137f_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b368bf21137f_25 e = .yes ∧ e.actionRecord check_b368bf21137f_25.action = .yes) ∧
    (review check_b368bf21137f_25 e = .unused ↔
      e.scope check_b368bf21137f_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b368bf21137f_25 e, unused_iff check_b368bf21137f_25 e⟩
example : tests check_b368bf21137f_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
