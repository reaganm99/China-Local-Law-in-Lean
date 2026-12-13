import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第三十七条（节选）　常务委员会会议第二次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案审议结果的报告，由分组会议对地方性法规草案修改稿进行审议。
明列事项的承办核对
-/
def check_da16ed88b4cb_37 : Rule :=
  ⟨"常务委员会会议第二次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案审议结果的报告", .matter, "分组会议对地方性法规草案修改稿进行审议"⟩
theorem rule_da16ed88b4cb_37 (e : Evidence) :
    review check_da16ed88b4cb_37 e = .recorded ↔ e.scope check_da16ed88b4cb_37.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_da16ed88b4cb_37 e = .yes ∧ e.office check_da16ed88b4cb_37.handling = .yes ∧
      e.action check_da16ed88b4cb_37.handling = .yes :=
  recorded_iff check_da16ed88b4cb_37 e
example : tests check_da16ed88b4cb_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第三十八条（节选）　常务委员会会议第三次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案修改稿修改情况的报告，由分组会议对地方性法规草案第二次修改稿进行审议。
明列事项的承办核对
-/
def check_da16ed88b4cb_38 : Rule :=
  ⟨"常务委员会会议第三次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案修改稿修改情况的报告", .matter, "分组会议对地方性法规草案第二次修改稿进行审议"⟩
theorem rule_da16ed88b4cb_38 (e : Evidence) :
    review check_da16ed88b4cb_38 e = .recorded ↔ e.scope check_da16ed88b4cb_38.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_da16ed88b4cb_38 e = .yes ∧ e.office check_da16ed88b4cb_38.handling = .yes ∧
      e.action check_da16ed88b4cb_38.handling = .yes :=
  recorded_iff check_da16ed88b4cb_38 e
example : tests check_da16ed88b4cb_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第六十三条（节选）　常务委员会批准的地方性法规、自治条例和单行条例，由报请机关发布公告予以公布。
明列事项的承办核对
-/
def check_da16ed88b4cb_63 : Rule :=
  ⟨"常务委员会批准的地方性法规、自治条例和单行条例", .matter, "报请机关发布公告予以公布"⟩
theorem rule_da16ed88b4cb_63 (e : Evidence) :
    review check_da16ed88b4cb_63 e = .recorded ↔ e.scope check_da16ed88b4cb_63.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_da16ed88b4cb_63 e = .yes ∧ e.office check_da16ed88b4cb_63.handling = .yes ∧
      e.action check_da16ed88b4cb_63.handling = .yes :=
  recorded_iff check_da16ed88b4cb_63 e
example : tests check_da16ed88b4cb_63 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第三十条（节选）　常务委员会组成人员在常务委员会会议上对各方面工作提出的建议、批评和意见，由常务委员会办公厅交有关机关或者部门研究处理。
明列事项的承办核对
-/
def check_3f6593e7d9cb_30 : Rule :=
  ⟨"常务委员会组成人员在常务委员会会议上对各方面工作提出的建议、批评和意见", .matter, "常务委员会办公厅交有关机关或者部门研究处理"⟩
theorem rule_3f6593e7d9cb_30 (e : Evidence) :
    review check_3f6593e7d9cb_30 e = .recorded ↔ e.scope check_3f6593e7d9cb_30.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3f6593e7d9cb_30 e = .yes ∧ e.office check_3f6593e7d9cb_30.handling = .yes ∧
      e.action check_3f6593e7d9cb_30.handling = .yes :=
  recorded_iff check_3f6593e7d9cb_30 e
example : tests check_3f6593e7d9cb_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第四十三条（节选）　办公厅设主任、副主任，由主任主持工作，副主任协助主任工作。
明列事项的承办核对
-/
def check_3f6593e7d9cb_43 : Rule :=
  ⟨"办公厅设主任、副主任", .matter, "主任主持工作，副主任协助主任工作"⟩
theorem rule_3f6593e7d9cb_43 (e : Evidence) :
    review check_3f6593e7d9cb_43 e = .recorded ↔ e.scope check_3f6593e7d9cb_43.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3f6593e7d9cb_43 e = .yes ∧ e.office check_3f6593e7d9cb_43.handling = .yes ∧
      e.action check_3f6593e7d9cb_43.handling = .yes :=
  recorded_iff check_3f6593e7d9cb_43 e
example : tests check_3f6593e7d9cb_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会询问和质询的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e362e52267
原文节选
第十五条（节选）　质询案以口头答复的，由受质询机关的负责人到会答复。
明示前提的承办核对
-/
def check_84ac6b8d23b8_15 : Rule :=
  ⟨"质询案以口头答复的", .ifCase, "受质询机关的负责人到会答复"⟩
theorem rule_84ac6b8d23b8_15 (e : Evidence) :
    review check_84ac6b8d23b8_15 e = .recorded ↔ e.scope check_84ac6b8d23b8_15.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_84ac6b8d23b8_15 e = .yes ∧ e.office check_84ac6b8d23b8_15.handling = .yes ∧
      e.action check_84ac6b8d23b8_15.handling = .yes :=
  recorded_iff check_84ac6b8d23b8_15 e
example : tests check_84ac6b8d23b8_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第三条（节选）　自治区人民代表大会代表，由设区的市、盟辖旗（县、不设区的市）人民代表大会选举产生。
明列事项的承办核对
-/
def check_7af522fa468a_3 : Rule :=
  ⟨"自治区人民代表大会代表", .matter, "设区的市、盟辖旗（县、不设区的市）人民代表大会选举产生"⟩
theorem rule_7af522fa468a_3 (e : Evidence) :
    review check_7af522fa468a_3 e = .recorded ↔ e.scope check_7af522fa468a_3.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_7af522fa468a_3 e = .yes ∧ e.office check_7af522fa468a_3.handling = .yes ∧
      e.action check_7af522fa468a_3.handling = .yes :=
  recorded_iff check_7af522fa468a_3 e
example : tests check_7af522fa468a_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第十七条（节选）　自治区各级人民代表大会的代表名额，由本级人民代表大会常务委员会或者本级选举委员会根据本行政区域所辖的下一级各行政区域或者各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量代表的要求进行分配。
明列事项的承办核对
-/
def check_7af522fa468a_17 : Rule :=
  ⟨"自治区各级人民代表大会的代表名额", .matter, "本级人民代表大会常务委员会或者本级选举委员会根据本行政区域所辖的下一级各行政区域或者各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量代表的要求进行分配"⟩
theorem rule_7af522fa468a_17 (e : Evidence) :
    review check_7af522fa468a_17 e = .recorded ↔ e.scope check_7af522fa468a_17.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_7af522fa468a_17 e = .yes ∧ e.office check_7af522fa468a_17.handling = .yes ∧
      e.action check_7af522fa468a_17.handling = .yes :=
  recorded_iff check_7af522fa468a_17 e
example : tests check_7af522fa468a_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第五十五条（节选）　代表在任期内，因故出缺，由原选区或者原选举单位补选。
明列事项的承办核对
-/
def check_7af522fa468a_55 : Rule :=
  ⟨"代表在任期内，因故出缺", .matter, "原选区或者原选举单位补选"⟩
theorem rule_7af522fa468a_55 (e : Evidence) :
    review check_7af522fa468a_55 e = .recorded ↔ e.scope check_7af522fa468a_55.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_7af522fa468a_55 e = .yes ∧ e.office check_7af522fa468a_55.handling = .yes ∧
      e.action check_7af522fa468a_55.handling = .yes :=
  recorded_iff check_7af522fa468a_55 e
example : tests check_7af522fa468a_55 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文节选
第二十三条（节选）　房地产价格评估机构被选定或者确定后，由房屋征收部门作为委托人与房地产价格评估机构签订房屋征收评估委托合同。
所列节点之后的承办核对
-/
def check_ffa789dfe62e_23 : Rule :=
  ⟨"房地产价格评估机构被选定或者确定后", .later, "房屋征收部门作为委托人与房地产价格评估机构签订房屋征收评估委托合同"⟩
theorem rule_ffa789dfe62e_23 (e : Evidence) :
    review check_ffa789dfe62e_23 e = .recorded ↔ e.scope check_ffa789dfe62e_23.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ffa789dfe62e_23 e = .yes ∧ e.office check_ffa789dfe62e_23.handling = .yes ∧
      e.action check_ffa789dfe62e_23.handling = .yes :=
  recorded_iff check_ffa789dfe62e_23 e
example : tests check_ffa789dfe62e_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c50ef73254
原文节选
第十五条（节选）　归侨、侨眷家庭符合当地最低生活保障等条件的，由有关部门按照职责给予相应的社会救助。
明示前提的承办核对
-/
def check_a6b2de6fe3bb_15 : Rule :=
  ⟨"归侨、侨眷家庭符合当地最低生活保障等条件的", .ifCase, "有关部门按照职责给予相应的社会救助"⟩
theorem rule_a6b2de6fe3bb_15 (e : Evidence) :
    review check_a6b2de6fe3bb_15 e = .recorded ↔ e.scope check_a6b2de6fe3bb_15.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a6b2de6fe3bb_15 e = .yes ∧ e.office check_a6b2de6fe3bb_15.handling = .yes ∧
      e.action check_a6b2de6fe3bb_15.handling = .yes :=
  recorded_iff check_a6b2de6fe3bb_15 e
example : tests check_a6b2de6fe3bb_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文节选
第十四条（节选）　边境地区建设工程、贸易合作项目需要建立临时跨国界无线电通信的，由其业务主管部门报自治区无线电管理机构按照权限审批或者审核。
明示前提的承办核对
-/
def check_d214ececace4_14 : Rule :=
  ⟨"边境地区建设工程、贸易合作项目需要建立临时跨国界无线电通信的", .ifCase, "其业务主管部门报自治区无线电管理机构按照权限审批或者审核"⟩
theorem rule_d214ececace4_14 (e : Evidence) :
    review check_d214ececace4_14 e = .recorded ↔ e.scope check_d214ececace4_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d214ececace4_14 e = .yes ∧ e.office check_d214ececace4_14.handling = .yes ∧
      e.action check_d214ececace4_14.handling = .yes :=
  recorded_iff check_d214ececace4_14 e
example : tests check_d214ececace4_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《内蒙古自治区查处生产和销售假冒伪劣商品行为的规定》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b8188712034
原文节选
第十二条（节选）　对假冒国外驰名商标的商品，由海关或者该驰名商标生产厂家或者在中国的代理机构鉴定并出具证明。
明列事项的承办核对
-/
def check_2593753e4812_12 : Rule :=
  ⟨"对假冒国外驰名商标的商品", .matter, "海关或者该驰名商标生产厂家或者在中国的代理机构鉴定并出具证明"⟩
theorem rule_2593753e4812_12 (e : Evidence) :
    review check_2593753e4812_12 e = .recorded ↔ e.scope check_2593753e4812_12.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_2593753e4812_12 e = .yes ∧ e.office check_2593753e4812_12.handling = .yes ∧
      e.action check_2593753e4812_12.handling = .yes :=
  recorded_iff check_2593753e4812_12 e
example : tests check_2593753e4812_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《内蒙古自治区水工程管理保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd8f461c58
原文节选
第七条（节选）　新建水工程的管理范围和保护范围，由建设单位按照批准的设计，提请旗县级以上人民政府依照国家或者自治区人民政府规定的标准划定。
明列事项的承办核对
-/
def check_8611bd47808c_7 : Rule :=
  ⟨"新建水工程的管理范围和保护范围", .matter, "建设单位按照批准的设计，提请旗县级以上人民政府依照国家或者自治区人民政府规定的标准划定"⟩
theorem rule_8611bd47808c_7 (e : Evidence) :
    review check_8611bd47808c_7 e = .recorded ↔ e.scope check_8611bd47808c_7.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8611bd47808c_7 e = .yes ∧ e.office check_8611bd47808c_7.handling = .yes ∧
      e.action check_8611bd47808c_7.handling = .yes :=
  recorded_iff check_8611bd47808c_7 e
example : tests check_8611bd47808c_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第二十七条（节选）　高速公路绿化工作，由高速公路经营者按照公路工程技术标准组织实施。
明列事项的承办核对
-/
def check_3e52f676acb8_27 : Rule :=
  ⟨"高速公路绿化工作", .matter, "高速公路经营者按照公路工程技术标准组织实施"⟩
theorem rule_3e52f676acb8_27 (e : Evidence) :
    review check_3e52f676acb8_27 e = .recorded ↔ e.scope check_3e52f676acb8_27.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3e52f676acb8_27 e = .yes ∧ e.office check_3e52f676acb8_27.handling = .yes ∧
      e.action check_3e52f676acb8_27.handling = .yes :=
  recorded_iff check_3e52f676acb8_27 e
example : tests check_3e52f676acb8_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第四十条（节选）　政府举债融资建设的高速公路收费票据，由自治区人民政府财政部门统一印制，自治区人民政府交通运输主管部门统一发放、管理。
明列事项的承办核对
-/
def check_3e52f676acb8_40 : Rule :=
  ⟨"政府举债融资建设的高速公路收费票据", .matter, "自治区人民政府财政部门统一印制，自治区人民政府交通运输主管部门统一发放、管理"⟩
theorem rule_3e52f676acb8_40 (e : Evidence) :
    review check_3e52f676acb8_40 e = .recorded ↔ e.scope check_3e52f676acb8_40.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3e52f676acb8_40 e = .yes ∧ e.office check_3e52f676acb8_40.handling = .yes ∧
      e.action check_3e52f676acb8_40.handling = .yes :=
  recorded_iff check_3e52f676acb8_40 e
example : tests check_3e52f676acb8_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
