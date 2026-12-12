import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《吉林市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bf66de55470
原文节选
第十七条（节选）　根据工作需要还可以邀请有关代表列席专门委员会会议，
同一记录可选事项核对
-/
def check_64dc60b689b6_17 : Rule :=
  ⟨"根据工作需要还可以", true, .actInvite, "有关代表列席专门委员会会议"⟩
theorem rule_64dc60b689b6_17 (e : Evidence) :
    review check_64dc60b689b6_17 e = .matched ↔ backed check_64dc60b689b6_17 e :=
  matched_iff check_64dc60b689b6_17 e
example : tests check_64dc60b689b6_17 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第三十七条（节选）　主席团、市人民代表大会常务委员会或者十分之一以上代表联名，可以提出对市人民代表大会常务委员会组成人员、市人民政府组成人员、市监察委员会主任、市中级人民法院院长、市人民检察院检察长和市人民代表大会选出的省人民代表大会代表的罢免案。
同一记录可选事项核对
-/
def check_f5f90def05f0_37 : Rule :=
  ⟨"主席团、市人民代表大会常务委员会或者十分之一以上代表联名，可以", true, .actPropose, "对市人民代表大会常务委员会组成人员、市人民政府组成人员、市监察委员会主任、市中级人民法院院长、市人民检察院检察长和市人民代表大会选出的省人民代表大会代表的罢免案"⟩
theorem rule_f5f90def05f0_37 (e : Evidence) :
    review check_f5f90def05f0_37 e = .matched ↔ backed check_f5f90def05f0_37 e :=
  matched_iff check_f5f90def05f0_37 e
example : tests check_f5f90def05f0_37 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《吉林市人民防空工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2240101f2
原文节选
第三十条（节选）　平时使用的人防工程设施，必须采取平战功能转换措施，
同一记录办理事项核对
-/
def check_905357760079_30 : Rule :=
  ⟨"平时使用的人防工程设施，必须", false, .actTake, "平战功能转换措施"⟩
theorem rule_905357760079_30 (e : Evidence) :
    review check_905357760079_30 e = .matched ↔ backed check_905357760079_30 e :=
  matched_iff check_905357760079_30 e
example : tests check_905357760079_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第六条（节选）　从事房屋征收工作的人员应当接受法律政策和专业知识的业务培训，
同一记录办理事项核对
-/
def check_8504fb5c92d5_6 : Rule :=
  ⟨"从事房屋征收工作的人员应当", false, .actUndergo, "法律政策和专业知识的业务培训"⟩
theorem rule_8504fb5c92d5_6 (e : Evidence) :
    review check_8504fb5c92d5_6 e = .matched ↔ backed check_8504fb5c92d5_6 e :=
  matched_iff check_8504fb5c92d5_6 e
example : tests check_8504fb5c92d5_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e6aea71ce
原文节选
第十九条（节选）　在国民经济和社会发展计划执行中，因特殊情况需要对计划进行调整时，市人民政府应当编制调整方案，
同一记录办理事项核对
-/
def check_23b58d4111ba_19 : Rule :=
  ⟨"在国民经济和社会发展计划执行中，因特殊情况需要对计划进行调整时，市人民政府应当", false, .actPrepare, "调整方案"⟩
theorem rule_23b58d4111ba_19 (e : Evidence) :
    review check_23b58d4111ba_19 e = .matched ↔ backed check_23b58d4111ba_19 e :=
  matched_iff check_23b58d4111ba_19 e
example : tests check_23b58d4111ba_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第五条（节选）　地方立法应当遵循宪法的基本原则和《中华人民共和国立法法》确定的立法原则，
同一记录办理事项核对
-/
def check_e18200e5f990_5 : Rule :=
  ⟨"地方立法应当", false, .actFollow, "宪法的基本原则和《中华人民共和国立法法》确定的立法原则"⟩
theorem rule_e18200e5f990_5 (e : Evidence) :
    review check_e18200e5f990_5 e = .matched ↔ backed check_e18200e5f990_5 e :=
  matched_iff check_e18200e5f990_5 e
example : tests check_e18200e5f990_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第三十条（节选）　专门委员会审议法规案时，应当召开全体会议，
同一记录办理事项核对
-/
def check_e18200e5f990_30 : Rule :=
  ⟨"专门委员会审议法规案时，应当", false, .actConvene, "全体会议"⟩
theorem rule_e18200e5f990_30 (e : Evidence) :
    review check_e18200e5f990_30 e = .matched ↔ backed check_e18200e5f990_30 e :=
  matched_iff check_e18200e5f990_30 e
example : tests check_e18200e5f990_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第六十七条（节选）　法规应当明确规定施行日期。
同一记录办理事项核对
-/
def check_e18200e5f990_67 : Rule :=
  ⟨"法规应当", false, .actSpecify, "规定施行日期"⟩
theorem rule_e18200e5f990_67 (e : Evidence) :
    review check_e18200e5f990_67 e = .matched ↔ backed check_e18200e5f990_67 e :=
  matched_iff check_e18200e5f990_67 e
example : tests check_e18200e5f990_67 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第十七条（节选）　供热经营企业管网建设需要挖掘道路的，应当制定年度计划报送市供热主管部门，
同一记录办理事项核对
-/
def check_2e87e7ba3a0c_17 : Rule :=
  ⟨"供热经营企业管网建设需要挖掘道路的，应当", false, .actMake, "年度计划报送市供热主管部门"⟩
theorem rule_2e87e7ba3a0c_17 (e : Evidence) :
    review check_2e87e7ba3a0c_17 e = .matched ↔ backed check_2e87e7ba3a0c_17 e :=
  matched_iff check_2e87e7ba3a0c_17 e
example : tests check_2e87e7ba3a0c_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第二十一条（节选）　土地使用权出让合同约定的年限届满，土地使用者可以申请续期，
同一记录可选事项核对
-/
def check_a7efacf4f037_21 : Rule :=
  ⟨"土地使用权出让合同约定的年限届满，土地使用者可以", true, .actApplyFor, "续期"⟩
theorem rule_a7efacf4f037_21 (e : Evidence) :
    review check_a7efacf4f037_21 e = .matched ↔ backed check_a7efacf4f037_21 e :=
  matched_iff check_a7efacf4f037_21 e
example : tests check_a7efacf4f037_21 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第三十条（节选）　承租土地使用权期满，土地使用者可以申请续期。
同一记录可选事项核对
-/
def check_a7efacf4f037_30 : Rule :=
  ⟨"承租土地使用权期满，土地使用者可以", true, .actApplyFor, "续期"⟩
theorem rule_a7efacf4f037_30 (e : Evidence) :
    review check_a7efacf4f037_30 e = .matched ↔ backed check_a7efacf4f037_30 e :=
  matched_iff check_a7efacf4f037_30 e
example : tests check_a7efacf4f037_30 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《吉林市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0138d343a0325
原文节选
第十条（节选）　申请市级工业遗产认定应当遵循自愿原则，
同一记录办理事项核对
-/
def check_a215fae0fbd1_10 : Rule :=
  ⟨"申请市级工业遗产认定应当", false, .actFollow, "自愿原则"⟩
theorem rule_a215fae0fbd1_10 (e : Evidence) :
    review check_a215fae0fbd1_10 e = .matched ↔ backed check_a215fae0fbd1_10 e :=
  matched_iff check_a215fae0fbd1_10 e
example : tests check_a215fae0fbd1_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0138d343a0325
原文节选
第十七条（节选）　市级工业遗产所有权人应当建立完备的遗产档案，
同一记录办理事项核对
-/
def check_a215fae0fbd1_17 : Rule :=
  ⟨"市级工业遗产所有权人应当", false, .actBuild, "完备的遗产档案"⟩
theorem rule_a215fae0fbd1_17 (e : Evidence) :
    review check_a215fae0fbd1_17 e = .matched ↔ backed check_a215fae0fbd1_17 e :=
  matched_iff check_a215fae0fbd1_17 e
example : tests check_a215fae0fbd1_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第五条（节选）　房屋权属登记应当遵循房屋所有权和该房屋占用范围内的土地使用权权利主体一致的原则。
同一记录办理事项核对
-/
def check_eb81c31c59b4_5 : Rule :=
  ⟨"房屋权属登记应当", false, .actFollow, "房屋所有权和该房屋占用范围内的土地使用权权利主体一致的原则"⟩
theorem rule_eb81c31c59b4_5 (e : Evidence) :
    review check_eb81c31c59b4_5 e = .matched ↔ backed check_eb81c31c59b4_5 e :=
  matched_iff check_eb81c31c59b4_5 e
example : tests check_eb81c31c59b4_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第二十七条（节选）　旅游经营者在经营活动中应当遵循平等、自愿、公平、诚实信用的原则，
同一记录办理事项核对
-/
def check_ef06595ad1cd_27 : Rule :=
  ⟨"旅游经营者在经营活动中应当", false, .actFollow, "平等、自愿、公平、诚实信用的原则"⟩
theorem rule_ef06595ad1cd_27 (e : Evidence) :
    review check_ef06595ad1cd_27 e = .matched ↔ backed check_ef06595ad1cd_27 e :=
  matched_iff check_ef06595ad1cd_27 e
example : tests check_ef06595ad1cd_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283081d5740b
原文节选
第九条（节选）　缓冲区应当设置隔离场、无害化处理场，
同一记录办理事项核对
-/
def check_a3aea6a8be44_9 : Rule :=
  ⟨"缓冲区应当", false, .actSetUp, "隔离场、无害化处理场"⟩
theorem rule_a3aea6a8be44_9 (e : Evidence) :
    review check_a3aea6a8be44_9 e = .matched ↔ backed check_a3aea6a8be44_9 e :=
  matched_iff check_a3aea6a8be44_9 e
example : tests check_a3aea6a8be44_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666dc25674eae
原文节选
第十三条（节选）　殡仪服务人员应当遵守职业道德，
同一记录办理事项核对
-/
def check_2db5647f2741_13 : Rule :=
  ⟨"殡仪服务人员应当", false, .actObserve, "职业道德"⟩
theorem rule_2db5647f2741_13 (e : Evidence) :
    review check_2db5647f2741_13 e = .matched ↔ backed check_2db5647f2741_13 e :=
  matched_iff check_2db5647f2741_13 e
example : tests check_2db5647f2741_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第二十六条（节选）　科学技术人员应当遵守职业道德，
同一记录办理事项核对
-/
def check_86bf61c1e355_26 : Rule :=
  ⟨"科学技术人员应当", false, .actObserve, "职业道德"⟩
theorem rule_86bf61c1e355_26 (e : Evidence) :
    review check_86bf61c1e355_26 e = .matched ↔ backed check_86bf61c1e355_26 e :=
  matched_iff check_86bf61c1e355_26 e
example : tests check_86bf61c1e355_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
