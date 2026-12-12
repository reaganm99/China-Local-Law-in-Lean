import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第七十二条（节选）　省和设区的市、自治州人民代表大会常务委员会组成人员五人以上联名，县级人民代表大会常务委员会组成人员三人以上联名，可以书面向常务委员会提出对本级人民政府及其部门、监察委员会、人民法院、人民检察院的质询案。
可选程序对象核对
-/
def check_c8f68368cb0a_72 : Rule := ⟨"省和设区的市、自治州人民代表大会常务委员会组成人员五人以上联名，县级人民代表大会常务委员会组成人员三人以上联名，", .permission, some "书面", "常务委员会", "提出", "对本级人民政府及其部门、监察委员会、人民法院、人民检察院的质询案"⟩
theorem rule_c8f68368cb0a_72 (e : Evidence) (c : Claim) :
    review check_c8f68368cb0a_72 e c = .matched ↔ matchesRule check_c8f68368cb0a_72 e c :=
  matches_iff check_c8f68368cb0a_72 e c
example : tests check_c8f68368cb0a_72 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第八十六条（节选）　县级以上地方各级人民政府、监察委员会、人民法院、人民检察院，可以向本级人民代表大会常务委员会提出对本实施办法第八十五条所列国家机关工作人员的撤职案。
可选程序对象核对
-/
def check_c8f68368cb0a_86 : Rule := ⟨"县级以上地方各级人民政府、监察委员会、人民法院、人民检察院，", .permission, none, "本级人民代表大会常务委员会", "提出", "对本实施办法第八十五条所列国家机关工作人员的撤职案"⟩
theorem rule_c8f68368cb0a_86 (e : Evidence) (c : Claim) :
    review check_c8f68368cb0a_86 e c = .matched ↔ matchesRule check_c8f68368cb0a_86 e c :=
  matches_iff check_c8f68368cb0a_86 e c
example : tests check_c8f68368cb0a_86 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第十八条（节选）　在河道管理范围内进行采砂活动，应当向有管辖权的水行政主管部门申请办理河道采砂许可证、缴纳砂石资源费。
义务接收对象核对
-/
def check_86573cdf3649_18 : Rule := ⟨"在河道管理范围内进行采砂活动，", .obligation, none, "有管辖权的水行政主管部门", "申请", "办理河道采砂许可证、缴纳砂石资源费"⟩
theorem rule_86573cdf3649_18 (e : Evidence) (c : Claim) :
    review check_86573cdf3649_18 e c = .matched ↔ matchesRule check_86573cdf3649_18 e c :=
  matches_iff check_86573cdf3649_18 e c
example : tests check_86573cdf3649_18 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第二十三条（节选）　省人民代表大会主席团可以向省人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_1760ab9b4aa8_23 : Rule := ⟨"省人民代表大会主席团", .permission, none, "省人民代表大会", "提出", "地方性法规案"⟩
theorem rule_1760ab9b4aa8_23 (e : Evidence) (c : Claim) :
    review check_1760ab9b4aa8_23 e c = .matched ↔ matchesRule check_1760ab9b4aa8_23 e c :=
  matches_iff check_1760ab9b4aa8_23 e c
example : tests check_1760ab9b4aa8_23 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第三十五条（节选）　常务委员会主任会议可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_1760ab9b4aa8_35 : Rule := ⟨"常务委员会主任会议", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_1760ab9b4aa8_35 (e : Evidence) (c : Claim) :
    review check_1760ab9b4aa8_35 e c = .matched ↔ matchesRule check_1760ab9b4aa8_35 e c :=
  matches_iff check_1760ab9b4aa8_35 e c
example : tests check_1760ab9b4aa8_35 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文节选
第二十五条（节选）　在省人民代表大会闭会期间，省长可以向省人民代表大会常务委员会提出撤销个别副省长职务的议案。
可选程序对象核对
-/
def check_18882679a19f_25 : Rule := ⟨"在省人民代表大会闭会期间，省长", .permission, none, "省人民代表大会常务委员会", "提出", "撤销个别副省长职务的议案"⟩
theorem rule_18882679a19f_25 (e : Evidence) (c : Claim) :
    review check_18882679a19f_25 e c = .matched ↔ matchesRule check_18882679a19f_25 e c :=
  matches_iff check_18882679a19f_25 e c
example : tests check_18882679a19f_25 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第四十一条（节选）　省人民代表大会每年举行会议的时候，省人民政府应当向会议提出关于上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案，
义务接收对象核对
-/
def check_9e9f764b8b56_41 : Rule := ⟨"省人民代表大会每年举行会议的时候，省人民政府", .obligation, none, "会议", "提出", "关于上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案"⟩
theorem rule_9e9f764b8b56_41 (e : Evidence) (c : Claim) :
    review check_9e9f764b8b56_41 e c = .matched ↔ matchesRule check_9e9f764b8b56_41 e c :=
  matches_iff check_9e9f764b8b56_41 e c
example : tests check_9e9f764b8b56_41 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第五十二条（节选）　各代表团在审议议案和工作报告时，代表可以向有关的机关提出询问，
可选程序对象核对
-/
def check_9e9f764b8b56_52 : Rule := ⟨"各代表团在审议议案和工作报告时，代表", .permission, none, "有关的机关", "提出", "询问"⟩
theorem rule_9e9f764b8b56_52 (e : Evidence) (c : Claim) :
    review check_9e9f764b8b56_52 e c = .matched ↔ matchesRule check_9e9f764b8b56_52 e c :=
  matches_iff check_9e9f764b8b56_52 e c
example : tests check_9e9f764b8b56_52 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《四川省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164361906ef75bd
原文节选
第十四条（节选）　未列入国务院农业主管部门非主要农作物登记目录的品种，符合特异性、一致性、稳定性要求的，选育者可以向省人民政府农业主管部门申请认定。
可选程序对象核对
-/
def check_8eec834cef52_14 : Rule := ⟨"未列入国务院农业主管部门非主要农作物登记目录的品种，符合特异性、一致性、稳定性要求的，选育者", .permission, none, "省人民政府农业主管部门", "申请", "认定"⟩
theorem rule_8eec834cef52_14 (e : Evidence) (c : Claim) :
    review check_8eec834cef52_14 e c = .matched ↔ matchesRule check_8eec834cef52_14 e c :=
  matches_iff check_8eec834cef52_14 e c
example : tests check_8eec834cef52_14 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《四川省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656aecbb620808
原文节选
第二十条（节选）　权益人追索劳动报酬、报名费、风险金、保证金等费用，可以向劳动和社会保障行政部门申请追查，
可选程序对象核对
-/
def check_30f10677ce82_20 : Rule := ⟨"权益人追索劳动报酬、报名费、风险金、保证金等费用，", .permission, none, "劳动和社会保障行政部门", "申请", "追查"⟩
theorem rule_30f10677ce82_20 (e : Evidence) (c : Claim) :
    review check_30f10677ce82_20 e c = .matched ↔ matchesRule check_30f10677ce82_20 e c :=
  matches_iff check_30f10677ce82_20 e c
example : tests check_30f10677ce82_20 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第一百零五条（节选）　对嘉陵江流域污染环境、破坏生态，损害公共利益的行为，法律规定的机关和符合条件的社会组织可以依法向人民法院提起诉讼。
可选程序对象核对
-/
def check_2776517efd7d_105 : Rule := ⟨"对嘉陵江流域污染环境、破坏生态，损害公共利益的行为，法律规定的机关和符合条件的社会组织", .permission, some "依法", "人民法院", "提起", "诉讼"⟩
theorem rule_2776517efd7d_105 (e : Evidence) (c : Claim) :
    review check_2776517efd7d_105 e c = .matched ↔ matchesRule check_2776517efd7d_105 e c :=
  matches_iff check_2776517efd7d_105 e c
example : tests check_2776517efd7d_105 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文节选
第二十二条（节选）　采取登记保存措施,应当向当事人出具登记保存物品清单。
义务接收对象核对
-/
def check_4e3d0b87b23a_22 : Rule := ⟨"采取登记保存措施,", .obligation, none, "当事人", "出具", "登记保存物品清单"⟩
theorem rule_4e3d0b87b23a_22 (e : Evidence) (c : Claim) :
    review check_4e3d0b87b23a_22 e c = .matched ↔ matchesRule check_4e3d0b87b23a_22 e c :=
  matches_iff check_4e3d0b87b23a_22 e c
example : tests check_4e3d0b87b23a_22 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第五十六条（节选）　移民也可以依法向人民法院提起诉讼。
可选程序对象核对
-/
def check_eec87d4dc73c_56 : Rule := ⟨"移民也", .permission, some "依法", "人民法院", "提起", "诉讼"⟩
theorem rule_eec87d4dc73c_56 (e : Evidence) (c : Claim) :
    review check_eec87d4dc73c_56 e c = .matched ↔ matchesRule check_eec87d4dc73c_56 e c :=
  matches_iff check_eec87d4dc73c_56 e c
example : tests check_eec87d4dc73c_56 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《四川省就业创业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f3d1c60aa
原文节选
第五条（节选）　用人单位应当向劳动者提供公平的就业机会和平等的劳动条件，
义务接收对象核对
-/
def check_d6911ad3f3a7_5 : Rule := ⟨"用人单位", .obligation, none, "劳动者", "提供", "公平的就业机会和平等的劳动条件"⟩
theorem rule_d6911ad3f3a7_5 (e : Evidence) (c : Claim) :
    review check_d6911ad3f3a7_5 e c = .matched ↔ matchesRule check_d6911ad3f3a7_5 e c :=
  matches_iff check_d6911ad3f3a7_5 e c
example : tests check_d6911ad3f3a7_5 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第四十条（节选）　单位和个人用水应当向供水单位提出申请，
义务接收对象核对
-/
def check_1bf635de57c3_40 : Rule := ⟨"单位和个人用水", .obligation, none, "供水单位", "提出", "申请"⟩
theorem rule_1bf635de57c3_40 (e : Evidence) (c : Claim) :
    review check_1bf635de57c3_40 e c = .matched ↔ matchesRule check_1bf635de57c3_40 e c :=
  matches_iff check_1bf635de57c3_40 e c
example : tests check_1bf635de57c3_40 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《四川省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db90c3e63687d
原文节选
第十一条（节选）　经营烟草制品批发业务的企业，应当依法向省烟草专卖行政主管部门提出申请，
义务接收对象核对
-/
def check_faf0861f09f6_11 : Rule := ⟨"经营烟草制品批发业务的企业，", .obligation, some "依法", "省烟草专卖行政主管部门", "提出", "申请"⟩
theorem rule_faf0861f09f6_11 (e : Evidence) (c : Claim) :
    review check_faf0861f09f6_11 e c = .matched ↔ matchesRule check_faf0861f09f6_11 e c :=
  matches_iff check_faf0861f09f6_11 e c
example : tests check_faf0861f09f6_11 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第十一条（节选）　公民、法人和其他组织可以向当地文化主管部门提供非物质文化遗产线索和资料，
可选程序对象核对
-/
def check_250e377c926c_11 : Rule := ⟨"公民、法人和其他组织", .permission, none, "当地文化主管部门", "提供", "非物质文化遗产线索和资料"⟩
theorem rule_250e377c926c_11 (e : Evidence) (c : Claim) :
    review check_250e377c926c_11 e c = .matched ↔ matchesRule check_250e377c926c_11 e c :=
  matches_iff check_250e377c926c_11 e c
example : tests check_250e377c926c_11 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第十七条（节选）　未作规定又确需委托征收的，执收单位应当向同级财政部门申请，
义务接收对象核对
-/
def check_9285a0a8458d_17 : Rule := ⟨"未作规定又确需委托征收的，执收单位", .obligation, none, "同级财政部门", "申请", ""⟩
theorem rule_9285a0a8458d_17 (e : Evidence) (c : Claim) :
    review check_9285a0a8458d_17 e c = .matched ↔ matchesRule check_9285a0a8458d_17 e c :=
  matches_iff check_9285a0a8458d_17 e c
example : tests check_9285a0a8458d_17 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第二十四条（节选）　缴款义务人符合法律、法规、规章规定中有关缓征、减征、免征非税收入条件的，可以向执收单位提出申请，
可选程序对象核对
-/
def check_9285a0a8458d_24 : Rule := ⟨"缴款义务人符合法律、法规、规章规定中有关缓征、减征、免征非税收入条件的，", .permission, none, "执收单位", "提出", "申请"⟩
theorem rule_9285a0a8458d_24 (e : Evidence) (c : Claim) :
    review check_9285a0a8458d_24 e c = .matched ↔ matchesRule check_9285a0a8458d_24 e c :=
  matches_iff check_9285a0a8458d_24 e c
example : tests check_9285a0a8458d_24 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第六条（节选）　根据本级人民代表大会常务委员会主任会议的授权，可以向本级人民代表大会常务委员会报告预算执行情况、预算调整方案和决算草案审查以及预算执行监督等工作。
可选程序对象核对
-/
def check_d224da2c6165_6 : Rule := ⟨"根据本级人民代表大会常务委员会主任会议的授权，", .permission, none, "本级人民代表大会常务委员会", "报告", "预算执行情况、预算调整方案和决算草案审查以及预算执行监督等工作"⟩
theorem rule_d224da2c6165_6 (e : Evidence) (c : Claim) :
    review check_d224da2c6165_6 e c = .matched ↔ matchesRule check_d224da2c6165_6 e c :=
  matches_iff check_d224da2c6165_6 e c
example : tests check_d224da2c6165_6 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
