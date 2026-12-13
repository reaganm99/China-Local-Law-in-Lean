import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《山东省体育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288556233d3b
原文节选
第二条（节选）　凡在本省行政区域内从事体育工作、开展体育活动和体育经营活动的组织和个人均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_3c17d88d1e05_2 : Rule :=
  ⟨"凡在本省行政区域内从事体育工作、开展体育活动和体育经营活动的组织和个人均", .subject, "应遵守本条例"⟩
theorem rule_3c17d88d1e05_2 (e : Evidence) :
    review check_3c17d88d1e05_2 e = .supports ↔ e.scope check_3c17d88d1e05_2.lead = .yes ∧
      e.subject check_3c17d88d1e05_2.lead = .yes ∧ frameMatches check_3c17d88d1e05_2 e = .yes ∧ e.excepted = .no ∧
      found check_3c17d88d1e05_2 e true = true ∧ found check_3c17d88d1e05_2 e false = false :=
  support_iff check_3c17d88d1e05_2 e
example : tests check_3c17d88d1e05_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省关于执行《国务院关于职工探亲待遇的规定》实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f48ae434a7
原文节选
第十七条（节选）　实行提成工资制或计件工资制的，应按本人工资等级的标准工资额计发工资。
单字义务词与前件与履行记录
-/
def check_fab5dfd5c1aa_17 : Rule :=
  ⟨"实行提成工资制或计件工资制的，", .condition, "应按本人工资等级的标准工资额计发工资"⟩
theorem rule_fab5dfd5c1aa_17 (e : Evidence) :
    review check_fab5dfd5c1aa_17 e = .supports ↔ e.scope check_fab5dfd5c1aa_17.lead = .yes ∧
      e.subject check_fab5dfd5c1aa_17.lead = .yes ∧ frameMatches check_fab5dfd5c1aa_17 e = .yes ∧ e.excepted = .no ∧
      found check_fab5dfd5c1aa_17 e true = true ∧ found check_fab5dfd5c1aa_17 e false = false :=
  support_iff check_fab5dfd5c1aa_17 e
example : tests check_fab5dfd5c1aa_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《山东省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5b9810687
原文节选
第十三条（节选）　农业技术推广机构的技术人员和其他单位从事农业技术推广工作的技术人员，应具有中等以上专业学历，或经过专业培训考核，取得技术员(含农民技术员)以上职称。
单字义务词与主语或事项与履行记录
-/
def check_207bebde888f_13 : Rule :=
  ⟨"农业技术推广机构的技术人员和其他单位从事农业技术推广工作的技术人员，", .subject, "应具有中等以上专业学历，或经过专业培训考核，取得技术员(含农民技术员)以上职称"⟩
theorem rule_207bebde888f_13 (e : Evidence) :
    review check_207bebde888f_13 e = .supports ↔ e.scope check_207bebde888f_13.lead = .yes ∧
      e.subject check_207bebde888f_13.lead = .yes ∧ frameMatches check_207bebde888f_13 e = .yes ∧ e.excepted = .no ∧
      found check_207bebde888f_13 e true = true ∧ found check_207bebde888f_13 e false = false :=
  support_iff check_207bebde888f_13 e
example : tests check_207bebde888f_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5b9810687
原文节选
第二十七条（节选）　农业技术推广机构的基本建设项目应列入基本建设计划。
单字义务词与主语或事项与履行记录
-/
def check_207bebde888f_27 : Rule :=
  ⟨"农业技术推广机构的基本建设项目", .subject, "应列入基本建设计划"⟩
theorem rule_207bebde888f_27 (e : Evidence) :
    review check_207bebde888f_27 e = .supports ↔ e.scope check_207bebde888f_27.lead = .yes ∧
      e.subject check_207bebde888f_27.lead = .yes ∧ frameMatches check_207bebde888f_27 e = .yes ∧ e.excepted = .no ∧
      found check_207bebde888f_27 e true = true ∧ found check_207bebde888f_27 e false = false :=
  support_iff check_207bebde888f_27 e
example : tests check_207bebde888f_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423e232ce6fac
原文节选
第三条（节选）　凡在本省行政区域内从事农业机械生产、销售、使用、维修等活动的单位和个人，均须遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_cac238dd912a_3 : Rule :=
  ⟨"凡在本省行政区域内从事农业机械生产、销售、使用、维修等活动的单位和个人，均", .subject, "须遵守本条例"⟩
theorem rule_cac238dd912a_3 (e : Evidence) :
    review check_cac238dd912a_3 e = .supports ↔ e.scope check_cac238dd912a_3.lead = .yes ∧
      e.subject check_cac238dd912a_3.lead = .yes ∧ frameMatches check_cac238dd912a_3 e = .yes ∧ e.excepted = .no ∧
      found check_cac238dd912a_3 e true = true ∧ found check_cac238dd912a_3 e false = false :=
  support_iff check_cac238dd912a_3 e
example : tests check_cac238dd912a_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第二十一条（节选）　凡年满十八周岁具有选民资格的中华人民共和国公民，应按选区进行选民登记。
单字义务词与主语或事项与履行记录
-/
def check_1e09e07284c3_21 : Rule :=
  ⟨"凡年满十八周岁具有选民资格的中华人民共和国公民，", .subject, "应按选区进行选民登记"⟩
theorem rule_1e09e07284c3_21 (e : Evidence) :
    review check_1e09e07284c3_21 e = .supports ↔ e.scope check_1e09e07284c3_21.lead = .yes ∧
      e.subject check_1e09e07284c3_21.lead = .yes ∧ frameMatches check_1e09e07284c3_21 e = .yes ∧ e.excepted = .no ∧
      found check_1e09e07284c3_21 e true = true ∧ found check_1e09e07284c3_21 e false = false :=
  support_iff check_1e09e07284c3_21 e
example : tests check_1e09e07284c3_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第三十条（节选）　代表候选人按选区提名产生，提名代表候选人应在选民名单公布后进行。
单字义务词与主语或事项与履行记录
-/
def check_1e09e07284c3_30 : Rule :=
  ⟨"代表候选人按选区提名产生，提名代表候选人", .subject, "应在选民名单公布后进行"⟩
theorem rule_1e09e07284c3_30 (e : Evidence) :
    review check_1e09e07284c3_30 e = .supports ↔ e.scope check_1e09e07284c3_30.lead = .yes ∧
      e.subject check_1e09e07284c3_30.lead = .yes ∧ frameMatches check_1e09e07284c3_30 e = .yes ∧ e.excepted = .no ∧
      found check_1e09e07284c3_30 e true = true ∧ found check_1e09e07284c3_30 e false = false :=
  support_iff check_1e09e07284c3_30 e
example : tests check_1e09e07284c3_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第二十八条（节选）　经批准使用国有农、林、牧、渔、盐场的土地，而使原使用单位受到损失的，应视原使用单位的投入情况，参照征用集体所有土地的同类土地补偿费的标准给予适当补偿；
单字义务词与前件与履行记录
-/
def check_feb9c044a4c4_28 : Rule :=
  ⟨"经批准使用国有农、林、牧、渔、盐场的土地，而使原使用单位受到损失的，", .condition, "应视原使用单位的投入情况，参照征用集体所有土地的同类土地补偿费的标准给予适当补偿"⟩
theorem rule_feb9c044a4c4_28 (e : Evidence) :
    review check_feb9c044a4c4_28 e = .supports ↔ e.scope check_feb9c044a4c4_28.lead = .yes ∧
      e.subject check_feb9c044a4c4_28.lead = .yes ∧ frameMatches check_feb9c044a4c4_28 e = .yes ∧ e.excepted = .no ∧
      found check_feb9c044a4c4_28 e true = true ∧ found check_feb9c044a4c4_28 e false = false :=
  support_iff check_feb9c044a4c4_28 e
example : tests check_feb9c044a4c4_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《山东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbdb1d1aa5
原文节选
第三条（节选）　本省行政区域内的国家机关、社会团体、企业事业单位和其他有关组织（以下统称单位）以及个人从事档案活动，均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_053f8eff7652_3 : Rule :=
  ⟨"本省行政区域内的国家机关、社会团体、企业事业单位和其他有关组织（以下统称单位）以及个人从事档案活动，均", .subject, "应遵守本条例"⟩
theorem rule_053f8eff7652_3 (e : Evidence) :
    review check_053f8eff7652_3 e = .supports ↔ e.scope check_053f8eff7652_3.lead = .yes ∧
      e.subject check_053f8eff7652_3.lead = .yes ∧ frameMatches check_053f8eff7652_3 e = .yes ∧ e.excepted = .no ∧
      found check_053f8eff7652_3 e true = true ∧ found check_053f8eff7652_3 e false = false :=
  support_iff check_053f8eff7652_3 e
example : tests check_053f8eff7652_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf592ff24d07
原文节选
第十一条（节选）　各级人民政府统计机构、各业务主管部门和企业事业组织，对在统计工作中取得显著成绩或与统计违法行为作斗争表现突出的单位或个人，应给予表彰奖励。
单字义务词与主语或事项与履行记录
-/
def check_4a8782d81a4a_11 : Rule :=
  ⟨"各级人民政府统计机构、各业务主管部门和企业事业组织，对在统计工作中取得显著成绩或与统计违法行为作斗争表现突出的单位或个人，", .subject, "应给予表彰奖励"⟩
theorem rule_4a8782d81a4a_11 (e : Evidence) :
    review check_4a8782d81a4a_11 e = .supports ↔ e.scope check_4a8782d81a4a_11.lead = .yes ∧
      e.subject check_4a8782d81a4a_11.lead = .yes ∧ frameMatches check_4a8782d81a4a_11 e = .yes ∧ e.excepted = .no ∧
      found check_4a8782d81a4a_11 e true = true ∧ found check_4a8782d81a4a_11 e false = false :=
  support_iff check_4a8782d81a4a_11 e
example : tests check_4a8782d81a4a_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
