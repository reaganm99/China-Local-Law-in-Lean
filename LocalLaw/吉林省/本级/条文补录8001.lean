import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《吉林向海国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685012e3ba0cba
原文节选
第十五条（节选）　法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_a52e78b2d8da_15 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_a52e78b2d8da_15 (e : Evidence) :
    review check_a52e78b2d8da_15 e = branch check_a52e78b2d8da_15 ↔ matched check_a52e78b2d8da_15 e :=
  branch_iff check_a52e78b2d8da_15 e
example : tests check_a52e78b2d8da_15 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文节选
第十四条（节选）　法律法规另有规定的除外。
另有规定例外核对
-/
def check_8ba98cc32898_14 : Rule :=
  ⟨"", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_8ba98cc32898_14 (e : Evidence) :
    review check_8ba98cc32898_14 e = branch check_8ba98cc32898_14 ↔ matched check_8ba98cc32898_14 e :=
  branch_iff check_8ba98cc32898_14 e
example : tests check_8ba98cc32898_14 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文节选
第二十条（节选）　科技人员在完成本职工作前提下，经本单位同意，可以依法领办创办科技型企业，或者在其他单位兼职从事与专利相关的技术开发、产品研制、技术咨询和技术服务等工作，并获取相应的报酬，国家另有规定的除外。
另有规定例外核对
-/
def check_8ba98cc32898_20 : Rule :=
  ⟨"科技人员在完成本职工作前提下，经本单位同意，可以依法领办创办科技型企业，或者在其他单位兼职从事与专利相关的技术开发、产品研制、技术咨询和技术服务等工作，并获取相应的报酬，", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_8ba98cc32898_20 (e : Evidence) :
    review check_8ba98cc32898_20 e = branch check_8ba98cc32898_20 ↔ matched check_8ba98cc32898_20 e :=
  branch_iff check_8ba98cc32898_20 e
example : tests check_8ba98cc32898_20 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文节选
第八十八条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
另有规定援引核对
-/
def check_445e192f3103_88 : Rule :=
  ⟨"违反本条例规定的行为，", "法律法规已有处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_445e192f3103_88 (e : Evidence) :
    review check_445e192f3103_88 e = branch check_445e192f3103_88 ↔ matched check_445e192f3103_88 e :=
  branch_iff check_445e192f3103_88 e
example : tests check_445e192f3103_88 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第十四条（节选）　除法律、行政法规另有规定外，经营许可事项不得作为经营主体登记的前置条件。
另有规定例外核对
-/
def check_f3f86511181f_14 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，经营许可事项不得作为经营主体登记的前置条件", .law, [.administrative], false⟩
theorem rule_f3f86511181f_14 (e : Evidence) :
    review check_f3f86511181f_14 e = branch check_f3f86511181f_14 ↔ matched check_f3f86511181f_14 e :=
  branch_iff check_f3f86511181f_14 e
example : tests check_f3f86511181f_14 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第十五条（节选）　除法律、行政法规另有规定外，各级人民政府和有关部门不得要求经营主体在指定地区登记注册，不得对经营主体跨区域经营或者迁移设置障碍。
另有规定例外核对
-/
def check_f3f86511181f_15 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，各级人民政府和有关部门不得要求经营主体在指定地区登记注册，不得对经营主体跨区域经营或者迁移设置障碍", .law, [.administrative], false⟩
theorem rule_f3f86511181f_15 (e : Evidence) :
    review check_f3f86511181f_15 e = branch check_f3f86511181f_15 ↔ matched check_f3f86511181f_15 e :=
  branch_iff check_f3f86511181f_15 e
example : tests check_f3f86511181f_15 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第二十三条（节选）　除法律、法规另有规定外，列入公共资源交易目录的项目，应当依法采用招标、拍卖、挂牌等竞争性方式在公共资源交易平台进行交易。
另有规定例外核对
-/
def check_f3f86511181f_23 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，列入公共资源交易目录的项目，应当依法采用招标、拍卖、挂牌等竞争性方式在公共资源交易平台进行交易", .law, [.regulation], false⟩
theorem rule_f3f86511181f_23 (e : Evidence) :
    review check_f3f86511181f_23 e = branch check_f3f86511181f_23 ↔ matched check_f3f86511181f_23 e :=
  branch_iff check_f3f86511181f_23 e
example : tests check_f3f86511181f_23 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第三十五条（节选）　除法律、法规另有规定外，县级以上人民政府和有关部门签发的电子证照应当向省电子证照库实时归集，确保数据完整、准确。
另有规定例外核对
-/
def check_f3f86511181f_35 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，县级以上人民政府和有关部门签发的电子证照应当向省电子证照库实时归集，确保数据完整、准确", .law, [.regulation], false⟩
theorem rule_f3f86511181f_35 (e : Evidence) :
    review check_f3f86511181f_35 e = branch check_f3f86511181f_35 ↔ matched check_f3f86511181f_35 e :=
  branch_iff check_f3f86511181f_35 e
example : tests check_f3f86511181f_35 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第三十七条（节选）　除法律、法规另有规定外，不得限定申请人提出申请的方式。
另有规定例外核对
-/
def check_f3f86511181f_37 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，不得限定申请人提出申请的方式", .law, [.regulation], false⟩
theorem rule_f3f86511181f_37 (e : Evidence) :
    review check_f3f86511181f_37 e = branch check_f3f86511181f_37 ↔ matched check_f3f86511181f_37 e :=
  branch_iff check_f3f86511181f_37 e
example : tests check_f3f86511181f_37 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《吉林省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a215543401142
原文节选
第五十二条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，适用其规定。
另有规定援引核对
-/
def check_46c110c3a547_52 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有法律责任规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_46c110c3a547_52 (e : Evidence) :
    review check_46c110c3a547_52 e = branch check_46c110c3a547_52 ↔ matched check_46c110c3a547_52 e :=
  branch_iff check_46c110c3a547_52 e
example : tests check_46c110c3a547_52 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文节选
第四十八条（节选）　除法律、行政法规另有规定外，本章规定的行政处罚，由省和市、州人民政府地方金融监督管理部门根据职责划分具体实施。
另有规定例外核对
-/
def check_3654ed5b08b4_48 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，本章规定的行政处罚，由省和市、州人民政府地方金融监督管理部门根据职责划分具体实施", .law, [.administrative], false⟩
theorem rule_3654ed5b08b4_48 (e : Evidence) :
    review check_3654ed5b08b4_48 e = branch check_3654ed5b08b4_48 ↔ matched check_3654ed5b08b4_48 e :=
  branch_iff check_3654ed5b08b4_48 e
example : tests check_3654ed5b08b4_48 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文节选
第三十三条（节选）　房屋的公共部位、共用设施、设备由房屋权利人维修养护，合同另有约定的除外。
另有约定例外核对
-/
def check_3c433f1e91c9_33 : Rule :=
  ⟨"房屋的公共部位、共用设施、设备由房屋权利人维修养护，", "合同另有约定", "的除外", .agreement, [], false⟩
theorem rule_3c433f1e91c9_33 (e : Evidence) :
    review check_3c433f1e91c9_33 e = branch check_3c433f1e91c9_33 ↔ matched check_3c433f1e91c9_33 e :=
  branch_iff check_3c433f1e91c9_33 e
example : tests check_3c433f1e91c9_33 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered, .notTriggered] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第三十一条（节选）　但法律法规另有规定的除外。
另有规定例外核对
-/
def check_d64efb7df639_31 : Rule :=
  ⟨"但", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_d64efb7df639_31 (e : Evidence) :
    review check_d64efb7df639_31 e = branch check_d64efb7df639_31 ↔ matched check_d64efb7df639_31 e :=
  branch_iff check_d64efb7df639_31 e
example : tests check_d64efb7df639_31 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
原文节选
第十二条（节选）　法律对讨论决定村集体经济组织财产和成员权益的事项另有规定的，依照其规定。
另有规定援引核对
-/
def check_0b03233960e6_12 : Rule :=
  ⟨"", "法律对讨论决定村集体经济组织财产和成员权益的事项另有规定", "的，依照其规定", .law, [], true⟩
theorem rule_0b03233960e6_12 (e : Evidence) :
    review check_0b03233960e6_12 e = branch check_0b03233960e6_12 ↔ matched check_0b03233960e6_12 e :=
  branch_iff check_0b03233960e6_12 e
example : tests check_0b03233960e6_12 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《吉林省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666823e2d77bf
原文节选
第十二条（节选）　除法律另有规定外，不得阻碍另一方实施家庭教育。
另有规定例外核对
-/
def check_2c2c9f7ed72f_12 : Rule :=
  ⟨"除", "法律另有规定", "外，不得阻碍另一方实施家庭教育", .law, [], false⟩
theorem rule_2c2c9f7ed72f_12 (e : Evidence) :
    review check_2c2c9f7ed72f_12 e = branch check_2c2c9f7ed72f_12 ↔ matched check_2c2c9f7ed72f_12 e :=
  branch_iff check_2c2c9f7ed72f_12 e
example : tests check_2c2c9f7ed72f_12 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第三十七条（节选）　除法律法规另有规定外，有关部门不再对施工图进行专项审查。
另有规定例外核对
-/
def check_35b941641280_37 : Rule :=
  ⟨"除", "法律法规另有规定", "外，有关部门不再对施工图进行专项审查", .law, [.regulation], false⟩
theorem rule_35b941641280_37 (e : Evidence) :
    review check_35b941641280_37 e = branch check_35b941641280_37 ↔ matched check_35b941641280_37 e :=
  branch_iff check_35b941641280_37 e
example : tests check_35b941641280_37 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《吉林省收费罚款没收财物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685005f2600c3c
原文节选
第三条（节选）　各种收费、罚款、没收财物的项目和标准，都必须按本条例规定的权限报经批准，国家法律、法规另有规定的除外。
另有规定例外核对
-/
def check_bc76a49b776c_3 : Rule :=
  ⟨"各种收费、罚款、没收财物的项目和标准，都必须按本条例规定的权限报经批准，", "国家法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_bc76a49b776c_3 (e : Evidence) :
    review check_bc76a49b776c_3 e = branch check_bc76a49b776c_3 ↔ matched check_bc76a49b776c_3 e :=
  branch_iff check_bc76a49b776c_3 e
example : tests check_bc76a49b776c_3 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《吉林省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d898fb1da0fed
原文节选
第十四条（节选）　除法律另有规定外，不得阻碍另一方实施家庭教育。
另有规定例外核对
-/
def check_b606c4ec4455_14 : Rule :=
  ⟨"除", "法律另有规定", "外，不得阻碍另一方实施家庭教育", .law, [], false⟩
theorem rule_b606c4ec4455_14 (e : Evidence) :
    review check_b606c4ec4455_14 e = branch check_b606c4ec4455_14 ↔ matched check_b606c4ec4455_14 e :=
  branch_iff check_b606c4ec4455_14 e
example : tests check_b606c4ec4455_14 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第五条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_ef929c25537b_5 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_ef929c25537b_5 (e : Evidence) :
    review check_ef929c25537b_5 e = branch check_ef929c25537b_5 ↔ matched check_ef929c25537b_5 e :=
  branch_iff check_ef929c25537b_5 e
example : tests check_ef929c25537b_5 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第五十五条（节选）　法律法规另有处罚规定的，从其规定。
另有规定援引核对
-/
def check_a981f432ac65_55 : Rule :=
  ⟨"", "法律法规另有处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_a981f432ac65_55 (e : Evidence) :
    review check_a981f432ac65_55 e = branch check_a981f432ac65_55 ↔ matched check_a981f432ac65_55 e :=
  branch_iff check_a981f432ac65_55 e
example : tests check_a981f432ac65_55 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第六十七条（节选）　除法律、行政法规另有规定外，不得强制要求以审计结果作为结算依据。
另有规定例外核对
-/
def check_18a634f3a76b_67 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，不得强制要求以审计结果作为结算依据", .law, [.administrative], false⟩
theorem rule_18a634f3a76b_67 (e : Evidence) :
    review check_18a634f3a76b_67 e = branch check_18a634f3a76b_67 ↔ matched check_18a634f3a76b_67 e :=
  branch_iff check_18a634f3a76b_67 e
example : tests check_18a634f3a76b_67 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《吉林省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0
原文节选
第二十五条（节选）　法律、行政法规另有规定的，依照其规定。
另有规定援引核对
-/
def check_ac3a896e93af_25 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的，依照其规定", .law, [.administrative], true⟩
theorem rule_ac3a896e93af_25 (e : Evidence) :
    review check_ac3a896e93af_25 e = branch check_ac3a896e93af_25 ↔ matched check_ac3a896e93af_25 e :=
  branch_iff check_ac3a896e93af_25 e
example : tests check_ac3a896e93af_25 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《吉林省自然保护区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892aad94947
原文节选
第十八条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_28637dc7c46c_18 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_28637dc7c46c_18 (e : Evidence) :
    review check_28637dc7c46c_18 e = branch check_28637dc7c46c_18 ↔ matched check_28637dc7c46c_18 e :=
  branch_iff check_28637dc7c46c_18 e
example : tests check_28637dc7c46c_18 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
