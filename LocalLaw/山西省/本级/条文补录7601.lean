import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《山西省专利实施和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f98b3b38e7
原文节选
第二十三条（节选）　任何单位或者个人不得非法实施他人专利，
禁止行为明示修饰语核对
-/
def check_917fbf72c0e2_23 : Rule :=
  ⟨"任何单位或者个人", .ban, (some "非法"), "实施", "他人专利"⟩
theorem rule_917fbf72c0e2_23 (e : Evidence) :
    review check_917fbf72c0e2_23 e = .fulfilled ∨ review check_917fbf72c0e2_23 e = .exercised ∨
      review check_917fbf72c0e2_23 e = .prohibited ↔ occurred check_917fbf72c0e2_23 e :=
  event_iff check_917fbf72c0e2_23 e
example : tests check_917fbf72c0e2_23 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《山西省五台山文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3
原文节选
第二十五条（节选）　忻州市人民政府、五台县人民政府、繁峙县人民政府、五台山管委会应当加强同国内外有关机构或者组织的交流与合作，
正向行为及其限定核对
-/
def check_92055c2e7f47_25 : Rule :=
  ⟨"忻州市人民政府、五台县人民政府、繁峙县人民政府、五台山管委会", .duty, none, "加强", "同国内外有关机构或者组织的交流与合作"⟩
theorem rule_92055c2e7f47_25 (e : Evidence) :
    review check_92055c2e7f47_25 e = .fulfilled ∨ review check_92055c2e7f47_25 e = .exercised ∨
      review check_92055c2e7f47_25 e = .prohibited ↔ occurred check_92055c2e7f47_25 e :=
  event_iff check_92055c2e7f47_25 e
example : tests check_92055c2e7f47_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第四十九条（节选）　遇有特殊情况，经常务委员会多数组成人员同意，可以采用其他方式。
可选行为及其限定核对
-/
def check_b7c33371cae0_49 : Rule :=
  ⟨"遇有特殊情况，经常务委员会多数组成人员同意，", .option, none, "采用", "其他方式"⟩
theorem rule_b7c33371cae0_49 (e : Evidence) :
    review check_b7c33371cae0_49 e = .fulfilled ∨ review check_b7c33371cae0_49 e = .exercised ∨
      review check_b7c33371cae0_49 e = .prohibited ↔ occurred check_b7c33371cae0_49 e :=
  event_iff check_b7c33371cae0_49 e
example : tests check_b7c33371cae0_49 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文节选
第十条（节选）　协商双方首席代表可以委托本企业或者本区域、本行业之外的专业人员担任本方的协商代表，
可选行为及其限定核对
-/
def check_fa111cf5f5b2_10 : Rule :=
  ⟨"协商双方首席代表", .option, none, "委托", "本企业或者本区域、本行业之外的专业人员担任本方的协商代表"⟩
theorem rule_fa111cf5f5b2_10 (e : Evidence) :
    review check_fa111cf5f5b2_10 e = .fulfilled ∨ review check_fa111cf5f5b2_10 e = .exercised ∨
      review check_fa111cf5f5b2_10 e = .prohibited ↔ occurred check_fa111cf5f5b2_10 e :=
  event_iff check_fa111cf5f5b2_10 e
example : tests check_fa111cf5f5b2_10 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
原文节选
第五十三条（节选）　大型企业不得利用优势地位拖欠中小企业账款；
禁止行为与对象同案核对
-/
def check_1d01b2bea735_53 : Rule :=
  ⟨"大型企业", .ban, none, "利用", "优势地位拖欠中小企业账款"⟩
theorem rule_1d01b2bea735_53 (e : Evidence) :
    review check_1d01b2bea735_53 e = .fulfilled ∨ review check_1d01b2bea735_53 e = .exercised ∨
      review check_1d01b2bea735_53 e = .prohibited ↔ occurred check_1d01b2bea735_53 e :=
  event_iff check_1d01b2bea735_53 e
example : tests check_1d01b2bea735_53 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
原文节选
第七条（节选）　传统村落的保护发展应当尊重村（居）民意愿，
正向行为及其限定核对
-/
def check_21c924dc56f4_7 : Rule :=
  ⟨"传统村落的保护发展", .duty, none, "尊重", "村（居）民意愿"⟩
theorem rule_21c924dc56f4_7 (e : Evidence) :
    review check_21c924dc56f4_7 e = .fulfilled ∨ review check_21c924dc56f4_7 e = .exercised ∨
      review check_21c924dc56f4_7 e = .prohibited ↔ occurred check_21c924dc56f4_7 e :=
  event_iff check_21c924dc56f4_7 e
example : tests check_21c924dc56f4_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文节选
第十三条（节选）　实行集中供热的新建民用建筑应当安装供热系统调控装置、用热计量装置和室内温度调控装置，
正向行为及其限定核对
-/
def check_e238e6cd1021_13 : Rule :=
  ⟨"实行集中供热的新建民用建筑", .duty, none, "安装", "供热系统调控装置、用热计量装置和室内温度调控装置"⟩
theorem rule_e238e6cd1021_13 (e : Evidence) :
    review check_e238e6cd1021_13 e = .fulfilled ∨ review check_e238e6cd1021_13 e = .exercised ∨
      review check_e238e6cd1021_13 e = .prohibited ↔ occurred check_e238e6cd1021_13 e :=
  event_iff check_e238e6cd1021_13 e
example : tests check_e238e6cd1021_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文节选
第十四条（节选）　雁门关农牧交错带内设区的市、县（市、区）人民政府应当制定扶持政策或者筹集资金，
正向行为及其限定核对
-/
def check_a060a236c9e1_14 : Rule :=
  ⟨"雁门关农牧交错带内设区的市、县（市、区）人民政府", .duty, none, "制定", "扶持政策或者筹集资金"⟩
theorem rule_a060a236c9e1_14 (e : Evidence) :
    review check_a060a236c9e1_14 e = .fulfilled ∨ review check_a060a236c9e1_14 e = .exercised ∨
      review check_a060a236c9e1_14 e = .prohibited ↔ occurred check_a060a236c9e1_14 e :=
  event_iff check_a060a236c9e1_14 e
example : tests check_a060a236c9e1_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文节选
第二十九条（节选）　雁门关农牧交错带内县（市、区）人民政府应当规划建设农畜产品市场，
正向行为及其限定核对
-/
def check_a060a236c9e1_29 : Rule :=
  ⟨"雁门关农牧交错带内县（市、区）人民政府", .duty, none, "规划", "建设农畜产品市场"⟩
theorem rule_a060a236c9e1_29 (e : Evidence) :
    review check_a060a236c9e1_29 e = .fulfilled ∨ review check_a060a236c9e1_29 e = .exercised ∨
      review check_a060a236c9e1_29 e = .prohibited ↔ occurred check_a060a236c9e1_29 e :=
  event_iff check_a060a236c9e1_29 e
example : tests check_a060a236c9e1_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第五十二条（节选）　乡道、村道的建设和养护资金，应当实行专户管理、专项核算、专款专用，
正向行为及其限定核对
-/
def check_42190a381f1e_52 : Rule :=
  ⟨"乡道、村道的建设和养护资金，", .duty, none, "实行", "专户管理、专项核算、专款专用"⟩
theorem rule_42190a381f1e_52 (e : Evidence) :
    review check_42190a381f1e_52 e = .fulfilled ∨ review check_42190a381f1e_52 e = .exercised ∨
      review check_42190a381f1e_52 e = .prohibited ↔ occurred check_42190a381f1e_52 e :=
  event_iff check_42190a381f1e_52 e
example : tests check_42190a381f1e_52 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省农业机械化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807802e4955
原文节选
第十九条（节选）　农业机械化新技术、新机具的推广，应当尊重农民和农业生产经营组织的意愿，
正向行为及其限定核对
-/
def check_b56e1dea9421_19 : Rule :=
  ⟨"农业机械化新技术、新机具的推广，", .duty, none, "尊重", "农民和农业生产经营组织的意愿"⟩
theorem rule_b56e1dea9421_19 (e : Evidence) :
    review check_b56e1dea9421_19 e = .fulfilled ∨ review check_b56e1dea9421_19 e = .exercised ∨
      review check_b56e1dea9421_19 e = .prohibited ↔ occurred check_b56e1dea9421_19 e :=
  event_iff check_b56e1dea9421_19 e
example : tests check_b56e1dea9421_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省农业机械化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807802e4955
原文节选
第二十三条（节选）　从事农业机械维修的单位和个人，应当具备符合有关农业行业标准规定的设备、设施、人员、质量管理、安全生产及环境保护等条件，
正向行为及其限定核对
-/
def check_b56e1dea9421_23 : Rule :=
  ⟨"从事农业机械维修的单位和个人，", .duty, none, "具备", "符合有关农业行业标准规定的设备、设施、人员、质量管理、安全生产及环境保护等条件"⟩
theorem rule_b56e1dea9421_23 (e : Evidence) :
    review check_b56e1dea9421_23 e = .fulfilled ∨ review check_b56e1dea9421_23 e = .exercised ∨
      review check_b56e1dea9421_23 e = .prohibited ↔ occurred check_b56e1dea9421_23 e :=
  event_iff check_b56e1dea9421_23 e
example : tests check_b56e1dea9421_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文节选
第三十三条（节选）　从事农产品质量安全检测工作的人员，应当具备相应的专业知识和实际操作技能，
正向行为及其限定核对
-/
def check_9d0126ff3feb_33 : Rule :=
  ⟨"从事农产品质量安全检测工作的人员，", .duty, none, "具备", "相应的专业知识和实际操作技能"⟩
theorem rule_9d0126ff3feb_33 (e : Evidence) :
    review check_9d0126ff3feb_33 e = .fulfilled ∨ review check_9d0126ff3feb_33 e = .exercised ∨
      review check_9d0126ff3feb_33 e = .prohibited ↔ occurred check_9d0126ff3feb_33 e :=
  event_iff check_9d0126ff3feb_33 e
example : tests check_9d0126ff3feb_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第十一条（节选）　申报省级历史文化街区，除应当符合第十条第一项、第二项规定，
正向行为及其限定核对
-/
def check_19d203796cb7_11 : Rule :=
  ⟨"申报省级历史文化街区，除", .duty, none, "符合", "第十条第一项、第二项规定"⟩
theorem rule_19d203796cb7_11 (e : Evidence) :
    review check_19d203796cb7_11 e = .fulfilled ∨ review check_19d203796cb7_11 e = .exercised ∨
      review check_19d203796cb7_11 e = .prohibited ↔ occurred check_19d203796cb7_11 e :=
  event_iff check_19d203796cb7_11 e
example : tests check_19d203796cb7_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第四条（节选）　各级人民代表大会的代表应当具有广泛的代表性，
正向行为及其限定核对
-/
def check_4d4f4eb0ccae_4 : Rule :=
  ⟨"各级人民代表大会的代表", .duty, none, "具有", "广泛的代表性"⟩
theorem rule_4d4f4eb0ccae_4 (e : Evidence) :
    review check_4d4f4eb0ccae_4 e = .fulfilled ∨ review check_4d4f4eb0ccae_4 e = .exercised ∨
      review check_4d4f4eb0ccae_4 e = .prohibited ↔ occurred check_4d4f4eb0ccae_4 e :=
  event_iff check_4d4f4eb0ccae_4 e
example : tests check_4d4f4eb0ccae_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第五条（节选）　各级人民代表大会的选举经费，应当列入本级财政预算，
正向行为及其限定核对
-/
def check_4d4f4eb0ccae_5 : Rule :=
  ⟨"各级人民代表大会的选举经费，", .duty, none, "列入", "本级财政预算"⟩
theorem rule_4d4f4eb0ccae_5 (e : Evidence) :
    review check_4d4f4eb0ccae_5 e = .fulfilled ∨ review check_4d4f4eb0ccae_5 e = .exercised ∨
      review check_4d4f4eb0ccae_5 e = .prohibited ↔ occurred check_4d4f4eb0ccae_5 e :=
  event_iff check_4d4f4eb0ccae_5 e
example : tests check_4d4f4eb0ccae_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076
原文节选
第十九条（节选）　土地整治后的耕地耕作层厚度、田面平整度、灌排条件、土壤养分、道路通达条件、土壤环境质量以及生态保护措施等，应当达到项目设计要求。
正向行为及其限定核对
-/
def check_eda67111f45a_19 : Rule :=
  ⟨"土地整治后的耕地耕作层厚度、田面平整度、灌排条件、土壤养分、道路通达条件、土壤环境质量以及生态保护措施等，", .duty, none, "达到", "项目设计要求"⟩
theorem rule_eda67111f45a_19 (e : Evidence) :
    review check_eda67111f45a_19 e = .fulfilled ∨ review check_eda67111f45a_19 e = .exercised ∨
      review check_eda67111f45a_19 e = .prohibited ↔ occurred check_eda67111f45a_19 e :=
  event_iff check_eda67111f45a_19 e
example : tests check_eda67111f45a_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第五条（节选）　地方立法应当贯彻新发展理念，
正向行为及其限定核对
-/
def check_5801dd930fe3_5 : Rule :=
  ⟨"地方立法", .duty, none, "贯彻", "新发展理念"⟩
theorem rule_5801dd930fe3_5 (e : Evidence) :
    review check_5801dd930fe3_5 e = .fulfilled ∨ review check_5801dd930fe3_5 e = .exercised ∨
      review check_5801dd930fe3_5 e = .prohibited ↔ occurred check_5801dd930fe3_5 e :=
  event_iff check_5801dd930fe3_5 e
example : tests check_5801dd930fe3_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第十二条（节选）　设区的市、县（市、区）人民政府应当保障生活垃圾处理设施建设用地，
正向行为及其限定核对
-/
def check_87fdbc05e6f0_12 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", .duty, none, "保障", "生活垃圾处理设施建设用地"⟩
theorem rule_87fdbc05e6f0_12 (e : Evidence) :
    review check_87fdbc05e6f0_12 e = .fulfilled ∨ review check_87fdbc05e6f0_12 e = .exercised ∨
      review check_87fdbc05e6f0_12 e = .prohibited ↔ occurred check_87fdbc05e6f0_12 e :=
  event_iff check_87fdbc05e6f0_12 e
example : tests check_87fdbc05e6f0_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第四十四条（节选）　重大城乡环境卫生基础设施应当做到区域共享、城乡共享、优化配置。
正向行为及其限定核对
-/
def check_6a364033d690_44 : Rule :=
  ⟨"重大城乡环境卫生基础设施", .duty, none, "做到", "区域共享、城乡共享、优化配置"⟩
theorem rule_6a364033d690_44 (e : Evidence) :
    review check_6a364033d690_44 e = .fulfilled ∨ review check_6a364033d690_44 e = .exercised ∨
      review check_6a364033d690_44 e = .prohibited ↔ occurred check_6a364033d690_44 e :=
  event_iff check_6a364033d690_44 e
example : tests check_6a364033d690_44 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第五十条（节选）　道路两旁或者公共场所设置的公共服务设施应当保持整洁美观，
正向行为及其限定核对
-/
def check_6a364033d690_50 : Rule :=
  ⟨"道路两旁或者公共场所设置的公共服务设施", .duty, none, "保持", "整洁美观"⟩
theorem rule_6a364033d690_50 (e : Evidence) :
    review check_6a364033d690_50 e = .fulfilled ∨ review check_6a364033d690_50 e = .exercised ∨
      review check_6a364033d690_50 e = .prohibited ↔ occurred check_6a364033d690_50 e :=
  event_iff check_6a364033d690_50 e
example : tests check_6a364033d690_50 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c
原文节选
第三十四条（节选）　对增加非营利性城市基础设施、公共服务设施的城市更新项目，在符合国土空间详细规划的前提下，可以给予容积率奖励，
可选行为及其限定核对
-/
def check_4f5332f62436_34 : Rule :=
  ⟨"对增加非营利性城市基础设施、公共服务设施的城市更新项目，在符合国土空间详细规划的前提下，", .option, none, "给予", "容积率奖励"⟩
theorem rule_4f5332f62436_34 (e : Evidence) :
    review check_4f5332f62436_34 e = .fulfilled ∨ review check_4f5332f62436_34 e = .exercised ∨
      review check_4f5332f62436_34 e = .prohibited ↔ occurred check_4f5332f62436_34 e :=
  event_iff check_4f5332f62436_34 e
example : tests check_4f5332f62436_34 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第六条（节选）　外商投资企业工会应当尊重外商的合法权益，
正向行为及其限定核对
-/
def check_0fb94d727ff2_6 : Rule :=
  ⟨"外商投资企业工会", .duty, none, "尊重", "外商的合法权益"⟩
theorem rule_0fb94d727ff2_6 (e : Evidence) :
    review check_0fb94d727ff2_6 e = .fulfilled ∨ review check_0fb94d727ff2_6 e = .exercised ∨
      review check_0fb94d727ff2_6 e = .prohibited ↔ occurred check_0fb94d727ff2_6 e :=
  event_iff check_0fb94d727ff2_6 e
example : tests check_0fb94d727ff2_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文节选
第二十四条（节选）　燃煤电力企业、焦化企业、钢铁企业以及其他燃煤单位应当采用清洁生产工艺，
正向行为及其限定核对
-/
def check_224eedd27f0b_24 : Rule :=
  ⟨"燃煤电力企业、焦化企业、钢铁企业以及其他燃煤单位", .duty, none, "采用", "清洁生产工艺"⟩
theorem rule_224eedd27f0b_24 (e : Evidence) :
    review check_224eedd27f0b_24 e = .fulfilled ∨ review check_224eedd27f0b_24 e = .exercised ∨
      review check_224eedd27f0b_24 e = .prohibited ↔ occurred check_224eedd27f0b_24 e :=
  event_iff check_224eedd27f0b_24 e
example : tests check_224eedd27f0b_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09
原文节选
第十七条（节选）　县（市、区）人民政府教育行政部门、街道办事处、乡镇人民政府、学校及居民委员会、村民委员会应当共同做好适龄儿童、少年的入学工作和辍学学生的复学工作。
正向行为及其限定核对
-/
def check_2a9cad52974b_17 : Rule :=
  ⟨"县（市、区）人民政府教育行政部门、街道办事处、乡镇人民政府、学校及居民委员会、村民委员会", .duty, (some "共同"), "做好", "适龄儿童、少年的入学工作和辍学学生的复学工作"⟩
theorem rule_2a9cad52974b_17 (e : Evidence) :
    review check_2a9cad52974b_17 e = .fulfilled ∨ review check_2a9cad52974b_17 e = .exercised ∨
      review check_2a9cad52974b_17 e = .prohibited ↔ occurred check_2a9cad52974b_17 e :=
  event_iff check_2a9cad52974b_17 e
example : tests check_2a9cad52974b_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第三十八条（节选）　代表联络站（点）的建设与工作经费应当纳入县级财政预算予以保障。
正向行为及其限定核对
-/
def check_7c3410b654ad_38 : Rule :=
  ⟨"代表联络站（点）的建设与工作经费", .duty, none, "纳入", "县级财政预算予以保障"⟩
theorem rule_7c3410b654ad_38 (e : Evidence) :
    review check_7c3410b654ad_38 e = .fulfilled ∨ review check_7c3410b654ad_38 e = .exercised ∨
      review check_7c3410b654ad_38 e = .prohibited ↔ occurred check_7c3410b654ad_38 e :=
  event_iff check_7c3410b654ad_38 e
example : tests check_7c3410b654ad_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第三十九条（节选）　代表在本级人民代表大会闭会期间，参加由本级人民代表大会常务委员会或者乡、镇的人民代表大会主席团安排的代表活动，代表所在单位必须给予时间保障，
正向行为及其限定核对
-/
def check_7c3410b654ad_39 : Rule :=
  ⟨"代表在本级人民代表大会闭会期间，参加由本级人民代表大会常务委员会或者乡、镇的人民代表大会主席团安排的代表活动，代表所在单位", .duty, none, "给予", "时间保障"⟩
theorem rule_7c3410b654ad_39 (e : Evidence) :
    review check_7c3410b654ad_39 e = .fulfilled ∨ review check_7c3410b654ad_39 e = .exercised ∨
      review check_7c3410b654ad_39 e = .prohibited ↔ occurred check_7c3410b654ad_39 e :=
  event_iff check_7c3410b654ad_39 e
example : tests check_7c3410b654ad_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997e829f585561
原文节选
第三条（节选）　农村土地承包采取农村集体经济组织内部的家庭承包方式，不宜采取家庭承包方式的荒山、荒沟、荒丘、荒滩等农村土地，可以采取招标、拍卖、公开协商等方式承包。
可选行为及其限定核对
-/
def check_75338733373c_3 : Rule :=
  ⟨"农村土地承包采取农村集体经济组织内部的家庭承包方式，不宜采取家庭承包方式的荒山、荒沟、荒丘、荒滩等农村土地，", .option, none, "采取", "招标、拍卖、公开协商等方式承包"⟩
theorem rule_75338733373c_3 (e : Evidence) :
    review check_75338733373c_3 e = .fulfilled ∨ review check_75338733373c_3 e = .exercised ∨
      review check_75338733373c_3 e = .prohibited ↔ occurred check_75338733373c_3 e :=
  event_iff check_75338733373c_3 e
example : tests check_75338733373c_3 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《山西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028bc8a45407
原文节选
第十条（节选）　广播电视的播音、节目主持、采访等，应当使用普通话。
正向行为及其限定核对
-/
def check_9d43749ef6bb_10 : Rule :=
  ⟨"广播电视的播音、节目主持、采访等，", .duty, none, "使用", "普通话"⟩
theorem rule_9d43749ef6bb_10 (e : Evidence) :
    review check_9d43749ef6bb_10 e = .fulfilled ∨ review check_9d43749ef6bb_10 e = .exercised ∨
      review check_9d43749ef6bb_10 e = .prohibited ↔ occurred check_9d43749ef6bb_10 e :=
  event_iff check_9d43749ef6bb_10 e
example : tests check_9d43749ef6bb_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028bc8a45407
原文节选
第十五条（节选）　广告用字应当符合国家通用语言文字的规范和标准，
正向行为及其限定核对
-/
def check_9d43749ef6bb_15 : Rule :=
  ⟨"广告用字", .duty, none, "符合", "国家通用语言文字的规范和标准"⟩
theorem rule_9d43749ef6bb_15 (e : Evidence) :
    review check_9d43749ef6bb_15 e = .fulfilled ∨ review check_9d43749ef6bb_15 e = .exercised ∨
      review check_9d43749ef6bb_15 e = .prohibited ↔ occurred check_9d43749ef6bb_15 e :=
  event_iff check_9d43749ef6bb_15 e
example : tests check_9d43749ef6bb_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第四十八条（节选）　特别措施实施区域内的公民和组织在规定的时限内，应当服从组织实施特别措施的机关的管理。
正向行为及其限定核对
-/
def check_c3ed34ecc74f_48 : Rule :=
  ⟨"特别措施实施区域内的公民和组织在规定的时限内，", .duty, none, "服从", "组织实施特别措施的机关的管理"⟩
theorem rule_c3ed34ecc74f_48 (e : Evidence) :
    review check_c3ed34ecc74f_48 e = .fulfilled ∨ review check_c3ed34ecc74f_48 e = .exercised ∨
      review check_c3ed34ecc74f_48 e = .prohibited ↔ occurred check_c3ed34ecc74f_48 e :=
  event_iff check_c3ed34ecc74f_48 e
example : tests check_c3ed34ecc74f_48 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第五十二条（节选）　离婚诉讼期间和夫妻关系被依法解除后，任何人不得干扰女方及与其共同生活家庭成员的正常生活，
禁止行为与对象同案核对
-/
def check_fac3b17b4d69_52 : Rule :=
  ⟨"离婚诉讼期间和夫妻关系被依法解除后，任何人", .ban, none, "干扰", "女方及与其共同生活家庭成员的正常生活"⟩
theorem rule_fac3b17b4d69_52 (e : Evidence) :
    review check_fac3b17b4d69_52 e = .fulfilled ∨ review check_fac3b17b4d69_52 e = .exercised ∨
      review check_fac3b17b4d69_52 e = .prohibited ↔ occurred check_fac3b17b4d69_52 e :=
  event_iff check_fac3b17b4d69_52 e
example : tests check_fac3b17b4d69_52 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第四十四条（节选）　基层工会经费和使用工会经费购置的财产，不得作为所在单位的经费和财产予以冻结、查封、扣押或者作其他处理。
禁止行为与对象同案核对
-/
def check_d71271ee31c6_44 : Rule :=
  ⟨"基层工会经费和使用工会经费购置的财产，", .ban, none, "作为", "所在单位的经费和财产予以冻结、查封、扣押或者作其他处理"⟩
theorem rule_d71271ee31c6_44 (e : Evidence) :
    review check_d71271ee31c6_44 e = .fulfilled ∨ review check_d71271ee31c6_44 e = .exercised ∨
      review check_d71271ee31c6_44 e = .prohibited ↔ occurred check_d71271ee31c6_44 e :=
  event_iff check_d71271ee31c6_44 e
example : tests check_d71271ee31c6_44 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《山西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf
原文节选
第二十二条（节选）　在中小学校从事教育教学工作满三十年的男教师和满二十五年的女教师，退休后其退休金可以提高原工资的百分之五。
可选行为及其限定核对
-/
def check_5f6d882f3b18_22 : Rule :=
  ⟨"在中小学校从事教育教学工作满三十年的男教师和满二十五年的女教师，退休后其退休金", .option, none, "提高", "原工资的百分之五"⟩
theorem rule_5f6d882f3b18_22 (e : Evidence) :
    review check_5f6d882f3b18_22 e = .fulfilled ∨ review check_5f6d882f3b18_22 e = .exercised ∨
      review check_5f6d882f3b18_22 e = .prohibited ↔ occurred check_5f6d882f3b18_22 e :=
  event_iff check_5f6d882f3b18_22 e
example : tests check_5f6d882f3b18_22 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第四条（节选）　在植树造林、保护森林、森林管理以及林业教育和科学研究工作中成绩显著的单位和个人，各级人民政府应当给予表彰、奖励。
正向行为及其限定核对
-/
def check_06e6f8ea9e51_4 : Rule :=
  ⟨"在植树造林、保护森林、森林管理以及林业教育和科学研究工作中成绩显著的单位和个人，各级人民政府", .duty, none, "给予", "表彰、奖励"⟩
theorem rule_06e6f8ea9e51_4 (e : Evidence) :
    review check_06e6f8ea9e51_4 e = .fulfilled ∨ review check_06e6f8ea9e51_4 e = .exercised ∨
      review check_06e6f8ea9e51_4 e = .prohibited ↔ occurred check_06e6f8ea9e51_4 e :=
  event_iff check_06e6f8ea9e51_4 e
example : tests check_06e6f8ea9e51_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077bfb4950
原文节选
第三十六条（节选）　各级人民政府应当保障民办教育促进法及其实施条例和本办法规定的扶持、奖励措施的落实，
正向行为及其限定核对
-/
def check_047247a013ef_36 : Rule :=
  ⟨"各级人民政府", .duty, none, "保障", "民办教育促进法及其实施条例和本办法规定的扶持、奖励措施的落实"⟩
theorem rule_047247a013ef_36 (e : Evidence) :
    review check_047247a013ef_36 e = .fulfilled ∨ review check_047247a013ef_36 e = .exercised ∨
      review check_047247a013ef_36 e = .prohibited ↔ occurred check_047247a013ef_36 e :=
  event_iff check_047247a013ef_36 e
example : tests check_047247a013ef_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f818c5a5bcf
原文节选
第六条（节选）　工会和中华职业教育社等群团组织、行业组织、企业、事业单位等应当依法履行实施职业教育的义务，
正向行为及其限定核对
-/
def check_aece02b685da_6 : Rule :=
  ⟨"工会和中华职业教育社等群团组织、行业组织、企业、事业单位等", .duty, (some "依法"), "履行", "实施职业教育的义务"⟩
theorem rule_aece02b685da_6 (e : Evidence) :
    review check_aece02b685da_6 e = .fulfilled ∨ review check_aece02b685da_6 e = .exercised ∨
      review check_aece02b685da_6 e = .prohibited ↔ occurred check_aece02b685da_6 e :=
  event_iff check_aece02b685da_6 e
example : tests check_aece02b685da_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第十五条（节选）　重型和中型载货汽车载运煤炭、煤粉、焦炭、沙、土等易遗洒物品，应当使用封闭货厢或者采用其他方式封盖严密。
正向行为及其限定核对
-/
def check_4729a5747ba5_15 : Rule :=
  ⟨"重型和中型载货汽车载运煤炭、煤粉、焦炭、沙、土等易遗洒物品，", .duty, none, "使用", "封闭货厢或者采用其他方式封盖严密"⟩
theorem rule_4729a5747ba5_15 (e : Evidence) :
    review check_4729a5747ba5_15 e = .fulfilled ∨ review check_4729a5747ba5_15 e = .exercised ∨
      review check_4729a5747ba5_15 e = .prohibited ↔ occurred check_4729a5747ba5_15 e :=
  event_iff check_4729a5747ba5_15 e
example : tests check_4729a5747ba5_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第三十二条（节选）　交通、建设、电力等有关部门应当保障道路两侧及隔离带上的树木、电杆、电线等符合道路交通安全、畅通的要求，
正向行为及其限定核对
-/
def check_4729a5747ba5_32 : Rule :=
  ⟨"交通、建设、电力等有关部门", .duty, none, "保障", "道路两侧及隔离带上的树木、电杆、电线等符合道路交通安全、畅通的要求"⟩
theorem rule_4729a5747ba5_32 (e : Evidence) :
    review check_4729a5747ba5_32 e = .fulfilled ∨ review check_4729a5747ba5_32 e = .exercised ∨
      review check_4729a5747ba5_32 e = .prohibited ↔ occurred check_4729a5747ba5_32 e :=
  event_iff check_4729a5747ba5_32 e
example : tests check_4729a5747ba5_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第三十六条（节选）　在规定时间内，公共交通专用车道只允许公共汽车、电车通行，其他车辆不得进入该车道行驶。
禁止行为与对象同案核对
-/
def check_4729a5747ba5_36 : Rule :=
  ⟨"在规定时间内，公共交通专用车道只允许公共汽车、电车通行，其他车辆", .ban, none, "进入", "该车道行驶"⟩
theorem rule_4729a5747ba5_36 (e : Evidence) :
    review check_4729a5747ba5_36 e = .fulfilled ∨ review check_4729a5747ba5_36 e = .exercised ∨
      review check_4729a5747ba5_36 e = .prohibited ↔ occurred check_4729a5747ba5_36 e :=
  event_iff check_4729a5747ba5_36 e
example : tests check_4729a5747ba5_36 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文节选
第二十条（节选）　古城区内宾馆、饭店、餐厅、食堂等应当安装符合排放标准的油烟净化设施。
正向行为及其限定核对
-/
def check_5b7b12dccc7e_20 : Rule :=
  ⟨"古城区内宾馆、饭店、餐厅、食堂等", .duty, none, "安装", "符合排放标准的油烟净化设施"⟩
theorem rule_5b7b12dccc7e_20 (e : Evidence) :
    review check_5b7b12dccc7e_20 e = .fulfilled ∨ review check_5b7b12dccc7e_20 e = .exercised ∨
      review check_5b7b12dccc7e_20 e = .prohibited ↔ occurred check_5b7b12dccc7e_20 e :=
  event_iff check_5b7b12dccc7e_20 e
example : tests check_5b7b12dccc7e_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文节选
第二十一条（节选）　古城区内生产经营活动不得使用高噪音设施设备，
禁止行为与对象同案核对
-/
def check_5b7b12dccc7e_21 : Rule :=
  ⟨"古城区内生产经营活动", .ban, none, "使用", "高噪音设施设备"⟩
theorem rule_5b7b12dccc7e_21 (e : Evidence) :
    review check_5b7b12dccc7e_21 e = .fulfilled ∨ review check_5b7b12dccc7e_21 e = .exercised ∨
      review check_5b7b12dccc7e_21 e = .prohibited ↔ occurred check_5b7b12dccc7e_21 e :=
  event_iff check_5b7b12dccc7e_21 e
example : tests check_5b7b12dccc7e_21 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文节选
第三十条（节选）　古城区内的经营活动应当符合古城区商业布局、项目控制和相关要求，
正向行为及其限定核对
-/
def check_5b7b12dccc7e_30 : Rule :=
  ⟨"古城区内的经营活动", .duty, none, "符合", "古城区商业布局、项目控制和相关要求"⟩
theorem rule_5b7b12dccc7e_30 (e : Evidence) :
    review check_5b7b12dccc7e_30 e = .fulfilled ∨ review check_5b7b12dccc7e_30 e = .exercised ∨
      review check_5b7b12dccc7e_30 e = .prohibited ↔ occurred check_5b7b12dccc7e_30 e :=
  event_iff check_5b7b12dccc7e_30 e
example : tests check_5b7b12dccc7e_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9
原文节选
第十四条（节选）　建设工程的抗震设计，应当符合抗震设防要求，
正向行为及其限定核对
-/
def check_638e27c35494_14 : Rule :=
  ⟨"建设工程的抗震设计，", .duty, none, "符合", "抗震设防要求"⟩
theorem rule_638e27c35494_14 (e : Evidence) :
    review check_638e27c35494_14 e = .fulfilled ∨ review check_638e27c35494_14 e = .exercised ∨
      review check_638e27c35494_14 e = .prohibited ↔ occurred check_638e27c35494_14 e :=
  event_iff check_638e27c35494_14 e
example : tests check_638e27c35494_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9
原文节选
第二十四条（节选）　抗震加固工程应当纳入固定资产投资管理程序，
正向行为及其限定核对
-/
def check_638e27c35494_24 : Rule :=
  ⟨"抗震加固工程", .duty, none, "纳入", "固定资产投资管理程序"⟩
theorem rule_638e27c35494_24 (e : Evidence) :
    review check_638e27c35494_24 e = .fulfilled ∨ review check_638e27c35494_24 e = .exercised ∨
      review check_638e27c35494_24 e = .prohibited ↔ occurred check_638e27c35494_24 e :=
  event_iff check_638e27c35494_24 e
example : tests check_638e27c35494_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00192042cf66408bc
原文节选
第四十一条（节选）　机场、车站、景区等场所应当设置多语种标识以及导览设施，
正向行为及其限定核对
-/
def check_42fac611b41c_41 : Rule :=
  ⟨"机场、车站、景区等场所", .duty, none, "设置", "多语种标识以及导览设施"⟩
theorem rule_42fac611b41c_41 (e : Evidence) :
    review check_42fac611b41c_41 e = .fulfilled ∨ review check_42fac611b41c_41 e = .exercised ∨
      review check_42fac611b41c_41 e = .prohibited ↔ occurred check_42fac611b41c_41 e :=
  event_iff check_42fac611b41c_41 e
example : tests check_42fac611b41c_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第七条（节选）　各级人民政府组织、指导村民委员会换届选举工作所需经费，应当纳入本级财政预算。
正向行为及其限定核对
-/
def check_f0dd1ae32a6b_7 : Rule :=
  ⟨"各级人民政府组织、指导村民委员会换届选举工作所需经费，", .duty, none, "纳入", "本级财政预算"⟩
theorem rule_f0dd1ae32a6b_7 (e : Evidence) :
    review check_f0dd1ae32a6b_7 e = .fulfilled ∨ review check_f0dd1ae32a6b_7 e = .exercised ∨
      review check_f0dd1ae32a6b_7 e = .prohibited ↔ occurred check_f0dd1ae32a6b_7 e :=
  event_iff check_f0dd1ae32a6b_7 e
example : tests check_f0dd1ae32a6b_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a14272f4b6784
原文节选
第二十二条（节选）　通过电子商务平台销售主要林木种子的，经营者应当依法取得林木种子生产经营许可证。
正向行为及其限定核对
-/
def check_a376b6d26471_22 : Rule :=
  ⟨"通过电子商务平台销售主要林木种子的，经营者", .duty, (some "依法"), "取得", "林木种子生产经营许可证"⟩
theorem rule_a376b6d26471_22 (e : Evidence) :
    review check_a376b6d26471_22 e = .fulfilled ∨ review check_a376b6d26471_22 e = .exercised ∨
      review check_a376b6d26471_22 e = .prohibited ↔ occurred check_a376b6d26471_22 e :=
  event_iff check_a376b6d26471_22 e
example : tests check_a376b6d26471_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《山西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
原文节选
第二十三条（节选）　执行团体标准或者企业标准所提供的产品、服务，其功能指标和性能指标等应当符合执行标准的所有技术要求。
正向行为及其限定核对
-/
def check_53ed42c2849c_23 : Rule :=
  ⟨"执行团体标准或者企业标准所提供的产品、服务，其功能指标和性能指标等", .duty, none, "符合", "执行标准的所有技术要求"⟩
theorem rule_53ed42c2849c_23 (e : Evidence) :
    review check_53ed42c2849c_23 e = .fulfilled ∨ review check_53ed42c2849c_23 e = .exercised ∨
      review check_53ed42c2849c_23 e = .prohibited ↔ occurred check_53ed42c2849c_23 e :=
  event_iff check_53ed42c2849c_23 e
example : tests check_53ed42c2849c_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
原文节选
第三十条（节选）　经济效益、社会效益、生态效益显著，具有创新性和引领示范作用的技术标准，应当纳入科学技术奖励的评奖范围。
正向行为及其限定核对
-/
def check_53ed42c2849c_30 : Rule :=
  ⟨"经济效益、社会效益、生态效益显著，具有创新性和引领示范作用的技术标准，", .duty, none, "纳入", "科学技术奖励的评奖范围"⟩
theorem rule_53ed42c2849c_30 (e : Evidence) :
    review check_53ed42c2849c_30 e = .fulfilled ∨ review check_53ed42c2849c_30 e = .exercised ∨
      review check_53ed42c2849c_30 e = .prohibited ↔ occurred check_53ed42c2849c_30 e :=
  event_iff check_53ed42c2849c_30 e
example : tests check_53ed42c2849c_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省森林公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
原文节选
第三十二条（节选）　森林公园管理机构应当加强对森林公园的业务指导和监督管理，
正向行为及其限定核对
-/
def check_11f5a6be7026_32 : Rule :=
  ⟨"森林公园管理机构", .duty, none, "加强", "对森林公园的业务指导和监督管理"⟩
theorem rule_11f5a6be7026_32 (e : Evidence) :
    review check_11f5a6be7026_32 e = .fulfilled ∨ review check_11f5a6be7026_32 e = .exercised ∨
      review check_11f5a6be7026_32 e = .prohibited ↔ occurred check_11f5a6be7026_32 e :=
  event_iff check_11f5a6be7026_32 e
example : tests check_11f5a6be7026_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ca175132
原文节选
第十二条（节选）　广播、电视、报刊、网络等大众传播媒体应当宣传残疾人保障的法律、法规，
正向行为及其限定核对
-/
def check_1f7b732711b3_12 : Rule :=
  ⟨"广播、电视、报刊、网络等大众传播媒体", .duty, none, "宣传", "残疾人保障的法律、法规"⟩
theorem rule_1f7b732711b3_12 (e : Evidence) :
    review check_1f7b732711b3_12 e = .fulfilled ∨ review check_1f7b732711b3_12 e = .exercised ∨
      review check_1f7b732711b3_12 e = .prohibited ↔ occurred check_1f7b732711b3_12 e :=
  event_iff check_1f7b732711b3_12 e
example : tests check_1f7b732711b3_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第二十二条（节选）　实行集中供热的民用建筑应当安装供热系统调控装置、分户用热计量装置和室内温度调控装置。
正向行为及其限定核对
-/
def check_fe8bf1208709_22 : Rule :=
  ⟨"实行集中供热的民用建筑", .duty, none, "安装", "供热系统调控装置、分户用热计量装置和室内温度调控装置"⟩
theorem rule_fe8bf1208709_22 (e : Evidence) :
    review check_fe8bf1208709_22 e = .fulfilled ∨ review check_fe8bf1208709_22 e = .exercised ∨
      review check_fe8bf1208709_22 e = .prohibited ↔ occurred check_fe8bf1208709_22 e :=
  event_iff check_fe8bf1208709_22 e
example : tests check_fe8bf1208709_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d414401145
原文节选
第二十条（节选）　城市规划、国家重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目应当进行气候可行性论证。
正向行为及其限定核对
-/
def check_8722c52b9c5c_20 : Rule :=
  ⟨"城市规划、国家重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目", .duty, none, "进行", "气候可行性论证"⟩
theorem rule_8722c52b9c5c_20 (e : Evidence) :
    review check_8722c52b9c5c_20 e = .fulfilled ∨ review check_8722c52b9c5c_20 e = .exercised ∨
      review check_8722c52b9c5c_20 e = .prohibited ↔ occurred check_8722c52b9c5c_20 e :=
  event_iff check_8722c52b9c5c_20 e
example : tests check_8722c52b9c5c_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815045055af
原文节选
第十二条（节选）　电视气象预报节目中的广告画面，不得影响气象预报的效果。
禁止行为与对象同案核对
-/
def check_01531b6967f5_12 : Rule :=
  ⟨"电视气象预报节目中的广告画面，", .ban, none, "影响", "气象预报的效果"⟩
theorem rule_01531b6967f5_12 (e : Evidence) :
    review check_01531b6967f5_12 e = .fulfilled ∨ review check_01531b6967f5_12 e = .exercised ∨
      review check_01531b6967f5_12 e = .prohibited ↔ occurred check_01531b6967f5_12 e :=
  event_iff check_01531b6967f5_12 e
example : tests check_01531b6967f5_12 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文节选
第二十三条（节选）　城镇污水集中处理设施排放水污染物应当达到水污染物综合排放地方标准。
正向行为及其限定核对
-/
def check_13905b1b4cad_23 : Rule :=
  ⟨"城镇污水集中处理设施排放水污染物", .duty, none, "达到", "水污染物综合排放地方标准"⟩
theorem rule_13905b1b4cad_23 (e : Evidence) :
    review check_13905b1b4cad_23 e = .fulfilled ∨ review check_13905b1b4cad_23 e = .exercised ∨
      review check_13905b1b4cad_23 e = .prohibited ↔ occurred check_13905b1b4cad_23 e :=
  event_iff check_13905b1b4cad_23 e
example : tests check_13905b1b4cad_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第四十条（节选）　工业用水应当安装使用节约用水设施，
正向行为及其限定核对
-/
def check_1afa8a0a96d5_40 : Rule :=
  ⟨"工业用水", .duty, none, "安装", "使用节约用水设施"⟩
theorem rule_1afa8a0a96d5_40 (e : Evidence) :
    review check_1afa8a0a96d5_40 e = .fulfilled ∨ review check_1afa8a0a96d5_40 e = .exercised ∨
      review check_1afa8a0a96d5_40 e = .prohibited ↔ occurred check_1afa8a0a96d5_40 e :=
  event_iff check_1afa8a0a96d5_40 e
example : tests check_1afa8a0a96d5_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省清真食品监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa3da63b03
原文节选
第六条（节选）　协助监督和聘请监督员所需费用，应当列入同级财政预算。
正向行为及其限定核对
-/
def check_81b35950058a_6 : Rule :=
  ⟨"协助监督和聘请监督员所需费用，", .duty, none, "列入", "同级财政预算"⟩
theorem rule_81b35950058a_6 (e : Evidence) :
    review check_81b35950058a_6 e = .fulfilled ∨ review check_81b35950058a_6 e = .exercised ∨
      review check_81b35950058a_6 e = .prohibited ↔ occurred check_81b35950058a_6 e :=
  event_iff check_81b35950058a_6 e
example : tests check_81b35950058a_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文节选
第十一条（节选）　禁止销售拼装或者违法改装、加装的电动自行车。
禁止行为与对象同案核对
-/
def check_dadaa28b07cc_11 : Rule :=
  ⟨"", .ban, none, "销售", "拼装或者违法改装、加装的电动自行车"⟩
theorem rule_dadaa28b07cc_11 (e : Evidence) :
    review check_dadaa28b07cc_11 e = .fulfilled ∨ review check_dadaa28b07cc_11 e = .exercised ∨
      review check_dadaa28b07cc_11 e = .prohibited ↔ occurred check_dadaa28b07cc_11 e :=
  event_iff check_dadaa28b07cc_11 e
example : tests check_dadaa28b07cc_11 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文节选
第四条（节选）　国家机关、社会团体、企事业单位以及其他组织和公民，应当依法履行禁毒职责或者义务。
正向行为及其限定核对
-/
def check_71629d58bdc4_4 : Rule :=
  ⟨"国家机关、社会团体、企事业单位以及其他组织和公民，", .duty, (some "依法"), "履行", "禁毒职责或者义务"⟩
theorem rule_71629d58bdc4_4 (e : Evidence) :
    review check_71629d58bdc4_4 e = .fulfilled ∨ review check_71629d58bdc4_4 e = .exercised ∨
      review check_71629d58bdc4_4 e = .prohibited ↔ occurred check_71629d58bdc4_4 e :=
  event_iff check_71629d58bdc4_4 e
example : tests check_71629d58bdc4_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《山西省私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281594985656
原文节选
第二十二条（节选）　私营企业工会应当参与调解劳动争议，
正向行为及其限定核对
-/
def check_8ebf19f43179_22 : Rule :=
  ⟨"私营企业工会", .duty, none, "参与", "调解劳动争议"⟩
theorem rule_8ebf19f43179_22 (e : Evidence) :
    review check_8ebf19f43179_22 e = .fulfilled ∨ review check_8ebf19f43179_22 e = .exercised ∨
      review check_8ebf19f43179_22 e = .prohibited ↔ occurred check_8ebf19f43179_22 e :=
  event_iff check_8ebf19f43179_22 e
example : tests check_8ebf19f43179_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f26e352468c
原文节选
第三条（节选）　开展科学技术进步工作，应当贯彻新发展理念，
正向行为及其限定核对
-/
def check_ffcac9ec235b_3 : Rule :=
  ⟨"开展科学技术进步工作，", .duty, none, "贯彻", "新发展理念"⟩
theorem rule_ffcac9ec235b_3 (e : Evidence) :
    review check_ffcac9ec235b_3 e = .fulfilled ∨ review check_ffcac9ec235b_3 e = .exercised ∨
      review check_ffcac9ec235b_3 e = .prohibited ↔ occurred check_ffcac9ec235b_3 e :=
  event_iff check_ffcac9ec235b_3 e
example : tests check_ffcac9ec235b_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第四十四条（节选）　任何组织和个人不得阻碍红十字会工作人员依法履行职责，
禁止行为与对象同案核对
-/
def check_ff18f64d3188_44 : Rule :=
  ⟨"任何组织和个人", .ban, none, "阻碍", "红十字会工作人员依法履行职责"⟩
theorem rule_ff18f64d3188_44 (e : Evidence) :
    review check_ff18f64d3188_44 e = .fulfilled ∨ review check_ff18f64d3188_44 e = .exercised ∨
      review check_ff18f64d3188_44 e = .prohibited ↔ occurred check_ff18f64d3188_44 e :=
  event_iff check_ff18f64d3188_44 e
example : tests check_ff18f64d3188_44 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文节选
第二十四条（节选）　绿色建筑应当采用节水设施、安装节水器具，
正向行为及其限定核对
-/
def check_604cbc00275b_24 : Rule :=
  ⟨"绿色建筑", .duty, none, "采用", "节水设施、安装节水器具"⟩
theorem rule_604cbc00275b_24 (e : Evidence) :
    review check_604cbc00275b_24 e = .fulfilled ∨ review check_604cbc00275b_24 e = .exercised ∨
      review check_604cbc00275b_24 e = .prohibited ↔ occurred check_604cbc00275b_24 e :=
  event_iff check_604cbc00275b_24 e
example : tests check_604cbc00275b_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文节选
第二十九条（节选）　新建国家机关办公建筑和大型公共建筑应当安装建筑能耗动态监测计量装置。
正向行为及其限定核对
-/
def check_604cbc00275b_29 : Rule :=
  ⟨"新建国家机关办公建筑和大型公共建筑", .duty, none, "安装", "建筑能耗动态监测计量装置"⟩
theorem rule_604cbc00275b_29 (e : Evidence) :
    review check_604cbc00275b_29 e = .fulfilled ∨ review check_604cbc00275b_29 e = .exercised ∨
      review check_604cbc00275b_29 e = .prohibited ↔ occurred check_604cbc00275b_29 e :=
  event_iff check_604cbc00275b_29 e
example : tests check_604cbc00275b_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文节选
第三十四条（节选）　国家机关办公建筑、国有资金投资为主的既有公共建筑应当进行绿色化改造，
正向行为及其限定核对
-/
def check_604cbc00275b_34 : Rule :=
  ⟨"国家机关办公建筑、国有资金投资为主的既有公共建筑", .duty, none, "进行", "绿色化改造"⟩
theorem rule_604cbc00275b_34 (e : Evidence) :
    review check_604cbc00275b_34 e = .fulfilled ∨ review check_604cbc00275b_34 e = .exercised ∨
      review check_604cbc00275b_34 e = .prohibited ↔ occurred check_604cbc00275b_34 e :=
  event_iff check_604cbc00275b_34 e
example : tests check_604cbc00275b_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f886cebd24f4
原文节选
第八条（节选）　任何单位和个人应当依法履行节水义务，
正向行为及其限定核对
-/
def check_5aade6f0fe33_8 : Rule :=
  ⟨"任何单位和个人", .duty, (some "依法"), "履行", "节水义务"⟩
theorem rule_5aade6f0fe33_8 (e : Evidence) :
    review check_5aade6f0fe33_8 e = .fulfilled ∨ review check_5aade6f0fe33_8 e = .exercised ∨
      review check_5aade6f0fe33_8 e = .prohibited ↔ occurred check_5aade6f0fe33_8 e :=
  event_iff check_5aade6f0fe33_8 e
example : tests check_5aade6f0fe33_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《山西省见义勇为人员保护和奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077786494b
原文节选
第六条（节选）　广播电视、新闻出版、文化等行政主管部门和大众传播媒体应当宣传见义勇为人员的先进事迹。
正向行为及其限定核对
-/
def check_bc1593e02c5e_6 : Rule :=
  ⟨"广播电视、新闻出版、文化等行政主管部门和大众传播媒体", .duty, none, "宣传", "见义勇为人员的先进事迹"⟩
theorem rule_bc1593e02c5e_6 (e : Evidence) :
    review check_bc1593e02c5e_6 e = .fulfilled ∨ review check_bc1593e02c5e_6 e = .exercised ∨
      review check_bc1593e02c5e_6 e = .prohibited ↔ occurred check_bc1593e02c5e_6 e :=
  event_iff check_bc1593e02c5e_6 e
example : tests check_bc1593e02c5e_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11
原文节选
第十三条（节选）　制造、修理计量器具的单位和个人，必须依法取得《制造计量器具许可证》或《修理计量器具许可证》。
正向行为及其限定核对
-/
def check_e2127be64680_13 : Rule :=
  ⟨"制造、修理计量器具的单位和个人，", .duty, (some "依法"), "取得", "《制造计量器具许可证》或《修理计量器具许可证》"⟩
theorem rule_e2127be64680_13 (e : Evidence) :
    review check_e2127be64680_13 e = .fulfilled ∨ review check_e2127be64680_13 e = .exercised ∨
      review check_e2127be64680_13 e = .prohibited ↔ occurred check_e2127be64680_13 e :=
  event_iff check_e2127be64680_13 e
example : tests check_e2127be64680_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文节选
第二十条（节选）　通信设施建设单位在旅游景区、自然保护区、历史文化名城名镇名村、传统风貌区、涉及不可移动文物等区域建设通信设施的，应当符合相关法律法规，
正向行为及其限定核对
-/
def check_c877cf91a0ca_20 : Rule :=
  ⟨"通信设施建设单位在旅游景区、自然保护区、历史文化名城名镇名村、传统风貌区、涉及不可移动文物等区域建设通信设施的，", .duty, none, "符合", "相关法律法规"⟩
theorem rule_c877cf91a0ca_20 (e : Evidence) :
    review check_c877cf91a0ca_20 e = .fulfilled ∨ review check_c877cf91a0ca_20 e = .exercised ∨
      review check_c877cf91a0ca_20 e = .prohibited ↔ occurred check_c877cf91a0ca_20 e :=
  event_iff check_c877cf91a0ca_20 e
example : tests check_c877cf91a0ca_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e8130a8811771
原文节选
第十条（节选）　开展非物质文化遗产调查，应当征得调查对象的同意，
正向行为及其限定核对
-/
def check_44f8e6b58630_10 : Rule :=
  ⟨"开展非物质文化遗产调查，", .duty, none, "征得", "调查对象的同意"⟩
theorem rule_44f8e6b58630_10 (e : Evidence) :
    review check_44f8e6b58630_10 e = .fulfilled ∨ review check_44f8e6b58630_10 e = .exercised ∨
      review check_44f8e6b58630_10 e = .prohibited ↔ occurred check_44f8e6b58630_10 e :=
  event_iff check_44f8e6b58630_10 e
example : tests check_44f8e6b58630_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第十条（节选）　设立风景名胜区，应当保持景区自然景观、人文景观的完整性和地域分布的连续性，
正向行为及其限定核对
-/
def check_3b799e172a21_10 : Rule :=
  ⟨"设立风景名胜区，", .duty, none, "保持", "景区自然景观、人文景观的完整性和地域分布的连续性"⟩
theorem rule_3b799e172a21_10 (e : Evidence) :
    review check_3b799e172a21_10 e = .fulfilled ∨ review check_3b799e172a21_10 e = .exercised ∨
      review check_3b799e172a21_10 e = .prohibited ↔ occurred check_3b799e172a21_10 e :=
  event_iff check_3b799e172a21_10 e
example : tests check_3b799e172a21_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第十四条（节选）　风景名胜区规划的编制，应当符合国家《风景名胜区条例》第十三条规定，
正向行为及其限定核对
-/
def check_3b799e172a21_14 : Rule :=
  ⟨"风景名胜区规划的编制，", .duty, none, "符合", "国家《风景名胜区条例》第十三条规定"⟩
theorem rule_3b799e172a21_14 (e : Evidence) :
    review check_3b799e172a21_14 e = .fulfilled ∨ review check_3b799e172a21_14 e = .exercised ∨
      review check_3b799e172a21_14 e = .prohibited ↔ occurred check_3b799e172a21_14 e :=
  event_iff check_3b799e172a21_14 e
example : tests check_3b799e172a21_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
