import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第三十条（节选）　因建设或者其他特殊需要临时占用城市园林绿化用地的，须经城市人民政府园林绿化行政主管部门同意，
必经手续要求
-/
def check_69c6da57150c_30 : Rule := ⟨"因建设或者其他特殊需要临时占用城市园林绿化用地的，", .duty, "城市人民政府园林绿化行政主管部门同意", .consent, ""⟩
theorem rule_69c6da57150c_30 (e : Evidence) :
    review check_69c6da57150c_30 e = .satisfied ↔ completed check_69c6da57150c_30 e :=
  completed_iff check_69c6da57150c_30 e
example : tests check_69c6da57150c_30 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第三十七条（节选）　宗教教职人员入驻或者迁离宗教活动场所，应当经宗教活动场所管理组织同意，
必经手续要求
-/
def check_41b71eea06fb_37 : Rule := ⟨"宗教教职人员入驻或者迁离宗教活动场所，", .duty, "宗教活动场所管理组织同意", .consent, ""⟩
theorem rule_41b71eea06fb_37 (e : Evidence) :
    review check_41b71eea06fb_37 e = .satisfied ↔ completed check_41b71eea06fb_37 e :=
  completed_iff check_41b71eea06fb_37 e
example : tests check_41b71eea06fb_37 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第二十五条（节选）　村民住宅建设在开工前，应向乡级人民政府提出开工申请，经审查同意后，方可开工。
事前手续条件分支
-/
def check_2ae89507143a_25 : Rule := ⟨"村民住宅建设在开工前，应向乡级人民政府提出开工申请，", .prerequisite, "审查同意", .examinationConsent, "开工"⟩
theorem rule_2ae89507143a_25 (e : Evidence) :
    review check_2ae89507143a_25 e = .satisfied ↔ completed check_2ae89507143a_25 e :=
  completed_iff check_2ae89507143a_25 e
example : tests check_2ae89507143a_25 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第三十二条（节选）　水资源实行用途管制，未经批准不得擅自改变水资源用途，
未办手续禁止分支
-/
def check_f870708159c4_32 : Rule := ⟨"水资源实行用途管制，", .prohibition, "批准", .approval, "擅自改变水资源用途"⟩
theorem rule_f870708159c4_32 (e : Evidence) :
    review check_f870708159c4_32 e = .satisfied ↔ completed check_f870708159c4_32 e :=
  completed_iff check_f870708159c4_32 e
example : tests check_f870708159c4_32 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第二十六条（节选）　凡在规划和港口区域内新建、改建、扩建港口设施或利用港区内的水域、陆域，应当经县级以上人民政府交通行政主管部门的航务管理机构同意，
必经手续要求
-/
def check_5395ba9b949f_26 : Rule := ⟨"凡在规划和港口区域内新建、改建、扩建港口设施或利用港区内的水域、陆域，", .duty, "县级以上人民政府交通行政主管部门的航务管理机构同意", .consent, ""⟩
theorem rule_5395ba9b949f_26 (e : Evidence) :
    review check_5395ba9b949f_26 e = .satisfied ↔ completed check_5395ba9b949f_26 e :=
  completed_iff check_5395ba9b949f_26 e
example : tests check_5395ba9b949f_26 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第七条（节选）　消费者因消费而向经营者提供的肖像、姓名、性别、年龄、身份证号、电话号、职业、学历、家庭情况、居住地址、身份特征、健康情况、收人、财产状况等个人信息，经营者应当予以保护，未经消费者本人或者其代理人同意不得向第三人透露。
未办手续禁止分支
-/
def check_4ba3cd5029e6_7 : Rule := ⟨"消费者因消费而向经营者提供的肖像、姓名、性别、年龄、身份证号、电话号、职业、学历、家庭情况、居住地址、身份特征、健康情况、收人、财产状况等个人信息，经营者应当予以保护，", .prohibition, "消费者本人或者其代理人同意", .consent, "向第三人透露"⟩
theorem rule_4ba3cd5029e6_7 (e : Evidence) :
    review check_4ba3cd5029e6_7 e = .satisfied ↔ completed check_4ba3cd5029e6_7 e :=
  completed_iff check_4ba3cd5029e6_7 e
example : tests check_4ba3cd5029e6_7 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db90c3e63687d
原文节选
第十条（节选）　设立烟草制品生产企业，应当经国务院烟草专卖行政主管部门批准，
必经手续要求
-/
def check_faf0861f09f6_10 : Rule := ⟨"设立烟草制品生产企业，", .duty, "国务院烟草专卖行政主管部门批准", .approval, ""⟩
theorem rule_faf0861f09f6_10 (e : Evidence) :
    review check_faf0861f09f6_10 e = .satisfied ↔ completed check_faf0861f09f6_10 e :=
  completed_iff check_faf0861f09f6_10 e
example : tests check_faf0861f09f6_10 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第九条（节选）　计量器具新产品的型式，须经省人民政府计量行政部门批准；
必经手续要求
-/
def check_1cb93e0d50bb_9 : Rule := ⟨"计量器具新产品的型式，", .duty, "省人民政府计量行政部门批准", .approval, ""⟩
theorem rule_1cb93e0d50bb_9 (e : Evidence) :
    review check_1cb93e0d50bb_9 e = .satisfied ↔ completed check_1cb93e0d50bb_9 e :=
  completed_iff check_1cb93e0d50bb_9 e
example : tests check_1cb93e0d50bb_9 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《四川省长江水源涵养保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880061339e7
原文节选
第十七条（节选）　地下水的水源地和出水口应当重点保护，开采地下水必须经有关主管部门批准，
必经手续要求
-/
def check_7a3dcbde77b3_17 : Rule := ⟨"地下水的水源地和出水口应当重点保护，开采地下水", .duty, "有关主管部门批准", .approval, ""⟩
theorem rule_7a3dcbde77b3_17 (e : Evidence) :
    review check_7a3dcbde77b3_17 e = .satisfied ↔ completed check_7a3dcbde77b3_17 e :=
  completed_iff check_7a3dcbde77b3_17 e
example : tests check_7a3dcbde77b3_17 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文节选
第十四条（节选）　确需修改的，规划的组织编制机关应当向原审批机关报告，经同意后方可修改。
事前手续条件分支
-/
def check_0ee331bcb530_14 : Rule := ⟨"确需修改的，规划的组织编制机关应当向原审批机关报告，", .prerequisite, "同意", .consent, "修改"⟩
theorem rule_0ee331bcb530_14 (e : Evidence) :
    review check_0ee331bcb530_14 e = .satisfied ↔ completed check_0ee331bcb530_14 e :=
  completed_iff check_0ee331bcb530_14 e
example : tests check_0ee331bcb530_14 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第十七条（节选）　市（州）区域烈度速报台网规划建设方案应当遵循统一规划、分级管理的原则，经省防震减灾工作主管部门同意后，方可组织实施。
事前手续条件分支
-/
def check_e6dde9287e30_17 : Rule := ⟨"市（州）区域烈度速报台网规划建设方案应当遵循统一规划、分级管理的原则，", .prerequisite, "省防震减灾工作主管部门同意", .consent, "组织实施"⟩
theorem rule_e6dde9287e30_17 (e : Evidence) :
    review check_e6dde9287e30_17 e = .satisfied ↔ completed check_e6dde9287e30_17 e :=
  completed_iff check_e6dde9287e30_17 e
example : tests check_e6dde9287e30_17 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
