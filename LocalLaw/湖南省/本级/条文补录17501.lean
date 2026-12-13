import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《湖南省南岳衡山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05c04d1172318
原文节选
第十五条（节选）　禁止在南岳衡山风景名胜区内从事下列活动：（一）造纸、制革、化工、采矿、冶炼、印染、炼油、电镀、酿造、制药及其他污染环境的活动；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2190882a59d1_15 : Rule :=
  ⟨"禁止在南岳衡山风景名胜区内从事下列活动", .ban, ["造纸、制革、化工、采矿、冶炼、印染、炼油、电镀、酿造、制药及其他污染环境的活动"]⟩
theorem rule_2190882a59d1_15 (e : Evidence) :
    review check_2190882a59d1_15 1 e = positive check_2190882a59d1_15.mode ↔
    e.scope check_2190882a59d1_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2190882a59d1_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2190882a59d1_15 1 e
set_option maxRecDepth 4096 in
example : tests check_2190882a59d1_15 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2190882a59d1_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第二十一条（节选）　下列人员准予行使选举权利：（一）被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_27397d0c188a_21 : Rule :=
  ⟨"下列人员准予行使选举权利", .includeItem, ["被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的"]⟩
theorem rule_27397d0c188a_21 (e : Evidence) :
    review check_27397d0c188a_21 1 e = positive check_27397d0c188a_21.mode ↔
    e.scope check_27397d0c188a_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_27397d0c188a_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_27397d0c188a_21 1 e
set_option maxRecDepth 4096 in
example : tests check_27397d0c188a_21 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_27397d0c188a_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第四十一条（节选）　城市管理部门集中行使下列行政处罚权：（一）住房城乡建设领域法律法规规章规定的全部行政处罚权；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c80f74b9c063_41 : Rule :=
  ⟨"城市管理部门集中行使下列行政处罚权", .includeItem, ["住房城乡建设领域法律法规规章规定的全部行政处罚权"]⟩
theorem rule_c80f74b9c063_41 (e : Evidence) :
    review check_c80f74b9c063_41 1 e = positive check_c80f74b9c063_41.mode ↔
    e.scope check_c80f74b9c063_41.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c80f74b9c063_41 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c80f74b9c063_41 1 e
set_option maxRecDepth 4096 in
example : tests check_c80f74b9c063_41 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c80f74b9c063_41 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第十条（节选）　学校应当建立落实下列安全制度：（一）落实以校长（园长）为第一责任人的学生安全管理责任制，明确专门机构或者人员具体负责安全管理工作；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9d2f422ff47c_10 : Rule :=
  ⟨"学校应当建立落实下列安全制度", .duty, ["落实以校长（园长）为第一责任人的学生安全管理责任制，明确专门机构或者人员具体负责安全管理工作"]⟩
theorem rule_9d2f422ff47c_10 (e : Evidence) :
    review check_9d2f422ff47c_10 1 e = positive check_9d2f422ff47c_10.mode ↔
    e.scope check_9d2f422ff47c_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9d2f422ff47c_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9d2f422ff47c_10 1 e
set_option maxRecDepth 4096 in
example : tests check_9d2f422ff47c_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9d2f422ff47c_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第十一条（节选）　学校应当采取下列措施保障学生安全：（一）制定突发事件应急预案并定期组织应急演练，发生突发事件时，及时启动应急预案，采取应急安全措施保护学生人身安全，并及时向教育主管部门和其他有关部门报告；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9d2f422ff47c_11 : Rule :=
  ⟨"学校应当采取下列措施保障学生安全", .duty, ["制定突发事件应急预案并定期组织应急演练，发生突发事件时，及时启动应急预案，采取应急安全措施保护学生人身安全，并及时向教育主管部门和其他有关部门报告"]⟩
theorem rule_9d2f422ff47c_11 (e : Evidence) :
    review check_9d2f422ff47c_11 1 e = positive check_9d2f422ff47c_11.mode ↔
    e.scope check_9d2f422ff47c_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9d2f422ff47c_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9d2f422ff47c_11 1 e
set_option maxRecDepth 4096 in
example : tests check_9d2f422ff47c_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9d2f422ff47c_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第四十七条（节选）　本条例下列用语的含义为：（一）学校，是指政府或者社会力量举办的幼儿园、全日制的中小学校（含特殊教育学校）、中等职业学校、高等学校；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9d2f422ff47c_47 : Rule :=
  ⟨"本条例下列用语的含义为", .includeItem, ["学校，是指政府或者社会力量举办的幼儿园、全日制的中小学校（含特殊教育学校）、中等职业学校、高等学校"]⟩
theorem rule_9d2f422ff47c_47 (e : Evidence) :
    review check_9d2f422ff47c_47 1 e = positive check_9d2f422ff47c_47.mode ↔
    e.scope check_9d2f422ff47c_47.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9d2f422ff47c_47 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9d2f422ff47c_47 1 e
set_option maxRecDepth 4096 in
example : tests check_9d2f422ff47c_47 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9d2f422ff47c_47 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省实施《中华人民共和国中医药法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a51c0cb7234
原文节选
第三十三条（节选）　对发展中医药事业做出下列突出贡献的单位和个人，由县级以上人民政府依据国家和本省有关规定给予奖励：（一）在中医药医疗、教育、科研、管理以及产业发展、文化传播、促进中西医结合等方面成绩显著的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_74c4c22163d5_33 : Rule :=
  ⟨"对发展中医药事业做出下列突出贡献的单位和个人，由县级以上人民政府依据国家和本省有关规定给予奖励", .includeItem, ["在中医药医疗、教育、科研、管理以及产业发展、文化传播、促进中西医结合等方面成绩显著的"]⟩
theorem rule_74c4c22163d5_33 (e : Evidence) :
    review check_74c4c22163d5_33 1 e = positive check_74c4c22163d5_33.mode ↔
    e.scope check_74c4c22163d5_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_74c4c22163d5_33 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_74c4c22163d5_33 1 e
set_option maxRecDepth 4096 in
example : tests check_74c4c22163d5_33 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_74c4c22163d5_33 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2f7ea78012e
原文节选
第十四条（节选）　从事农业技术推广的单位和个人向农业劳动者推广农业技术必须遵守下列规定，并接受当地农业技术推广行政部门的监督管理：（一）推广的农业技术必须在推广地区经过试验证明具有先进性、实用性和经济合理性；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0850954ee4bd_14 : Rule :=
  ⟨"从事农业技术推广的单位和个人向农业劳动者推广农业技术必须遵守下列规定，并接受当地农业技术推广行政部门的监督管理", .duty, ["推广的农业技术必须在推广地区经过试验证明具有先进性、实用性和经济合理性"]⟩
theorem rule_0850954ee4bd_14 (e : Evidence) :
    review check_0850954ee4bd_14 1 e = positive check_0850954ee4bd_14.mode ↔
    e.scope check_0850954ee4bd_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0850954ee4bd_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0850954ee4bd_14 1 e
set_option maxRecDepth 4096 in
example : tests check_0850954ee4bd_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0850954ee4bd_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省实施《中华人民共和国港口法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f264125d3ae4
原文节选
第三十七条（节选）　县级以上人民政府交通行政主管部门和其他有关部门、港口管理机构有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）违法许可使用港口岸线的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_45418695b22d_37 : Rule :=
  ⟨"县级以上人民政府交通行政主管部门和其他有关部门、港口管理机构有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任", .includeItem, ["违法许可使用港口岸线的"]⟩
theorem rule_45418695b22d_37 (e : Evidence) :
    review check_45418695b22d_37 1 e = positive check_45418695b22d_37.mode ↔
    e.scope check_45418695b22d_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_45418695b22d_37 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_45418695b22d_37 1 e
set_option maxRecDepth 4096 in
example : tests check_45418695b22d_37 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_45418695b22d_37 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938f6b721774
原文节选
第十四条（节选）　下列单位应当制定突发事件具体应急预案：(一)采(选)矿、冶炼企业，建筑施工单位；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_29affa43c86a_14 : Rule :=
  ⟨"下列单位应当制定突发事件具体应急预案", .includeItem, ["采(选)矿、冶炼企业，建筑施工单位"]⟩
theorem rule_29affa43c86a_14 (e : Evidence) :
    review check_29affa43c86a_14 1 e = positive check_29affa43c86a_14.mode ↔
    e.scope check_29affa43c86a_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_29affa43c86a_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_29affa43c86a_14 1 e
set_option maxRecDepth 4096 in
example : tests check_29affa43c86a_14 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_29affa43c86a_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省居民自建房安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01854d9cf0c54147
原文节选
第七条（节选）　居民自建房存在下列情形之一，危及公共安全的，房屋使用安全责任人应当依法委托房屋安全鉴定机构进行安全鉴定：（一）房屋出现明显下沉、裂缝、倾斜、腐蚀等情形；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_908427f30307_7 : Rule :=
  ⟨"居民自建房存在下列情形之一，危及公共安全的，房屋使用安全责任人应当依法委托房屋安全鉴定机构进行安全鉴定", .includeItem, ["房屋出现明显下沉、裂缝、倾斜、腐蚀等情形"]⟩
theorem rule_908427f30307_7 (e : Evidence) :
    review check_908427f30307_7 1 e = positive check_908427f30307_7.mode ↔
    e.scope check_908427f30307_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_908427f30307_7 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_908427f30307_7 1 e
set_option maxRecDepth 4096 in
example : tests check_908427f30307_7 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_908427f30307_7 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a1a9190d74e0f
原文节选
第四十条（节选）　数据处理者应当履行下列数据安全保护义务：（一）建立健全全流程数据安全管理制度，维护数据安全，保护个人隐私和商业秘密；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_466adab482f1_40 : Rule :=
  ⟨"数据处理者应当履行下列数据安全保护义务", .duty, ["建立健全全流程数据安全管理制度，维护数据安全，保护个人隐私和商业秘密"]⟩
theorem rule_466adab482f1_40 (e : Evidence) :
    review check_466adab482f1_40 1 e = positive check_466adab482f1_40.mode ↔
    e.scope check_466adab482f1_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_466adab482f1_40 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_466adab482f1_40 1 e
set_option maxRecDepth 4096 in
example : tests check_466adab482f1_40 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_466adab482f1_40 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19d8e983ea8
原文节选
第三十条（节选）　禁止在机场净空保护区域内从事下列活动：（一）排放大量烟雾、粉尘、火焰、废气等影响飞行安全的物质；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_98fe292538e0_30 : Rule :=
  ⟨"禁止在机场净空保护区域内从事下列活动", .ban, ["排放大量烟雾、粉尘、火焰、废气等影响飞行安全的物质"]⟩
theorem rule_98fe292538e0_30 (e : Evidence) :
    review check_98fe292538e0_30 1 e = positive check_98fe292538e0_30.mode ↔
    e.scope check_98fe292538e0_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_98fe292538e0_30 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_98fe292538e0_30 1 e
set_option maxRecDepth 4096 in
example : tests check_98fe292538e0_30 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_98fe292538e0_30 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281876cb592c
原文节选
第二十八条（节选）　律师事务所有下列情形之一的，由设区的市或者自治州人民政府司法行政部门视情节给予警告、责令停业整顿一个月以上六个月以下，可以处十万元以下罚款；情节特别严重的，由省人民政府司法行政部门依法吊销律师事务所执业证书：（一）无正当理由拒绝接受法律援助机构指派的法律援助案件的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_750fb3fb3356_28 : Rule :=
  ⟨"律师事务所有下列情形之一的，由设区的市或者自治州人民政府司法行政部门视情节给予警告、责令停业整顿一个月以上六个月以下，可以处十万元以下罚款；情节特别严重的，由省人民政府司法行政部门依法吊销律师事务所执业证书", .includeItem, ["无正当理由拒绝接受法律援助机构指派的法律援助案件的"]⟩
theorem rule_750fb3fb3356_28 (e : Evidence) :
    review check_750fb3fb3356_28 1 e = positive check_750fb3fb3356_28.mode ↔
    e.scope check_750fb3fb3356_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_750fb3fb3356_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_750fb3fb3356_28 1 e
set_option maxRecDepth 4096 in
example : tests check_750fb3fb3356_28 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_750fb3fb3356_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd248eb052e3
原文节选
第三条（节选）　矛盾纠纷多元预防化解工作应当坚持和发展新时代“枫桥经验”，坚持党委领导、政府负责、多方参与、社会协同、民主协商、科技支撑、法治保障，并遵循下列原则：（一）预防为主、预防化解相结合；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5972eb4140d5_3 : Rule :=
  ⟨"矛盾纠纷多元预防化解工作应当坚持和发展新时代“枫桥经验”，坚持党委领导、政府负责、多方参与、社会协同、民主协商、科技支撑、法治保障，并遵循下列原则", .duty, ["预防为主、预防化解相结合"]⟩
theorem rule_5972eb4140d5_3 (e : Evidence) :
    review check_5972eb4140d5_3 1 e = positive check_5972eb4140d5_3.mode ↔
    e.scope check_5972eb4140d5_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5972eb4140d5_3 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5972eb4140d5_3 1 e
set_option maxRecDepth 4096 in
example : tests check_5972eb4140d5_3 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5972eb4140d5_3 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文节选
第二十一条（节选）　对遵守法定义务或者约定义务的信用主体，经审查后，由国家机关根据国家和本省有关规定采取下列激励措施：（一）在实施行政管理和提供公共服务中给予优先办理、信用承诺、容缺办理等便利措施；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_891491d45673_21 : Rule :=
  ⟨"对遵守法定义务或者约定义务的信用主体，经审查后，由国家机关根据国家和本省有关规定采取下列激励措施", .includeItem, ["在实施行政管理和提供公共服务中给予优先办理、信用承诺、容缺办理等便利措施"]⟩
theorem rule_891491d45673_21 (e : Evidence) :
    review check_891491d45673_21 1 e = positive check_891491d45673_21.mode ↔
    e.scope check_891491d45673_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_891491d45673_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_891491d45673_21 1 e
set_option maxRecDepth 4096 in
example : tests check_891491d45673_21 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_891491d45673_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689132ef80918
原文节选
第四条（节选）　社会治安综合治理的主要任务是：（一）打击各种违法犯罪活动，依法严惩危害社会治安的刑事犯罪分子，重点整治治安问题突出的地区和场所；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_786122e6c2d3_4 : Rule :=
  ⟨"社会治安综合治理的主要任务是", .includeItem, ["打击各种违法犯罪活动，依法严惩危害社会治安的刑事犯罪分子，重点整治治安问题突出的地区和场所"]⟩
theorem rule_786122e6c2d3_4 (e : Evidence) :
    review check_786122e6c2d3_4 1 e = positive check_786122e6c2d3_4.mode ↔
    e.scope check_786122e6c2d3_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_786122e6c2d3_4 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_786122e6c2d3_4 1 e
set_option maxRecDepth 4096 in
example : tests check_786122e6c2d3_4 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_786122e6c2d3_4 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省职业病防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6d4cd700d7d
原文节选
第五条（节选）　用人单位职业卫生管理机构或者专（兼）职管理人员履行下列职责：（一）参与本单位职业病防治责任制的制定和考核工作;
首项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2d702b0d0b3c_5 : Rule :=
  ⟨"用人单位职业卫生管理机构或者专（兼）职管理人员履行下列职责", .role, ["参与本单位职业病防治责任制的制定和考核工作"]⟩
theorem rule_2d702b0d0b3c_5 (e : Evidence) :
    review check_2d702b0d0b3c_5 1 e = positive check_2d702b0d0b3c_5.mode ↔
    e.scope check_2d702b0d0b3c_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2d702b0d0b3c_5 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2d702b0d0b3c_5 1 e
set_option maxRecDepth 4096 in
example : tests check_2d702b0d0b3c_5 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2d702b0d0b3c_5 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省职业病防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6d4cd700d7d
原文节选
第十条（节选）　劳动者依法享有职业卫生保护的权利，并履行下列义务：（一）落实岗位职业病防治个人责任；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2d702b0d0b3c_10 : Rule :=
  ⟨"劳动者依法享有职业卫生保护的权利，并履行下列义务", .includeItem, ["落实岗位职业病防治个人责任"]⟩
theorem rule_2d702b0d0b3c_10 (e : Evidence) :
    review check_2d702b0d0b3c_10 1 e = positive check_2d702b0d0b3c_10.mode ↔
    e.scope check_2d702b0d0b3c_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2d702b0d0b3c_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2d702b0d0b3c_10 1 e
set_option maxRecDepth 4096 in
example : tests check_2d702b0d0b3c_10 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2d702b0d0b3c_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省野生动植物资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570a73737b33
原文节选
第二十五条（节选）　有下列事迹之一的单位或者个人，由人民政府或者林业行政主管部门给予表彰、奖励：（一）在野生动植物资源调查、宣传教育、科学研究、开发利用等方面做出突出贡献的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_34c58cabc6c3_25 : Rule :=
  ⟨"有下列事迹之一的单位或者个人，由人民政府或者林业行政主管部门给予表彰、奖励", .includeItem, ["在野生动植物资源调查、宣传教育、科学研究、开发利用等方面做出突出贡献的"]⟩
theorem rule_34c58cabc6c3_25 (e : Evidence) :
    review check_34c58cabc6c3_25 1 e = positive check_34c58cabc6c3_25.mode ↔
    e.scope check_34c58cabc6c3_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_34c58cabc6c3_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_34c58cabc6c3_25 1 e
set_option maxRecDepth 4096 in
example : tests check_34c58cabc6c3_25 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_34c58cabc6c3_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05732d8527ee9
原文节选
第二十二条（节选）　在地下水饮用水水源保护区内，除禁止第十八条、第十九条、第二十条规定的行为外，还应当遵守下列规定：（一）人工回灌补给地下水的水质、农田灌溉的水质应当符合国家规定的标准；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f37370784f9c_22 : Rule :=
  ⟨"在地下水饮用水水源保护区内，除禁止第十八条、第十九条、第二十条规定的行为外，还应当遵守下列规定", .includeItem, ["人工回灌补给地下水的水质、农田灌溉的水质应当符合国家规定的标准"]⟩
theorem rule_f37370784f9c_22 (e : Evidence) :
    review check_f37370784f9c_22 1 e = positive check_f37370784f9c_22.mode ↔
    e.scope check_f37370784f9c_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f37370784f9c_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f37370784f9c_22 1 e
set_option maxRecDepth 4096 in
example : tests check_f37370784f9c_22 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f37370784f9c_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
