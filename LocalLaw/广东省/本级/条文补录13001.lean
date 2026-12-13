import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第四十条（节选）　省人民代表大会补选常务委员会主任、副主任、秘书长、委员，省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长时，候选人数可以多于应选人数，也可以同应选人数相等。
同句分段核对可选行为与可选行为
-/
def check_716516e12e56_40 : Rule :=
  ⟨⟨"省人民代表大会补选常务委员会主任、副主任、秘书长、委员，省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长时，候选人数", .option, "多于应选人数"⟩, ⟨"也", .option, "同应选人数相等"⟩⟩
theorem rule_716516e12e56_40 (a b : Evidence) :
    review check_716516e12e56_40 a b =
      (interpret check_716516e12e56_40.first.mode .yes, interpret check_716516e12e56_40.second.mode .yes) ↔
      (a.applies check_716516e12e56_40.first = .yes ∧ a.occurrence check_716516e12e56_40.first = .yes) ∧
      (b.applies check_716516e12e56_40.second = .yes ∧ b.occurrence check_716516e12e56_40.second = .yes) :=
  review_iff check_716516e12e56_40 a b
example : tests check_716516e12e56_40 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文节选
第十四条（节选）　用工管理台账应当至少保存两年，职工名册、录用登记应当至少保存至劳动者离职后两年。
同句分段核对义务与义务
-/
def check_65bb8addd3c0_14 : Rule :=
  ⟨⟨"用工管理台账", .duty, "至少保存两年"⟩, ⟨"职工名册、录用登记", .duty, "至少保存至劳动者离职后两年"⟩⟩
theorem rule_65bb8addd3c0_14 (a b : Evidence) :
    review check_65bb8addd3c0_14 a b =
      (interpret check_65bb8addd3c0_14.first.mode .yes, interpret check_65bb8addd3c0_14.second.mode .yes) ↔
      (a.applies check_65bb8addd3c0_14.first = .yes ∧ a.occurrence check_65bb8addd3c0_14.first = .yes) ∧
      (b.applies check_65bb8addd3c0_14.second = .yes ∧ b.occurrence check_65bb8addd3c0_14.second = .yes) :=
  review_iff check_65bb8addd3c0_14 a b
example : tests check_65bb8addd3c0_14 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文节选
第五十条（节选）　依法被责令停止生产、销售、进口的化妆品，市场监督管理部门应当同时责令停止发布该化妆品的广告，任何单位或者个人不得发布该化妆品的广告。
同句分段核对义务与禁止
-/
def check_da649505dfcc_50 : Rule :=
  ⟨⟨"依法被责令停止生产、销售、进口的化妆品，市场监督管理部门", .duty, "同时责令停止发布该化妆品的广告"⟩, ⟨"任何单位或者个人", .ban, "发布该化妆品的广告"⟩⟩
theorem rule_da649505dfcc_50 (a b : Evidence) :
    review check_da649505dfcc_50 a b =
      (interpret check_da649505dfcc_50.first.mode .yes, interpret check_da649505dfcc_50.second.mode .yes) ↔
      (a.applies check_da649505dfcc_50.first = .yes ∧ a.occurrence check_da649505dfcc_50.first = .yes) ∧
      (b.applies check_da649505dfcc_50.second = .yes ∧ b.occurrence check_da649505dfcc_50.second = .yes) :=
  review_iff check_da649505dfcc_50 a b
example : tests check_da649505dfcc_50 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文节选
第十八条（节选）　县级以上人民政府、监察委员会、人民法院、人民检察院认为本级人民代表大会常务委员会接受备案的规范性文件有本条例第十四条、第十五条、第十六条所列情形之一的，可以向本级人民代表大会常务委员会书面提出审查要求；各级人民代表大会常务委员会认为上一级人民代表大会常务委员会接受备案的规范性文件有本条例第十四条、第十五条、第十六条所列情形之一的，可以向该级人民代表大会常务委员会书面提出审查要求。
同句分段核对可选行为与可选行为
-/
def check_b392c501fc4c_18 : Rule :=
  ⟨⟨"县级以上人民政府、监察委员会、人民法院、人民检察院认为本级人民代表大会常务委员会接受备案的规范性文件有本条例第十四条、第十五条、第十六条所列情形之一的，", .option, "向本级人民代表大会常务委员会书面提出审查要求"⟩, ⟨"各级人民代表大会常务委员会认为上一级人民代表大会常务委员会接受备案的规范性文件有本条例第十四条、第十五条、第十六条所列情形之一的，", .option, "向该级人民代表大会常务委员会书面提出审查要求"⟩⟩
theorem rule_b392c501fc4c_18 (a b : Evidence) :
    review check_b392c501fc4c_18 a b =
      (interpret check_b392c501fc4c_18.first.mode .yes, interpret check_b392c501fc4c_18.second.mode .yes) ↔
      (a.applies check_b392c501fc4c_18.first = .yes ∧ a.occurrence check_b392c501fc4c_18.first = .yes) ∧
      (b.applies check_b392c501fc4c_18.second = .yes ∧ b.occurrence check_b392c501fc4c_18.second = .yes) :=
  review_iff check_b392c501fc4c_18 a b
example : tests check_b392c501fc4c_18 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广东省地理标志条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533b37dcb7c49
原文节选
第二十条（节选）　地理标志专用标志合法使用人不得在保护公告的产地范围外生产的产品上使用地理标志专用标志，不得在保护公告的产品品种以外的产品品种上使用地理标志专用标志。
同句分段核对禁止与禁止
-/
def check_10d10634e36c_20 : Rule :=
  ⟨⟨"地理标志专用标志合法使用人", .ban, "在保护公告的产地范围外生产的产品上使用地理标志专用标志"⟩, ⟨"", .ban, "在保护公告的产品品种以外的产品品种上使用地理标志专用标志"⟩⟩
theorem rule_10d10634e36c_20 (a b : Evidence) :
    review check_10d10634e36c_20 a b =
      (interpret check_10d10634e36c_20.first.mode .yes, interpret check_10d10634e36c_20.second.mode .yes) ↔
      (a.applies check_10d10634e36c_20.first = .yes ∧ a.occurrence check_10d10634e36c_20.first = .yes) ∧
      (b.applies check_10d10634e36c_20.second = .yes ∧ b.occurrence check_10d10634e36c_20.second = .yes) :=
  review_iff check_10d10634e36c_20 a b
example : tests check_10d10634e36c_20 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《广东省城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d21c55931da
原文节选
第十八条（节选）　工程建设项目的附属绿化工程应当与主体工程同时完成；确因不可抗力等特殊原因不能同时完成的，完成时间不得迟于不可抗力结束后植物种植的下一个周期。
同句分段核对义务与禁止
-/
def check_1048d414593e_18 : Rule :=
  ⟨⟨"工程建设项目的附属绿化工程", .duty, "与主体工程同时完成"⟩, ⟨"确因不可抗力等特殊原因不能同时完成的，完成时间", .ban, "迟于不可抗力结束后植物种植的下一个周期"⟩⟩
theorem rule_1048d414593e_18 (a b : Evidence) :
    review check_1048d414593e_18 a b =
      (interpret check_1048d414593e_18.first.mode .yes, interpret check_1048d414593e_18.second.mode .yes) ↔
      (a.applies check_1048d414593e_18.first = .yes ∧ a.occurrence check_1048d414593e_18.first = .yes) ∧
      (b.applies check_1048d414593e_18.second = .yes ∧ b.occurrence check_1048d414593e_18.second = .yes) :=
  review_iff check_1048d414593e_18 a b
example : tests check_1048d414593e_18 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第七十条（节选）　报刊、电台、电视台等新闻单位应当逐步开辟残疾人专栏或者专题节目，电视新闻和其他影视节目应当逐步采用中文字幕和手语翻译。
同句分段核对义务与义务
-/
def check_effc2d126e0f_70 : Rule :=
  ⟨⟨"报刊、电台、电视台等新闻单位", .duty, "逐步开辟残疾人专栏或者专题节目"⟩, ⟨"电视新闻和其他影视节目", .duty, "逐步采用中文字幕和手语翻译"⟩⟩
theorem rule_effc2d126e0f_70 (a b : Evidence) :
    review check_effc2d126e0f_70 a b =
      (interpret check_effc2d126e0f_70.first.mode .yes, interpret check_effc2d126e0f_70.second.mode .yes) ↔
      (a.applies check_effc2d126e0f_70.first = .yes ∧ a.occurrence check_effc2d126e0f_70.first = .yes) ∧
      (b.applies check_effc2d126e0f_70.second = .yes ∧ b.occurrence check_effc2d126e0f_70.second = .yes) :=
  review_iff check_effc2d126e0f_70 a b
example : tests check_effc2d126e0f_70 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第六十二条（节选）　任何单位和个人有权向监管部门投诉举报市场主体违法行为，有权对监管部门及其工作人员的市场监管行为进行申诉或者检举。
同句分段核对权利与权利
-/
def check_4dc9ee201108_62 : Rule :=
  ⟨⟨"任何单位和个人", .right, "向监管部门投诉举报市场主体违法行为"⟩, ⟨"", .right, "对监管部门及其工作人员的市场监管行为进行申诉或者检举"⟩⟩
theorem rule_4dc9ee201108_62 (a b : Evidence) :
    review check_4dc9ee201108_62 a b =
      (interpret check_4dc9ee201108_62.first.mode .yes, interpret check_4dc9ee201108_62.second.mode .yes) ↔
      (a.applies check_4dc9ee201108_62.first = .yes ∧ a.occurrence check_4dc9ee201108_62.first = .yes) ∧
      (b.applies check_4dc9ee201108_62.second = .yes ∧ b.occurrence check_4dc9ee201108_62.second = .yes) :=
  review_iff check_4dc9ee201108_62 a b
example : tests check_4dc9ee201108_62 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文节选
第二十九条（节选）　登记参加选举的村民和代写人进入秘密写票处写票，其他人不得围观；任何人不得亮票、拍摄选票或者在选票上做记号。
同句分段核对禁止与禁止
-/
def check_d7af62f10d57_29 : Rule :=
  ⟨⟨"登记参加选举的村民和代写人进入秘密写票处写票，其他人", .ban, "围观"⟩, ⟨"任何人", .ban, "亮票、拍摄选票或者在选票上做记号"⟩⟩
theorem rule_d7af62f10d57_29 (a b : Evidence) :
    review check_d7af62f10d57_29 a b =
      (interpret check_d7af62f10d57_29.first.mode .yes, interpret check_d7af62f10d57_29.second.mode .yes) ↔
      (a.applies check_d7af62f10d57_29.first = .yes ∧ a.occurrence check_d7af62f10d57_29.first = .yes) ∧
      (b.applies check_d7af62f10d57_29.second = .yes ∧ b.occurrence check_d7af62f10d57_29.second = .yes) :=
  review_iff check_d7af62f10d57_29 a b
example : tests check_d7af62f10d57_29 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《广东省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dea92f1d71
原文节选
第三十五条（节选）　生产建设项目主管部门对生产建设项目进行监督检查时，应当同时检查水土保持方案的落实情况，发现问题应当要求生产建设单位进行整改或者采取补救措施，并及时通报同级水行政主管部门。
同句分段核对义务与义务
-/
def check_ffbf3ebc24fb_35 : Rule :=
  ⟨⟨"生产建设项目主管部门对生产建设项目进行监督检查时，", .duty, "同时检查水土保持方案的落实情况"⟩, ⟨"发现问题", .duty, "要求生产建设单位进行整改或者采取补救措施，并及时通报同级水行政主管部门"⟩⟩
theorem rule_ffbf3ebc24fb_35 (a b : Evidence) :
    review check_ffbf3ebc24fb_35 a b =
      (interpret check_ffbf3ebc24fb_35.first.mode .yes, interpret check_ffbf3ebc24fb_35.second.mode .yes) ↔
      (a.applies check_ffbf3ebc24fb_35.first = .yes ∧ a.occurrence check_ffbf3ebc24fb_35.first = .yes) ∧
      (b.applies check_ffbf3ebc24fb_35.second = .yes ∧ b.occurrence check_ffbf3ebc24fb_35.second = .yes) :=
  review_iff check_ffbf3ebc24fb_35 a b
example : tests check_ffbf3ebc24fb_35 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第四十条（节选）　涉河建设项目的行政主管部门对建设项目进行监督检查时，应当同时检查经批准的河道管理范围工程建设方案的落实情况，发现问题应当责令建设单位进行整改或者采取补救措施，并及时通报同级水行政主管部门。
同句分段核对义务与义务
-/
def check_0a4d2fb00dff_40 : Rule :=
  ⟨⟨"涉河建设项目的行政主管部门对建设项目进行监督检查时，", .duty, "同时检查经批准的河道管理范围工程建设方案的落实情况"⟩, ⟨"发现问题", .duty, "责令建设单位进行整改或者采取补救措施，并及时通报同级水行政主管部门"⟩⟩
theorem rule_0a4d2fb00dff_40 (a b : Evidence) :
    review check_0a4d2fb00dff_40 a b =
      (interpret check_0a4d2fb00dff_40.first.mode .yes, interpret check_0a4d2fb00dff_40.second.mode .yes) ↔
      (a.applies check_0a4d2fb00dff_40.first = .yes ∧ a.occurrence check_0a4d2fb00dff_40.first = .yes) ∧
      (b.applies check_0a4d2fb00dff_40.second = .yes ∧ b.occurrence check_0a4d2fb00dff_40.second = .yes) :=
  review_iff check_0a4d2fb00dff_40 a b
example : tests check_0a4d2fb00dff_40 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第二十七条（节选）　食品、副食品、果菜加工腌制、饲料生产用盐应当使用碘盐，所需的碘盐应当从当地持有食盐批发许可证的企业购进。
同句分段核对义务与义务
-/
def check_c7a0b5ac66f3_27 : Rule :=
  ⟨⟨"食品、副食品、果菜加工腌制、饲料生产用盐", .duty, "使用碘盐"⟩, ⟨"所需的碘盐", .duty, "从当地持有食盐批发许可证的企业购进"⟩⟩
theorem rule_c7a0b5ac66f3_27 (a b : Evidence) :
    review check_c7a0b5ac66f3_27 a b =
      (interpret check_c7a0b5ac66f3_27.first.mode .yes, interpret check_c7a0b5ac66f3_27.second.mode .yes) ↔
      (a.applies check_c7a0b5ac66f3_27.first = .yes ∧ a.occurrence check_c7a0b5ac66f3_27.first = .yes) ∧
      (b.applies check_c7a0b5ac66f3_27.second = .yes ∧ b.occurrence check_c7a0b5ac66f3_27.second = .yes) :=
  review_iff check_c7a0b5ac66f3_27 a b
example : tests check_c7a0b5ac66f3_27 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3a67e12db
原文节选
第三十六条（节选）　社会科学普及经费和社会组织、个人资助社会科学普及事业的财产，应当用于社会科学普及事业，任何单位或者个人不得挤占、截留、挪用。
同句分段核对义务与禁止
-/
def check_c2e25f8bfe74_36 : Rule :=
  ⟨⟨"社会科学普及经费和社会组织、个人资助社会科学普及事业的财产，", .duty, "用于社会科学普及事业"⟩, ⟨"任何单位或者个人", .ban, "挤占、截留、挪用"⟩⟩
theorem rule_c2e25f8bfe74_36 (a b : Evidence) :
    review check_c2e25f8bfe74_36 a b =
      (interpret check_c2e25f8bfe74_36.first.mode .yes, interpret check_c2e25f8bfe74_36.second.mode .yes) ↔
      (a.applies check_c2e25f8bfe74_36.first = .yes ∧ a.occurrence check_c2e25f8bfe74_36.first = .yes) ∧
      (b.applies check_c2e25f8bfe74_36.second = .yes ∧ b.occurrence check_c2e25f8bfe74_36.second = .yes) :=
  review_iff check_c2e25f8bfe74_36 a b
example : tests check_c2e25f8bfe74_36 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第十三条（节选）　国有、集体企业依照本条例改组为股份合作企业的，改组前，应当按照国家法律、法规有关规定进行资产评估、产权界定，改组方案应当经企业职工代表大会讨论通过并报有关主管部门审查批准。
同句分段核对义务与义务
-/
def check_6cddcc966663_13 : Rule :=
  ⟨⟨"国有、集体企业依照本条例改组为股份合作企业的，改组前，", .duty, "按照国家法律、法规有关规定进行资产评估、产权界定"⟩, ⟨"改组方案", .duty, "经企业职工代表大会讨论通过并报有关主管部门审查批准"⟩⟩
theorem rule_6cddcc966663_13 (a b : Evidence) :
    review check_6cddcc966663_13 a b =
      (interpret check_6cddcc966663_13.first.mode .yes, interpret check_6cddcc966663_13.second.mode .yes) ↔
      (a.applies check_6cddcc966663_13.first = .yes ∧ a.occurrence check_6cddcc966663_13.first = .yes) ∧
      (b.applies check_6cddcc966663_13.second = .yes ∧ b.occurrence check_6cddcc966663_13.second = .yes) :=
  review_iff check_6cddcc966663_13 a b
example : tests check_6cddcc966663_13 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第三十条（节选）　机动车行经没有交通信号的道路时，遇行人横过道路，应当避让；遇老年人、儿童、孕妇、抱婴者，以及持盲杖的盲人、行走不便的残疾人横过道路，应当停车让行。
同句分段核对义务与义务
-/
def check_9798e26ad56c_30 : Rule :=
  ⟨⟨"机动车行经没有交通信号的道路时，遇行人横过道路，", .duty, "避让"⟩, ⟨"遇老年人、儿童、孕妇、抱婴者，以及持盲杖的盲人、行走不便的残疾人横过道路，", .duty, "停车让行"⟩⟩
theorem rule_9798e26ad56c_30 (a b : Evidence) :
    review check_9798e26ad56c_30 a b =
      (interpret check_9798e26ad56c_30.first.mode .yes, interpret check_9798e26ad56c_30.second.mode .yes) ↔
      (a.applies check_9798e26ad56c_30.first = .yes ∧ a.occurrence check_9798e26ad56c_30.first = .yes) ∧
      (b.applies check_9798e26ad56c_30.second = .yes ∧ b.occurrence check_9798e26ad56c_30.second = .yes) :=
  review_iff check_9798e26ad56c_30 a b
example : tests check_9798e26ad56c_30 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《湛江经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
原文节选
第三十二条（节选）　清理完毕后，企业的剩余财产可以依法出卖或转让，外商分得的外汇资金可以按规定汇出境外。
同句分段核对可选行为与可选行为
-/
def check_9c7d64412b9d_32 : Rule :=
  ⟨⟨"清理完毕后，企业的剩余财产", .option, "依法出卖或转让"⟩, ⟨"外商分得的外汇资金", .option, "按规定汇出境外"⟩⟩
theorem rule_9c7d64412b9d_32 (a b : Evidence) :
    review check_9c7d64412b9d_32 a b =
      (interpret check_9c7d64412b9d_32.first.mode .yes, interpret check_9c7d64412b9d_32.second.mode .yes) ↔
      (a.applies check_9c7d64412b9d_32.first = .yes ∧ a.occurrence check_9c7d64412b9d_32.first = .yes) ∧
      (b.applies check_9c7d64412b9d_32.second = .yes ∧ b.occurrence check_9c7d64412b9d_32.second = .yes) :=
  review_iff check_9c7d64412b9d_32 a b
example : tests check_9c7d64412b9d_32 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
