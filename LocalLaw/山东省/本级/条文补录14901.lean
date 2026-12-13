import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山东省乡镇人民政府工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d56328b0929
原文节选
第八条（节选）　县（市、区）人民政府工作部门可以根据基层管理需要和乡镇人民政府的承接条件，在其法定职权范围内，征求乡镇人民政府意见并报县（市、区）人民政府审核批准，依法委托乡镇人民政府开展现场检查、调查取证、应急处置等行政执法活动。
明示主体的整句选择办理
-/
def check_4b1bbe0b176b_8 : Rule :=
  ⟨"县（市、区）人民政府工作部门", "县（市、区）人民政府工作部门", "", "根据基层管理需要和乡镇人民政府的承接条件，在其法定职权范围内，征求乡镇人民政府意见并报县（市、区）人民政府审核批准，依法委托乡镇人民政府开展现场检查、调查取证、应急处置等行政执法活动", .choice⟩
theorem rule_4b1bbe0b176b_8 (e : Evidence) :
    review check_4b1bbe0b176b_8 e = outcome check_4b1bbe0b176b_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b1bbe0b176b_8.context = .yes ∧ e.party check_4b1bbe0b176b_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b1bbe0b176b_8.action = .yes ∧ qualification check_4b1bbe0b176b_8 e = .yes :=
  review_iff check_4b1bbe0b176b_8 e
example : tests check_4b1bbe0b176b_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文节选
第三十八条（节选）　交通运输主管部门、公路经营企业应当根据公路突发事件应急预案，组建应急队伍，储备应急物资，提高应急处置能力，保障公路安全畅通。
明示主体的整句履行义务
-/
def check_2dc39b38b2df_38 : Rule :=
  ⟨"交通运输主管部门、公路经营企业", "交通运输主管部门、公路经营企业", "", "根据公路突发事件应急预案，组建应急队伍，储备应急物资，提高应急处置能力，保障公路安全畅通", .duty⟩
theorem rule_2dc39b38b2df_38 (e : Evidence) :
    review check_2dc39b38b2df_38 e = outcome check_2dc39b38b2df_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_2dc39b38b2df_38.context = .yes ∧ e.party check_2dc39b38b2df_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2dc39b38b2df_38.action = .yes ∧ qualification check_2dc39b38b2df_38 e = .yes :=
  review_iff check_2dc39b38b2df_38 e
example : tests check_2dc39b38b2df_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b83f6acb4c31
原文节选
第三十七条（节选）　农业机械安全监理机构应当与公安机关交通管理部门配合，加强对乡村道路上行驶的农业机械的安全监督。
明示主体的整句履行义务
-/
def check_5717aae8232a_37 : Rule :=
  ⟨"农业机械安全监理机构", "农业机械安全监理机构", "", "与公安机关交通管理部门配合，加强对乡村道路上行驶的农业机械的安全监督", .duty⟩
theorem rule_5717aae8232a_37 (e : Evidence) :
    review check_5717aae8232a_37 e = outcome check_5717aae8232a_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_5717aae8232a_37.context = .yes ∧ e.party check_5717aae8232a_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5717aae8232a_37.action = .yes ∧ qualification check_5717aae8232a_37 e = .yes :=
  review_iff check_5717aae8232a_37 e
example : tests check_5717aae8232a_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文节选
第三十二条（节选）　历史文化名镇、名村所在地乡镇人民政府应当进行消防宣传，组织群众制定防火公约，根据需要建立专职消防队、志愿消防队，开展群众性的消防工作。
明示主体的整句履行义务
-/
def check_0e7762a63ea7_32 : Rule :=
  ⟨"历史文化名镇、名村所在地乡镇人民政府", "历史文化名镇、名村所在地乡镇人民政府", "", "进行消防宣传，组织群众制定防火公约，根据需要建立专职消防队、志愿消防队，开展群众性的消防工作", .duty⟩
theorem rule_0e7762a63ea7_32 (e : Evidence) :
    review check_0e7762a63ea7_32 e = outcome check_0e7762a63ea7_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e7762a63ea7_32.context = .yes ∧ e.party check_0e7762a63ea7_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e7762a63ea7_32.action = .yes ∧ qualification check_0e7762a63ea7_32 e = .yes :=
  review_iff check_0e7762a63ea7_32 e
example : tests check_0e7762a63ea7_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第三十二条（节选）　社会治安综合治理部门和政府其他有关部门、人民法院、人民检察院、调解组织、仲裁机构应当加强协调配合，推动程序衔接，促进纠纷多元化解。
明示主体的整句履行义务
-/
def check_9c7edd3960be_32 : Rule :=
  ⟨"社会治安综合治理部门和政府其他有关部门、人民法院、人民检察院、调解组织、仲裁机构", "社会治安综合治理部门和政府其他有关部门、人民法院、人民检察院、调解组织、仲裁机构", "", "加强协调配合，推动程序衔接，促进纠纷多元化解", .duty⟩
theorem rule_9c7edd3960be_32 (e : Evidence) :
    review check_9c7edd3960be_32 e = outcome check_9c7edd3960be_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c7edd3960be_32.context = .yes ∧ e.party check_9c7edd3960be_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c7edd3960be_32.action = .yes ∧ qualification check_9c7edd3960be_32 e = .yes :=
  review_iff check_9c7edd3960be_32 e
example : tests check_9c7edd3960be_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第三十九条（节选）　公安机关交通管理部门、城市客运主管部门应当根据交通状况，在城市道路范围内合理设置出租车临时停靠站。
明示主体的整句履行义务
-/
def check_f8d99323e4e3_39 : Rule :=
  ⟨"公安机关交通管理部门、城市客运主管部门", "公安机关交通管理部门、城市客运主管部门", "", "根据交通状况，在城市道路范围内合理设置出租车临时停靠站", .duty⟩
theorem rule_f8d99323e4e3_39 (e : Evidence) :
    review check_f8d99323e4e3_39 e = outcome check_f8d99323e4e3_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_f8d99323e4e3_39.context = .yes ∧ e.party check_f8d99323e4e3_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f8d99323e4e3_39.action = .yes ∧ qualification check_f8d99323e4e3_39 e = .yes :=
  review_iff check_f8d99323e4e3_39 e
example : tests check_f8d99323e4e3_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文节选
第三十条（节选）　邮政管理机构、公安、国家安全、烟草等部门应当相互配合，建立寄递安全监督信息共享机制，开展联合执法和检查，维护寄递渠道安全。
明示主体的整句履行义务
-/
def check_95a1acd2776b_30 : Rule :=
  ⟨"邮政管理机构、公安、国家安全、烟草等部门", "邮政管理机构、公安、国家安全、烟草等部门", "", "相互配合，建立寄递安全监督信息共享机制，开展联合执法和检查，维护寄递渠道安全", .duty⟩
theorem rule_95a1acd2776b_30 (e : Evidence) :
    review check_95a1acd2776b_30 e = outcome check_95a1acd2776b_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_95a1acd2776b_30.context = .yes ∧ e.party check_95a1acd2776b_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95a1acd2776b_30.action = .yes ∧ qualification check_95a1acd2776b_30 e = .yes :=
  review_iff check_95a1acd2776b_30 e
example : tests check_95a1acd2776b_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第五十二条（节选）　无线电管理机构可以在其法定权限范围内委托无线电监测站具体实施行政处罚，并对其实施行政处罚的行为负责监督。
明示主体的整句选择办理
-/
def check_64bbfdf49564_52 : Rule :=
  ⟨"无线电管理机构", "无线电管理机构", "", "在其法定权限范围内委托无线电监测站具体实施行政处罚，并对其实施行政处罚的行为负责监督", .choice⟩
theorem rule_64bbfdf49564_52 (e : Evidence) :
    review check_64bbfdf49564_52 e = outcome check_64bbfdf49564_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_64bbfdf49564_52.context = .yes ∧ e.party check_64bbfdf49564_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64bbfdf49564_52.action = .yes ∧ qualification check_64bbfdf49564_52 e = .yes :=
  review_iff check_64bbfdf49564_52 e
example : tests check_64bbfdf49564_52 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第五十九条（节选）　设区的市、县（市、区）人民政府消防救援机构应当对单位遵守消防法律、法规、规章的情况进行监督检查。
明示主体的整句履行义务
-/
def check_ca9dd422bfcd_59 : Rule :=
  ⟨"设区的市、县（市、区）人民政府消防救援机构", "设区的市、县（市、区）人民政府消防救援机构", "", "对单位遵守消防法律、法规、规章的情况进行监督检查", .duty⟩
theorem rule_ca9dd422bfcd_59 (e : Evidence) :
    review check_ca9dd422bfcd_59 e = outcome check_ca9dd422bfcd_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca9dd422bfcd_59.context = .yes ∧ e.party check_ca9dd422bfcd_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca9dd422bfcd_59.action = .yes ∧ qualification check_ca9dd422bfcd_59 e = .yes :=
  review_iff check_ca9dd422bfcd_59 e
example : tests check_ca9dd422bfcd_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
