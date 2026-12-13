import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第十七条（节选）　乡、民族乡、镇人民代表大会举行会议的时候，可以邀请本行政区域内上级人民代表大会代表列席。
可选行为记录
-/
def check_d4a1151fe19d_17 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会举行会议的时候，", "邀请本行政区域内上级人民代表大会代表列席", .ordinary⟩
theorem rule_d4a1151fe19d_17 (e : Evidence) :
    (review check_d4a1151fe19d_17 e = success check_d4a1151fe19d_17.mode ↔
      e.scope check_d4a1151fe19d_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d4a1151fe19d_17 e = .yes ∧ e.actionRecord check_d4a1151fe19d_17.action = .yes) ∧
    (review check_d4a1151fe19d_17 e = .unused ↔
      e.scope check_d4a1151fe19d_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d4a1151fe19d_17 e, unused_iff check_d4a1151fe19d_17 e⟩
example : tests check_d4a1151fe19d_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第二十九条（节选）　对供承办单位研究参考的代表建议、批评和意见，承办单位可以主动与代表联系沟通，说明有关工作情况。
可选行为记录
-/
def check_0dc394c97bb9_29 : Rule :=
  ⟨"对供承办单位研究参考的代表建议、批评和意见，承办单位", "主动与代表联系沟通，说明有关工作情况", .ordinary⟩
theorem rule_0dc394c97bb9_29 (e : Evidence) :
    (review check_0dc394c97bb9_29 e = success check_0dc394c97bb9_29.mode ↔
      e.scope check_0dc394c97bb9_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0dc394c97bb9_29 e = .yes ∧ e.actionRecord check_0dc394c97bb9_29.action = .yes) ∧
    (review check_0dc394c97bb9_29 e = .unused ↔
      e.scope check_0dc394c97bb9_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0dc394c97bb9_29 e, unused_iff check_0dc394c97bb9_29 e⟩
example : tests check_0dc394c97bb9_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec60e8d5b0d
原文节选
第十四条（节选）　代表在视察中提出的需要由本级或者下级国家机关和有关单位研究处理的问题，可以作为代表建议、批评和意见，交自治区人民代表大会常务委员会代表工作机构，按照《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》的规定办理。
可选行为记录
-/
def check_617d30719cef_14 : Rule :=
  ⟨"代表在视察中提出的需要由本级或者下级国家机关和有关单位研究处理的问题，", "作为代表建议、批评和意见，交自治区人民代表大会常务委员会代表工作机构，按照《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》的规定办理", .ordinary⟩
theorem rule_617d30719cef_14 (e : Evidence) :
    (review check_617d30719cef_14 e = success check_617d30719cef_14.mode ↔
      e.scope check_617d30719cef_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_617d30719cef_14 e = .yes ∧ e.actionRecord check_617d30719cef_14.action = .yes) ∧
    (review check_617d30719cef_14 e = .unused ↔
      e.scope check_617d30719cef_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_617d30719cef_14 e, unused_iff check_617d30719cef_14 e⟩
example : tests check_617d30719cef_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区人民代表大会代表议案工作规则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b17f33b2
原文节选
第二十八条（节选）　自治区人民代表大会常务委员会根据需要，可以组织代表对自治区人民代表大会及其常务委员会就代表议案所作的决议、决定的实施情况，进行监督检查。
可选行为记录
-/
def check_e269e9779c04_28 : Rule :=
  ⟨"自治区人民代表大会常务委员会根据需要，", "组织代表对自治区人民代表大会及其常务委员会就代表议案所作的决议、决定的实施情况，进行监督检查", .ordinary⟩
theorem rule_e269e9779c04_28 (e : Evidence) :
    (review check_e269e9779c04_28 e = success check_e269e9779c04_28.mode ↔
      e.scope check_e269e9779c04_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e269e9779c04_28 e = .yes ∧ e.actionRecord check_e269e9779c04_28.action = .yes) ∧
    (review check_e269e9779c04_28 e = .unused ↔
      e.scope check_e269e9779c04_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e269e9779c04_28 e, unused_iff check_e269e9779c04_28 e⟩
example : tests check_e269e9779c04_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第十二条（节选）　遇有特殊情况，经主任会议决定，可以调整列席人员的范围。
可选行为记录
-/
def check_20a0ab9dc7a3_12 : Rule :=
  ⟨"遇有特殊情况，经主任会议决定，", "调整列席人员的范围", .ordinary⟩
theorem rule_20a0ab9dc7a3_12 (e : Evidence) :
    (review check_20a0ab9dc7a3_12 e = success check_20a0ab9dc7a3_12.mode ↔
      e.scope check_20a0ab9dc7a3_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_20a0ab9dc7a3_12 e = .yes ∧ e.actionRecord check_20a0ab9dc7a3_12.action = .yes) ∧
    (review check_20a0ab9dc7a3_12 e = .unused ↔
      e.scope check_20a0ab9dc7a3_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_20a0ab9dc7a3_12 e, unused_iff check_20a0ab9dc7a3_12 e⟩
example : tests check_20a0ab9dc7a3_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第二十三条（节选）　主任会议根据工作需要，可以委托有关专门委员会、常委会办事机构和工作机构拟订议案草案。
可选委托记录
-/
def check_20a0ab9dc7a3_23 : Rule :=
  ⟨"主任会议根据工作需要，", "委托有关专门委员会、常委会办事机构和工作机构拟订议案草案", .delegate⟩
theorem rule_20a0ab9dc7a3_23 (e : Evidence) :
    (review check_20a0ab9dc7a3_23 e = success check_20a0ab9dc7a3_23.mode ↔
      e.scope check_20a0ab9dc7a3_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_20a0ab9dc7a3_23 e = .yes ∧ e.actionRecord check_20a0ab9dc7a3_23.action = .yes) ∧
    (review check_20a0ab9dc7a3_23 e = .unused ↔
      e.scope check_20a0ab9dc7a3_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_20a0ab9dc7a3_23 e, unused_iff check_20a0ab9dc7a3_23 e⟩
example : tests check_20a0ab9dc7a3_23 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第三十四条（节选）　自治区人民政府向常委会作专项工作报告，由其负责人到会报告，也可以委托有关部门主要负责人到会报告。
可选委托记录
-/
def check_20a0ab9dc7a3_34 : Rule :=
  ⟨"自治区人民政府向常委会作专项工作报告，由其负责人到会报告，也", "委托有关部门主要负责人到会报告", .delegate⟩
theorem rule_20a0ab9dc7a3_34 (e : Evidence) :
    (review check_20a0ab9dc7a3_34 e = success check_20a0ab9dc7a3_34.mode ↔
      e.scope check_20a0ab9dc7a3_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_20a0ab9dc7a3_34 e = .yes ∧ e.actionRecord check_20a0ab9dc7a3_34.action = .yes) ∧
    (review check_20a0ab9dc7a3_34 e = .unused ↔
      e.scope check_20a0ab9dc7a3_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_20a0ab9dc7a3_34 e, unused_iff check_20a0ab9dc7a3_34 e⟩
example : tests check_20a0ab9dc7a3_34 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第二十五条（节选）　企业法定代表人或者其书面委托的企业其他人员，根据实际需要，可以向职工方提出工资集体协商要求。
可选行为记录
-/
def check_666f3d3ea3ae_25 : Rule :=
  ⟨"企业法定代表人或者其书面委托的企业其他人员，根据实际需要，", "向职工方提出工资集体协商要求", .ordinary⟩
theorem rule_666f3d3ea3ae_25 (e : Evidence) :
    (review check_666f3d3ea3ae_25 e = success check_666f3d3ea3ae_25.mode ↔
      e.scope check_666f3d3ea3ae_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_666f3d3ea3ae_25 e = .yes ∧ e.actionRecord check_666f3d3ea3ae_25.action = .yes) ∧
    (review check_666f3d3ea3ae_25 e = .unused ↔
      e.scope check_666f3d3ea3ae_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_666f3d3ea3ae_25 e, unused_iff check_666f3d3ea3ae_25 e⟩
example : tests check_666f3d3ea3ae_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第四十一条（节选）　行业集聚或者小企业比较集中的区域，可以开展行业性、区域性工资集体协商，订立行业性、区域性工资集体合同。
可选行为记录
-/
def check_666f3d3ea3ae_41 : Rule :=
  ⟨"行业集聚或者小企业比较集中的区域，", "开展行业性、区域性工资集体协商，订立行业性、区域性工资集体合同", .ordinary⟩
theorem rule_666f3d3ea3ae_41 (e : Evidence) :
    (review check_666f3d3ea3ae_41 e = success check_666f3d3ea3ae_41.mode ↔
      e.scope check_666f3d3ea3ae_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_666f3d3ea3ae_41 e = .yes ∧ e.actionRecord check_666f3d3ea3ae_41.action = .yes) ∧
    (review check_666f3d3ea3ae_41 e = .unused ↔
      e.scope check_666f3d3ea3ae_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_666f3d3ea3ae_41 e, unused_iff check_666f3d3ea3ae_41 e⟩
example : tests check_666f3d3ea3ae_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第十九条（节选）　老旧住宅区的公共通道、坡道、楼梯、门厅、电梯轿厢、公共卫生间等设施和部位的无障碍设施改造和居家适老化改造，可以通过政府补贴、产业引导、业主筹集和社会捐赠等方式进行。
可选行为记录
-/
def check_9d2660b36a4d_19 : Rule :=
  ⟨"老旧住宅区的公共通道、坡道、楼梯、门厅、电梯轿厢、公共卫生间等设施和部位的无障碍设施改造和居家适老化改造，", "通过政府补贴、产业引导、业主筹集和社会捐赠等方式进行", .ordinary⟩
theorem rule_9d2660b36a4d_19 (e : Evidence) :
    (review check_9d2660b36a4d_19 e = success check_9d2660b36a4d_19.mode ↔
      e.scope check_9d2660b36a4d_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9d2660b36a4d_19 e = .yes ∧ e.actionRecord check_9d2660b36a4d_19.action = .yes) ∧
    (review check_9d2660b36a4d_19 e = .unused ↔
      e.scope check_9d2660b36a4d_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9d2660b36a4d_19 e, unused_iff check_9d2660b36a4d_19 e⟩
example : tests check_9d2660b36a4d_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第四十三条（节选）　与劳动人事争议案件的处理结果有利害关系的第三人，可以申请参加仲裁活动或者由仲裁委员会通知其参加仲裁活动。
可选行为记录
-/
def check_ee0877faad2f_43 : Rule :=
  ⟨"与劳动人事争议案件的处理结果有利害关系的第三人，", "申请参加仲裁活动或者由仲裁委员会通知其参加仲裁活动", .ordinary⟩
theorem rule_ee0877faad2f_43 (e : Evidence) :
    (review check_ee0877faad2f_43 e = success check_ee0877faad2f_43.mode ↔
      e.scope check_ee0877faad2f_43.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ee0877faad2f_43 e = .yes ∧ e.actionRecord check_ee0877faad2f_43.action = .yes) ∧
    (review check_ee0877faad2f_43 e = .unused ↔
      e.scope check_ee0877faad2f_43.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ee0877faad2f_43 e, unused_iff check_ee0877faad2f_43 e⟩
example : tests check_ee0877faad2f_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第四十四条（节选）　当事人、法定代理人可以委托一至二名代理人参加仲裁活动。
可选委托记录
-/
def check_ee0877faad2f_44 : Rule :=
  ⟨"当事人、法定代理人", "委托一至二名代理人参加仲裁活动", .delegate⟩
theorem rule_ee0877faad2f_44 (e : Evidence) :
    (review check_ee0877faad2f_44 e = success check_ee0877faad2f_44.mode ↔
      e.scope check_ee0877faad2f_44.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ee0877faad2f_44 e = .yes ∧ e.actionRecord check_ee0877faad2f_44.action = .yes) ∧
    (review check_ee0877faad2f_44 e = .unused ↔
      e.scope check_ee0877faad2f_44.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ee0877faad2f_44 e, unused_iff check_ee0877faad2f_44 e⟩
example : tests check_ee0877faad2f_44 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第十二条（节选）　自治区人民政府根据实际情况，可以决定对城市内树龄在五百年以上不满一千年的古树实行特级保护、树龄在三百年以上不满五百年的古树实行一级保护、树龄在一百年以上不满三百年的古树实行二级保护。
可选行为记录
-/
def check_84cb87b14cc1_12 : Rule :=
  ⟨"自治区人民政府根据实际情况，", "决定对城市内树龄在五百年以上不满一千年的古树实行特级保护、树龄在三百年以上不满五百年的古树实行一级保护、树龄在一百年以上不满三百年的古树实行二级保护", .ordinary⟩
theorem rule_84cb87b14cc1_12 (e : Evidence) :
    (review check_84cb87b14cc1_12 e = success check_84cb87b14cc1_12.mode ↔
      e.scope check_84cb87b14cc1_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_84cb87b14cc1_12 e = .yes ∧ e.actionRecord check_84cb87b14cc1_12.action = .yes) ∧
    (review check_84cb87b14cc1_12 e = .unused ↔
      e.scope check_84cb87b14cc1_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_84cb87b14cc1_12 e, unused_iff check_84cb87b14cc1_12 e⟩
example : tests check_84cb87b14cc1_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第二十七条（节选）　必要时可以举行质证。
可选行为记录
-/
def check_edea94233596_27 : Rule :=
  ⟨"必要时", "举行质证", .ordinary⟩
theorem rule_edea94233596_27 (e : Evidence) :
    (review check_edea94233596_27 e = success check_edea94233596_27.mode ↔
      e.scope check_edea94233596_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_edea94233596_27 e = .yes ∧ e.actionRecord check_edea94233596_27.action = .yes) ∧
    (review check_edea94233596_27 e = .unused ↔
      e.scope check_edea94233596_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_edea94233596_27 e, unused_iff check_edea94233596_27 e⟩
example : tests check_edea94233596_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第七条（节选）　县级以上自然资源行政主管部门经同级人民政府批准，可以向下级自然资源行政主管部门委派土地监察员，检查指导土地监察工作。
可选行为记录
-/
def check_0955e979829f_7 : Rule :=
  ⟨"县级以上自然资源行政主管部门经同级人民政府批准，", "向下级自然资源行政主管部门委派土地监察员，检查指导土地监察工作", .ordinary⟩
theorem rule_0955e979829f_7 (e : Evidence) :
    (review check_0955e979829f_7 e = success check_0955e979829f_7.mode ↔
      e.scope check_0955e979829f_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0955e979829f_7 e = .yes ∧ e.actionRecord check_0955e979829f_7.action = .yes) ∧
    (review check_0955e979829f_7 e = .unused ↔
      e.scope check_0955e979829f_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0955e979829f_7 e, unused_iff check_0955e979829f_7 e⟩
example : tests check_0955e979829f_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第二十条（节选）　地方金融监督管理部门根据履行职责的需要，可以对地方金融组织法定代表人、实际控制人、控股股东、董事、监事、高级管理人员等进行约谈和风险提示，要求其就业务活动和风险管理的重大事项作出说明。
可选行为记录
-/
def check_5d3eb1b531dd_20 : Rule :=
  ⟨"地方金融监督管理部门根据履行职责的需要，", "对地方金融组织法定代表人、实际控制人、控股股东、董事、监事、高级管理人员等进行约谈和风险提示，要求其就业务活动和风险管理的重大事项作出说明", .ordinary⟩
theorem rule_5d3eb1b531dd_20 (e : Evidence) :
    (review check_5d3eb1b531dd_20 e = success check_5d3eb1b531dd_20.mode ↔
      e.scope check_5d3eb1b531dd_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5d3eb1b531dd_20 e = .yes ∧ e.actionRecord check_5d3eb1b531dd_20.action = .yes) ∧
    (review check_5d3eb1b531dd_20 e = .unused ↔
      e.scope check_5d3eb1b531dd_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5d3eb1b531dd_20 e, unused_iff check_5d3eb1b531dd_20 e⟩
example : tests check_5d3eb1b531dd_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第三十四条（节选）　政务部门、公共服务组织需要获取无条件共享的公共数据，可以通过公共数据资源平台直接获取。
可选行为记录
-/
def check_78b8edc354ce_34 : Rule :=
  ⟨"政务部门、公共服务组织需要获取无条件共享的公共数据，", "通过公共数据资源平台直接获取", .ordinary⟩
theorem rule_78b8edc354ce_34 (e : Evidence) :
    (review check_78b8edc354ce_34 e = success check_78b8edc354ce_34.mode ↔
      e.scope check_78b8edc354ce_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_78b8edc354ce_34 e = .yes ∧ e.actionRecord check_78b8edc354ce_34.action = .yes) ∧
    (review check_78b8edc354ce_34 e = .unused ↔
      e.scope check_78b8edc354ce_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_78b8edc354ce_34 e, unused_iff check_78b8edc354ce_34 e⟩
example : tests check_78b8edc354ce_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda
原文节选
第十三条（节选）　必要时，还可以邀请本辖区的机关、企事业单位、群众团体派代表参加。
可选行为记录
-/
def check_f322ead241b9_13 : Rule :=
  ⟨"必要时，还", "邀请本辖区的机关、企事业单位、群众团体派代表参加", .ordinary⟩
theorem rule_f322ead241b9_13 (e : Evidence) :
    (review check_f322ead241b9_13 e = success check_f322ead241b9_13.mode ↔
      e.scope check_f322ead241b9_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f322ead241b9_13 e = .yes ∧ e.actionRecord check_f322ead241b9_13.action = .yes) ∧
    (review check_f322ead241b9_13 e = .unused ↔
      e.scope check_f322ead241b9_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f322ead241b9_13 e, unused_iff check_f322ead241b9_13 e⟩
example : tests check_f322ead241b9_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda
原文节选
第十九条（节选）　居民委员会根据工作需要和住地实际情况，可以设立若干居民小组，报乡镇人民政府或者街道办事处备案。
可选行为记录
-/
def check_f322ead241b9_19 : Rule :=
  ⟨"居民委员会根据工作需要和住地实际情况，", "设立若干居民小组，报乡镇人民政府或者街道办事处备案", .ordinary⟩
theorem rule_f322ead241b9_19 (e : Evidence) :
    (review check_f322ead241b9_19 e = success check_f322ead241b9_19.mode ↔
      e.scope check_f322ead241b9_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f322ead241b9_19 e = .yes ∧ e.actionRecord check_f322ead241b9_19.action = .yes) ∧
    (review check_f322ead241b9_19 e = .unused ↔
      e.scope check_f322ead241b9_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f322ead241b9_19 e, unused_iff check_f322ead241b9_19 e⟩
example : tests check_f322ead241b9_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第四条（节选）　女职工委员会主任由同级工会女主席或者女副主席兼任，也可以推选符合条件的女职工担任。
可选行为记录
-/
def check_2b85398524fc_4 : Rule :=
  ⟨"女职工委员会主任由同级工会女主席或者女副主席兼任，也", "推选符合条件的女职工担任", .ordinary⟩
theorem rule_2b85398524fc_4 (e : Evidence) :
    (review check_2b85398524fc_4 e = success check_2b85398524fc_4.mode ↔
      e.scope check_2b85398524fc_4.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2b85398524fc_4 e = .yes ∧ e.actionRecord check_2b85398524fc_4.action = .yes) ∧
    (review check_2b85398524fc_4 e = .unused ↔
      e.scope check_2b85398524fc_4.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2b85398524fc_4 e, unused_iff check_2b85398524fc_4 e⟩
example : tests check_2b85398524fc_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第三条（节选）　县级以上人民政府根据招标投标工作需要，可以建立招标投标工作协调机制，及时解决招标投标工作中的重大事项。
可选行为记录
-/
def check_a840c81e489b_3 : Rule :=
  ⟨"县级以上人民政府根据招标投标工作需要，", "建立招标投标工作协调机制，及时解决招标投标工作中的重大事项", .ordinary⟩
theorem rule_a840c81e489b_3 (e : Evidence) :
    (review check_a840c81e489b_3 e = success check_a840c81e489b_3.mode ↔
      e.scope check_a840c81e489b_3.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a840c81e489b_3 e = .yes ∧ e.actionRecord check_a840c81e489b_3.action = .yes) ∧
    (review check_a840c81e489b_3 e = .unused ↔
      e.scope check_a840c81e489b_3.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a840c81e489b_3 e, unused_iff check_a840c81e489b_3 e⟩
example : tests check_a840c81e489b_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64
原文节选
第八条（节选）　非公有资本依照国家有关规定，可以投资广播电台、电视台、网络广播电视台的科技、音乐、体育、娱乐等节目的制作。
可选行为记录
-/
def check_8980488282e3_8 : Rule :=
  ⟨"非公有资本依照国家有关规定，", "投资广播电台、电视台、网络广播电视台的科技、音乐、体育、娱乐等节目的制作", .ordinary⟩
theorem rule_8980488282e3_8 (e : Evidence) :
    (review check_8980488282e3_8 e = success check_8980488282e3_8.mode ↔
      e.scope check_8980488282e3_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8980488282e3_8 e = .yes ∧ e.actionRecord check_8980488282e3_8.action = .yes) ∧
    (review check_8980488282e3_8 e = .unused ↔
      e.scope check_8980488282e3_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8980488282e3_8 e, unused_iff check_8980488282e3_8 e⟩
example : tests check_8980488282e3_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第十条（节选）　技术中介活动和技术经纪人提供中介服务，可以收取服务费、技术中介费。
可选行为记录
-/
def check_c787f8783220_10 : Rule :=
  ⟨"技术中介活动和技术经纪人提供中介服务，", "收取服务费、技术中介费", .ordinary⟩
theorem rule_c787f8783220_10 (e : Evidence) :
    (review check_c787f8783220_10 e = success check_c787f8783220_10.mode ↔
      e.scope check_c787f8783220_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c787f8783220_10 e = .yes ∧ e.actionRecord check_c787f8783220_10.action = .yes) ∧
    (review check_c787f8783220_10 e = .unused ↔
      e.scope check_c787f8783220_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c787f8783220_10 e, unused_iff check_c787f8783220_10 e⟩
example : tests check_c787f8783220_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第六条（节选）　根据堤防的重要程度、堤基土质条件等，河道主管机关报经县级以上人民政府批准，可以将河道管理范围以外的相连地域30至50米划定为堤防安全保护区。
可选行为记录
-/
def check_43bbf5a33ccd_6 : Rule :=
  ⟨"根据堤防的重要程度、堤基土质条件等，河道主管机关报经县级以上人民政府批准，", "将河道管理范围以外的相连地域30至50米划定为堤防安全保护区", .ordinary⟩
theorem rule_43bbf5a33ccd_6 (e : Evidence) :
    (review check_43bbf5a33ccd_6 e = success check_43bbf5a33ccd_6.mode ↔
      e.scope check_43bbf5a33ccd_6.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_43bbf5a33ccd_6 e = .yes ∧ e.actionRecord check_43bbf5a33ccd_6.action = .yes) ∧
    (review check_43bbf5a33ccd_6 e = .unused ↔
      e.scope check_43bbf5a33ccd_6.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_43bbf5a33ccd_6 e, unused_iff check_43bbf5a33ccd_6 e⟩
example : tests check_43bbf5a33ccd_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第九条（节选）　根据漓江流域生态环境保护的需要，结合新农村建设和乡村风貌改造，可以对漓江风景名胜区总体规划中确定的核心景区、重点景区居民实行搬迁安置。
可选行为记录
-/
def check_7f50d9566151_9 : Rule :=
  ⟨"根据漓江流域生态环境保护的需要，结合新农村建设和乡村风貌改造，", "对漓江风景名胜区总体规划中确定的核心景区、重点景区居民实行搬迁安置", .ordinary⟩
theorem rule_7f50d9566151_9 (e : Evidence) :
    (review check_7f50d9566151_9 e = success check_7f50d9566151_9.mode ↔
      e.scope check_7f50d9566151_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7f50d9566151_9 e = .yes ∧ e.actionRecord check_7f50d9566151_9.action = .yes) ∧
    (review check_7f50d9566151_9 e = .unused ↔
      e.scope check_7f50d9566151_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7f50d9566151_9 e, unused_iff check_7f50d9566151_9 e⟩
example : tests check_7f50d9566151_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第十九条（节选）　漓江流域各级人民政府根据需要，经与农村集体经济组织﹑个人协商，可以在自然保护区外围划定天然林保护范围，实行林种结构调整和限制措施。
可选行为记录
-/
def check_7f50d9566151_19 : Rule :=
  ⟨"漓江流域各级人民政府根据需要，经与农村集体经济组织﹑个人协商，", "在自然保护区外围划定天然林保护范围，实行林种结构调整和限制措施", .ordinary⟩
theorem rule_7f50d9566151_19 (e : Evidence) :
    (review check_7f50d9566151_19 e = success check_7f50d9566151_19.mode ↔
      e.scope check_7f50d9566151_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7f50d9566151_19 e = .yes ∧ e.actionRecord check_7f50d9566151_19.action = .yes) ∧
    (review check_7f50d9566151_19 e = .unused ↔
      e.scope check_7f50d9566151_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7f50d9566151_19 e, unused_iff check_7f50d9566151_19 e⟩
example : tests check_7f50d9566151_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第三十二条（节选）　探矿权人在完成规定的最低勘查投入后，经依法批准，可以将探矿权转让他人。
可选行为记录
-/
def check_965f39e06827_32 : Rule :=
  ⟨"探矿权人在完成规定的最低勘查投入后，经依法批准，", "将探矿权转让他人", .ordinary⟩
theorem rule_965f39e06827_32 (e : Evidence) :
    (review check_965f39e06827_32 e = success check_965f39e06827_32.mode ↔
      e.scope check_965f39e06827_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_965f39e06827_32 e = .yes ∧ e.actionRecord check_965f39e06827_32.action = .yes) ∧
    (review check_965f39e06827_32 e = .unused ↔
      e.scope check_965f39e06827_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_965f39e06827_32 e, unused_iff check_965f39e06827_32 e⟩
example : tests check_965f39e06827_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7ba9d16b2
原文节选
第二十一条（节选）　科普工作者及其他科技人员的科普著作、论文、直接参与指导的中小学生科普竞赛成绩、获得的科普工作奖励以及开展科普工作的其他业绩，可以列入评定相应专业技术职称的申报材料。
可选行为记录
-/
def check_a2780e125de7_21 : Rule :=
  ⟨"科普工作者及其他科技人员的科普著作、论文、直接参与指导的中小学生科普竞赛成绩、获得的科普工作奖励以及开展科普工作的其他业绩，", "列入评定相应专业技术职称的申报材料", .ordinary⟩
theorem rule_a2780e125de7_21 (e : Evidence) :
    (review check_a2780e125de7_21 e = success check_a2780e125de7_21.mode ↔
      e.scope check_a2780e125de7_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a2780e125de7_21 e = .yes ∧ e.actionRecord check_a2780e125de7_21.action = .yes) ∧
    (review check_a2780e125de7_21 e = .unused ↔
      e.scope check_a2780e125de7_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a2780e125de7_21 e, unused_iff check_a2780e125de7_21 e⟩
example : tests check_a2780e125de7_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第三十条（节选）　县级以上人民代表大会有关专门委员会或者常务委员会有关工作机构根据预算审查监督需要，可以跟踪了解政府债务管理情况以及财政专项资金、重点支出、重大投资项目资金等重点资金的安排、使用和绩效情况。
可选行为记录
-/
def check_716111822760_30 : Rule :=
  ⟨"县级以上人民代表大会有关专门委员会或者常务委员会有关工作机构根据预算审查监督需要，", "跟踪了解政府债务管理情况以及财政专项资金、重点支出、重大投资项目资金等重点资金的安排、使用和绩效情况", .ordinary⟩
theorem rule_716111822760_30 (e : Evidence) :
    (review check_716111822760_30 e = success check_716111822760_30.mode ↔
      e.scope check_716111822760_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_716111822760_30 e = .yes ∧ e.actionRecord check_716111822760_30.action = .yes) ∧
    (review check_716111822760_30 e = .unused ↔
      e.scope check_716111822760_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_716111822760_30 e, unused_iff check_716111822760_30 e⟩
example : tests check_716111822760_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
