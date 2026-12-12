import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文节选
第二十六条（节选）　建设工程项目实施监理前，项目法人应当向勘察、设计以及施工单位发出书面通知，告知监理单位名称、监理内容、监理权限及总监理工程师姓名等事项；
分句条件义务
-/
def check_abcd02e455d4_26 : Branch := ⟨.d, "建设工程项目实施监理前", "项目法人", "向勘察、设计以及施工单位发出书面通知，告知监理单位名称、监理内容、监理权限及总监理工程师姓名等事项", ""⟩
theorem rule_abcd02e455d4_26 (e) :
    evaluate check_abcd02e455d4_26 e = .opposed ↔ Violated check_abcd02e455d4_26 e :=
  conflict_iff _ _
example : tests check_abcd02e455d4_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第八条（节选）　建设工程实行监理的，建设单位应当委托具有相应资质的工程监理单位进行监理；
分句条件义务
-/
def check_c7d028f60503_8 : Branch := ⟨.d, "建设工程实行监理的", "建设单位", "委托具有相应资质的工程监理单位进行监理", ""⟩
theorem rule_c7d028f60503_8 (e) :
    evaluate check_c7d028f60503_8 e = .opposed ↔ Violated check_c7d028f60503_8 e :=
  conflict_iff _ _
example : tests check_c7d028f60503_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第十四条（节选）　采用专有、专利技术的，设计单位必须在设计文件中注明，并提出相应的保障工程质量和安全生产措施的建议。
条件下的两项义务
-/
def check_c7d028f60503_14 : Branch := ⟨.dd, "采用专有、专利技术的", "设计单位", "在设计文件中注明", "提出相应的保障工程质量和安全生产措施的建议"⟩
theorem rule_c7d028f60503_14 (e) :
    evaluate check_c7d028f60503_14 e = .opposed ↔ Violated check_c7d028f60503_14 e :=
  conflict_iff _ _
example : tests check_c7d028f60503_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第三十七条（节选）　有关部门接到事故报告后，应当按照法定权限和程序予以处理；
分句条件义务
-/
def check_c7d028f60503_37 : Branch := ⟨.d, "有关部门接到事故报告后", "", "按照法定权限和程序予以处理", ""⟩
theorem rule_c7d028f60503_37 (e) :
    evaluate check_c7d028f60503_37 e = .opposed ↔ Violated check_c7d028f60503_37 e :=
  conflict_iff _ _
example : tests check_c7d028f60503_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019490a55f4c41ab
原文节选
第二十三条（节选）　管理开发区的县级以上人民政府编制预决算、预算调整方案草案时，应当将开发区预决算、政府债务纳入并单独列示，提请同级人大或者其常委会审查批准。
分句条件义务
-/
def check_119c4f63454a_23 : Branch := ⟨.d, "管理开发区的县级以上人民政府编制预决算、预算调整方案草案时", "", "将开发区预决算、政府债务纳入并单独列示，提请同级人大或者其常委会审查批准", ""⟩
theorem rule_119c4f63454a_23 (e) :
    evaluate check_119c4f63454a_23 e = .opposed ↔ Violated check_119c4f63454a_23 e :=
  conflict_iff _ _
example : tests check_119c4f63454a_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第二十条（节选）　体格检查和政治审查工作人员必须在体格检查和政治审查表上签字，不得弄虚作假。
义务与禁止
-/
def check_aee67845f267_20 : Branch := ⟨.db, "", "体格检查和政治审查工作人员", "在体格检查和政治审查表上签字", "弄虚作假"⟩
theorem rule_aee67845f267_20 (e) :
    evaluate check_aee67845f267_20 e = .opposed ↔ Violated check_aee67845f267_20 e :=
  conflict_iff _ _
example : tests check_aee67845f267_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省政府投资建设工程造价管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c82301900679b9256bc6
原文节选
第四条（节选）　投资概算超过投资估算百分之十以下的，建设单位应当按照管理权限向县级以上人民政府有关行业主管部门报告；
分句条件义务
-/
def check_e135cb7ebf43_4 : Branch := ⟨.d, "投资概算超过投资估算百分之十以下的", "建设单位", "按照管理权限向县级以上人民政府有关行业主管部门报告", ""⟩
theorem rule_e135cb7ebf43_4 (e) :
    evaluate check_e135cb7ebf43_4 e = .opposed ↔ Violated check_e135cb7ebf43_4 e :=
  conflict_iff _ _
example : tests check_e135cb7ebf43_4 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省政府投资建设工程造价管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c82301900679b9256bc6
原文节选
第五条（节选）　拟变更建设地点或者拟对建设规模、建设内容、建设工期等作较大变更的，应当按照规定的程序报原审批部门审批；
分句条件义务
-/
def check_e135cb7ebf43_5 : Branch := ⟨.d, "拟变更建设地点或者拟对建设规模、建设内容、建设工期等作较大变更的", "", "按照规定的程序报原审批部门审批", ""⟩
theorem rule_e135cb7ebf43_5 (e) :
    evaluate check_e135cb7ebf43_5 e = .opposed ↔ Violated check_e135cb7ebf43_5 e :=
  conflict_iff _ _
example : tests check_e135cb7ebf43_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a1a9190d74e0f
原文节选
第十一条（节选）　已经建成的，应当按照统一标准与省公共数据资源平台对接，同步数据目录并支撑按需调用。
分句条件义务
-/
def check_466adab482f1_11 : Branch := ⟨.d, "已经建成的", "", "按照统一标准与省公共数据资源平台对接，同步数据目录并支撑按需调用", ""⟩
theorem rule_466adab482f1_11 (e) :
    evaluate check_466adab482f1_11 e = .opposed ↔ Violated check_466adab482f1_11 e :=
  conflict_iff _ _
example : tests check_466adab482f1_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a1a9190d74e0f
原文节选
第四十一条（节选）　处理生物识别等敏感个人信息的，应当取得个人的单独同意；
分句条件义务
-/
def check_466adab482f1_41 : Branch := ⟨.d, "处理生物识别等敏感个人信息的", "", "取得个人的单独同意", ""⟩
theorem rule_466adab482f1_41 (e) :
    evaluate check_466adab482f1_41 e = .opposed ↔ Violated check_466adab482f1_41 e :=
  conflict_iff _ _
example : tests check_466adab482f1_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文节选
第二十八条（节选）　国有文物收藏单位的法定代表人离任时，应当办理馆藏文物移交手续，并接受文物行政部门的指导和监督。
条件下的两项义务
-/
def check_62f449e0197c_28 : Branch := ⟨.dd, "国有文物收藏单位的法定代表人离任时", "", "办理馆藏文物移交手续", "接受文物行政部门的指导和监督"⟩
theorem rule_62f449e0197c_28 (e) :
    evaluate check_62f449e0197c_28 e = .opposed ↔ Violated check_62f449e0197c_28 e :=
  conflict_iff _ _
example : tests check_62f449e0197c_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省无障碍环境建设若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987ea3d78c3823
原文节选
第十一条（节选）　改建、扩建城市道路或者开设路口时，应当与周边盲道、坡道等无障碍设施有效衔接，不得破坏人行道和非机动车道无障碍设施的连续性。
条件下的义务与禁止
-/
def check_16f71831bde0_11 : Branch := ⟨.db, "改建、扩建城市道路或者开设路口时", "", "与周边盲道、坡道等无障碍设施有效衔接", "破坏人行道和非机动车道无障碍设施的连续性"⟩
theorem rule_16f71831bde0_11 (e) :
    evaluate check_16f71831bde0_11 e = .opposed ↔ Violated check_16f71831bde0_11 e :=
  conflict_iff _ _
example : tests check_16f71831bde0_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbb4b260509e
原文节选
第十二条（节选）　发生退变、破损的，应当及时进行抢救性保护。
分句条件义务
-/
def check_8a4430e6e9e7_12 : Branch := ⟨.d, "发生退变、破损的", "", "及时进行抢救性保护", ""⟩
theorem rule_8a4430e6e9e7_12 (e) :
    evaluate check_8a4430e6e9e7_12 e = .opposed ↔ Violated check_8a4430e6e9e7_12 e :=
  conflict_iff _ _
example : tests check_8a4430e6e9e7_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbb4b260509e
原文节选
第十九条（节选）　不同意开放的，应当说明理由。
分句条件义务
-/
def check_8a4430e6e9e7_19 : Branch := ⟨.d, "不同意开放的", "", "说明理由", ""⟩
theorem rule_8a4430e6e9e7_19 (e) :
    evaluate check_8a4430e6e9e7_19 e = .opposed ↔ Violated check_8a4430e6e9e7_19 e :=
  conflict_iff _ _
example : tests check_8a4430e6e9e7_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbb4b260509e
原文节选
第二十五条（节选）　发生重大档案信息安全事件的，应当立即采取保护措施，并向档案主管部门报告。
条件下的两项义务
-/
def check_8a4430e6e9e7_25 : Branch := ⟨.dd, "发生重大档案信息安全事件的", "", "立即采取保护措施", "向档案主管部门报告"⟩
theorem rule_8a4430e6e9e7_25 (e) :
    evaluate check_8a4430e6e9e7_25 e = .opposed ↔ Violated check_8a4430e6e9e7_25 e :=
  conflict_iff _ _
example : tests check_8a4430e6e9e7_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbb4b260509e
原文节选
第二十六条（节选）　档案主管部门发现档案馆和机关、团体、企业事业单位以及其他组织存在档案安全隐患的，应当责令限期整改；
分句条件义务
-/
def check_8a4430e6e9e7_26 : Branch := ⟨.d, "档案主管部门发现档案馆和机关、团体、企业事业单位以及其他组织存在档案安全隐患的", "", "责令限期整改", ""⟩
theorem rule_8a4430e6e9e7_26 (e) :
    evaluate check_8a4430e6e9e7_26 e = .opposed ↔ Violated check_8a4430e6e9e7_26 e :=
  conflict_iff _ _
example : tests check_8a4430e6e9e7_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937d14391691
原文节选
第二十七条（节选）　森林公园管理组织应当根据总体规划确定的游客容量安排旅游活动，不得超过最大游客容量接待游客。
义务与禁止
-/
def check_38973eedc423_27 : Branch := ⟨.db, "", "森林公园管理组织", "根据总体规划确定的游客容量安排旅游活动", "超过最大游客容量接待游客"⟩
theorem rule_38973eedc423_27 (e) :
    evaluate check_38973eedc423_27 e = .opposed ↔ Violated check_38973eedc423_27 e :=
  conflict_iff _ _
example : tests check_38973eedc423_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939d11351844
原文节选
第七条（节选）　需要迁移其他农业有害生物监测预报站点的，应当征求设区的市、自治州人民政府农业农村主管部门的意见，并在当地县（市、区）植物保护机构指导下重建。
条件下的两项义务
-/
def check_3b05063f65c1_7 : Branch := ⟨.dd, "需要迁移其他农业有害生物监测预报站点的", "", "征求设区的市、自治州人民政府农业农村主管部门的意见", "在当地县（市、区）植物保护机构指导下重建"⟩
theorem rule_3b05063f65c1_7 (e) :
    evaluate check_3b05063f65c1_7 e = .opposed ↔ Violated check_3b05063f65c1_7 e :=
  conflict_iff _ _
example : tests check_3b05063f65c1_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省植物园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939ff72e1863
原文节选
第七条（节选）　已经建成的，应当逐步改造或者拆除。
分句条件义务
-/
def check_40bd4deff2af_7 : Branch := ⟨.d, "已经建成的", "", "逐步改造或者拆除", ""⟩
theorem rule_40bd4deff2af_7 (e) :
    evaluate check_40bd4deff2af_7 e = .opposed ↔ Violated check_40bd4deff2af_7 e :=
  conflict_iff _ _
example : tests check_40bd4deff2af_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5880d97309af
原文节选
第十八条（节选）　水利工程管理和保护范围与其他用地范围重叠交叉的，应当协商解决；
分句条件义务
-/
def check_d4af416641b6_18 : Branch := ⟨.d, "水利工程管理和保护范围与其他用地范围重叠交叉的", "", "协商解决", ""⟩
theorem rule_d4af416641b6_18 (e) :
    evaluate check_d4af416641b6_18 e = .opposed ↔ Violated check_d4af416641b6_18 e :=
  conflict_iff _ _
example : tests check_d4af416641b6_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05be7d71c5921
原文节选
第二十条（节选）　终止使用后，应当按照国家和省有关规定及时封场或者对场地再利用。
分句条件义务
-/
def check_dae270e2313d_20 : Branch := ⟨.d, "终止使用后", "", "按照国家和省有关规定及时封场或者对场地再利用", ""⟩
theorem rule_dae270e2313d_20 (e) :
    evaluate check_dae270e2313d_20 e = .opposed ↔ Violated check_dae270e2313d_20 e :=
  conflict_iff _ _
example : tests check_dae270e2313d_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文节选
第八条（节选）　确需调整的，应当经原批准机关批准。
分句条件义务
-/
def check_21f949f58c39_8 : Branch := ⟨.d, "确需调整的", "", "经原批准机关批准", ""⟩
theorem rule_21f949f58c39_8 (e) :
    evaluate check_21f949f58c39_8 e = .opposed ↔ Violated check_21f949f58c39_8 e :=
  conflict_iff _ _
example : tests check_21f949f58c39_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58684d940fc0
原文节选
第十四条（节选）　在监督检查中发现超限超载的，应当要求货运源头单位进行整改；
分句条件义务
-/
def check_58d2dc9e7847_14 : Branch := ⟨.d, "在监督检查中发现超限超载的", "", "要求货运源头单位进行整改", ""⟩
theorem rule_58d2dc9e7847_14 (e) :
    evaluate check_58d2dc9e7847_14 e = .opposed ↔ Violated check_58d2dc9e7847_14 e :=
  conflict_iff _ _
example : tests check_58d2dc9e7847_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第三十三条（节选）　确需向外调水的，应当由有管辖权的水行政主管部门报经本级人民政府同意。
分句条件义务
-/
def check_d5d34d1941fb_33 : Branch := ⟨.d, "确需向外调水的", "", "由有管辖权的水行政主管部门报经本级人民政府同意", ""⟩
theorem rule_d5d34d1941fb_33 (e) :
    evaluate check_d5d34d1941fb_33 e = .opposed ↔ Violated check_d5d34d1941fb_33 e :=
  conflict_iff _ _
example : tests check_d5d34d1941fb_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省洞庭湖区水利管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069fe5fd44f1
原文节选
第十二条（节选）　对垸内湖泊面积不足本垸面积百分之十的，洞庭湖区设区的市、县（市、区）人民政府应当采取措施补足湖泊面积；
分句条件义务
-/
def check_ef5783cf724e_12 : Branch := ⟨.d, "对垸内湖泊面积不足本垸面积百分之十的", "洞庭湖区设区的市、县（市、区）人民政府", "采取措施补足湖泊面积", ""⟩
theorem rule_ef5783cf724e_12 (e) :
    evaluate check_ef5783cf724e_12 e = .opposed ↔ Violated check_ef5783cf724e_12 e :=
  conflict_iff _ _
example : tests check_ef5783cf724e_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省洞庭湖区水利管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069fe5fd44f1
原文节选
第二十一条（节选）　堤防外无湖洲、河滩的，应当在垸内预留取土区，供防汛抢险及堤防维修取土。
分句条件义务
-/
def check_ef5783cf724e_21 : Branch := ⟨.d, "堤防外无湖洲、河滩的", "", "在垸内预留取土区，供防汛抢险及堤防维修取土", ""⟩
theorem rule_ef5783cf724e_21 (e) :
    evaluate check_ef5783cf724e_21 e = .opposed ↔ Violated check_ef5783cf724e_21 e :=
  conflict_iff _ _
example : tests check_ef5783cf724e_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省洞庭湖区水利管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069fe5fd44f1
原文节选
第二十二条（节选）　因工程建设确需在大堤、渍堤或者主要间堤上临时开口的，建设单位必须按照要求进行堤防安全设计，并报经有管辖权的人民政府水行政主管部门批准。
条件下的两项义务
-/
def check_ef5783cf724e_22 : Branch := ⟨.dd, "因工程建设确需在大堤、渍堤或者主要间堤上临时开口的", "建设单位", "按照要求进行堤防安全设计", "报经有管辖权的人民政府水行政主管部门批准"⟩
theorem rule_ef5783cf724e_22 (e) :
    evaluate check_ef5783cf724e_22 e = .opposed ↔ Violated check_ef5783cf724e_22 e :=
  conflict_iff _ _
example : tests check_ef5783cf724e_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省洞庭湖区水利管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069fe5fd44f1
原文节选
第二十五条（节选）　内湖水位达到控制水位时，应当及时向上级防汛指挥机构报告。
分句条件义务
-/
def check_ef5783cf724e_25 : Branch := ⟨.d, "内湖水位达到控制水位时", "", "及时向上级防汛指挥机构报告", ""⟩
theorem rule_ef5783cf724e_25 (e) :
    evaluate check_ef5783cf724e_25 e = .opposed ↔ Violated check_ef5783cf724e_25 e :=
  conflict_iff _ _
example : tests check_ef5783cf724e_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcafead855f2c
原文节选
第十七条（节选）　使用其他资金的，项目的出资人或者组织实施单位应当汇交测绘成果目录。
分句条件义务
-/
def check_9f50402cc913_17 : Branch := ⟨.d, "使用其他资金的", "项目的出资人或者组织实施单位", "汇交测绘成果目录", ""⟩
theorem rule_9f50402cc913_17 (e) :
    evaluate check_9f50402cc913_17 e = .opposed ↔ Violated check_9f50402cc913_17 e :=
  conflict_iff _ _
example : tests check_9f50402cc913_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcafead855f2c
原文节选
第二十六条（节选）　编制导航电子地图和公开发行的交通图、旅游图等其他地图的，应当按照规定标载国家机关、医疗机构、学校、图书馆等公共地理信息，并不得收取标载费用。
条件下的义务与禁止
-/
def check_9f50402cc913_26 : Branch := ⟨.db, "编制导航电子地图和公开发行的交通图、旅游图等其他地图的", "", "按照规定标载国家机关、医疗机构、学校、图书馆等公共地理信息", "收取标载费用"⟩
theorem rule_9f50402cc913_26 (e) :
    evaluate check_9f50402cc913_26 e = .opposed ↔ Violated check_9f50402cc913_26 e :=
  conflict_iff _ _
example : tests check_9f50402cc913_26 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第八条（节选）　没有国家标准、行业标准或者地方标准的，应当符合保障人身和财产安全的要求。
分句条件义务
-/
def check_9719d3949c56_8 : Branch := ⟨.d, "没有国家标准、行业标准或者地方标准的", "", "符合保障人身和财产安全的要求", ""⟩
theorem rule_9719d3949c56_8 (e) :
    evaluate check_9719d3949c56_8 e = .opposed ↔ Violated check_9719d3949c56_8 e :=
  conflict_iff _ _
example : tests check_9719d3949c56_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第三十条（节选）　需要安排食宿的，应当妥善安置；
分句条件义务
-/
def check_9719d3949c56_30 : Branch := ⟨.d, "需要安排食宿的", "", "妥善安置", ""⟩
theorem rule_9719d3949c56_30 (e) :
    evaluate check_9719d3949c56_30 e = .opposed ↔ Violated check_9719d3949c56_30 e :=
  conflict_iff _ _
example : tests check_9719d3949c56_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第三十一条（节选）　旅游业经营者应当按照约定的时间、线路、景点、交通工具、食宿标准、价格等提供旅游服务，不得强迫或者变相强迫旅游消费者购买商品或者接受服务。
义务与禁止
-/
def check_9719d3949c56_31 : Branch := ⟨.db, "", "旅游业经营者", "按照约定的时间、线路、景点、交通工具、食宿标准、价格等提供旅游服务", "强迫或者变相强迫旅游消费者购买商品或者接受服务"⟩
theorem rule_9719d3949c56_31 (e) :
    evaluate check_9719d3949c56_31 e = .opposed ↔ Violated check_9719d3949c56_31 e :=
  conflict_iff _ _
example : tests check_9719d3949c56_31 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第三十五条（节选）　食品经营者不得经营有毒、有害物质超过国家规定标准的食品，不得使用有毒、有害物质浸泡、清洗、保鲜、加工、包装、盛装食品。
两项禁止
-/
def check_9719d3949c56_35 : Branch := ⟨.bb, "", "食品经营者", "经营有毒、有害物质超过国家规定标准的食品", "使用有毒、有害物质浸泡、清洗、保鲜、加工、包装、盛装食品"⟩
theorem rule_9719d3949c56_35 (e) :
    evaluate check_9719d3949c56_35 e = .opposed ↔ Violated check_9719d3949c56_35 e :=
  conflict_iff _ _
example : tests check_9719d3949c56_35 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第五十五条（节选）　消费者权益保护委员会不得以营利为目的向社会推荐商品和服务，不得向经营者摊派任何费用。
两项禁止
-/
def check_9719d3949c56_55 : Branch := ⟨.bb, "", "消费者权益保护委员会", "以营利为目的向社会推荐商品和服务", "向经营者摊派任何费用"⟩
theorem rule_9719d3949c56_55 (e) :
    evaluate check_9719d3949c56_55 e = .opposed ↔ Violated check_9719d3949c56_55 e :=
  conflict_iff _ _
example : tests check_9719d3949c56_55 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省涉案物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc9ff5f15
原文节选
第十二条（节选）　下级价格鉴证机构对管辖范围内的鉴证事项认为鉴证有困难的，应当告知委托人委托上级价格鉴证机构鉴证。
分句条件义务
-/
def check_1e5077812212_12 : Branch := ⟨.d, "下级价格鉴证机构对管辖范围内的鉴证事项认为鉴证有困难的", "", "告知委托人委托上级价格鉴证机构鉴证", ""⟩
theorem rule_1e5077812212_12 (e) :
    evaluate check_1e5077812212_12 e = .opposed ↔ Violated check_1e5077812212_12 e :=
  conflict_iff _ _
example : tests check_1e5077812212_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477feb0b3711
原文节选
第二十二条（节选）　受到伤害的，应当采取保护措施，并及时报告有关主管部门处理。
条件下的两项义务
-/
def check_120c656d809b_22 : Branch := ⟨.dd, "受到伤害的", "", "采取保护措施", "及时报告有关主管部门处理"⟩
theorem rule_120c656d809b_22 (e) :
    evaluate check_120c656d809b_22 e = .opposed ↔ Violated check_120c656d809b_22 e :=
  conflict_iff _ _
example : tests check_120c656d809b_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第十四条（节选）　湘江流域新建、改建、扩建建设项目需要直接取用水资源的，建设单位应当编制建设项目水资源论证报告，并依法办理取水许可手续。
条件下的两项义务
-/
def check_e44140fc931c_14 : Branch := ⟨.dd, "湘江流域新建、改建、扩建建设项目需要直接取用水资源的", "建设单位", "编制建设项目水资源论证报告", "依法办理取水许可手续"⟩
theorem rule_e44140fc931c_14 (e) :
    evaluate check_e44140fc931c_14 e = .opposed ↔ Violated check_e44140fc931c_14 e :=
  conflict_iff _ _
example : tests check_e44140fc931c_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第三十五条（节选）　未经环境保护行政主管部门批准，不得拆除或者闲置。
分句条件禁止
-/
def check_e44140fc931c_35 : Branch := ⟨.b, "未经环境保护行政主管部门批准", "", "拆除或者闲置", ""⟩
theorem rule_e44140fc931c_35 (e) :
    evaluate check_e44140fc931c_35 e = .opposed ↔ Violated check_e44140fc931c_35 e :=
  conflict_iff _ _
example : tests check_e44140fc931c_35 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第四十五条（节选）　上游地区未完成重点水污染物排放总量削减和控制计划、行政区域交界断面水质未达到阶段水质目标的，应当对下游地区予以补偿；
分句条件义务
-/
def check_e44140fc931c_45 : Branch := ⟨.d, "上游地区未完成重点水污染物排放总量削减和控制计划、行政区域交界断面水质未达到阶段水质目标的", "", "对下游地区予以补偿", ""⟩
theorem rule_e44140fc931c_45 (e) :
    evaluate check_e44140fc931c_45 e = .opposed ↔ Violated check_e44140fc931c_45 e :=
  conflict_iff _ _
example : tests check_e44140fc931c_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第六十三条（节选）　因公共利益确需占用的，应当依法办理相关审批手续。
分句条件义务
-/
def check_e44140fc931c_63 : Branch := ⟨.d, "因公共利益确需占用的", "", "依法办理相关审批手续", ""⟩
theorem rule_e44140fc931c_63 (e) :
    evaluate check_e44140fc931c_63 e = .opposed ↔ Violated check_e44140fc931c_63 e :=
  conflict_iff _ _
example : tests check_e44140fc931c_63 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第六十四条（节选）　因公共利益确需占用的，应当在同一地区或者其他生态环境类似的地方通过新建、再建及恢复修补湿地等措施弥补湿地资源的损失。
分句条件义务
-/
def check_e44140fc931c_64 : Branch := ⟨.d, "因公共利益确需占用的", "", "在同一地区或者其他生态环境类似的地方通过新建、再建及恢复修补湿地等措施弥补湿地资源的损失", ""⟩
theorem rule_e44140fc931c_64 (e) :
    evaluate check_e44140fc931c_64 e = .opposed ↔ Violated check_e44140fc931c_64 e :=
  conflict_iff _ _
example : tests check_e44140fc931c_64 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcc92921161f
原文节选
第十条（节选）　确需占用的，应当依法办理相关手续，并采取必要措施减轻对湿地生态功能的不利影响。
条件下的两项义务
-/
def check_9e7caa90ef8e_10 : Branch := ⟨.dd, "确需占用的", "", "依法办理相关手续", "采取必要措施减轻对湿地生态功能的不利影响"⟩
theorem rule_9e7caa90ef8e_10 (e) :
    evaluate check_9e7caa90ef8e_10 e = .opposed ↔ Violated check_9e7caa90ef8e_10 e :=
  conflict_iff _ _
example : tests check_9e7caa90ef8e_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省烟花爆竹安全生产管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3f3cda9a5539
原文节选
第一条（节选）　人员调整的，应当及时更新信息。
分句条件义务
-/
def check_7e59aedcfc15_1 : Branch := ⟨.d, "人员调整的", "", "及时更新信息", ""⟩
theorem rule_7e59aedcfc15_1 (e) :
    evaluate check_7e59aedcfc15_1 e = .opposed ↔ Violated check_7e59aedcfc15_1 e :=
  conflict_iff _ _
example : tests check_7e59aedcfc15_1 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第十六条（节选）　采用书面征求意见形式的，应当将征求意见书送达业主，并至少提前十五日公示相关文本和信息。
条件下的两项义务
-/
def check_f6cb45b649f8_16 : Branch := ⟨.dd, "采用书面征求意见形式的", "", "将征求意见书送达业主", "至少提前十五日公示相关文本和信息"⟩
theorem rule_f6cb45b649f8_16 (e) :
    evaluate check_f6cb45b649f8_16 e = .opposed ↔ Violated check_f6cb45b649f8_16 e :=
  conflict_iff _ _
example : tests check_f6cb45b649f8_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第十七条（节选）　业主委员会不按照业主大会议事规则的规定组织召开业主大会会议的，街道办事处或乡镇人民政府应当责令业主委员会限期组织召开；
分句条件义务
-/
def check_f6cb45b649f8_17 : Branch := ⟨.d, "业主委员会不按照业主大会议事规则的规定组织召开业主大会会议的", "街道办事处或乡镇人民政府", "责令业主委员会限期组织召开", ""⟩
theorem rule_f6cb45b649f8_17 (e) :
    evaluate check_f6cb45b649f8_17 e = .opposed ↔ Violated check_f6cb45b649f8_17 e :=
  conflict_iff _ _
example : tests check_f6cb45b649f8_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第二十四条（节选）　业主大会决定设立业主代表会议的，应当同时明确业主代表的产生及业主代表会议的权限及议事规则。
分句条件义务
-/
def check_f6cb45b649f8_24 : Branch := ⟨.d, "业主大会决定设立业主代表会议的", "", "同时明确业主代表的产生及业主代表会议的权限及议事规则", ""⟩
theorem rule_f6cb45b649f8_24 (e) :
    evaluate check_f6cb45b649f8_24 e = .opposed ↔ Violated check_f6cb45b649f8_24 e :=
  conflict_iff _ _
example : tests check_f6cb45b649f8_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第三十二条（节选）　建设单位销售物业时，应当在销售场所公示经批准的规划设计方案、物业管理区域资料、临时管理规约、前期物业服务合同等材料和物业服务用房、共用部位、共用设施设备等信息，并向物业买受人提供书面告知材料。
条件下的两项义务
-/
def check_f6cb45b649f8_32 : Branch := ⟨.dd, "建设单位销售物业时", "", "在销售场所公示经批准的规划设计方案、物业管理区域资料、临时管理规约、前期物业服务合同等材料和物业服务用房、共用部位、共用设施设备等信息", "向物业买受人提供书面告知材料"⟩
theorem rule_f6cb45b649f8_32 (e) :
    evaluate check_f6cb45b649f8_32 e = .opposed ↔ Violated check_f6cb45b649f8_32 e :=
  conflict_iff _ _
example : tests check_f6cb45b649f8_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第四十三条（节选）　物业服务费采用酬金制方式收取的，物业服务企业应当按照规定建立物业服务各项资金收支台账，于每年三月底前公布上一年度物业服务各项成本费用、接受委托利用业主共用部位和共用设施设备进行经营的各项收支、公共水电费用分摊等详细情况。
分句条件义务
-/
def check_f6cb45b649f8_43 : Branch := ⟨.d, "物业服务费采用酬金制方式收取的", "物业服务企业", "按照规定建立物业服务各项资金收支台账，于每年三月底前公布上一年度物业服务各项成本费用、接受委托利用业主共用部位和共用设施设备进行经营的各项收支、公共水电费用分摊等详细情况", ""⟩
theorem rule_f6cb45b649f8_43 (e) :
    evaluate check_f6cb45b649f8_43 e = .opposed ↔ Violated check_f6cb45b649f8_43 e :=
  conflict_iff _ _
example : tests check_f6cb45b649f8_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第四十七条（节选）　业主、物业使用人应当遵守管理规约和业主大会决定，不得损害公共利益和他人合法权益。
义务与禁止
-/
def check_f6cb45b649f8_47 : Branch := ⟨.db, "", "业主、物业使用人", "遵守管理规约和业主大会决定", "损害公共利益和他人合法权益"⟩
theorem rule_f6cb45b649f8_47 (e) :
    evaluate check_f6cb45b649f8_47 e = .opposed ↔ Violated check_f6cb45b649f8_47 e :=
  conflict_iff _ _
example : tests check_f6cb45b649f8_47 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第四十九条（节选）　业主、物业使用人饲养犬只的，应当依法养犬、文明养犬，不得损害他人的合法权益。
条件下的义务与禁止
-/
def check_f6cb45b649f8_49 : Branch := ⟨.db, "业主、物业使用人饲养犬只的", "", "依法养犬、文明养犬", "损害他人的合法权益"⟩
theorem rule_f6cb45b649f8_49 (e) :
    evaluate check_f6cb45b649f8_49 e = .opposed ↔ Violated check_f6cb45b649f8_49 e :=
  conflict_iff _ _
example : tests check_f6cb45b649f8_49 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第五十三条（节选）　业主分户账面专项维修资金余额不足首期交存额百分之三十的，应当及时续交；
分句条件义务
-/
def check_f6cb45b649f8_53 : Branch := ⟨.d, "业主分户账面专项维修资金余额不足首期交存额百分之三十的", "", "及时续交", ""⟩
theorem rule_f6cb45b649f8_53 (e) :
    evaluate check_f6cb45b649f8_53 e = .opposed ↔ Violated check_f6cb45b649f8_53 e :=
  conflict_iff _ _
example : tests check_f6cb45b649f8_53 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe1dc275e38
原文节选
第二十一条（节选）　有污染防治需要的，应当建设相应的雨污分流和粪污贮存、堆沤等污染防治配套设施。
分句条件义务
-/
def check_42e9a6b7bb1e_21 : Branch := ⟨.d, "有污染防治需要的", "", "建设相应的雨污分流和粪污贮存、堆沤等污染防治配套设施", ""⟩
theorem rule_42e9a6b7bb1e_21 (e) :
    evaluate check_42e9a6b7bb1e_21 e = .opposed ↔ Violated check_42e9a6b7bb1e_21 e :=
  conflict_iff _ _
example : tests check_42e9a6b7bb1e_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe1dc275e38
原文节选
第二十六条（节选）　需要直接补偿给单位和个人的，应当按照规定及时补偿，不得截留、占用、挪用或者拖欠。
条件下的义务与禁止
-/
def check_42e9a6b7bb1e_26 : Branch := ⟨.db, "需要直接补偿给单位和个人的", "", "按照规定及时补偿", "截留、占用、挪用或者拖欠"⟩
theorem rule_42e9a6b7bb1e_26 (e) :
    evaluate check_42e9a6b7bb1e_26 e = .opposed ↔ Violated check_42e9a6b7bb1e_26 e :=
  conflict_iff _ _
example : tests check_42e9a6b7bb1e_26 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省现场救护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b14762893c0b
原文节选
第十八条（节选）　造成损毁的，应当依法承担民事责任；
分句条件义务
-/
def check_8d908d3a1c8b_18 : Branch := ⟨.d, "造成损毁的", "", "依法承担民事责任", ""⟩
theorem rule_8d908d3a1c8b_18 (e) :
    evaluate check_8d908d3a1c8b_18 e = .opposed ↔ Violated check_8d908d3a1c8b_18 e :=
  conflict_iff _ _
example : tests check_8d908d3a1c8b_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191300be672609e
原文节选
第五条（节选）　没有设置小型生猪屠宰场的，应当规划设置生猪产品配送点。
分句条件义务
-/
def check_05bbd60d7081_5 : Branch := ⟨.d, "没有设置小型生猪屠宰场的", "", "规划设置生猪产品配送点", ""⟩
theorem rule_05bbd60d7081_5 (e) :
    evaluate check_05bbd60d7081_5 e = .opposed ↔ Violated check_05bbd60d7081_5 e :=
  conflict_iff _ _
example : tests check_05bbd60d7081_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文节选
第十一条（节选）　公告后，任何单位和个人不得在划定的电力设施保护区内，新种危及电力设施安全的植物或者新建、扩建危及电力设施安全的建、构筑物。
分句条件禁止
-/
def check_bde946273f03_11 : Branch := ⟨.b, "公告后", "任何单位和个人", "在划定的电力设施保护区内，新种危及电力设施安全的植物或者新建、扩建危及电力设施安全的建、构筑物", ""⟩
theorem rule_bde946273f03_11 (e) :
    evaluate check_bde946273f03_11 e = .opposed ↔ Violated check_bde946273f03_11 e :=
  conflict_iff _ _
example : tests check_bde946273f03_11 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文节选
第十四条（节选）　电力设施与公用工程、城市绿化和其他工程在新建、改建、扩建中相互妨碍时，应当以依法批准的规划为依据，按规划在先的原则协商解决；
分句条件义务
-/
def check_bde946273f03_14 : Branch := ⟨.d, "电力设施与公用工程、城市绿化和其他工程在新建、改建、扩建中相互妨碍时", "", "以依法批准的规划为依据，按规划在先的原则协商解决", ""⟩
theorem rule_bde946273f03_14 (e) :
    evaluate check_bde946273f03_14 e = .opposed ↔ Violated check_bde946273f03_14 e :=
  conflict_iff _ _
example : tests check_bde946273f03_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文节选
第十九条（节选）　采取紧急措施后，应当及时告知利害关系人，并依法补办相关手续。
条件下的两项义务
-/
def check_bde946273f03_19 : Branch := ⟨.dd, "采取紧急措施后", "", "及时告知利害关系人", "依法补办相关手续"⟩
theorem rule_bde946273f03_19 (e) :
    evaluate check_bde946273f03_19 e = .opposed ↔ Violated check_bde946273f03_19 e :=
  conflict_iff _ _
example : tests check_bde946273f03_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文节选
第二十八条（节选）　因电力运行事故引起用户家用电器损坏的，供电企业应当在接到投诉后二十四小时内安排人员调查核实，并按照《居民用户家用电器损坏处理办法》进行处理。
条件下的两项义务
-/
def check_bde946273f03_28 : Branch := ⟨.dd, "因电力运行事故引起用户家用电器损坏的", "供电企业", "在接到投诉后二十四小时内安排人员调查核实", "按照《居民用户家用电器损坏处理办法》进行处理"⟩
theorem rule_bde946273f03_28 (e) :
    evaluate check_bde946273f03_28 e = .opposed ↔ Violated check_bde946273f03_28 e :=
  conflict_iff _ _
example : tests check_bde946273f03_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文节选
第三条（节选）　任何组织或者个人不得侵占、破坏矿产资源，不得买卖、出租或者以其他形式转让矿产资源。
两项禁止
-/
def check_f909db27834b_3 : Branch := ⟨.bb, "", "任何组织或者个人", "侵占、破坏矿产资源", "买卖、出租或者以其他形式转让矿产资源"⟩
theorem rule_f909db27834b_3 (e) :
    evaluate check_f909db27834b_3 e = .opposed ↔ Violated check_f909db27834b_3 e :=
  conflict_iff _ _
example : tests check_f909db27834b_3 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文节选
第十八条（节选）　采矿权申请人在提出采矿权申请前，应当向有管辖权的地质矿产主管部门提交划定矿区范围的申请报告和与矿山建设相适应的地质报告，申请划定矿区范围。
分句条件义务
-/
def check_f909db27834b_18 : Branch := ⟨.d, "采矿权申请人在提出采矿权申请前", "", "向有管辖权的地质矿产主管部门提交划定矿区范围的申请报告和与矿山建设相适应的地质报告，申请划定矿区范围", ""⟩
theorem rule_f909db27834b_18 (e) :
    evaluate check_f909db27834b_18 e = .opposed ↔ Violated check_f909db27834b_18 e :=
  conflict_iff _ _
example : tests check_f909db27834b_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省社会保险基金监管条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c391bf8685a7a
原文节选
第二十四条（节选）　被监督检查单位、个人应当如实提供与社会保险有关的数据和资料，不得拒绝检查或者瞒报、谎报、漏报有关情况。
义务与禁止
-/
def check_6201debd981a_24 : Branch := ⟨.db, "", "被监督检查单位、个人", "如实提供与社会保险有关的数据和资料", "拒绝检查或者瞒报、谎报、漏报有关情况"⟩
theorem rule_6201debd981a_24 (e) :
    evaluate check_6201debd981a_24 e = .opposed ↔ Violated check_6201debd981a_24 e :=
  conflict_iff _ _
example : tests check_6201debd981a_24 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文节选
第二十六条（节选）　国家机关作出认定严重失信主体名单决定前，应当书面告知信用主体作出决定的事由、依据和依法享有的权利；
分句条件义务
-/
def check_891491d45673_26 : Branch := ⟨.d, "国家机关作出认定严重失信主体名单决定前", "", "书面告知信用主体作出决定的事由、依据和依法享有的权利", ""⟩
theorem rule_891491d45673_26 (e) :
    evaluate check_891491d45673_26 e = .opposed ↔ Violated check_891491d45673_26 e :=
  conflict_iff _ _
example : tests check_891491d45673_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文节选
第二十七条（节选）　法人和非法人组织被列入严重失信主体名单的，应当依法在严重失信名单中标明法定代表人、负责人信息，并依照法律、法规和国家规定实施惩戒。
条件下的两项义务
-/
def check_891491d45673_27 : Branch := ⟨.dd, "法人和非法人组织被列入严重失信主体名单的", "", "依法在严重失信名单中标明法定代表人、负责人信息", "依照法律、法规和国家规定实施惩戒"⟩
theorem rule_891491d45673_27 (e) :
    evaluate check_891491d45673_27 e = .opposed ↔ Violated check_891491d45673_27 e :=
  conflict_iff _ _
example : tests check_891491d45673_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文节选
第三十三条（节选）　社会信用信息提供单位发现其向社会信用信息共享平台提供的信用信息存在错误、遗漏的，应当及时更改，并将更改后的信息在三个工作日内报送社会信用信息共享平台。
条件下的两项义务
-/
def check_891491d45673_33 : Branch := ⟨.dd, "社会信用信息提供单位发现其向社会信用信息共享平台提供的信用信息存在错误、遗漏的", "", "及时更改", "将更改后的信息在三个工作日内报送社会信用信息共享平台"⟩
theorem rule_891491d45673_33 (e) :
    evaluate check_891491d45673_33 e = .opposed ↔ Violated check_891491d45673_33 e :=
  conflict_iff _ _
example : tests check_891491d45673_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省社区养老服务设施配建若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ce483aad2ec7
原文节选
第四条（节选）　无社区养老服务设施或者现有设施面积未达到标准的，县级以上人民政府应当通过新建、购置、置换、租赁等方式补足。
分句条件义务
-/
def check_996f82d39fbe_4 : Branch := ⟨.d, "无社区养老服务设施或者现有设施面积未达到标准的", "县级以上人民政府", "通过新建、购置、置换、租赁等方式补足", ""⟩
theorem rule_996f82d39fbe_4 (e) :
    evaluate check_996f82d39fbe_4 e = .opposed ↔ Violated check_996f82d39fbe_4 e :=
  conflict_iff _ _
example : tests check_996f82d39fbe_4 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省社区养老服务设施配建若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ce483aad2ec7
原文节选
第七条（节选）　依法拆除的，应当遵循先建设后拆除以及就近补建的原则，并按照不低于原有规模和标准补建。
条件下的两项义务
-/
def check_996f82d39fbe_7 : Branch := ⟨.dd, "依法拆除的", "", "遵循先建设后拆除以及就近补建的原则", "按照不低于原有规模和标准补建"⟩
theorem rule_996f82d39fbe_7 (e) :
    evaluate check_996f82d39fbe_7 e = .opposed ↔ Violated check_996f82d39fbe_7 e :=
  conflict_iff _ _
example : tests check_996f82d39fbe_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省社区治理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8346aab170f
原文节选
第十二条（节选）　承办部门不得推诿应付、久拖不办，不得将属于政务投诉处理部门职责的事项转由居民委员会办理。
两项禁止
-/
def check_e4aae208fec7_12 : Branch := ⟨.bb, "", "承办部门", "推诿应付、久拖不办", "将属于政务投诉处理部门职责的事项转由居民委员会办理"⟩
theorem rule_e4aae208fec7_12 (e) :
    evaluate check_e4aae208fec7_12 e = .opposed ↔ Violated check_e4aae208fec7_12 e :=
  conflict_iff _ _
example : tests check_e4aae208fec7_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文节选
第三十七条（节选）　在评聘和晋升专业技术职称时，应当将其服务农村和企业的工作业绩作为重要依据；
分句条件义务
-/
def check_93489db5f353_37 : Branch := ⟨.d, "在评聘和晋升专业技术职称时", "", "将其服务农村和企业的工作业绩作为重要依据", ""⟩
theorem rule_93489db5f353_37 (e) :
    evaluate check_93489db5f353_37 e = .opposed ↔ Violated check_93489db5f353_37 e :=
  conflict_iff _ _
example : tests check_93489db5f353_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文节选
第三十八条（节选）　利用财政性资金设立的科研事业单位在分配绩效工资时，应当向承担科研任务较多、成效突出的科研人员倾斜；
分句条件义务
-/
def check_93489db5f353_38 : Branch := ⟨.d, "利用财政性资金设立的科研事业单位在分配绩效工资时", "", "向承担科研任务较多、成效突出的科研人员倾斜", ""⟩
theorem rule_93489db5f353_38 (e) :
    evaluate check_93489db5f353_38 e = .opposed ↔ Violated check_93489db5f353_38 e :=
  conflict_iff _ _
example : tests check_93489db5f353_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文节选
第五十六条（节选）　在制定科学技术发展规划和重大政策、确定科学技术重大项目以及作出其他与科技创新有关的决策时，应当征询科技创新决策咨询委员会的意见。
分句条件义务
-/
def check_93489db5f353_56 : Branch := ⟨.d, "在制定科学技术发展规划和重大政策、确定科学技术重大项目以及作出其他与科技创新有关的决策时", "", "征询科技创新决策咨询委员会的意见", ""⟩
theorem rule_93489db5f353_56 (e) :
    evaluate check_93489db5f353_56 e = .opposed ↔ Violated check_93489db5f353_56 e :=
  conflict_iff _ _
example : tests check_93489db5f353_56 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省紫鹊界梯田梅山龙宫风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693a34cf4187b
原文节选
第十条（节选）　工程竣工后，应当及时清理施工场地。
分句条件义务
-/
def check_702541819ee8_10 : Branch := ⟨.d, "工程竣工后", "", "及时清理施工场地", ""⟩
theorem rule_702541819ee8_10 (e) :
    evaluate check_702541819ee8_10 e = .opposed ↔ Violated check_702541819ee8_10 e :=
  conflict_iff _ _
example : tests check_702541819ee8_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第八条（节选）　企业、科研机构、高等学校、医疗机构采集细胞前，应当以通俗易懂的方式向被采集人全面、准确地告知采集目的、采集用途、对健康可能产生的影响、个人隐私保护措施、被采集人的权利义务等事项，并取得被采集人书面知情同意。
条件下的两项义务
-/
def check_872ae7fb70a9_8 : Branch := ⟨.dd, "企业、科研机构、高等学校、医疗机构采集细胞前", "", "以通俗易懂的方式向被采集人全面、准确地告知采集目的、采集用途、对健康可能产生的影响、个人隐私保护措施、被采集人的权利义务等事项", "取得被采集人书面知情同意"⟩
theorem rule_872ae7fb70a9_8 (e) :
    evaluate check_872ae7fb70a9_8 e = .opposed ↔ Violated check_872ae7fb70a9_8 e :=
  conflict_iff _ _
example : tests check_872ae7fb70a9_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第十七条（节选）　患者属于无民事行为能力人的，应当取得其监护人书面知情同意；
分句条件义务
-/
def check_872ae7fb70a9_17 : Branch := ⟨.d, "患者属于无民事行为能力人的", "", "取得其监护人书面知情同意", ""⟩
theorem rule_872ae7fb70a9_17 (e) :
    evaluate check_872ae7fb70a9_17 e = .opposed ↔ Violated check_872ae7fb70a9_17 e :=
  conflict_iff _ _
example : tests check_872ae7fb70a9_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第二十四条（节选）　以基因测序结果对疾病风险、用药方案、营养代谢、生育风险等作出判断的，应当有科学合理依据，并说明依据来源。
条件下的两项义务
-/
def check_872ae7fb70a9_24 : Branch := ⟨.dd, "以基因测序结果对疾病风险、用药方案、营养代谢、生育风险等作出判断的", "", "有科学合理依据", "说明依据来源"⟩
theorem rule_872ae7fb70a9_24 (e) :
    evaluate check_872ae7fb70a9_24 e = .opposed ↔ Violated check_872ae7fb70a9_24 e :=
  conflict_iff _ _
example : tests check_872ae7fb70a9_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019adcd4fef018e9
原文节选
第十七条（节选）　国家机关及其工作人员不得为统计调查对象指定中介服务机构，不得干预中介服务机构依法报送统计数据。
两项禁止
-/
def check_e7735d7e2f8d_17 : Branch := ⟨.bb, "", "国家机关及其工作人员", "为统计调查对象指定中介服务机构", "干预中介服务机构依法报送统计数据"⟩
theorem rule_e7735d7e2f8d_17 (e) :
    evaluate check_e7735d7e2f8d_17 e = .opposed ↔ Violated check_e7735d7e2f8d_17 e :=
  conflict_iff _ _
example : tests check_e7735d7e2f8d_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2db3b63c2954
原文节选
第十七条（节选）　建设单位组织竣工验收时，应当对新建民用建筑项目是否符合施工图设计文件和绿色建筑标准进行查验；
分句条件义务
-/
def check_373c4c22b665_17 : Branch := ⟨.d, "建设单位组织竣工验收时", "", "对新建民用建筑项目是否符合施工图设计文件和绿色建筑标准进行查验", ""⟩
theorem rule_373c4c22b665_17 (e) :
    evaluate check_373c4c22b665_17 e = .opposed ↔ Violated check_373c4c22b665_17 e :=
  conflict_iff _ _
example : tests check_373c4c22b665_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d619e5ea7
原文节选
第十六条（节选）　无法避免的，建设单位或者个人应当进行修复。
分句条件义务
-/
def check_76716ab7445e_16 : Branch := ⟨.d, "无法避免的", "建设单位或者个人", "进行修复", ""⟩
theorem rule_76716ab7445e_16 (e) :
    evaluate check_76716ab7445e_16 e = .opposed ↔ Violated check_76716ab7445e_16 e :=
  conflict_iff _ _
example : tests check_76716ab7445e_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c2f71e606f
原文节选
第八条（节选）　需要报国务院批准的，应当报国务院批准。
分句条件义务
-/
def check_0e36a742b807_8 : Branch := ⟨.d, "需要报国务院批准的", "", "报国务院批准", ""⟩
theorem rule_0e36a742b807_8 (e) :
    evaluate check_0e36a742b807_8 e = .opposed ↔ Violated check_0e36a742b807_8 e :=
  conflict_iff _ _
example : tests check_0e36a742b807_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285235e311e9
原文节选
第十条（节选）　任何单位和个人不得拒绝、阻碍行政执法人员依法行使职权，不得违法干预行政执法。
两项禁止
-/
def check_012111d661a3_10 : Branch := ⟨.bb, "", "任何单位和个人", "拒绝、阻碍行政执法人员依法行使职权", "违法干预行政执法"⟩
theorem rule_012111d661a3_10 (e) :
    evaluate check_012111d661a3_10 e = .opposed ↔ Violated check_012111d661a3_10 e :=
  conflict_iff _ _
example : tests check_012111d661a3_10 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285235e311e9
原文节选
第二十三条（节选）　对重大违法行为给予较重行政处罚的，行政执法机关的负责人应当集体讨论决定，并报同级人民政府备案。
条件下的两项义务
-/
def check_012111d661a3_23 : Branch := ⟨.dd, "对重大违法行为给予较重行政处罚的", "行政执法机关的负责人", "集体讨论决定", "报同级人民政府备案"⟩
theorem rule_012111d661a3_23 (e) :
    evaluate check_012111d661a3_23 e = .opposed ↔ Violated check_012111d661a3_23 e :=
  conflict_iff _ _
example : tests check_012111d661a3_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128187dd55934
原文节选
第八条（节选）　不确认为见义勇为行为的，应当以书面形式告知并说明理由。
分句条件义务
-/
def check_8e02ce192b2c_8 : Branch := ⟨.d, "不确认为见义勇为行为的", "", "以书面形式告知并说明理由", ""⟩
theorem rule_8e02ce192b2c_8 (e) :
    evaluate check_8e02ce192b2c_8 e = .opposed ↔ Violated check_8e02ce192b2c_8 e :=
  conflict_iff _ _
example : tests check_8e02ce192b2c_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128187dd55934
原文节选
第十四条（节选）　医疗机构及医务人员对见义勇为负伤人员应当及时救治，不得以任何理由拒绝、推诿或者拖延。
义务与禁止
-/
def check_8e02ce192b2c_14 : Branch := ⟨.db, "", "医疗机构及医务人员对见义勇为负伤人员", "及时救治", "以任何理由拒绝、推诿或者拖延"⟩
theorem rule_8e02ce192b2c_14 (e) :
    evaluate check_8e02ce192b2c_14 e = .opposed ↔ Violated check_8e02ce192b2c_14 e :=
  conflict_iff _ _
example : tests check_8e02ce192b2c_14 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe3e58f5e61
原文节选
第十八条（节选）　属实名举报的，应当将处理结果向举报人反馈，并为举报人保密。
条件下的两项义务
-/
def check_08176057a61a_18 : Branch := ⟨.dd, "属实名举报的", "", "将处理结果向举报人反馈", "为举报人保密"⟩
theorem rule_08176057a61a_18 (e) :
    evaluate check_08176057a61a_18 e = .opposed ↔ Violated check_08176057a61a_18 e :=
  conflict_iff _ _
example : tests check_08176057a61a_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文节选
第八条（节选）　通信业务经营者进入居民住宅内新建或者改建通信设施的，应当征得业主同意；
分句条件义务
-/
def check_7fc5fe70fe96_8 : Branch := ⟨.d, "通信业务经营者进入居民住宅内新建或者改建通信设施的", "", "征得业主同意", ""⟩
theorem rule_7fc5fe70fe96_8 (e) :
    evaluate check_7fc5fe70fe96_8 e = .opposed ↔ Violated check_7fc5fe70fe96_8 e :=
  conflict_iff _ _
example : tests check_7fc5fe70fe96_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文节选
第十二条（节选）　造成人身伤害、财产损失的，应当依法承担赔偿责任。
分句条件义务
-/
def check_7fc5fe70fe96_12 : Branch := ⟨.d, "造成人身伤害、财产损失的", "", "依法承担赔偿责任", ""⟩
theorem rule_7fc5fe70fe96_12 (e) :
    evaluate check_7fc5fe70fe96_12 e = .opposed ↔ Violated check_7fc5fe70fe96_12 e :=
  conflict_iff _ _
example : tests check_7fc5fe70fe96_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文节选
第十四条（节选）　施工结束后，应当将施工过程中损坏的建筑物、绿地、道路等恢复原状；
分句条件义务
-/
def check_7fc5fe70fe96_14 : Branch := ⟨.d, "施工结束后", "", "将施工过程中损坏的建筑物、绿地、道路等恢复原状", ""⟩
theorem rule_7fc5fe70fe96_14 (e) :
    evaluate check_7fc5fe70fe96_14 e = .opposed ↔ Violated check_7fc5fe70fe96_14 e :=
  conflict_iff _ _
example : tests check_7fc5fe70fe96_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文节选
第二十二条（节选）　通信用户产生超出前三个月平均通信费用五倍以上的异常通信费用时，通信业务经营者应当立即告知通信用户，并采取相应的措施。
条件下的两项义务
-/
def check_7fc5fe70fe96_22 : Branch := ⟨.dd, "通信用户产生超出前三个月平均通信费用五倍以上的异常通信费用时", "通信业务经营者", "立即告知通信用户", "采取相应的措施"⟩
theorem rule_7fc5fe70fe96_22 (e) :
    evaluate check_7fc5fe70fe96_22 e = .opposed ↔ Violated check_7fc5fe70fe96_22 e :=
  conflict_iff _ _
example : tests check_7fc5fe70fe96_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文节选
第三十七条（节选）　通信业务经营者接到举报后，应当及时向有关部门报告，并协助有关部门采取措施予以查处。
条件下的两项义务
-/
def check_7fc5fe70fe96_37 : Branch := ⟨.dd, "通信业务经营者接到举报后", "", "及时向有关部门报告", "协助有关部门采取措施予以查处"⟩
theorem rule_7fc5fe70fe96_37 (e) :
    evaluate check_7fc5fe70fe96_37 e = .opposed ↔ Violated check_7fc5fe70fe96_37 e :=
  conflict_iff _ _
example : tests check_7fc5fe70fe96_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04626a66a2102
原文节选
第二十七条（节选）　飞行服务站收到气流、冰冻、大风、雷暴等可能危及飞行安全的气象信息后，应当立即告知相关通用航空器，并上报有关飞行管制部门。
条件下的两项义务
-/
def check_32d2c9be3bea_27 : Branch := ⟨.dd, "飞行服务站收到气流、冰冻、大风、雷暴等可能危及飞行安全的气象信息后", "", "立即告知相关通用航空器", "上报有关飞行管制部门"⟩
theorem rule_32d2c9be3bea_27 (e) :
    evaluate check_32d2c9be3bea_27 e = .opposed ↔ Violated check_32d2c9be3bea_27 e :=
  conflict_iff _ _
example : tests check_32d2c9be3bea_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04626a66a2102
原文节选
第三十条（节选）　任何单位和个人不得破坏通用机场电磁环境，不得干扰通用航空无线电频率的正常使用。
两项禁止
-/
def check_32d2c9be3bea_30 : Branch := ⟨.bb, "", "任何单位和个人", "破坏通用机场电磁环境", "干扰通用航空无线电频率的正常使用"⟩
theorem rule_32d2c9be3bea_30 (e) :
    evaluate check_32d2c9be3bea_30 e = .opposed ↔ Violated check_32d2c9be3bea_30 e :=
  conflict_iff _ _
example : tests check_32d2c9be3bea_30 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101928dea7d131cf1
原文节选
第五条（节选）　包车客运经营者应当按照约定的时间、起始地、目的地和线路运行，不得中途揽客。
义务与禁止
-/
def check_64b038802951_5 : Branch := ⟨.db, "", "包车客运经营者", "按照约定的时间、起始地、目的地和线路运行", "中途揽客"⟩
theorem rule_64b038802951_5 (e) :
    evaluate check_64b038802951_5 e = .opposed ↔ Violated check_64b038802951_5 e :=
  conflict_iff _ _
example : tests check_64b038802951_5 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101928dea7d131cf1
原文节选
第九条（节选）　出租汽车客运经营者不得从事起点和终点均在许可经营区域外的载客业务，不得以预设目的地等方式从事定线运输。
两项禁止
-/
def check_64b038802951_9 : Branch := ⟨.bb, "", "出租汽车客运经营者", "从事起点和终点均在许可经营区域外的载客业务", "以预设目的地等方式从事定线运输"⟩
theorem rule_64b038802951_9 (e) :
    evaluate check_64b038802951_9 e = .opposed ↔ Violated check_64b038802951_9 e :=
  conflict_iff _ _
example : tests check_64b038802951_9 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第二十三条（节选）　收件地址为家庭地址的，应当交由收件人或者其家庭成员签收。
分句条件义务
-/
def check_02f218506635_23 : Branch := ⟨.d, "收件地址为家庭地址的", "", "交由收件人或者其家庭成员签收", ""⟩
theorem rule_02f218506635_23 (e) :
    evaluate check_02f218506635_23 e = .opposed ↔ Violated check_02f218506635_23 e :=
  conflict_iff _ _
example : tests check_02f218506635_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第三十九条（节选）　发生交通事故的，有关部门应当协助保护车载邮件，并通知企业及时转送邮件。
条件下的两项义务
-/
def check_02f218506635_39 : Branch := ⟨.dd, "发生交通事故的", "有关部门", "协助保护车载邮件", "通知企业及时转送邮件"⟩
theorem rule_02f218506635_39 (e) :
    evaluate check_02f218506635_39 e = .opposed ↔ Violated check_02f218506635_39 e :=
  conflict_iff _ _
example : tests check_02f218506635_39 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省野生动植物资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570a73737b33
原文节选
第十五条（节选）　人工繁育国家二级保护的野生动物或者省重点保护的野生动物的，应当报省林业行政主管部门审批。
分句条件义务
-/
def check_34c58cabc6c3_15 : Branch := ⟨.d, "人工繁育国家二级保护的野生动物或者省重点保护的野生动物的", "", "报省林业行政主管部门审批", ""⟩
theorem rule_34c58cabc6c3_15 (e) :
    evaluate check_34c58cabc6c3_15 e = .opposed ↔ Violated check_34c58cabc6c3_15 e :=
  conflict_iff _ _
example : tests check_34c58cabc6c3_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省野生动植物资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570a73737b33
原文节选
第二十一条（节选）　外国人在本省境内对国家重点保护的野生动植物进行野外考察、拍摄电影录像、标本采集的，应当按照国家有关规定办理；
分句条件义务
-/
def check_34c58cabc6c3_21 : Branch := ⟨.d, "外国人在本省境内对国家重点保护的野生动植物进行野外考察、拍摄电影录像、标本采集的", "", "按照国家有关规定办理", ""⟩
theorem rule_34c58cabc6c3_21 (e) :
    evaluate check_34c58cabc6c3_21 e = .opposed ↔ Violated check_34c58cabc6c3_21 e :=
  conflict_iff _ _
example : tests check_34c58cabc6c3_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84ec580e309c
原文节选
第十五条（节选）　雷电防护装置检测后，雷电防护装置检测单位应当出具检测报告，并对检测报告负责；
条件下的两项义务
-/
def check_b42ffe59787e_15 : Branch := ⟨.dd, "雷电防护装置检测后", "雷电防护装置检测单位", "出具检测报告", "对检测报告负责"⟩
theorem rule_b42ffe59787e_15 (e) :
    evaluate check_b42ffe59787e_15 e = .opposed ↔ Violated check_b42ffe59787e_15 e :=
  conflict_iff _ _
example : tests check_b42ffe59787e_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d74cc483f3b45
原文节选
第十五条（节选）　费源信息变更时，应当重新推送。
分句条件义务
-/
def check_a3755dbfc8d0_15 : Branch := ⟨.d, "费源信息变更时", "", "重新推送", ""⟩
theorem rule_a3755dbfc8d0_15 (e) :
    evaluate check_a3755dbfc8d0_15 e = .opposed ↔ Violated check_a3755dbfc8d0_15 e :=
  conflict_iff _ _
example : tests check_a3755dbfc8d0_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省韶山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937fc41716c1
原文节选
第二十二条（节选）　在韶山风景名胜区一级保护区以外建设居民住宅的，应当符合韶山风景名胜区详细规划，并依照有关法律法规的规定办理审批手续。
条件下的两项义务
-/
def check_0810c7e216df_22 : Branch := ⟨.dd, "在韶山风景名胜区一级保护区以外建设居民住宅的", "", "符合韶山风景名胜区详细规划", "依照有关法律法规的规定办理审批手续"⟩
theorem rule_0810c7e216df_22 (e) :
    evaluate check_0810c7e216df_22 e = .opposed ↔ Violated check_0810c7e216df_22 e :=
  conflict_iff _ _
example : tests check_0810c7e216df_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401829185952c16cf
原文节选
第三十八条（节选）　县级以上人民代表大会常务委员会在审议审计查出问题整改情况报告时，人民政府审计机关和审计查出突出问题的责任部门、单位负责人应当到会听取意见，并接受人民代表大会常务委员会组成人员的询问。
条件下的两项义务
-/
def check_7f6c61f49d03_38 : Branch := ⟨.dd, "县级以上人民代表大会常务委员会在审议审计查出问题整改情况报告时", "人民政府审计机关和审计查出突出问题的责任部门、单位负责人", "到会听取意见", "接受人民代表大会常务委员会组成人员的询问"⟩
theorem rule_7f6c61f49d03_38 (e) :
    evaluate check_7f6c61f49d03_38 e = .opposed ↔ Violated check_7f6c61f49d03_38 e :=
  conflict_iff _ _
example : tests check_7f6c61f49d03_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a7ece8776c8
原文节选
第二条（节选）　存在危险游泳、戏水行为的，应当及时制止并批评教育。
分句条件义务
-/
def check_e4035c4df3bb_2 : Branch := ⟨.d, "存在危险游泳、戏水行为的", "", "及时制止并批评教育", ""⟩
theorem rule_e4035c4df3bb_2 (e) :
    evaluate check_e4035c4df3bb_2 e = .opposed ↔ Violated check_e4035c4df3bb_2 e :=
  conflict_iff _ _
example : tests check_e4035c4df3bb_2 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a7ece8776c8
原文节选
第四条（节选）　因工程建设等原因形成坑池、水洼的，建设施工单位应当设置警示标志、及时填平；
分句条件义务
-/
def check_e4035c4df3bb_4 : Branch := ⟨.d, "因工程建设等原因形成坑池、水洼的", "建设施工单位", "设置警示标志、及时填平", ""⟩
theorem rule_e4035c4df3bb_4 (e) :
    evaluate check_e4035c4df3bb_4 e = .opposed ↔ Violated check_e4035c4df3bb_4 e :=
  conflict_iff _ _
example : tests check_e4035c4df3bb_4 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第十四条（节选）　风景名胜区规划报送审批前，组织编制机关应当将规划草案予以公告，并广泛征求相关利害关系人和有关部门、公众以及专家的意见；
条件下的两项义务
-/
def check_5c502569772d_14 : Branch := ⟨.dd, "风景名胜区规划报送审批前", "组织编制机关", "将规划草案予以公告", "广泛征求相关利害关系人和有关部门、公众以及专家的意见"⟩
theorem rule_5c502569772d_14 (e) :
    evaluate check_5c502569772d_14 e = .opposed ↔ Violated check_5c502569772d_14 e :=
  conflict_iff _ _
example : tests check_5c502569772d_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第三十二条（节选）　已经建设的，应当按照风景名胜区规划，逐步迁出。
分句条件义务
-/
def check_5c502569772d_32 : Branch := ⟨.d, "已经建设的", "", "按照风景名胜区规划，逐步迁出", ""⟩
theorem rule_5c502569772d_32 (e) :
    evaluate check_5c502569772d_32 e = .opposed ↔ Violated check_5c502569772d_32 e :=
  conflict_iff _ _
example : tests check_5c502569772d_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第四十一条（节选）　风景名胜区管理机构不得从事以营利为目的的经营活动，不得将规划、管理和监督等行政管理职能委托给企业或者个人行使。
两项禁止
-/
def check_5c502569772d_41 : Branch := ⟨.bb, "", "风景名胜区管理机构", "从事以营利为目的的经营活动", "将规划、管理和监督等行政管理职能委托给企业或者个人行使"⟩
theorem rule_5c502569772d_41 (e) :
    evaluate check_5c502569772d_41 e = .opposed ↔ Violated check_5c502569772d_41 e :=
  conflict_iff _ _
example : tests check_5c502569772d_41 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05732d8527ee9
原文节选
第二十四条（节选）　县级以上人民政府公安机关在审批剧毒化学品运输车辆线路时，应当避开饮用水水源保护区；
分句条件义务
-/
def check_f37370784f9c_24 : Branch := ⟨.d, "县级以上人民政府公安机关在审批剧毒化学品运输车辆线路时", "", "避开饮用水水源保护区", ""⟩
theorem rule_f37370784f9c_24 (e) :
    evaluate check_f37370784f9c_24 e = .opposed ↔ Violated check_f37370784f9c_24 e :=
  conflict_iff _ _
example : tests check_f37370784f9c_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第十六条（节选）　高速公路建设需要临时用地的，应当按照土地管理法律法规的规定进行审批；
分句条件义务
-/
def check_d85874de50f2_16 : Branch := ⟨.d, "高速公路建设需要临时用地的", "", "按照土地管理法律法规的规定进行审批", ""⟩
theorem rule_d85874de50f2_16 (e) :
    evaluate check_d85874de50f2_16 e = .opposed ↔ Violated check_d85874de50f2_16 e :=
  conflict_iff _ _
example : tests check_d85874de50f2_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第二十三条（节选）　高速公路及其附属设施损坏的，高速公路经营者应当及时修复；
分句条件义务
-/
def check_d85874de50f2_23 : Branch := ⟨.d, "高速公路及其附属设施损坏的", "高速公路经营者", "及时修复", ""⟩
theorem rule_d85874de50f2_23 (e) :
    evaluate check_d85874de50f2_23 e = .opposed ↔ Violated check_d85874de50f2_23 e :=
  conflict_iff _ _
example : tests check_d85874de50f2_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第三十条（节选）　高速公路经营者应当按照规定足额解缴车辆通行费，不得破坏高速公路联网收费统一清分、结算和管理秩序。
义务与禁止
-/
def check_d85874de50f2_30 : Branch := ⟨.db, "", "高速公路经营者", "按照规定足额解缴车辆通行费", "破坏高速公路联网收费统一清分、结算和管理秩序"⟩
theorem rule_d85874de50f2_30 (e) :
    evaluate check_d85874de50f2_30 e = .opposed ↔ Violated check_d85874de50f2_30 e :=
  conflict_iff _ _
example : tests check_d85874de50f2_30 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第四十八条（节选）　高速公路经营者应当将高速公路出入口称重数据实时、准确、完整上传至省人民政府交通运输主管部门指定的信息平台，不得篡改、伪造、隐匿或者违法删除相关数据。
义务与禁止
-/
def check_d85874de50f2_48 : Branch := ⟨.db, "", "高速公路经营者", "将高速公路出入口称重数据实时、准确、完整上传至省人民政府交通运输主管部门指定的信息平台", "篡改、伪造、隐匿或者违法删除相关数据"⟩
theorem rule_d85874de50f2_48 (e) :
    evaluate check_d85874de50f2_48 e = .opposed ↔ Violated check_d85874de50f2_48 e :=
  conflict_iff _ _
example : tests check_d85874de50f2_48 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第五十六条（节选）　高速公路上行驶车辆的装载物掉落、遗洒或者飘散的，车辆驾驶人应当及时采取措施处理；
分句条件义务
-/
def check_d85874de50f2_56 : Branch := ⟨.d, "高速公路上行驶车辆的装载物掉落、遗洒或者飘散的", "车辆驾驶人", "及时采取措施处理", ""⟩
theorem rule_d85874de50f2_56 (e) :
    evaluate check_d85874de50f2_56 e = .opposed ↔ Violated check_d85874de50f2_56 e :=
  conflict_iff _ _
example : tests check_d85874de50f2_56 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
