import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《吉林市中小学校校园校舍管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d5c16a290a1e
原文节选
第十条（节选）　校园应实行区域化建设，合理划分教学区、活动区、绿化区、实习实训区等区域。
单字义务词与主语或事项与履行记录
-/
def check_ee55bc2ed5d7_10 : Rule :=
  ⟨"校园", .subject, "应实行区域化建设，合理划分教学区、活动区、绿化区、实习实训区等区域"⟩
theorem rule_ee55bc2ed5d7_10 (e : Evidence) :
    review check_ee55bc2ed5d7_10 e = .supports ↔ e.scope check_ee55bc2ed5d7_10.lead = .yes ∧
      e.subject check_ee55bc2ed5d7_10.lead = .yes ∧ frameMatches check_ee55bc2ed5d7_10 e = .yes ∧ e.excepted = .no ∧
      found check_ee55bc2ed5d7_10 e true = true ∧ found check_ee55bc2ed5d7_10 e false = false :=
  support_iff check_ee55bc2ed5d7_10 e
example : tests check_ee55bc2ed5d7_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第四十三条（节选）　对提供的材料来源要求保密的，特定问题调查委员会应予以保密。
单字义务词与前件与履行记录
-/
def check_f5f90def05f0_43 : Rule :=
  ⟨"对提供的材料来源要求保密的，特定问题调查委员会", .condition, "应予以保密"⟩
theorem rule_f5f90def05f0_43 (e : Evidence) :
    review check_f5f90def05f0_43 e = .supports ↔ e.scope check_f5f90def05f0_43.lead = .yes ∧
      e.subject check_f5f90def05f0_43.lead = .yes ∧ frameMatches check_f5f90def05f0_43 e = .yes ∧ e.excepted = .no ∧
      found check_f5f90def05f0_43 e true = true ∧ found check_f5f90def05f0_43 e false = false :=
  support_iff check_f5f90def05f0_43 e
example : tests check_f5f90def05f0_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第十九条（节选）　土地使用者需要改变出让合同约定的土地用途的，须提出申请并经自然资源主管部门和城市规划部门批准，依照本条例重新签订土地使用权出让合同，调整土地使用权出让金，并办理登记。
单字义务词与前件与履行记录
-/
def check_a7efacf4f037_19 : Rule :=
  ⟨"土地使用者需要改变出让合同约定的土地用途的，", .condition, "须提出申请并经自然资源主管部门和城市规划部门批准，依照本条例重新签订土地使用权出让合同，调整土地使用权出让金，并办理登记"⟩
theorem rule_a7efacf4f037_19 (e : Evidence) :
    review check_a7efacf4f037_19 e = .supports ↔ e.scope check_a7efacf4f037_19.lead = .yes ∧
      e.subject check_a7efacf4f037_19.lead = .yes ∧ frameMatches check_a7efacf4f037_19 e = .yes ∧ e.excepted = .no ∧
      found check_a7efacf4f037_19 e true = true ∧ found check_a7efacf4f037_19 e false = false :=
  support_iff check_a7efacf4f037_19 e
example : tests check_a7efacf4f037_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第二十七条（节选）　租赁国有土地，应由自然资源主管部门与土地使用者签订租赁合同，并按审批权限办理土地租赁审批手续，进行土地登记。
单字义务词与主语或事项与履行记录
-/
def check_a7efacf4f037_27 : Rule :=
  ⟨"租赁国有土地，", .subject, "应由自然资源主管部门与土地使用者签订租赁合同，并按审批权限办理土地租赁审批手续，进行土地登记"⟩
theorem rule_a7efacf4f037_27 (e : Evidence) :
    review check_a7efacf4f037_27 e = .supports ↔ e.scope check_a7efacf4f037_27.lead = .yes ∧
      e.subject check_a7efacf4f037_27.lead = .yes ∧ frameMatches check_a7efacf4f037_27 e = .yes ∧ e.excepted = .no ∧
      found check_a7efacf4f037_27 e true = true ∧ found check_a7efacf4f037_27 e false = false :=
  support_iff check_a7efacf4f037_27 e
example : tests check_a7efacf4f037_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第五十四条（节选）　对以划拨方式取得土地使用权的城镇私有住宅用地，转让、出租、抵押或者改变用途，用于经营性用地的，应按本条例规定补办土地使用权出让或者租赁手续，缴纳土地使用权出让金或者租金。
单字义务词与前件与履行记录
-/
def check_a7efacf4f037_54 : Rule :=
  ⟨"对以划拨方式取得土地使用权的城镇私有住宅用地，转让、出租、抵押或者改变用途，用于经营性用地的，", .condition, "应按本条例规定补办土地使用权出让或者租赁手续，缴纳土地使用权出让金或者租金"⟩
theorem rule_a7efacf4f037_54 (e : Evidence) :
    review check_a7efacf4f037_54 e = .supports ↔ e.scope check_a7efacf4f037_54.lead = .yes ∧
      e.subject check_a7efacf4f037_54.lead = .yes ∧ frameMatches check_a7efacf4f037_54 e = .yes ∧ e.excepted = .no ∧
      found check_a7efacf4f037_54 e true = true ∧ found check_a7efacf4f037_54 e false = false :=
  support_iff check_a7efacf4f037_54 e
example : tests check_a7efacf4f037_54 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《吉林市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666dc25674eae
原文节选
第二条（节选）　凡在本行政区域内的一切单位和个人，在进行殡葬活动中均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_2db5647f2741_2 : Rule :=
  ⟨"凡在本行政区域内的一切单位和个人，在进行殡葬活动中均", .subject, "应遵守本条例"⟩
theorem rule_2db5647f2741_2 (e : Evidence) :
    review check_2db5647f2741_2 e = .supports ↔ e.scope check_2db5647f2741_2.lead = .yes ∧
      e.subject check_2db5647f2741_2.lead = .yes ∧ frameMatches check_2db5647f2741_2 e = .yes ∧ e.excepted = .no ∧
      found check_2db5647f2741_2 e true = true ∧ found check_2db5647f2741_2 e false = false :=
  support_iff check_2db5647f2741_2 e
example : tests check_2db5647f2741_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
原文节选
第二十一条（节选）　民办学校聘任教职工须从聘任之日起为其办理社会保险等事项。
单字义务词与主语或事项与履行记录
-/
def check_a3f4c0a03ef0_21 : Rule :=
  ⟨"民办学校聘任教职工", .subject, "须从聘任之日起为其办理社会保险等事项"⟩
theorem rule_a3f4c0a03ef0_21 (e : Evidence) :
    review check_a3f4c0a03ef0_21 e = .supports ↔ e.scope check_a3f4c0a03ef0_21.lead = .yes ∧
      e.subject check_a3f4c0a03ef0_21.lead = .yes ∧ frameMatches check_a3f4c0a03ef0_21 e = .yes ∧ e.excepted = .no ∧
      found check_a3f4c0a03ef0_21 e true = true ∧ found check_a3f4c0a03ef0_21 e false = false :=
  support_iff check_a3f4c0a03ef0_21 e
example : tests check_a3f4c0a03ef0_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第十四条（节选）　交通主管部门进行航道整治，有关设计和计划应符合防洪安全要求，并事先征求河道主管部门意见。
单字义务词与主语或事项与履行记录
-/
def check_1730cf77969b_14 : Rule :=
  ⟨"交通主管部门进行航道整治，有关设计和计划", .subject, "应符合防洪安全要求，并事先征求河道主管部门意见"⟩
theorem rule_1730cf77969b_14 (e : Evidence) :
    review check_1730cf77969b_14 e = .supports ↔ e.scope check_1730cf77969b_14.lead = .yes ∧
      e.subject check_1730cf77969b_14.lead = .yes ∧ frameMatches check_1730cf77969b_14 e = .yes ∧ e.excepted = .no ∧
      found check_1730cf77969b_14 e true = true ∧ found check_1730cf77969b_14 e false = false :=
  support_iff check_1730cf77969b_14 e
example : tests check_1730cf77969b_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第二十四条（节选）　河道主管部门应定期对河道堤防进行巡查，清除鼠洞、蚁穴等隐患，及时修复片堤、滑坡等险段。
单字义务词与主语或事项与履行记录
-/
def check_1730cf77969b_24 : Rule :=
  ⟨"河道主管部门", .subject, "应定期对河道堤防进行巡查，清除鼠洞、蚁穴等隐患，及时修复片堤、滑坡等险段"⟩
theorem rule_1730cf77969b_24 (e : Evidence) :
    review check_1730cf77969b_24 e = .supports ↔ e.scope check_1730cf77969b_24.lead = .yes ∧
      e.subject check_1730cf77969b_24.lead = .yes ∧ frameMatches check_1730cf77969b_24 e = .yes ∧ e.excepted = .no ∧
      found check_1730cf77969b_24 e true = true ∧ found check_1730cf77969b_24 e false = false :=
  support_iff check_1730cf77969b_24 e
example : tests check_1730cf77969b_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第七十一条（节选）　商品房买受人应按当地上一年度建设部门核准的物业建筑安装工程每平方米造价一定比例交存物业专项维修资金。
单字义务词与主语或事项与履行记录
-/
def check_eb7a7c354e0f_71 : Rule :=
  ⟨"商品房买受人", .subject, "应按当地上一年度建设部门核准的物业建筑安装工程每平方米造价一定比例交存物业专项维修资金"⟩
theorem rule_eb7a7c354e0f_71 (e : Evidence) :
    review check_eb7a7c354e0f_71 e = .supports ↔ e.scope check_eb7a7c354e0f_71.lead = .yes ∧
      e.subject check_eb7a7c354e0f_71.lead = .yes ∧ frameMatches check_eb7a7c354e0f_71 e = .yes ∧ e.excepted = .no ∧
      found check_eb7a7c354e0f_71 e true = true ∧ found check_eb7a7c354e0f_71 e false = false :=
  support_iff check_eb7a7c354e0f_71 e
example : tests check_eb7a7c354e0f_71 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第七十九条（节选）　已划入物业管理区域内的独立使用的非住宅物业业主应按拥有房屋的建筑面积，承担相应共用设施设备的维修、更新改造费用。
单字义务词与主语或事项与履行记录
-/
def check_eb7a7c354e0f_79 : Rule :=
  ⟨"已划入物业管理区域内的独立使用的非住宅物业业主", .subject, "应按拥有房屋的建筑面积，承担相应共用设施设备的维修、更新改造费用"⟩
theorem rule_eb7a7c354e0f_79 (e : Evidence) :
    review check_eb7a7c354e0f_79 e = .supports ↔ e.scope check_eb7a7c354e0f_79.lead = .yes ∧
      e.subject check_eb7a7c354e0f_79.lead = .yes ∧ frameMatches check_eb7a7c354e0f_79 e = .yes ∧ e.excepted = .no ∧
      found check_eb7a7c354e0f_79 e true = true ∧ found check_eb7a7c354e0f_79 e false = false :=
  support_iff check_eb7a7c354e0f_79 e
example : tests check_eb7a7c354e0f_79 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b
原文节选
第十一条（节选）　农村绿化规划应以整治荒山、荒地，绿化路旁、水旁、村旁、宅旁以及低质低产林、灌丛林地改造为重点，以提高森林覆盖率和森林质量为目标，并将植树造林与当地农民兴林致富相结合。
单字义务词与主语或事项与履行记录
-/
def check_97a3e3e7b107_11 : Rule :=
  ⟨"农村绿化规划", .subject, "应以整治荒山、荒地，绿化路旁、水旁、村旁、宅旁以及低质低产林、灌丛林地改造为重点，以提高森林覆盖率和森林质量为目标，并将植树造林与当地农民兴林致富相结合"⟩
theorem rule_97a3e3e7b107_11 (e : Evidence) :
    review check_97a3e3e7b107_11 e = .supports ↔ e.scope check_97a3e3e7b107_11.lead = .yes ∧
      e.subject check_97a3e3e7b107_11.lead = .yes ∧ frameMatches check_97a3e3e7b107_11 e = .yes ∧ e.excepted = .no ∧
      found check_97a3e3e7b107_11 e true = true ∧ found check_97a3e3e7b107_11 e false = false :=
  support_iff check_97a3e3e7b107_11 e
example : tests check_97a3e3e7b107_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b
原文节选
第三十一条（节选）　市区内各机关、团体、企业、事业以及个体经营单位应按照城市绿化主管部门规定的范围，对门前责任区的树木、绿地、绿化设施进行养护管理。
单字义务词与主语或事项与履行记录
-/
def check_97a3e3e7b107_31 : Rule :=
  ⟨"市区内各机关、团体、企业、事业以及个体经营单位", .subject, "应按照城市绿化主管部门规定的范围，对门前责任区的树木、绿地、绿化设施进行养护管理"⟩
theorem rule_97a3e3e7b107_31 (e : Evidence) :
    review check_97a3e3e7b107_31 e = .supports ↔ e.scope check_97a3e3e7b107_31.lead = .yes ∧
      e.subject check_97a3e3e7b107_31.lead = .yes ∧ frameMatches check_97a3e3e7b107_31 e = .yes ∧ e.excepted = .no ∧
      found check_97a3e3e7b107_31 e true = true ∧ found check_97a3e3e7b107_31 e false = false :=
  support_iff check_97a3e3e7b107_31 e
example : tests check_97a3e3e7b107_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
