import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文节选
第四条（节选）　公民在行使集会、游行、示威权利的时候，必须遵守宪法和法律，
同一记录办理事项核对
-/
def check_8fdd60fcc0de_4 : Rule :=
  ⟨"公民在行使集会、游行、示威权利的时候，必须", false, .actObserve, "宪法和法律"⟩
theorem rule_8fdd60fcc0de_4 (e : Evidence) :
    review check_8fdd60fcc0de_4 e = .matched ↔ backed check_8fdd60fcc0de_4 e :=
  matched_iff check_8fdd60fcc0de_4 e
example : tests check_8fdd60fcc0de_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省事业单位改革发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594772bbd2adb
原文节选
第七条（节选）　为机关提供支持保障的事业单位，应当采取整合重组机构、科学调整职能、搭建协作平台、明确统分主次关系等措施，
同一记录办理事项核对
-/
def check_c5bf98457382_7 : Rule :=
  ⟨"为机关提供支持保障的事业单位，应当", false, .actTake, "整合重组机构、科学调整职能、搭建协作平台、明确统分主次关系等措施"⟩
theorem rule_c5bf98457382_7 (e : Evidence) :
    review check_c5bf98457382_7 e = .matched ↔ backed check_c5bf98457382_7 e :=
  matched_iff check_c5bf98457382_7 e
example : tests check_c5bf98457382_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第三十二条（节选）　列入会议议程的议案，提案人和有关的省人民代表大会专门委员会、省人民代表大会常务委员会工作机构、办事机构应当提供有关的资料。
同一记录办理事项核对
-/
def check_f58f26040028_32 : Rule :=
  ⟨"列入会议议程的议案，提案人和有关的省人民代表大会专门委员会、省人民代表大会常务委员会工作机构、办事机构应当", false, .actSupply, "有关的资料"⟩
theorem rule_f58f26040028_32 (e : Evidence) :
    review check_f58f26040028_32 e = .matched ↔ backed check_f58f26040028_32 e :=
  matched_iff check_f58f26040028_32 e
example : tests check_f58f26040028_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第五十五条（节选）　省人民代表大会举行会议期间，主席团、省人民代表大会常务委员会或者十分之一以上的代表联名，可以提出对省人民代表大会常务委员会组成人员、省人民政府组成人员、省监察委员会主任、省高级人民法院院长、省人民检察院检察长的罢免案。
同一记录可选事项核对
-/
def check_f58f26040028_55 : Rule :=
  ⟨"省人民代表大会举行会议期间，主席团、省人民代表大会常务委员会或者十分之一以上的代表联名，可以", true, .actPropose, "对省人民代表大会常务委员会组成人员、省人民政府组成人员、省监察委员会主任、省高级人民法院院长、省人民检察院检察长的罢免案"⟩
theorem rule_f58f26040028_55 (e : Evidence) :
    review check_f58f26040028_55 e = .matched ↔ backed check_f58f26040028_55 e :=
  matched_iff check_f58f26040028_55 e
example : tests check_f58f26040028_55 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文节选
第十一条（节选）　职工物价监督组织、消费者组织，可以开展群众性的价格监督活动，
同一记录可选事项核对
-/
def check_36cc2c82e290_11 : Rule :=
  ⟨"职工物价监督组织、消费者组织，可以", true, .actCarryOut, "群众性的价格监督活动"⟩
theorem rule_36cc2c82e290_11 (e : Evidence) :
    review check_36cc2c82e290_11 e = .matched ↔ backed check_36cc2c82e290_11 e :=
  matched_iff check_36cc2c82e290_11 e
example : tests check_36cc2c82e290_11 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文节选
第二十四条（节选）　价格监督检查机构审理案件，应当执行《中华人民共和国行政处罚法》和《河南省行政机关执法条例》规定的程序。
同一记录办理事项核对
-/
def check_36cc2c82e290_24 : Rule :=
  ⟨"价格监督检查机构审理案件，应当", false, .actExecute, "《中华人民共和国行政处罚法》和《河南省行政机关执法条例》规定的程序"⟩
theorem rule_36cc2c82e290_24 (e : Evidence) :
    review check_36cc2c82e290_24 e = .matched ↔ backed check_36cc2c82e290_24 e :=
  matched_iff check_36cc2c82e290_24 e
example : tests check_36cc2c82e290_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文节选
第四条（节选）　工资集体协商应当遵循合法、合理、公开、平等、诚信的原则，
同一记录办理事项核对
-/
def check_1cd99d1303c2_4 : Rule :=
  ⟨"工资集体协商应当", false, .actFollow, "合法、合理、公开、平等、诚信的原则"⟩
theorem rule_1cd99d1303c2_4 (e : Evidence) :
    review check_1cd99d1303c2_4 e = .matched ↔ backed check_1cd99d1303c2_4 e :=
  matched_iff check_1cd99d1303c2_4 e
example : tests check_1cd99d1303c2_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第七条（节选）　经营主体应当遵守法律、法规以及社会公德、商业道德，
同一记录办理事项核对
-/
def check_691b26ad3739_7 : Rule :=
  ⟨"经营主体应当", false, .actObserve, "法律、法规以及社会公德、商业道德"⟩
theorem rule_691b26ad3739_7 (e : Evidence) :
    review check_691b26ad3739_7 e = .matched ↔ backed check_691b26ad3739_7 e :=
  matched_iff check_691b26ad3739_7 e
example : tests check_691b26ad3739_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第十九条（节选）　供电企业对用电人受电工程建设应当提供必要的业务和技术标准咨询。
同一记录办理事项核对
-/
def check_257d9f1ff3e6_19 : Rule :=
  ⟨"供电企业对用电人受电工程建设应当", false, .actSupply, "必要的业务和技术标准咨询"⟩
theorem rule_257d9f1ff3e6_19 (e : Evidence) :
    review check_257d9f1ff3e6_19 e = .matched ↔ backed check_257d9f1ff3e6_19 e :=
  matched_iff check_257d9f1ff3e6_19 e
example : tests check_257d9f1ff3e6_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省保障税收服务发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4072373550bb
原文节选
第二十四条（节选）　涉税专业服务机构应当遵循诚实信用原则，
同一记录办理事项核对
-/
def check_79443357d75e_24 : Rule :=
  ⟨"涉税专业服务机构应当", false, .actFollow, "诚实信用原则"⟩
theorem rule_79443357d75e_24 (e : Evidence) :
    review check_79443357d75e_24 e = .matched ↔ backed check_79443357d75e_24 e :=
  matched_iff check_79443357d75e_24 e
example : tests check_79443357d75e_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efefe62fc0
原文节选
第三十七条（节选）　基础信息网络和重要信息系统的主管单位或者运行单位应当建立健全信息安全责任制，
同一记录办理事项核对
-/
def check_87e005b3f4a7_37 : Rule :=
  ⟨"基础信息网络和重要信息系统的主管单位或者运行单位应当", false, .actBuildAndImprove, "信息安全责任制"⟩
theorem rule_87e005b3f4a7_37 (e : Evidence) :
    review check_87e005b3f4a7_37 e = .matched ↔ backed check_87e005b3f4a7_37 e :=
  matched_iff check_87e005b3f4a7_37 e
example : tests check_87e005b3f4a7_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1fd1f31c7
原文节选
第二十一条（节选）　县级以上财政应当安排专项资金，
同一记录办理事项核对
-/
def check_479d8f8e07ee_21 : Rule :=
  ⟨"县级以上财政应当", false, .actArrange, "专项资金"⟩
theorem rule_479d8f8e07ee_21 (e : Evidence) :
    review check_479d8f8e07ee_21 e = .matched ↔ backed check_479d8f8e07ee_21 e :=
  matched_iff check_479d8f8e07ee_21 e
example : tests check_479d8f8e07ee_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185944e390b29ce
原文节选
第三十六条（节选）　高等学校、科研院所、事业单位性质的新型研发机构、国有企业等应当制定促进本单位科技成果转化的考核评价、激励制度，
同一记录办理事项核对
-/
def check_10eb2a81027e_36 : Rule :=
  ⟨"高等学校、科研院所、事业单位性质的新型研发机构、国有企业等应当", false, .actMake, "促进本单位科技成果转化的考核评价、激励制度"⟩
theorem rule_10eb2a81027e_36 (e : Evidence) :
    review check_10eb2a81027e_36 e = .matched ↔ backed check_10eb2a81027e_36 e :=
  matched_iff check_10eb2a81027e_36 e
example : tests check_10eb2a81027e_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文节选
第四条（节选）　南水北调饮用水水源保护应当处理好保护和发展、修复和利用的关系，
同一记录办理事项核对
-/
def check_8c4887704ab6_4 : Rule :=
  ⟨"南水北调饮用水水源保护应当", false, .actHandle, "好保护和发展、修复和利用的关系"⟩
theorem rule_8c4887704ab6_4 (e : Evidence) :
    review check_8c4887704ab6_4 e = .matched ↔ backed check_8c4887704ab6_4 e :=
  matched_iff check_8c4887704ab6_4 e
example : tests check_8c4887704ab6_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14276acf65a73
原文节选
第十五条（节选）　编制规划应当健全公众参与机制，
同一记录办理事项核对
-/
def check_d8803f276de1_15 : Rule :=
  ⟨"编制规划应当", false, .actStrengthen, "公众参与机制"⟩
theorem rule_d8803f276de1_15 (e : Evidence) :
    review check_d8803f276de1_15 e = .matched ↔ backed check_d8803f276de1_15 e :=
  matched_iff check_d8803f276de1_15 e
example : tests check_d8803f276de1_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第九十二条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_8f72b9c1c125_92 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_8f72b9c1c125_92 (e : Evidence) :
    review check_8f72b9c1c125_92 e = .matched ↔ backed check_8f72b9c1c125_92 e :=
  matched_iff check_8f72b9c1c125_92 e
example : tests check_8f72b9c1c125_92 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第四条（节选）　生产经营单位应当遵守有关安全生产法律、法规，
同一记录办理事项核对
-/
def check_7112b0c8b543_4 : Rule :=
  ⟨"生产经营单位应当", false, .actObserve, "有关安全生产法律、法规"⟩
theorem rule_7112b0c8b543_4 (e : Evidence) :
    review check_7112b0c8b543_4 e = .matched ↔ backed check_7112b0c8b543_4 e :=
  matched_iff check_7112b0c8b543_4 e
example : tests check_7112b0c8b543_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第七条（节选）　生产经营单位制定或者修改有关安全生产的规章制度，应当听取工会的意见。
同一记录办理事项核对
-/
def check_7112b0c8b543_7 : Rule :=
  ⟨"生产经营单位制定或者修改有关安全生产的规章制度，应当", false, .actHear, "工会的意见"⟩
theorem rule_7112b0c8b543_7 (e : Evidence) :
    review check_7112b0c8b543_7 e = .matched ↔ backed check_7112b0c8b543_7 e :=
  matched_iff check_7112b0c8b543_7 e
example : tests check_7112b0c8b543_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67af40744
原文节选
第四十条（节选）　教师应当遵守职业道德规范，
同一记录办理事项核对
-/
def check_4f5560a58513_40 : Rule :=
  ⟨"教师应当", false, .actObserve, "职业道德规范"⟩
theorem rule_4f5560a58513_40 (e : Evidence) :
    review check_4f5560a58513_40 e = .matched ↔ backed check_4f5560a58513_40 e :=
  matched_iff check_4f5560a58513_40 e
example : tests check_4f5560a58513_40 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第八条（节选）　代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当安排好本人的生产和工作，
同一记录办理事项核对
-/
def check_f1c7849e8b92_8 : Rule :=
  ⟨"代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当", false, .actArrange, "好本人的生产和工作"⟩
theorem rule_f1c7849e8b92_8 (e : Evidence) :
    review check_f1c7849e8b92_8 e = .matched ↔ backed check_f1c7849e8b92_8 e :=
  matched_iff check_f1c7849e8b92_8 e
example : tests check_f1c7849e8b92_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第四十九条（节选）　执法检查组在检查中发现需要及时整改的问题，坚持边监督、边反馈、边整改、边提高，可以提出建议、跟踪督办，
同一记录可选事项核对
-/
def check_139da42093eb_49 : Rule :=
  ⟨"执法检查组在检查中发现需要及时整改的问题，坚持边监督、边反馈、边整改、边提高，可以", true, .actPropose, "建议、跟踪督办"⟩
theorem rule_139da42093eb_49 (e : Evidence) :
    review check_139da42093eb_49 e = .matched ↔ backed check_139da42093eb_49 e :=
  matched_iff check_139da42093eb_49 e
example : tests check_139da42093eb_49 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第五十六条（节选）　城市、镇总体规划的组织编制机关，应当组织有关部门和专家每五年对总体规划的实施情况进行评估，
同一记录办理事项核对
-/
def check_dfa23be1148e_56 : Rule :=
  ⟨"城市、镇总体规划的组织编制机关，应当", false, .actOrganize, "有关部门和专家每五年对总体规划的实施情况进行评估"⟩
theorem rule_dfa23be1148e_56 (e : Evidence) :
    review check_dfa23be1148e_56 e = .matched ↔ backed check_dfa23be1148e_56 e :=
  matched_iff check_dfa23be1148e_56 e
example : tests check_dfa23be1148e_56 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844efa30456
原文节选
第三条（节选）　教师应当遵守宪法和法律、法规，
同一记录办理事项核对
-/
def check_4b1068a9293d_3 : Rule :=
  ⟨"教师应当", false, .actObserve, "宪法和法律、法规"⟩
theorem rule_4b1068a9293d_3 (e : Evidence) :
    review check_4b1068a9293d_3 e = .matched ↔ backed check_4b1068a9293d_3 e :=
  matched_iff check_4b1068a9293d_3 e
example : tests check_4b1068a9293d_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第四十八条（节选）　利用文物保护单位拍摄电影、电视和其他音像制品以及举办大型活动的，拍摄单位或者举办者应当制定文物保护方案，
同一记录办理事项核对
-/
def check_25ba3f7da0ea_48 : Rule :=
  ⟨"利用文物保护单位拍摄电影、电视和其他音像制品以及举办大型活动的，拍摄单位或者举办者应当", false, .actMake, "文物保护方案"⟩
theorem rule_25ba3f7da0ea_48 (e : Evidence) :
    review check_25ba3f7da0ea_48 e = .matched ↔ backed check_25ba3f7da0ea_48 e :=
  matched_iff check_25ba3f7da0ea_48 e
example : tests check_25ba3f7da0ea_48 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第二十四条（节选）　依法应当编制水土保持方案的生产建设项目，
同一记录办理事项核对
-/
def check_2b68b592b27e_24 : Rule :=
  ⟨"依法应当", false, .actPrepare, "水土保持方案的生产建设项目"⟩
theorem rule_2b68b592b27e_24 (e : Evidence) :
    review check_2b68b592b27e_24 e = .matched ↔ backed check_2b68b592b27e_24 e :=
  matched_iff check_2b68b592b27e_24 e
example : tests check_2b68b592b27e_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第十七条（节选）　兴建水工程，必须遵守国家规定的基本建设程序和其他有关规定，
同一记录办理事项核对
-/
def check_3241d34b8d9a_17 : Rule :=
  ⟨"兴建水工程，必须", false, .actObserve, "国家规定的基本建设程序和其他有关规定"⟩
theorem rule_3241d34b8d9a_17 (e : Evidence) :
    review check_3241d34b8d9a_17 e = .matched ↔ backed check_3241d34b8d9a_17 e :=
  matched_iff check_3241d34b8d9a_17 e
example : tests check_3241d34b8d9a_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第九条（节选）　矿山建设工程项目的初步设计，必须编制安全与工业卫生专篇。
同一记录办理事项核对
-/
def check_6ecc53321c72_9 : Rule :=
  ⟨"矿山建设工程项目的初步设计，必须", false, .actPrepare, "安全与工业卫生专篇"⟩
theorem rule_6ecc53321c72_9 (e : Evidence) :
    review check_6ecc53321c72_9 e = .matched ↔ backed check_6ecc53321c72_9 e :=
  matched_iff check_6ecc53321c72_9 e
example : tests check_6ecc53321c72_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第八条（节选）　任何单位和个人都应当遵守黄河保护相关法律、法规，
同一记录办理事项核对
-/
def check_4cc19201a494_8 : Rule :=
  ⟨"任何单位和个人都应当", false, .actObserve, "黄河保护相关法律、法规"⟩
theorem rule_4cc19201a494_8 (e : Evidence) :
    review check_4cc19201a494_8 e = .matched ↔ backed check_4cc19201a494_8 e :=
  matched_iff check_4cc19201a494_8 e
example : tests check_4cc19201a494_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第二十四条（节选）　黄河流域设区的市、县（市、区）人民政府应当落实地下水超采综合治理方案，
同一记录办理事项核对
-/
def check_4cc19201a494_24 : Rule :=
  ⟨"黄河流域设区的市、县（市、区）人民政府应当", false, .actImplement, "地下水超采综合治理方案"⟩
theorem rule_4cc19201a494_24 (e : Evidence) :
    review check_4cc19201a494_24 e = .matched ↔ backed check_4cc19201a494_24 e :=
  matched_iff check_4cc19201a494_24 e
example : tests check_4cc19201a494_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第三条（节选）　少数民族公民应当履行宪法和法律规定的义务。
同一记录办理事项核对
-/
def check_07f843d22685_3 : Rule :=
  ⟨"少数民族公民应当", false, .actFulfill, "宪法和法律规定的义务"⟩
theorem rule_07f843d22685_3 (e : Evidence) :
    review check_07f843d22685_3 e = .matched ↔ backed check_07f843d22685_3 e :=
  matched_iff check_07f843d22685_3 e
example : tests check_07f843d22685_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第十一条（节选）　少数民族公民在维护自己合法权益的同时，应当遵守宪法和法律。
同一记录办理事项核对
-/
def check_07f843d22685_11 : Rule :=
  ⟨"少数民族公民在维护自己合法权益的同时，应当", false, .actObserve, "宪法和法律"⟩
theorem rule_07f843d22685_11 (e : Evidence) :
    review check_07f843d22685_11 e = .matched ↔ backed check_07f843d22685_11 e :=
  matched_iff check_07f843d22685_11 e
example : tests check_07f843d22685_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e73e90eb0
原文节选
第三十八条（节选）　用人单位应当遵守国家职业资格证书制度，
同一记录办理事项核对
-/
def check_c4e74e50d9c5_38 : Rule :=
  ⟨"用人单位应当", false, .actObserve, "国家职业资格证书制度"⟩
theorem rule_c4e74e50d9c5_38 (e : Evidence) :
    review check_c4e74e50d9c5_38 e = .matched ↔ backed check_c4e74e50d9c5_38 e :=
  matched_iff check_c4e74e50d9c5_38 e
example : tests check_c4e74e50d9c5_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第三十九条（节选）　广播电台、电视台播放广告节目应当遵守广告法律、法规，
同一记录办理事项核对
-/
def check_ea0cb3dc4372_39 : Rule :=
  ⟨"广播电台、电视台播放广告节目应当", false, .actObserve, "广告法律、法规"⟩
theorem rule_ea0cb3dc4372_39 (e : Evidence) :
    review check_ea0cb3dc4372_39 e = .matched ↔ backed check_ea0cb3dc4372_39 e :=
  matched_iff check_ea0cb3dc4372_39 e
example : tests check_ea0cb3dc4372_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第三十二条（节选）　开发区应当完善道路、能源、信息、供排水、治污、消防等基础设施；
同一记录办理事项核对
-/
def check_1674a4dea68b_32 : Rule :=
  ⟨"开发区应当", false, .actImprove, "道路、能源、信息、供排水、治污、消防等基础设施"⟩
theorem rule_1674a4dea68b_32 (e : Evidence) :
    review check_1674a4dea68b_32 e = .matched ↔ backed check_1674a4dea68b_32 e :=
  matched_iff check_1674a4dea68b_32 e
example : tests check_1674a4dea68b_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省开封城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87942176f
原文节选
第九条（节选）　开封市人民政府应当设立专家咨询库，
同一记录办理事项核对
-/
def check_56719b7be624_9 : Rule :=
  ⟨"开封市人民政府应当", false, .actCreate, "专家咨询库"⟩
theorem rule_56719b7be624_9 (e : Evidence) :
    review check_56719b7be624_9 e = .matched ↔ backed check_56719b7be624_9 e :=
  matched_iff check_56719b7be624_9 e
example : tests check_56719b7be624_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第三条（节选）　开展志愿服务活动，应当遵循自愿、无偿、平等、诚信、合法的原则，
同一记录办理事项核对
-/
def check_e57ef731a3a7_3 : Rule :=
  ⟨"开展志愿服务活动，应当", false, .actFollow, "自愿、无偿、平等、诚信、合法的原则"⟩
theorem rule_e57ef731a3a7_3 (e : Evidence) :
    review check_e57ef731a3a7_3 e = .matched ↔ backed check_e57ef731a3a7_3 e :=
  matched_iff check_e57ef731a3a7_3 e
example : tests check_e57ef731a3a7_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e592d7dd4
原文节选
第三条（节选）　技术贸易活动必须遵循自愿平等、互利有偿、诚实信用的原则，
同一记录办理事项核对
-/
def check_d08c58887238_3 : Rule :=
  ⟨"技术贸易活动必须", false, .actFollow, "自愿平等、互利有偿、诚实信用的原则"⟩
theorem rule_d08c58887238_3 (e : Evidence) :
    review check_d08c58887238_3 e = .matched ↔ backed check_d08c58887238_3 e :=
  matched_iff check_d08c58887238_3 e
example : tests check_d08c58887238_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文节选
第二条（节选）　政府投资建设项目以及与政府投资建设项目直接有关的建设、勘察、设计、施工、监理、采购、供货、咨询、代理等单位的财务收支，应当接受审计监督。
同一记录办理事项核对
-/
def check_53c7c4463d2e_2 : Rule :=
  ⟨"政府投资建设项目以及与政府投资建设项目直接有关的建设、勘察、设计、施工、监理、采购、供货、咨询、代理等单位的财务收支，应当", false, .actUndergo, "审计监督"⟩
theorem rule_53c7c4463d2e_2 (e : Evidence) :
    review check_53c7c4463d2e_2 e = .matched ↔ backed check_53c7c4463d2e_2 e :=
  matched_iff check_53c7c4463d2e_2 e
example : tests check_53c7c4463d2e_2 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文节选
第四条（节选）　审计机关实施政府投资建设项目审计，应当接受本级人大常委会的监督，
同一记录办理事项核对
-/
def check_53c7c4463d2e_4 : Rule :=
  ⟨"审计机关实施政府投资建设项目审计，应当", false, .actUndergo, "本级人大常委会的监督"⟩
theorem rule_53c7c4463d2e_4 (e : Evidence) :
    review check_53c7c4463d2e_4 e = .matched ↔ backed check_53c7c4463d2e_4 e :=
  matched_iff check_53c7c4463d2e_4 e
example : tests check_53c7c4463d2e_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第二十一条（节选）　数据资源开发利用应当遵守相关法律、法规，
同一记录办理事项核对
-/
def check_377cd21f679c_21 : Rule :=
  ⟨"数据资源开发利用应当", false, .actObserve, "相关法律、法规"⟩
theorem rule_377cd21f679c_21 (e : Evidence) :
    review check_377cd21f679c_21 e = .matched ↔ backed check_377cd21f679c_21 e :=
  matched_iff check_377cd21f679c_21 e
example : tests check_377cd21f679c_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第六十九条（节选）　在数字经济活动中收集和产生的数据涉及出境的，应当遵守数据安全管理的相关法律、法规，
同一记录办理事项核对
-/
def check_377cd21f679c_69 : Rule :=
  ⟨"在数字经济活动中收集和产生的数据涉及出境的，应当", false, .actObserve, "数据安全管理的相关法律、法规"⟩
theorem rule_377cd21f679c_69 (e : Evidence) :
    review check_377cd21f679c_69 e = .matched ↔ backed check_377cd21f679c_69 e :=
  matched_iff check_377cd21f679c_69 e
example : tests check_377cd21f679c_69 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省新乡潞简王墓保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df6d3a1e4c
原文节选
第六条（节选）　潞简王墓的保护和维修应当遵循不改变文物原状的原则，
同一记录办理事项核对
-/
def check_380f58847a3a_6 : Rule :=
  ⟨"潞简王墓的保护和维修应当", false, .actFollow, "不改变文物原状的原则"⟩
theorem rule_380f58847a3a_6 (e : Evidence) :
    review check_380f58847a3a_6 e = .matched ↔ backed check_380f58847a3a_6 e :=
  matched_iff check_380f58847a3a_6 e
example : tests check_380f58847a3a_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第九条（节选）　旅游者、旅游经营者和旅游从业人员应当遵守文明旅游公约，
同一记录办理事项核对
-/
def check_3a12a0ee0679_9 : Rule :=
  ⟨"旅游者、旅游经营者和旅游从业人员应当", false, .actObserve, "文明旅游公约"⟩
theorem rule_3a12a0ee0679_9 (e : Evidence) :
    review check_3a12a0ee0679_9 e = .matched ↔ backed check_3a12a0ee0679_9 e :=
  matched_iff check_3a12a0ee0679_9 e
example : tests check_3a12a0ee0679_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第十四条（节选）　组织编制旅游发展规划和旅游专项规划，应当召开论证会、评审会，
同一记录办理事项核对
-/
def check_3a12a0ee0679_14 : Rule :=
  ⟨"组织编制旅游发展规划和旅游专项规划，应当", false, .actConvene, "论证会、评审会"⟩
theorem rule_3a12a0ee0679_14 (e : Evidence) :
    review check_3a12a0ee0679_14 e = .matched ↔ backed check_3a12a0ee0679_14 e :=
  matched_iff check_3a12a0ee0679_14 e
example : tests check_3a12a0ee0679_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第三十六条（节选）　网络产品和服务提供者应当接受相关部门和社会的监督，
同一记录办理事项核对
-/
def check_fdb00678f43a_36 : Rule :=
  ⟨"网络产品和服务提供者应当", false, .actUndergo, "相关部门和社会的监督"⟩
theorem rule_fdb00678f43a_36 (e : Evidence) :
    review check_fdb00678f43a_36 e = .matched ↔ backed check_fdb00678f43a_36 e :=
  matched_iff check_fdb00678f43a_36 e
example : tests check_fdb00678f43a_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第二十六条（节选）　对无行为能力人和限制行为能力人负有监护责任的单位和个人，应当履行监护职责，
同一记录办理事项核对
-/
def check_af5eaa2da33e_26 : Rule :=
  ⟨"对无行为能力人和限制行为能力人负有监护责任的单位和个人，应当", false, .actFulfill, "监护职责"⟩
theorem rule_af5eaa2da33e_26 (e : Evidence) :
    review check_af5eaa2da33e_26 e = .matched ↔ backed check_af5eaa2da33e_26 e :=
  matched_iff check_af5eaa2da33e_26 e
example : tests check_af5eaa2da33e_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd98e366cc3
原文节选
第七条（节选）　从事婚前保健服务的医务人员，应当遵守职业道德，
同一记录办理事项核对
-/
def check_e2026acef7d8_7 : Rule :=
  ⟨"从事婚前保健服务的医务人员，应当", false, .actObserve, "职业道德"⟩
theorem rule_e2026acef7d8_7 (e : Evidence) :
    review check_e2026acef7d8_7 e = .matched ↔ backed check_e2026acef7d8_7 e :=
  matched_iff check_e2026acef7d8_7 e
example : tests check_e2026acef7d8_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文节选
第二十八条（节选）　机场管理机构、航空运输企业以及其他驻场单位应当遵守航班服务保障工作制度，
同一记录办理事项核对
-/
def check_4f52c375c26f_28 : Rule :=
  ⟨"机场管理机构、航空运输企业以及其他驻场单位应当", false, .actObserve, "航班服务保障工作制度"⟩
theorem rule_4f52c375c26f_28 (e : Evidence) :
    review check_4f52c375c26f_28 e = .matched ↔ backed check_4f52c375c26f_28 e :=
  matched_iff check_4f52c375c26f_28 e
example : tests check_4f52c375c26f_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省气候资源保护与开发利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164d43074736f9e
原文节选
第三十七条（节选）　气候资源开发利用应当遵守有关法律、法规，
同一记录办理事项核对
-/
def check_aa763e748043_37 : Rule :=
  ⟨"气候资源开发利用应当", false, .actObserve, "有关法律、法规"⟩
theorem rule_aa763e748043_37 (e : Evidence) :
    review check_aa763e748043_37 e = .matched ↔ backed check_aa763e748043_37 e :=
  matched_iff check_aa763e748043_37 e
example : tests check_aa763e748043_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841c4bf0145
原文节选
第二十六条（节选）　在通航河道中或者桥上进行水文监测作业时，应当设置明显标志，
同一记录办理事项核对
-/
def check_458597ad7836_26 : Rule :=
  ⟨"在通航河道中或者桥上进行水文监测作业时，应当", false, .actSetUp, "明显标志"⟩
theorem rule_458597ad7836_26 (e : Evidence) :
    review check_458597ad7836_26 e = .matched ↔ backed check_458597ad7836_26 e :=
  matched_iff check_458597ad7836_26 e
example : tests check_458597ad7836_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第三十六条（节选）　城镇污水集中处理设施的运营单位和污泥无害化处理处置单位应当遵循源头削减和全过程控制原则处理处置污泥，
同一记录办理事项核对
-/
def check_59572cad7cb7_36 : Rule :=
  ⟨"城镇污水集中处理设施的运营单位和污泥无害化处理处置单位应当", false, .actFollow, "源头削减和全过程控制原则处理处置污泥"⟩
theorem rule_59572cad7cb7_36 (e : Evidence) :
    review check_59572cad7cb7_36 e = .matched ↔ backed check_59572cad7cb7_36 e :=
  matched_iff check_59572cad7cb7_36 e
example : tests check_59572cad7cb7_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第二十九条（节选）　城乡建设、水利、能源、交通、通信、电力、生态保护、农业农村、林业、地质勘查、资源开发和其他领域的测绘活动，应当接受县级以上人民政府测绘地理信息主管部门的监督。
同一记录办理事项核对
-/
def check_8d56befcd458_29 : Rule :=
  ⟨"城乡建设、水利、能源、交通、通信、电力、生态保护、农业农村、林业、地质勘查、资源开发和其他领域的测绘活动，应当", false, .actUndergo, "县级以上人民政府测绘地理信息主管部门的监督"⟩
theorem rule_8d56befcd458_29 (e : Evidence) :
    review check_8d56befcd458_29 e = .matched ↔ backed check_8d56befcd458_29 e :=
  matched_iff check_8d56befcd458_29 e
example : tests check_8d56befcd458_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第三十六条（节选）　测绘单位应当建立健全质量管理体系，
同一记录办理事项核对
-/
def check_8d56befcd458_36 : Rule :=
  ⟨"测绘单位应当", false, .actBuildAndImprove, "质量管理体系"⟩
theorem rule_8d56befcd458_36 (e : Evidence) :
    review check_8d56befcd458_36 e = .matched ↔ backed check_8d56befcd458_36 e :=
  matched_iff check_8d56befcd458_36 e
example : tests check_8d56befcd458_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文节选
第三条（节选）　燃气工作应当遵循统筹规划、促进发展，
同一记录办理事项核对
-/
def check_1132a22bf4fd_3 : Rule :=
  ⟨"燃气工作应当", false, .actFollow, "统筹规划、促进发展"⟩
theorem rule_1132a22bf4fd_3 (e : Evidence) :
    review check_1132a22bf4fd_3 e = .matched ↔ backed check_1132a22bf4fd_3 e :=
  matched_iff check_1132a22bf4fd_3 e
example : tests check_1132a22bf4fd_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文节选
第二十二条（节选）　燃气经营企业应当建立服务质量保障体系，
同一记录办理事项核对
-/
def check_1132a22bf4fd_22 : Rule :=
  ⟨"燃气经营企业应当", false, .actBuild, "服务质量保障体系"⟩
theorem rule_1132a22bf4fd_22 (e : Evidence) :
    review check_1132a22bf4fd_22 e = .matched ↔ backed check_1132a22bf4fd_22 e :=
  matched_iff check_1132a22bf4fd_22 e
example : tests check_1132a22bf4fd_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第十条（节选）　广播、电视、报刊、网络等各类媒体应当开展社会治理公益宣传，
同一记录办理事项核对
-/
def check_414b8e932f98_10 : Rule :=
  ⟨"广播、电视、报刊、网络等各类媒体应当", false, .actCarryOut, "社会治理公益宣传"⟩
theorem rule_414b8e932f98_10 (e : Evidence) :
    review check_414b8e932f98_10 e = .matched ↔ backed check_414b8e932f98_10 e :=
  matched_iff check_414b8e932f98_10 e
example : tests check_414b8e932f98_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第六十八条（节选）　公民、企业事业单位、社会团体应当遵循诚信原则，
同一记录办理事项核对
-/
def check_414b8e932f98_68 : Rule :=
  ⟨"公民、企业事业单位、社会团体应当", false, .actFollow, "诚信原则"⟩
theorem rule_414b8e932f98_68 (e : Evidence) :
    review check_414b8e932f98_68 e = .matched ↔ backed check_414b8e932f98_68 e :=
  matched_iff check_414b8e932f98_68 e
example : tests check_414b8e932f98_68 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省禁止和限制不可降解一次性塑料制品规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e0e7157f18
原文节选
第十二条（节选）　县级以上人民政府及其有关部门、社会团体、企业事业单位、基层群众性自治组织等应当组织开展禁止、限制不可降解一次性塑料制品宣传活动，
同一记录办理事项核对
-/
def check_ac3f254e8c13_12 : Rule :=
  ⟨"县级以上人民政府及其有关部门、社会团体、企业事业单位、基层群众性自治组织等应当", false, .actOrganizeWork, "禁止、限制不可降解一次性塑料制品宣传活动"⟩
theorem rule_ac3f254e8c13_12 (e : Evidence) :
    review check_ac3f254e8c13_12 e = .matched ↔ backed check_ac3f254e8c13_12 e :=
  matched_iff check_ac3f254e8c13_12 e
example : tests check_ac3f254e8c13_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文节选
第十一条（节选）　报刊、广播、电视、互联网等媒体，应当开展多种形式的禁毒宣传，
同一记录办理事项核对
-/
def check_cfdbd5f9f651_11 : Rule :=
  ⟨"报刊、广播、电视、互联网等媒体，应当", false, .actCarryOut, "多种形式的禁毒宣传"⟩
theorem rule_cfdbd5f9f651_11 (e : Evidence) :
    review check_cfdbd5f9f651_11 e = .matched ↔ backed check_cfdbd5f9f651_11 e :=
  matched_iff check_cfdbd5f9f651_11 e
example : tests check_cfdbd5f9f651_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1afbc1149
原文节选
第十八条（节选）　公共宣传栏和城镇户外广告，应当安排一定比例的科普内容。
同一记录办理事项核对
-/
def check_0f80bf35f19a_18 : Rule :=
  ⟨"公共宣传栏和城镇户外广告，应当", false, .actArrange, "一定比例的科普内容"⟩
theorem rule_0f80bf35f19a_18 (e : Evidence) :
    review check_0f80bf35f19a_18 e = .matched ↔ backed check_0f80bf35f19a_18 e :=
  matched_iff check_0f80bf35f19a_18 e
example : tests check_0f80bf35f19a_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第三条（节选）　各级人民政府应当实施科教兴豫战略，
同一记录办理事项核对
-/
def check_5f8c0b41b568_3 : Rule :=
  ⟨"各级人民政府应当", false, .actApply, "科教兴豫战略"⟩
theorem rule_5f8c0b41b568_3 (e : Evidence) :
    review check_5f8c0b41b568_3 e = .matched ↔ backed check_5f8c0b41b568_3 e :=
  matched_iff check_5f8c0b41b568_3 e
example : tests check_5f8c0b41b568_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第三十条（节选）　科学技术工作者应当履行参加国家和本省现代化建设的义务，
同一记录办理事项核对
-/
def check_5f8c0b41b568_30 : Rule :=
  ⟨"科学技术工作者应当", false, .actFulfill, "参加国家和本省现代化建设的义务"⟩
theorem rule_5f8c0b41b568_30 (e : Evidence) :
    review check_5f8c0b41b568_30 e = .matched ↔ backed check_5f8c0b41b568_30 e :=
  matched_iff check_5f8c0b41b568_30 e
example : tests check_5f8c0b41b568_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第三条（节选）　保障老年人合法权益应当遵循政府主导、社会参与、全民行动的原则，
同一记录办理事项核对
-/
def check_74d5716a033c_3 : Rule :=
  ⟨"保障老年人合法权益应当", false, .actFollow, "政府主导、社会参与、全民行动的原则"⟩
theorem rule_74d5716a033c_3 (e : Evidence) :
    review check_74d5716a033c_3 e = .matched ↔ backed check_74d5716a033c_3 e :=
  matched_iff check_74d5716a033c_3 e
example : tests check_74d5716a033c_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第四十五条（节选）　各级人民政府及有关部门的服务窗口、城乡社区为民服务机构应当设置醒目的优待老年人标识，
同一记录办理事项核对
-/
def check_74d5716a033c_45 : Rule :=
  ⟨"各级人民政府及有关部门的服务窗口、城乡社区为民服务机构应当", false, .actSetUp, "醒目的优待老年人标识"⟩
theorem rule_74d5716a033c_45 (e : Evidence) :
    review check_74d5716a033c_45 e = .matched ↔ backed check_74d5716a033c_45 e :=
  matched_iff check_74d5716a033c_45 e
example : tests check_74d5716a033c_45 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0a177c81
原文节选
第十九条（节选）　有害作业单位必须接受职业病防治机构的监测。
同一记录办理事项核对
-/
def check_4b98b7353f48_19 : Rule :=
  ⟨"有害作业单位必须", false, .actUndergo, "职业病防治机构的监测"⟩
theorem rule_4b98b7353f48_19 (e : Evidence) :
    review check_4b98b7353f48_19 e = .matched ↔ backed check_4b98b7353f48_19 e :=
  matched_iff check_4b98b7353f48_19 e
example : tests check_4b98b7353f48_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文节选
第二十六条（节选）　新建、扩建、改建的建设项目涉及取水许可的，应当开展水资源论证，
同一记录办理事项核对
-/
def check_4e4c26197269_26 : Rule :=
  ⟨"新建、扩建、改建的建设项目涉及取水许可的，应当", false, .actCarryOut, "水资源论证"⟩
theorem rule_4e4c26197269_26 (e : Evidence) :
    review check_4e4c26197269_26 e = .matched ↔ backed check_4e4c26197269_26 e :=
  matched_iff check_4e4c26197269_26 e
example : tests check_4e4c26197269_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文节选
第二十二条（节选）　公民、法人和其他组织申请启动行政执法程序应当采取书面形式（包括数据电文形式）。
同一记录办理事项核对
-/
def check_65b80b004d44_22 : Rule :=
  ⟨"公民、法人和其他组织申请启动行政执法程序应当", false, .actTake, "书面形式（包括数据电文形式）"⟩
theorem rule_65b80b004d44_22 (e : Evidence) :
    review check_65b80b004d44_22 e = .matched ↔ backed check_65b80b004d44_22 e :=
  matched_iff check_65b80b004d44_22 e
example : tests check_65b80b004d44_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017670c405f076ac
原文节选
第七条（节选）　辅警招聘应当遵循公开、平等、竞争、择优的原则，
同一记录办理事项核对
-/
def check_7a31d4aad759_7 : Rule :=
  ⟨"辅警招聘应当", false, .actFollow, "公开、平等、竞争、择优的原则"⟩
theorem rule_7a31d4aad759_7 (e : Evidence) :
    review check_7a31d4aad759_7 e = .matched ↔ backed check_7a31d4aad759_7 e :=
  matched_iff check_7a31d4aad759_7 e
example : tests check_7a31d4aad759_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第十五条（节选）　商品交易市场和大型商场应当设置便于公众复验使用的计量器具。
同一记录办理事项核对
-/
def check_12406aee531a_15 : Rule :=
  ⟨"商品交易市场和大型商场应当", false, .actSetUp, "便于公众复验使用的计量器具"⟩
theorem rule_12406aee531a_15 (e : Evidence) :
    review check_12406aee531a_15 e = .matched ↔ backed check_12406aee531a_15 e :=
  matched_iff check_12406aee531a_15 e
example : tests check_12406aee531a_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第十六条（节选）　经营者应当配备示值清晰、准确度符合国家规定的计量器具。
同一记录办理事项核对
-/
def check_12406aee531a_16 : Rule :=
  ⟨"经营者应当", false, .actEquip, "示值清晰、准确度符合国家规定的计量器具"⟩
theorem rule_12406aee531a_16 (e : Evidence) :
    review check_12406aee531a_16 e = .matched ↔ backed check_12406aee531a_16 e :=
  matched_iff check_12406aee531a_16 e
example : tests check_12406aee531a_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文节选
第三十条（节选）　邮政企业、快递企业应当落实安全生产主体责任，
同一记录办理事项核对
-/
def check_4bce119aadf3_30 : Rule :=
  ⟨"邮政企业、快递企业应当", false, .actImplement, "安全生产主体责任"⟩
theorem rule_4bce119aadf3_30 (e : Evidence) :
    review check_4bce119aadf3_30 e = .matched ↔ backed check_4bce119aadf3_30 e :=
  matched_iff check_4bce119aadf3_30 e
example : tests check_4bce119aadf3_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《河南省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b333cbaad06f4
原文节选
第十条（节选）　报刊、广播、电视等新闻媒体和网络等新媒体应当开展革命老区公益宣传，
同一记录办理事项核对
-/
def check_55b46a71c163_10 : Rule :=
  ⟨"报刊、广播、电视等新闻媒体和网络等新媒体应当", false, .actCarryOut, "革命老区公益宣传"⟩
theorem rule_55b46a71c163_10 (e : Evidence) :
    review check_55b46a71c163_10 e = .matched ↔ backed check_55b46a71c163_10 e :=
  matched_iff check_55b46a71c163_10 e
example : tests check_55b46a71c163_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省高标准粮田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4d53b23dc
原文节选
第二十三条（节选）　县级以上人民政府应当建立高标准粮田设施维护修复机制，
同一记录办理事项核对
-/
def check_5a858afb2679_23 : Rule :=
  ⟨"县级以上人民政府应当", false, .actBuild, "高标准粮田设施维护修复机制"⟩
theorem rule_5a858afb2679_23 (e : Evidence) :
    review check_5a858afb2679_23 e = .matched ↔ backed check_5a858afb2679_23 e :=
  matched_iff check_5a858afb2679_23 e
example : tests check_5a858afb2679_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第十六条（节选）　机关和社会组织储备物资、群众备料应当落实储备地点、数量和运输措施。
同一记录办理事项核对
-/
def check_ae42efeacc0d_16 : Rule :=
  ⟨"机关和社会组织储备物资、群众备料应当", false, .actImplement, "储备地点、数量和运输措施"⟩
theorem rule_ae42efeacc0d_16 (e : Evidence) :
    review check_ae42efeacc0d_16 e = .matched ↔ backed check_ae42efeacc0d_16 e :=
  matched_iff check_ae42efeacc0d_16 e
example : tests check_ae42efeacc0d_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第二十八条（节选）　支持知识产权金融创新，开展与知识产权交易联动的质押融资新服务，知识产权服务机构可以采取参股入股等新型合作模式直接参与创新创业。
同一记录可选事项核对
-/
def check_031ee4911312_28 : Rule :=
  ⟨"支持知识产权金融创新，开展与知识产权交易联动的质押融资新服务，知识产权服务机构可以", true, .actTake, "参股入股等新型合作模式直接参与创新创业"⟩
theorem rule_031ee4911312_28 (e : Evidence) :
    review check_031ee4911312_28 e = .matched ↔ backed check_031ee4911312_28 e :=
  matched_iff check_031ee4911312_28 e
example : tests check_031ee4911312_28 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第六十条（节选）　自主创新示范区应当建立合作协调、联动执法的工作机制,实施集中统一的综合行政执法。
同一记录办理事项核对
-/
def check_031ee4911312_60 : Rule :=
  ⟨"自主创新示范区应当", false, .actBuild, "合作协调、联动执法的工作机制,实施集中统一的综合行政执法"⟩
theorem rule_031ee4911312_60 (e : Evidence) :
    review check_031ee4911312_60 e = .matched ↔ backed check_031ee4911312_60 e :=
  matched_iff check_031ee4911312_60 e
example : tests check_031ee4911312_60 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
