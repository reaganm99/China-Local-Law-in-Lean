import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第十七条（节选）　自贸试验区应当建立便捷通道，
同一记录办理事项核对
-/
def check_13bb0ee18277_17 : Rule :=
  ⟨"自贸试验区应当", false, .actBuild, "便捷通道"⟩
theorem rule_13bb0ee18277_17 (e : Evidence) :
    review check_13bb0ee18277_17 e = .matched ↔ backed check_13bb0ee18277_17 e :=
  matched_iff check_13bb0ee18277_17 e
example : tests check_13bb0ee18277_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第二条（节选）　本市实行九年义务教育制度，所有适龄儿童、少年必须接受义务教育。
同一记录办理事项核对
-/
def check_309203bf7c3a_2 : Rule :=
  ⟨"本市实行九年义务教育制度，所有适龄儿童、少年必须", false, .actUndergo, "义务教育"⟩
theorem rule_309203bf7c3a_2 (e : Evidence) :
    review check_309203bf7c3a_2 e = .matched ↔ backed check_309203bf7c3a_2 e :=
  matched_iff check_309203bf7c3a_2 e
example : tests check_309203bf7c3a_2 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第五十一条（节选）　教育行政部门每年应当提出义务教育经费年度计划建议，
同一记录办理事项核对
-/
def check_309203bf7c3a_51 : Rule :=
  ⟨"教育行政部门每年应当", false, .actPropose, "义务教育经费年度计划建议"⟩
theorem rule_309203bf7c3a_51 (e : Evidence) :
    review check_309203bf7c3a_51 e = .matched ↔ backed check_309203bf7c3a_51 e :=
  matched_iff check_309203bf7c3a_51 e
example : tests check_309203bf7c3a_51 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第四十四条（节选）　出席会议的常委会组成人员应当参加表决。
同一记录办理事项核对
-/
def check_e4757f3902c2_44 : Rule :=
  ⟨"出席会议的常委会组成人员应当", false, .actAttend, "表决"⟩
theorem rule_e4757f3902c2_44 (e : Evidence) :
    review check_e4757f3902c2_44 e = .matched ↔ backed check_e4757f3902c2_44 e :=
  matched_iff check_e4757f3902c2_44 e
example : tests check_e4757f3902c2_44 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284
原文节选
第四条（节选）　人民调解委员会调解民间纠纷，应当遵守自愿平等、合法合理、及时便民和不限制当事人诉讼权利的原则。
同一记录办理事项核对
-/
def check_d7c2c61d3d90_4 : Rule :=
  ⟨"人民调解委员会调解民间纠纷，应当", false, .actObserve, "自愿平等、合法合理、及时便民和不限制当事人诉讼权利的原则"⟩
theorem rule_d7c2c61d3d90_4 (e : Evidence) :
    review check_d7c2c61d3d90_4 e = .matched ↔ backed check_d7c2c61d3d90_4 e :=
  matched_iff check_d7c2c61d3d90_4 e
example : tests check_d7c2c61d3d90_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第十三条（节选）　市、区县（自治县）人民政府应当建立健全以管资本为主的国有资产监管体制，
同一记录办理事项核对
-/
def check_f5a18c8da102_13 : Rule :=
  ⟨"市、区县（自治县）人民政府应当", false, .actBuildAndImprove, "以管资本为主的国有资产监管体制"⟩
theorem rule_f5a18c8da102_13 (e : Evidence) :
    review check_f5a18c8da102_13 e = .matched ↔ backed check_f5a18c8da102_13 e :=
  matched_iff check_f5a18c8da102_13 e
example : tests check_f5a18c8da102_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第二十条（节选）　市、区县（自治县）财政预算应当安排资金，
同一记录办理事项核对
-/
def check_6021afe05ab6_20 : Rule :=
  ⟨"市、区县（自治县）财政预算应当", false, .actArrange, "资金"⟩
theorem rule_6021afe05ab6_20 (e : Evidence) :
    review check_6021afe05ab6_20 e = .matched ↔ backed check_6021afe05ab6_20 e :=
  matched_iff check_6021afe05ab6_20 e
example : tests check_6021afe05ab6_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280858f74a4d
原文节选
第四条（节选）　科技成果转化活动应当遵守国家法律、法规，
同一记录办理事项核对
-/
def check_a891e7501187_4 : Rule :=
  ⟨"科技成果转化活动应当", false, .actObserve, "国家法律、法规"⟩
theorem rule_a891e7501187_4 (e : Evidence) :
    review check_a891e7501187_4 e = .matched ↔ backed check_a891e7501187_4 e :=
  matched_iff check_a891e7501187_4 e
example : tests check_a891e7501187_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第四条（节选）　信访工作应当遵循属地管理、分级负责，
同一记录办理事项核对
-/
def check_1c2cf33144fc_4 : Rule :=
  ⟨"信访工作应当", false, .actFollow, "属地管理、分级负责"⟩
theorem rule_1c2cf33144fc_4 (e : Evidence) :
    review check_1c2cf33144fc_4 e = .matched ↔ backed check_1c2cf33144fc_4 e :=
  matched_iff check_1c2cf33144fc_4 e
example : tests check_1c2cf33144fc_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175549c5e5021f4
原文节选
第十一条（节选）　个人应当遵守本条例的规定，
同一记录办理事项核对
-/
def check_7f803890da3c_11 : Rule :=
  ⟨"个人应当", false, .actObserve, "本条例的规定"⟩
theorem rule_7f803890da3c_11 (e : Evidence) :
    review check_7f803890da3c_11 e = .matched ↔ backed check_7f803890da3c_11 e :=
  matched_iff check_7f803890da3c_11 e
example : tests check_7f803890da3c_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第二十条（节选）　编制公共汽车客运专业规划、公共汽车客运服务设施建设年度计划、公共汽车客运线路年度计划，新增和调整客运线路、站点，划设公共汽车专用车道，应当征求社会公众意见。
同一记录办理事项核对
-/
def check_e8bbcef12b25_20 : Rule :=
  ⟨"编制公共汽车客运专业规划、公共汽车客运服务设施建设年度计划、公共汽车客运线路年度计划，新增和调整客运线路、站点，划设公共汽车专用车道，应当", false, .actSeek, "社会公众意见"⟩
theorem rule_e8bbcef12b25_20 (e : Evidence) :
    review check_e8bbcef12b25_20 e = .matched ↔ backed check_e8bbcef12b25_20 e :=
  matched_iff check_e8bbcef12b25_20 e
example : tests check_e8bbcef12b25_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文节选
第二条（节选）　经营者在生产经营活动中，应当遵循自愿、平等、公平、诚信的原则，
同一记录办理事项核对
-/
def check_1e0c451093a7_2 : Rule :=
  ⟨"经营者在生产经营活动中，应当", false, .actFollow, "自愿、平等、公平、诚信的原则"⟩
theorem rule_1e0c451093a7_2 (e : Evidence) :
    review check_1e0c451093a7_2 e = .matched ↔ backed check_1e0c451093a7_2 e :=
  matched_iff check_1e0c451093a7_2 e
example : tests check_1e0c451093a7_2 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文节选
第十五条（节选）　经营者利用网络从事生产经营活动，应当遵守反不正当竞争法律法规的规定，
同一记录办理事项核对
-/
def check_1e0c451093a7_15 : Rule :=
  ⟨"经营者利用网络从事生产经营活动，应当", false, .actObserve, "反不正当竞争法律法规的规定"⟩
theorem rule_1e0c451093a7_15 (e : Evidence) :
    review check_1e0c451093a7_15 e = .matched ↔ backed check_1e0c451093a7_15 e :=
  matched_iff check_1e0c451093a7_15 e
example : tests check_1e0c451093a7_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文节选
第二十九条（节选）　经营者应当落实主体责任，
同一记录办理事项核对
-/
def check_1e0c451093a7_29 : Rule :=
  ⟨"经营者应当", false, .actImplement, "主体责任"⟩
theorem rule_1e0c451093a7_29 (e : Evidence) :
    review check_1e0c451093a7_29 e = .matched ↔ backed check_1e0c451093a7_29 e :=
  matched_iff check_1e0c451093a7_29 e
example : tests check_1e0c451093a7_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《重庆市各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962
原文节选
第十八条（节选）　人事任免工作机构在审查过程中，应当征求本级人大常委会组成人员和有关部门的意见，
同一记录办理事项核对
-/
def check_d247b3f1c772_18 : Rule :=
  ⟨"人事任免工作机构在审查过程中，应当", false, .actSeek, "本级人大常委会组成人员和有关部门的意见"⟩
theorem rule_d247b3f1c772_18 (e : Evidence) :
    review check_d247b3f1c772_18 e = .matched ↔ backed check_d247b3f1c772_18 e :=
  matched_iff check_d247b3f1c772_18 e
example : tests check_d247b3f1c772_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第三十二条（节选）　申请集体土地所有权初始登记，应当提交土地调查认可书和土地利用现状图。
同一记录办理事项核对
-/
def check_093e81c0475a_32 : Rule :=
  ⟨"申请集体土地所有权初始登记，应当", false, .actSubmit, "土地调查认可书和土地利用现状图"⟩
theorem rule_093e81c0475a_32 (e : Evidence) :
    review check_093e81c0475a_32 e = .matched ↔ backed check_093e81c0475a_32 e :=
  matched_iff check_093e81c0475a_32 e
example : tests check_093e81c0475a_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第四十四条（节选）　农村房屋所有权设定抵押的，还应当提交所在集体经济组织同意土地使用权随房屋一并抵押，
同一记录办理事项核对
-/
def check_093e81c0475a_44 : Rule :=
  ⟨"农村房屋所有权设定抵押的，还应当", false, .actSubmit, "所在集体经济组织同意土地使用权随房屋一并抵押"⟩
theorem rule_093e81c0475a_44 (e : Evidence) :
    review check_093e81c0475a_44 e = .matched ↔ backed check_093e81c0475a_44 e :=
  matched_iff check_093e81c0475a_44 e
example : tests check_093e81c0475a_44 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第六十一条（节选）　申请预购商品房预告登记，应当提交商品房预售合同及登记备案证明和当事人关于预告登记的约定。
同一记录办理事项核对
-/
def check_093e81c0475a_61 : Rule :=
  ⟨"申请预购商品房预告登记，应当", false, .actSubmit, "商品房预售合同及登记备案证明和当事人关于预告登记的约定"⟩
theorem rule_093e81c0475a_61 (e : Evidence) :
    review check_093e81c0475a_61 e = .matched ↔ backed check_093e81c0475a_61 e :=
  matched_iff check_093e81c0475a_61 e
example : tests check_093e81c0475a_61 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第六十三条（节选）　申请房屋所有权转移预告登记，应当提交房屋所有权转让合同和当事人关于预告登记的约定。
同一记录办理事项核对
-/
def check_093e81c0475a_63 : Rule :=
  ⟨"申请房屋所有权转移预告登记，应当", false, .actSubmit, "房屋所有权转让合同和当事人关于预告登记的约定"⟩
theorem rule_093e81c0475a_63 (e : Evidence) :
    review check_093e81c0475a_63 e = .matched ↔ backed check_093e81c0475a_63 e :=
  matched_iff check_093e81c0475a_63 e
example : tests check_093e81c0475a_63 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第三十四条（节选）　符合农用地转用条件的，区县（自治县）人民政府应当组织规划自然资源等部门拟订农用地转用方案，
同一记录办理事项核对
-/
def check_22e4e7aa1373_34 : Rule :=
  ⟨"符合农用地转用条件的，区县（自治县）人民政府应当", false, .actOrganize, "规划自然资源等部门拟订农用地转用方案"⟩
theorem rule_22e4e7aa1373_34 (e : Evidence) :
    review check_22e4e7aa1373_34 e = .matched ↔ backed check_22e4e7aa1373_34 e :=
  matched_iff check_22e4e7aa1373_34 e
example : tests check_22e4e7aa1373_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第十七条（节选）　法规清理报告建议修改或者废止相关法规的，应当明确起草单位、提案单位，
同一记录办理事项核对
-/
def check_6e1533977beb_17 : Rule :=
  ⟨"法规清理报告建议修改或者废止相关法规的，应当", false, .actSpecify, "起草单位、提案单位"⟩
theorem rule_6e1533977beb_17 (e : Evidence) :
    review check_6e1533977beb_17 e = .matched ↔ backed check_6e1533977beb_17 e :=
  matched_iff check_6e1533977beb_17 e
example : tests check_6e1533977beb_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第二十三条（节选）　法规案在提请市人民代表大会及其常务委员会审议前，有重大分歧意见的，市人民政府及其有关部门、市人民代表大会有关专门委员会和市人民代表大会常务委员会有关工作机构等起草单位、提案单位应当组织协调，
同一记录办理事项核对
-/
def check_6e1533977beb_23 : Rule :=
  ⟨"法规案在提请市人民代表大会及其常务委员会审议前，有重大分歧意见的，市人民政府及其有关部门、市人民代表大会有关专门委员会和市人民代表大会常务委员会有关工作机构等起草单位、提案单位应当", false, .actOrganize, "协调"⟩
theorem rule_6e1533977beb_23 (e : Evidence) :
    review check_6e1533977beb_23 e = .matched ↔ backed check_6e1533977beb_23 e :=
  matched_iff check_6e1533977beb_23 e
example : tests check_6e1533977beb_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文节选
第二十七条（节选）　市、区县（自治县）人民政府应当落实金融风险防范与处置属地责任，
同一记录办理事项核对
-/
def check_c676c9272f7e_27 : Rule :=
  ⟨"市、区县（自治县）人民政府应当", false, .actImplement, "金融风险防范与处置属地责任"⟩
theorem rule_c676c9272f7e_27 (e : Evidence) :
    review check_c676c9272f7e_27 e = .matched ↔ backed check_c676c9272f7e_27 e :=
  matched_iff check_c676c9272f7e_27 e
example : tests check_c676c9272f7e_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文节选
第十五条（节选）　申请最低生活保障，应当提交最低生活保障申请书、共同生活家庭成员的居民户口簿和居民身份证复印件、家庭收入状况证明，
同一记录办理事项核对
-/
def check_5d91112b9b8a_15 : Rule :=
  ⟨"申请最低生活保障，应当", false, .actSubmit, "最低生活保障申请书、共同生活家庭成员的居民户口簿和居民身份证复印件、家庭收入状况证明"⟩
theorem rule_5d91112b9b8a_15 (e : Evidence) :
    review check_5d91112b9b8a_15 e = .matched ↔ backed check_5d91112b9b8a_15 e :=
  matched_iff check_5d91112b9b8a_15 e
example : tests check_5d91112b9b8a_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第七十五条（节选）　对存量违法建筑，区县（自治县）人民政府应当制定整治计划，
同一记录办理事项核对
-/
def check_be7bfb6ca5d0_75 : Rule :=
  ⟨"对存量违法建筑，区县（自治县）人民政府应当", false, .actMake, "整治计划"⟩
theorem rule_be7bfb6ca5d0_75 (e : Evidence) :
    review check_be7bfb6ca5d0_75 e = .matched ↔ backed check_be7bfb6ca5d0_75 e :=
  matched_iff check_be7bfb6ca5d0_75 e
example : tests check_be7bfb6ca5d0_75 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第十八条（节选）　房地产开发企业预售商品房的，售房现场应当设立公示栏，
同一记录办理事项核对
-/
def check_5ac1555f3637_18 : Rule :=
  ⟨"房地产开发企业预售商品房的，售房现场应当", false, .actCreate, "公示栏"⟩
theorem rule_5ac1555f3637_18 (e : Evidence) :
    review check_5ac1555f3637_18 e = .matched ↔ backed check_5ac1555f3637_18 e :=
  matched_iff check_5ac1555f3637_18 e
example : tests check_5ac1555f3637_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市大综合一体化行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193999e47e526e1
原文节选
第九条（节选）　涉及行政执法事项划出或者下放的行政执法部门应当落实行业监管主体责任，
同一记录办理事项核对
-/
def check_e4b13ef22c8d_9 : Rule :=
  ⟨"涉及行政执法事项划出或者下放的行政执法部门应当", false, .actImplement, "行业监管主体责任"⟩
theorem rule_e4b13ef22c8d_9 (e : Evidence) :
    review check_e4b13ef22c8d_9 e = .matched ↔ backed check_e4b13ef22c8d_9 e :=
  matched_iff check_e4b13ef22c8d_9 e
example : tests check_e4b13ef22c8d_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第九条（节选）　代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当安排好本人的生产和工作，
同一记录办理事项核对
-/
def check_a75e051f3c19_9 : Rule :=
  ⟨"代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当", false, .actArrange, "好本人的生产和工作"⟩
theorem rule_a75e051f3c19_9 (e : Evidence) :
    review check_a75e051f3c19_9 e = .matched ↔ backed check_a75e051f3c19_9 e :=
  matched_iff check_a75e051f3c19_9 e
example : tests check_a75e051f3c19_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第五十一条（节选）　市、区县（自治县）人民代表大会常务委员会应当采取多种方式同本级人民代表大会代表保持联系，
同一记录办理事项核对
-/
def check_a75e051f3c19_51 : Rule :=
  ⟨"市、区县（自治县）人民代表大会常务委员会应当", false, .actTake, "多种方式同本级人民代表大会代表保持联系"⟩
theorem rule_a75e051f3c19_51 (e : Evidence) :
    review check_a75e051f3c19_51 e = .matched ↔ backed check_a75e051f3c19_51 e :=
  matched_iff check_a75e051f3c19_51 e
example : tests check_a75e051f3c19_51 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第二十二条（节选）　如果选民本人要求，也可以参加所在乡、民族乡、镇的人民代表大会代表的选举。
同一记录可选事项核对
-/
def check_2a1150c521ab_22 : Rule :=
  ⟨"如果选民本人要求，也可以", true, .actAttend, "所在乡、民族乡、镇的人民代表大会代表的选举"⟩
theorem rule_2a1150c521ab_22 (e : Evidence) :
    review check_2a1150c521ab_22 e = .matched ↔ backed check_2a1150c521ab_22 e :=
  matched_iff check_2a1150c521ab_22 e
example : tests check_2a1150c521ab_22 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第五十三条（节选）　代表资格审查委员会应当审查补选产生的本届人民代表大会代表和新选出的下一届本级人民代表大会代表的资格。
同一记录办理事项核对
-/
def check_2a1150c521ab_53 : Rule :=
  ⟨"代表资格审查委员会应当", false, .actExamine, "补选产生的本届人民代表大会代表和新选出的下一届本级人民代表大会代表的资格"⟩
theorem rule_2a1150c521ab_53 (e : Evidence) :
    review check_2a1150c521ab_53 e = .matched ↔ backed check_2a1150c521ab_53 e :=
  matched_iff check_2a1150c521ab_53 e
example : tests check_2a1150c521ab_53 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ba5826b5657d
原文节选
第十六条（节选）　农民专业合作社自主申请注销登记的，市场监管、税务、农业农村等部门应当提供便利服务，
同一记录办理事项核对
-/
def check_e7d876fb22de_16 : Rule :=
  ⟨"农民专业合作社自主申请注销登记的，市场监管、税务、农业农村等部门应当", false, .actSupply, "便利服务"⟩
theorem rule_e7d876fb22de_16 (e : Evidence) :
    review check_e7d876fb22de_16 e = .matched ↔ backed check_e7d876fb22de_16 e :=
  matched_iff check_e7d876fb22de_16 e
example : tests check_e7d876fb22de_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc289d224ea
原文节选
第十一条（节选）　不可移动文物的管理者或所有者、使用者，应当制定文物的保养、修缮计划以及自然灾害和突发事件的预防、处置方案，
同一记录办理事项核对
-/
def check_03ddb6e88d9a_11 : Rule :=
  ⟨"不可移动文物的管理者或所有者、使用者，应当", false, .actMake, "文物的保养、修缮计划以及自然灾害和突发事件的预防、处置方案"⟩
theorem rule_03ddb6e88d9a_11 (e : Evidence) :
    review check_03ddb6e88d9a_11 e = .matched ↔ backed check_03ddb6e88d9a_11 e :=
  matched_iff check_03ddb6e88d9a_11 e
example : tests check_03ddb6e88d9a_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc289d224ea
原文节选
第二十三条（节选）　馆藏文物应当设立专库保管，
同一记录办理事项核对
-/
def check_03ddb6e88d9a_23 : Rule :=
  ⟨"馆藏文物应当", false, .actCreate, "专库保管"⟩
theorem rule_03ddb6e88d9a_23 (e : Evidence) :
    review check_03ddb6e88d9a_23 e = .matched ↔ backed check_03ddb6e88d9a_23 e :=
  matched_iff check_03ddb6e88d9a_23 e
example : tests check_03ddb6e88d9a_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc289d224ea
原文节选
第二十六条（节选）　拍摄单位和举办者应当采取文物保护措施，
同一记录办理事项核对
-/
def check_03ddb6e88d9a_26 : Rule :=
  ⟨"拍摄单位和举办者应当", false, .actTake, "文物保护措施"⟩
theorem rule_03ddb6e88d9a_26 (e : Evidence) :
    review check_03ddb6e88d9a_26 e = .matched ↔ backed check_03ddb6e88d9a_26 e :=
  matched_iff check_03ddb6e88d9a_26 e
example : tests check_03ddb6e88d9a_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文节选
第十八条（节选）　区县（自治县）人民政府和乡、民族乡、镇人民政府对村民委员会协助政府开展工作应当提供必要的条件；
同一记录办理事项核对
-/
def check_ec5f7c1f0bbc_18 : Rule :=
  ⟨"区县（自治县）人民政府和乡、民族乡、镇人民政府对村民委员会协助政府开展工作应当", false, .actSupply, "必要的条件"⟩
theorem rule_ec5f7c1f0bbc_18 (e : Evidence) :
    review check_ec5f7c1f0bbc_18 e = .matched ↔ backed check_ec5f7c1f0bbc_18 e :=
  matched_iff check_ec5f7c1f0bbc_18 e
example : tests check_ec5f7c1f0bbc_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第二十三条（节选）　依法应当编制水土保持方案的生产建设项目，
同一记录办理事项核对
-/
def check_8216a44c56b8_23 : Rule :=
  ⟨"依法应当", false, .actPrepare, "水土保持方案的生产建设项目"⟩
theorem rule_8216a44c56b8_23 (e : Evidence) :
    review check_8216a44c56b8_23 e = .matched ↔ backed check_8216a44c56b8_23 e :=
  matched_iff check_8216a44c56b8_23 e
example : tests check_8216a44c56b8_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第十一条（节选）　接收移民的单位应当办理移民职工的失业保险和养老保险。
同一记录办理事项核对
-/
def check_540e00300e52_11 : Rule :=
  ⟨"接收移民的单位应当", false, .actProcess, "移民职工的失业保险和养老保险"⟩
theorem rule_540e00300e52_11 (e : Evidence) :
    review check_540e00300e52_11 e = .matched ↔ backed check_540e00300e52_11 e :=
  matched_iff check_540e00300e52_11 e
example : tests check_540e00300e52_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第十四条（节选）　父母或者其他监护人应当配合有关国家机关、社会组织和村（居）民委员会依法开展的家庭教育指导活动。
同一记录办理事项核对
-/
def check_c88e19429304_14 : Rule :=
  ⟨"父母或者其他监护人应当", false, .actAssist, "有关国家机关、社会组织和村（居）民委员会依法开展的家庭教育指导活动"⟩
theorem rule_c88e19429304_14 (e : Evidence) :
    review check_c88e19429304_14 e = .matched ↔ backed check_c88e19429304_14 e :=
  matched_iff check_c88e19429304_14 e
example : tests check_c88e19429304_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第十六条（节选）　养父母、与继子女形成抚养教育关系的继父母，应当履行对未成年养子女、继子女的家庭教育义务。
同一记录办理事项核对
-/
def check_c88e19429304_16 : Rule :=
  ⟨"养父母、与继子女形成抚养教育关系的继父母，应当", false, .actFulfill, "对未成年养子女、继子女的家庭教育义务"⟩
theorem rule_c88e19429304_16 (e : Evidence) :
    review check_c88e19429304_16 e = .matched ↔ backed check_c88e19429304_16 e :=
  matched_iff check_c88e19429304_16 e
example : tests check_c88e19429304_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第二十九条（节选）　为妇女、儿童提供公共服务的机构和组织，应当开展公益性家庭教育指导。
同一记录办理事项核对
-/
def check_c88e19429304_29 : Rule :=
  ⟨"为妇女、儿童提供公共服务的机构和组织，应当", false, .actCarryOut, "公益性家庭教育指导"⟩
theorem rule_c88e19429304_29 (e : Evidence) :
    review check_c88e19429304_29 e = .matched ↔ backed check_c88e19429304_29 e :=
  matched_iff check_c88e19429304_29 e
example : tests check_c88e19429304_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019172dc98ce541b
原文节选
第十三条（节选）　市、区县（自治县）人力社保部门应当完善川剧从业人员职称评审制度，
同一记录办理事项核对
-/
def check_4efb20da22f9_13 : Rule :=
  ⟨"市、区县（自治县）人力社保部门应当", false, .actImprove, "川剧从业人员职称评审制度"⟩
theorem rule_4efb20da22f9_13 (e : Evidence) :
    review check_4efb20da22f9_13 e = .matched ↔ backed check_4efb20da22f9_13 e :=
  matched_iff check_4efb20da22f9_13 e
example : tests check_4efb20da22f9_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第五条（节选）　市政设施的规划、建设和管理，应当建立健全信息公开和公众参与制度，
同一记录办理事项核对
-/
def check_c13323a40263_5 : Rule :=
  ⟨"市政设施的规划、建设和管理，应当", false, .actBuildAndImprove, "信息公开和公众参与制度"⟩
theorem rule_c13323a40263_5 (e : Evidence) :
    review check_c13323a40263_5 e = .matched ↔ backed check_c13323a40263_5 e :=
  matched_iff check_c13323a40263_5 e
example : tests check_c13323a40263_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第十二条（节选）　企业事业单位应当履行社会责任，
同一记录办理事项核对
-/
def check_0efdf1de99bd_12 : Rule :=
  ⟨"企业事业单位应当", false, .actFulfill, "社会责任"⟩
theorem rule_0efdf1de99bd_12 (e : Evidence) :
    review check_0efdf1de99bd_12 e = .matched ↔ backed check_0efdf1de99bd_12 e :=
  matched_iff check_0efdf1de99bd_12 e
example : tests check_0efdf1de99bd_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第十二条（节选）　建筑企业的技术管理人员、技术工人应当接受专业培训，
同一记录办理事项核对
-/
def check_9502480e74c6_12 : Rule :=
  ⟨"建筑企业的技术管理人员、技术工人应当", false, .actUndergo, "专业培训"⟩
theorem rule_9502480e74c6_12 (e : Evidence) :
    review check_9502480e74c6_12 e = .matched ↔ backed check_9502480e74c6_12 e :=
  matched_iff check_9502480e74c6_12 e
example : tests check_9502480e74c6_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第三十九条（节选）　新建、扩建、改建及大型维修的建筑工程，必须接受住房城乡建设主管部门及其委托的建设工程质量监督机构的质量监督管理。
同一记录办理事项核对
-/
def check_9502480e74c6_39 : Rule :=
  ⟨"新建、扩建、改建及大型维修的建筑工程，必须", false, .actUndergo, "住房城乡建设主管部门及其委托的建设工程质量监督机构的质量监督管理"⟩
theorem rule_9502480e74c6_39 (e : Evidence) :
    review check_9502480e74c6_39 e = .matched ↔ backed check_9502480e74c6_39 e :=
  matched_iff check_9502480e74c6_39 e
example : tests check_9502480e74c6_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第十二条（节选）　市、区县（自治县）人民政府应当建立健全开发区管理体制，
同一记录办理事项核对
-/
def check_319d75fe0530_12 : Rule :=
  ⟨"市、区县（自治县）人民政府应当", false, .actBuildAndImprove, "开发区管理体制"⟩
theorem rule_319d75fe0530_12 (e : Evidence) :
    review check_319d75fe0530_12 e = .matched ↔ backed check_319d75fe0530_12 e :=
  matched_iff check_319d75fe0530_12 e
example : tests check_319d75fe0530_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文节选
第四条（节选）　志愿服务应当遵循自愿、无偿、平等、诚信和合法的原则。
同一记录办理事项核对
-/
def check_b0e86174e2ee_4 : Rule :=
  ⟨"志愿服务应当", false, .actFollow, "自愿、无偿、平等、诚信和合法的原则"⟩
theorem rule_b0e86174e2ee_4 (e : Evidence) :
    review check_b0e86174e2ee_4 e = .matched ↔ backed check_b0e86174e2ee_4 e :=
  matched_iff check_b0e86174e2ee_4 e
example : tests check_b0e86174e2ee_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42
原文节选
第四条（节选）　从事技术贸易活动应当遵守国家法律、法规和有关政策，
同一记录办理事项核对
-/
def check_a3e27370ee86_4 : Rule :=
  ⟨"从事技术贸易活动应当", false, .actObserve, "国家法律、法规和有关政策"⟩
theorem rule_a3e27370ee86_4 (e : Evidence) :
    review check_a3e27370ee86_4 e = .matched ↔ backed check_a3e27370ee86_4 e :=
  matched_iff check_a3e27370ee86_4 e
example : tests check_a3e27370ee86_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42
原文节选
第十条（节选）　从事技术贸易应当遵循自愿平等、互利有偿、诚实信用、协商一致的原则。
同一记录办理事项核对
-/
def check_a3e27370ee86_10 : Rule :=
  ⟨"从事技术贸易应当", false, .actFollow, "自愿平等、互利有偿、诚实信用、协商一致的原则"⟩
theorem rule_a3e27370ee86_10 (e : Evidence) :
    review check_a3e27370ee86_10 e = .matched ↔ backed check_a3e27370ee86_10 e :=
  matched_iff check_a3e27370ee86_10 e
example : tests check_a3e27370ee86_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128762272340a
原文节选
第二十九条（节选）　清真饮食服务企业和食品生产、加工、经营企业，必须配备有清真饮食习惯的少数民族职工和管理人员。
同一记录办理事项核对
-/
def check_e64bb3ae9cd4_29 : Rule :=
  ⟨"清真饮食服务企业和食品生产、加工、经营企业，必须", false, .actEquip, "有清真饮食习惯的少数民族职工和管理人员"⟩
theorem rule_e64bb3ae9cd4_29 (e : Evidence) :
    review check_e64bb3ae9cd4_29 e = .matched ↔ backed check_e64bb3ae9cd4_29 e :=
  matched_iff check_e64bb3ae9cd4_29 e
example : tests check_e64bb3ae9cd4_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第三条（节选）　数字经济发展应当遵循创新引领、融合发展，
同一记录办理事项核对
-/
def check_99ba332f51f2_3 : Rule :=
  ⟨"数字经济发展应当", false, .actFollow, "创新引领、融合发展"⟩
theorem rule_99ba332f51f2_3 (e : Evidence) :
    review check_99ba332f51f2_3 e = .matched ↔ backed check_99ba332f51f2_3 e :=
  matched_iff check_99ba332f51f2_3 e
example : tests check_99ba332f51f2_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第五十一条（节选）　平台企业应当建立健全管理制度规则，
同一记录办理事项核对
-/
def check_99ba332f51f2_51 : Rule :=
  ⟨"平台企业应当", false, .actBuildAndImprove, "管理制度规则"⟩
theorem rule_99ba332f51f2_51 (e : Evidence) :
    review check_99ba332f51f2_51 e = .matched ↔ backed check_99ba332f51f2_51 e :=
  matched_iff check_99ba332f51f2_51 e
example : tests check_99ba332f51f2_51 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第三十条（节选）　开展数据交易的个人、组织应当遵守法律、法规和商业道德，
同一记录办理事项核对
-/
def check_6bd4072b5580_30 : Rule :=
  ⟨"开展数据交易的个人、组织应当", false, .actObserve, "法律、法规和商业道德"⟩
theorem rule_6bd4072b5580_30 (e : Evidence) :
    review check_6bd4072b5580_30 e = .matched ↔ backed check_6bd4072b5580_30 e :=
  matched_iff check_6bd4072b5580_30 e
example : tests check_6bd4072b5580_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第三十二条（节选）　智能网联汽车相关企业实施软件技术升级的，应当落实汽车生产企业生产一致性和质量安全主体责任，
同一记录办理事项核对
-/
def check_9b47cd5a9146_32 : Rule :=
  ⟨"智能网联汽车相关企业实施软件技术升级的，应当", false, .actImplement, "汽车生产企业生产一致性和质量安全主体责任"⟩
theorem rule_9b47cd5a9146_32 (e : Evidence) :
    review check_9b47cd5a9146_32 e = .matched ↔ backed check_9b47cd5a9146_32 e :=
  matched_iff check_9b47cd5a9146_32 e
example : tests check_9b47cd5a9146_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文节选
第二十七条（节选）　也可以采取分次投票先选主任，
同一记录可选事项核对
-/
def check_8932e57a0540_27 : Rule :=
  ⟨"也可以", true, .actTake, "分次投票先选主任"⟩
theorem rule_8932e57a0540_27 (e : Evidence) :
    review check_8932e57a0540_27 e = .matched ↔ backed check_8932e57a0540_27 e :=
  matched_iff check_8932e57a0540_27 e
example : tests check_8932e57a0540_27 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第五条（节选）　市、区县（自治县）人民政府应当制定本行政区域村镇供水发展目标，
同一记录办理事项核对
-/
def check_c4c5ea623b58_5 : Rule :=
  ⟨"市、区县（自治县）人民政府应当", false, .actMake, "本行政区域村镇供水发展目标"⟩
theorem rule_c4c5ea623b58_5 (e : Evidence) :
    review check_c4c5ea623b58_5 e = .matched ↔ backed check_c4c5ea623b58_5 e :=
  matched_iff check_c4c5ea623b58_5 e
example : tests check_c4c5ea623b58_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第二十条（节选）　限额以下村镇建设工程的建筑活动，区县（自治县）城乡建设主管部门和乡（镇）人民政府应当提供指导和技术服务。
同一记录办理事项核对
-/
def check_1130839cb8ba_20 : Rule :=
  ⟨"限额以下村镇建设工程的建筑活动，区县（自治县）城乡建设主管部门和乡（镇）人民政府应当", false, .actSupply, "指导和技术服务"⟩
theorem rule_1130839cb8ba_20 (e : Evidence) :
    review check_1130839cb8ba_20 e = .matched ↔ backed check_1130839cb8ba_20 e :=
  matched_iff check_1130839cb8ba_20 e
example : tests check_1130839cb8ba_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第四十三条（节选）　名镇名村内具有保护价值的自然山水、建（构）筑物及古树名木等，所在区县（自治县）人民政府，应当设置明显的保护标志。
同一记录办理事项核对
-/
def check_1130839cb8ba_43 : Rule :=
  ⟨"名镇名村内具有保护价值的自然山水、建（构）筑物及古树名木等，所在区县（自治县）人民政府，应当", false, .actSetUp, "明显的保护标志"⟩
theorem rule_1130839cb8ba_43 (e : Evidence) :
    review check_1130839cb8ba_43 e = .matched ↔ backed check_1130839cb8ba_43 e :=
  matched_iff check_1130839cb8ba_43 e
example : tests check_1130839cb8ba_43 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第五条（节选）　机关、团体、企业事业单位和其他组织应当履行档案工作主体责任，
同一记录办理事项核对
-/
def check_c2fc4ef72123_5 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织应当", false, .actFulfill, "档案工作主体责任"⟩
theorem rule_c2fc4ef72123_5 (e : Evidence) :
    review check_c2fc4ef72123_5 e = .matched ↔ backed check_c2fc4ef72123_5 e :=
  matched_iff check_c2fc4ef72123_5 e
example : tests check_c2fc4ef72123_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文节选
第三十四条（节选）　对无行为能力人和限制行为能力人负有监护责任的单位或个人，应当履行监护职责，
同一记录办理事项核对
-/
def check_d4537728a74d_34 : Rule :=
  ⟨"对无行为能力人和限制行为能力人负有监护责任的单位或个人，应当", false, .actFulfill, "监护职责"⟩
theorem rule_d4537728a74d_34 (e : Evidence) :
    review check_d4537728a74d_34 e = .matched ↔ backed check_d4537728a74d_34 e :=
  matched_iff check_d4537728a74d_34 e
example : tests check_d4537728a74d_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第十条（节选）　市、区县（自治县）人民政府应当组织统计、发展改革、经济信息、科技、人力社保、商务、市场监管等部门，
同一记录办理事项核对
-/
def check_b9136bcbbbc2_10 : Rule :=
  ⟨"市、区县（自治县）人民政府应当", false, .actOrganize, "统计、发展改革、经济信息、科技、人力社保、商务、市场监管等部门"⟩
theorem rule_b9136bcbbbc2_10 (e : Evidence) :
    review check_b9136bcbbbc2_10 e = .matched ↔ backed check_b9136bcbbbc2_10 e :=
  matched_iff check_b9136bcbbbc2_10 e
example : tests check_b9136bcbbbc2_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第三十条（节选）　市、区县（自治县）人民政府及其有关部门应当健全以技术研发需求和问题为导向的科技计划项目形成机制，
同一记录办理事项核对
-/
def check_b9136bcbbbc2_30 : Rule :=
  ⟨"市、区县（自治县）人民政府及其有关部门应当", false, .actStrengthen, "以技术研发需求和问题为导向的科技计划项目形成机制"⟩
theorem rule_b9136bcbbbc2_30 (e : Evidence) :
    review check_b9136bcbbbc2_30 e = .matched ↔ backed check_b9136bcbbbc2_30 e :=
  matched_iff check_b9136bcbbbc2_30 e
example : tests check_b9136bcbbbc2_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb76ff3b109a
原文节选
第三条（节选）　本市其它有关部门所属气象台站的气象工作，应当接受市气象主管部门的指导、监督和行业管理。
同一记录办理事项核对
-/
def check_bedca01ab4e9_3 : Rule :=
  ⟨"本市其它有关部门所属气象台站的气象工作，应当", false, .actUndergo, "市气象主管部门的指导、监督和行业管理"⟩
theorem rule_bedca01ab4e9_3 (e : Evidence) :
    review check_bedca01ab4e9_3 e = .matched ↔ backed check_bedca01ab4e9_3 e :=
  matched_iff check_bedca01ab4e9_3 e
example : tests check_bedca01ab4e9_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bf199428d
原文节选
第十三条（节选）　无线电管理部门应当安排气象无线电专用频道和信道，
同一记录办理事项核对
-/
def check_655ed2704514_13 : Rule :=
  ⟨"无线电管理部门应当", false, .actArrange, "气象无线电专用频道和信道"⟩
theorem rule_655ed2704514_13 (e : Evidence) :
    review check_655ed2704514_13 e = .matched ↔ backed check_655ed2704514_13 e :=
  matched_iff check_655ed2704514_13 e
example : tests check_655ed2704514_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第二十五条（节选）　水电站、水库管理单位或者其他调水作业单位应当建立水情信息传递制度和通报制度，
同一记录办理事项核对
-/
def check_9ab1719119f5_25 : Rule :=
  ⟨"水电站、水库管理单位或者其他调水作业单位应当", false, .actBuild, "水情信息传递制度和通报制度"⟩
theorem rule_9ab1719119f5_25 (e : Evidence) :
    review check_9ab1719119f5_25 e = .matched ↔ backed check_9ab1719119f5_25 e :=
  matched_iff check_9ab1719119f5_25 e
example : tests check_9ab1719119f5_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文节选
第十条（节选）　水文监测应当采取水量与水质同步，
同一记录办理事项核对
-/
def check_0a720ed8e961_10 : Rule :=
  ⟨"水文监测应当", false, .actTake, "水量与水质同步"⟩
theorem rule_0a720ed8e961_10 (e : Evidence) :
    review check_0a720ed8e961_10 e = .matched ↔ backed check_0a720ed8e961_10 e :=
  matched_iff check_0a720ed8e961_10 e
example : tests check_0a720ed8e961_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市河长制条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017674285dae7a57
原文节选
第十二条（节选）　下级总河长应当落实上级总河长决策事项。
同一记录办理事项核对
-/
def check_f39c581669da_12 : Rule :=
  ⟨"下级总河长应当", false, .actImplement, "上级总河长决策事项"⟩
theorem rule_f39c581669da_12 (e : Evidence) :
    review check_f39c581669da_12 e = .matched ↔ backed check_f39c581669da_12 e :=
  matched_iff check_f39c581669da_12 e
example : tests check_f39c581669da_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《重庆市河长制条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017674285dae7a57
原文节选
第二十五条（节选）　市河长办公室应当建立河长制专家库，
同一记录办理事项核对
-/
def check_f39c581669da_25 : Rule :=
  ⟨"市河长办公室应当", false, .actBuild, "河长制专家库"⟩
theorem rule_f39c581669da_25 (e : Evidence) :
    review check_f39c581669da_25 e = .matched ↔ backed check_f39c581669da_25 e :=
  matched_iff check_f39c581669da_25 e
example : tests check_f39c581669da_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第三条（节选）　经营者与消费者进行交易，应当遵循自愿、平等、公平、诚实信用的原则。
同一记录办理事项核对
-/
def check_04601ef9c3f2_3 : Rule :=
  ⟨"经营者与消费者进行交易，应当", false, .actFollow, "自愿、平等、公平、诚实信用的原则"⟩
theorem rule_04601ef9c3f2_3 (e : Evidence) :
    review check_04601ef9c3f2_3 e = .matched ↔ backed check_04601ef9c3f2_3 e :=
  matched_iff check_04601ef9c3f2_3 e
example : tests check_04601ef9c3f2_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第三十三条（节选）　或者提出意见转有关行政管理部门和单位处理，必要时可以公布投诉情况和处理结果。
同一记录可选事项核对
-/
def check_04601ef9c3f2_33 : Rule :=
  ⟨"或者提出意见转有关行政管理部门和单位处理，必要时可以", true, .actPublish, "投诉情况和处理结果"⟩
theorem rule_04601ef9c3f2_33 (e : Evidence) :
    review check_04601ef9c3f2_33 e = .matched ↔ backed check_04601ef9c3f2_33 e :=
  matched_iff check_04601ef9c3f2_33 e
example : tests check_04601ef9c3f2_33 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .matched, .unused] := by rfl

/- 《重庆市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处爱卫会应当配备专（兼）职工作人员，
同一记录办理事项核对
-/
def check_bd80839530a4_7 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处爱卫会应当", false, .actEquip, "专（兼）职工作人员"⟩
theorem rule_bd80839530a4_7 (e : Evidence) :
    review check_bd80839530a4_7 e = .matched ↔ backed check_bd80839530a4_7 e :=
  matched_iff check_bd80839530a4_7 e
example : tests check_bd80839530a4_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8
原文节选
第二十一条（节选）　禁止吸烟公共场所的所在单位应当建立健全禁止吸烟的管理制度，
同一记录办理事项核对
-/
def check_bd80839530a4_21 : Rule :=
  ⟨"禁止吸烟公共场所的所在单位应当", false, .actBuildAndImprove, "禁止吸烟的管理制度"⟩
theorem rule_bd80839530a4_21 (e : Evidence) :
    review check_bd80839530a4_21 e = .matched ↔ backed check_bd80839530a4_21 e :=
  matched_iff check_bd80839530a4_21 e
example : tests check_bd80839530a4_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市电动自行车充换电设施安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960fa3e55e3807
原文节选
第四条（节选）　电动自行车充换电设施建设运营主体应当落实安全生产责任，
同一记录办理事项核对
-/
def check_f728c9b64678_4 : Rule :=
  ⟨"电动自行车充换电设施建设运营主体应当", false, .actImplement, "安全生产责任"⟩
theorem rule_f728c9b64678_4 (e : Evidence) :
    review check_f728c9b64678_4 e = .matched ↔ backed check_f728c9b64678_4 e :=
  matched_iff check_f728c9b64678_4 e
example : tests check_f728c9b64678_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第五十六条（节选）　财政性科学技术资金使用情况应当接受公众监督和审计监督。
同一记录办理事项核对
-/
def check_5d8cb914bc4c_56 : Rule :=
  ⟨"财政性科学技术资金使用情况应当", false, .actUndergo, "公众监督和审计监督"⟩
theorem rule_5d8cb914bc4c_56 (e : Evidence) :
    review check_5d8cb914bc4c_56 e = .matched ↔ backed check_5d8cb914bc4c_56 e :=
  matched_iff check_5d8cb914bc4c_56 e
example : tests check_5d8cb914bc4c_56 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第四条（节选）　老年人应当遵守法律、法规和社会公德，
同一记录办理事项核对
-/
def check_829fc067c267_4 : Rule :=
  ⟨"老年人应当", false, .actObserve, "法律、法规和社会公德"⟩
theorem rule_829fc067c267_4 (e : Evidence) :
    review check_829fc067c267_4 e = .matched ↔ backed check_829fc067c267_4 e :=
  matched_iff check_829fc067c267_4 e
example : tests check_829fc067c267_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第十五条（节选）　赡养人应当履行对老年人的经济供养义务。
同一记录办理事项核对
-/
def check_829fc067c267_15 : Rule :=
  ⟨"赡养人应当", false, .actFulfill, "对老年人的经济供养义务"⟩
theorem rule_829fc067c267_15 (e : Evidence) :
    review check_829fc067c267_15 e = .matched ↔ backed check_829fc067c267_15 e :=
  matched_iff check_829fc067c267_15 e
example : tests check_829fc067c267_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第五十二条（节选）　公共交通工具应当设置不低于总座位席数百分之十的专座供老幼病残孕优先使用。
同一记录办理事项核对
-/
def check_829fc067c267_52 : Rule :=
  ⟨"公共交通工具应当", false, .actSetUp, "不低于总座位席数百分之十的专座供老幼病残孕优先使用"⟩
theorem rule_829fc067c267_52 (e : Evidence) :
    review check_829fc067c267_52 e = .matched ↔ backed check_829fc067c267_52 e :=
  matched_iff check_829fc067c267_52 e
example : tests check_829fc067c267_52 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第五十四条（节选）　财政部门应当安排适当资金用于开展老年人文体娱乐休闲活动。
同一记录办理事项核对
-/
def check_829fc067c267_54 : Rule :=
  ⟨"财政部门应当", false, .actArrange, "适当资金用于开展老年人文体娱乐休闲活动"⟩
theorem rule_829fc067c267_54 (e : Evidence) :
    review check_829fc067c267_54 e = .matched ↔ backed check_829fc067c267_54 e :=
  matched_iff check_829fc067c267_54 e
example : tests check_829fc067c267_54 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文节选
第三条（节选）　职工应当遵守国家法律和社会公德，
同一记录办理事项核对
-/
def check_a8a6f7291199_3 : Rule :=
  ⟨"职工应当", false, .actObserve, "国家法律和社会公德"⟩
theorem rule_a8a6f7291199_3 (e : Evidence) :
    review check_a8a6f7291199_3 e = .matched ↔ backed check_a8a6f7291199_3 e :=
  matched_iff check_a8a6f7291199_3 e
example : tests check_a8a6f7291199_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
原文节选
第八条（节选）　本市可以划定特定水域为绿色航运示范区，
同一记录可选事项核对
-/
def check_f2ca92bce3e8_8 : Rule :=
  ⟨"本市可以", true, .actDemarcate, "特定水域为绿色航运示范区"⟩
theorem rule_f2ca92bce3e8_8 (e : Evidence) :
    review check_f2ca92bce3e8_8 e = .matched ↔ backed check_f2ca92bce3e8_8 e :=
  matched_iff check_f2ca92bce3e8_8 e
example : tests check_f2ca92bce3e8_8 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《重庆市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b527f1aa8
原文节选
第十二条（节选）　行政执法人员在行政执法工作中应当遵守有关法律、法规，
同一记录办理事项核对
-/
def check_a1cf67ed8b99_12 : Rule :=
  ⟨"行政执法人员在行政执法工作中应当", false, .actObserve, "有关法律、法规"⟩
theorem rule_a1cf67ed8b99_12 (e : Evidence) :
    review check_a1cf67ed8b99_12 e = .matched ↔ backed check_a1cf67ed8b99_12 e :=
  matched_iff check_a1cf67ed8b99_12 e
example : tests check_a1cf67ed8b99_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第二十七条（节选）　商场及商品交易市场，应当设置无偿使用的合格的公平秤、公平尺等计量器具。
同一记录办理事项核对
-/
def check_450c84cac489_27 : Rule :=
  ⟨"商场及商品交易市场，应当", false, .actSetUp, "无偿使用的合格的公平秤、公平尺等计量器具"⟩
theorem rule_450c84cac489_27 (e : Evidence) :
    review check_450c84cac489_27 e = .matched ↔ backed check_450c84cac489_27 e :=
  matched_iff check_450c84cac489_27 e
example : tests check_450c84cac489_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第六十六条（节选）　被监督检查的单位和个人应当接受依法实施的监督检查，
同一记录办理事项核对
-/
def check_054a00526d21_66 : Rule :=
  ⟨"被监督检查的单位和个人应当", false, .actUndergo, "依法实施的监督检查"⟩
theorem rule_054a00526d21_66 (e : Evidence) :
    review check_054a00526d21_66 e = .matched ↔ backed check_054a00526d21_66 e :=
  matched_iff check_054a00526d21_66 e
example : tests check_054a00526d21_66 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第四十条（节选）　遗体接受单位、人体器官获取组织应当建立专门档案，
同一记录办理事项核对
-/
def check_68808a260b78_40 : Rule :=
  ⟨"遗体接受单位、人体器官获取组织应当", false, .actBuild, "专门档案"⟩
theorem rule_68808a260b78_40 (e : Evidence) :
    review check_68808a260b78_40 e = .matched ↔ backed check_68808a260b78_40 e :=
  matched_iff check_68808a260b78_40 e
example : tests check_68808a260b78_40 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第十七条（节选）　机关、企业事业单位应当设置收发（传达）室等接收邮件的场所；
同一记录办理事项核对
-/
def check_579a902cfc87_17 : Rule :=
  ⟨"机关、企业事业单位应当", false, .actSetUp, "收发（传达）室等接收邮件的场所"⟩
theorem rule_579a902cfc87_17 (e : Evidence) :
    review check_579a902cfc87_17 e = .matched ↔ backed check_579a902cfc87_17 e :=
  matched_iff check_579a902cfc87_17 e
example : tests check_579a902cfc87_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
原文节选
第七条（节选）　长江防护林体系建设应当制定规划。
同一记录办理事项核对
-/
def check_57f5748c07d4_7 : Rule :=
  ⟨"长江防护林体系建设应当", false, .actMake, "规划"⟩
theorem rule_57f5748c07d4_7 (e : Evidence) :
    review check_57f5748c07d4_7 e = .matched ↔ backed check_57f5748c07d4_7 e :=
  matched_iff check_57f5748c07d4_7 e
example : tests check_57f5748c07d4_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《重庆市长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
原文节选
第三十四条（节选）　特种用途林应适时进行促进林木生长的抚育伐、卫生伐、更新伐，可以采取以充分发挥林木特定用途为目的的修枝、整形等措施，
同一记录可选事项核对
-/
def check_57f5748c07d4_34 : Rule :=
  ⟨"特种用途林应适时进行促进林木生长的抚育伐、卫生伐、更新伐，可以", true, .actTake, "以充分发挥林木特定用途为目的的修枝、整形等措施"⟩
theorem rule_57f5748c07d4_34 (e : Evidence) :
    review check_57f5748c07d4_34 e = .matched ↔ backed check_57f5748c07d4_34 e :=
  matched_iff check_57f5748c07d4_34 e
example : tests check_57f5748c07d4_34 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文节选
第三十一条（节选）　开发利用非物质文化遗产代表性项目，应当处理好保护传承和开发利用的关系，
同一记录办理事项核对
-/
def check_004e049e1fa0_31 : Rule :=
  ⟨"开发利用非物质文化遗产代表性项目，应当", false, .actHandle, "好保护传承和开发利用的关系"⟩
theorem rule_004e049e1fa0_31 (e : Evidence) :
    review check_004e049e1fa0_31 e = .matched ↔ backed check_004e049e1fa0_31 e :=
  matched_iff check_004e049e1fa0_31 e
example : tests check_004e049e1fa0_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
