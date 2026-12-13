import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第十三条（节选）　自治区、钦州市人民政府及其有关部门应当支持产业园区人才交流和使用，机关事业单位人员可以按照原有身份办理交流调动。
同句分段核对义务与可选行为
-/
def check_d28d182bb973_13 : Rule :=
  ⟨⟨"自治区、钦州市人民政府及其有关部门", .duty, "支持产业园区人才交流和使用"⟩, ⟨"机关事业单位人员", .option, "按照原有身份办理交流调动"⟩⟩
theorem rule_d28d182bb973_13 (a b : Evidence) :
    review check_d28d182bb973_13 a b =
      (interpret check_d28d182bb973_13.first.mode .yes, interpret check_d28d182bb973_13.second.mode .yes) ↔
      (a.applies check_d28d182bb973_13.first = .yes ∧ a.occurrence check_d28d182bb973_13.first = .yes) ∧
      (b.applies check_d28d182bb973_13.second = .yes ∧ b.occurrence check_d28d182bb973_13.second = .yes) :=
  review_iff check_d28d182bb973_13 a b
example : tests check_d28d182bb973_13 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第十八条（节选）　园区管委会制定有关行业管理的规则、指引，应当征求有关社会组织的意见；社会组织可以就产业园区的开发、建设、运营、管理等向园区管委会提出意见和建议。
同句分段核对义务与可选行为
-/
def check_d28d182bb973_18 : Rule :=
  ⟨⟨"园区管委会制定有关行业管理的规则、指引，", .duty, "征求有关社会组织的意见"⟩, ⟨"社会组织", .option, "就产业园区的开发、建设、运营、管理等向园区管委会提出意见和建议"⟩⟩
theorem rule_d28d182bb973_18 (a b : Evidence) :
    review check_d28d182bb973_18 a b =
      (interpret check_d28d182bb973_18.first.mode .yes, interpret check_d28d182bb973_18.second.mode .yes) ↔
      (a.applies check_d28d182bb973_18.first = .yes ∧ a.occurrence check_d28d182bb973_18.first = .yes) ∧
      (b.applies check_d28d182bb973_18.second = .yes ∧ b.occurrence check_d28d182bb973_18.second = .yes) :=
  review_iff check_d28d182bb973_18 a b
example : tests check_d28d182bb973_18 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第四十九条（节选）　自治区、钦州市制定的地方性法规，自治区、钦州市人民政府可以提请自治区、钦州市人民代表大会及其常务委员会就其在产业园区的适用作出相应规定；自治区、钦州市人民政府制定的规章，园区管委会可以请求自治区、钦州市人民政府就适用问题作出决定。
同句分段核对可选行为与可选行为
-/
def check_d28d182bb973_49 : Rule :=
  ⟨⟨"自治区、钦州市制定的地方性法规，自治区、钦州市人民政府", .option, "提请自治区、钦州市人民代表大会及其常务委员会就其在产业园区的适用作出相应规定"⟩, ⟨"自治区、钦州市人民政府制定的规章，园区管委会", .option, "请求自治区、钦州市人民政府就适用问题作出决定"⟩⟩
theorem rule_d28d182bb973_49 (a b : Evidence) :
    review check_d28d182bb973_49 a b =
      (interpret check_d28d182bb973_49.first.mode .yes, interpret check_d28d182bb973_49.second.mode .yes) ↔
      (a.applies check_d28d182bb973_49.first = .yes ∧ a.occurrence check_d28d182bb973_49.first = .yes) ∧
      (b.applies check_d28d182bb973_49.second = .yes ∧ b.occurrence check_d28d182bb973_49.second = .yes) :=
  review_iff check_d28d182bb973_49 a b
example : tests check_d28d182bb973_49 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第四十三条（节选）　自治区人民政府及其有关部门应当加强对北部湾经济区发展规划执行的监督检查；对不符合发展规划的，应当责令其改正。
同句分段核对义务与义务
-/
def check_2448ebc1a6ee_43 : Rule :=
  ⟨⟨"自治区人民政府及其有关部门", .duty, "加强对北部湾经济区发展规划执行的监督检查"⟩, ⟨"对不符合发展规划的，", .duty, "责令其改正"⟩⟩
theorem rule_2448ebc1a6ee_43 (a b : Evidence) :
    review check_2448ebc1a6ee_43 a b =
      (interpret check_2448ebc1a6ee_43.first.mode .yes, interpret check_2448ebc1a6ee_43.second.mode .yes) ↔
      (a.applies check_2448ebc1a6ee_43.first = .yes ∧ a.occurrence check_2448ebc1a6ee_43.first = .yes) ∧
      (b.applies check_2448ebc1a6ee_43.second = .yes ∧ b.occurrence check_2448ebc1a6ee_43.second = .yes) :=
  review_iff check_2448ebc1a6ee_43 a b
example : tests check_2448ebc1a6ee_43 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
原文节选
第二十一条（节选）　专利权人或者利害关系人请求专利管理部门处理专利侵权纠纷，可以向被请求人所在地或者侵权行为地设区的市专利管理部门提出，也可以向自治区专利管理部门提出。
同句分段核对可选行为与可选行为
-/
def check_eff5ff5e8164_21 : Rule :=
  ⟨⟨"专利权人或者利害关系人请求专利管理部门处理专利侵权纠纷，", .option, "向被请求人所在地或者侵权行为地设区的市专利管理部门提出"⟩, ⟨"也", .option, "向自治区专利管理部门提出"⟩⟩
theorem rule_eff5ff5e8164_21 (a b : Evidence) :
    review check_eff5ff5e8164_21 a b =
      (interpret check_eff5ff5e8164_21.first.mode .yes, interpret check_eff5ff5e8164_21.second.mode .yes) ↔
      (a.applies check_eff5ff5e8164_21.first = .yes ∧ a.occurrence check_eff5ff5e8164_21.first = .yes) ∧
      (b.applies check_eff5ff5e8164_21.second = .yes ∧ b.occurrence check_eff5ff5e8164_21.second = .yes) :=
  review_iff check_eff5ff5e8164_21 a b
example : tests check_eff5ff5e8164_21 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
原文节选
第三十条（节选）　从事专利代理、检索、评估、许可贸易等专利服务的机构应当依法办理登记注册手续，从业人员应当依照有关法律、行政法规取得执业资质或者资格。
同句分段核对义务与义务
-/
def check_eff5ff5e8164_30 : Rule :=
  ⟨⟨"从事专利代理、检索、评估、许可贸易等专利服务的机构", .duty, "依法办理登记注册手续"⟩, ⟨"从业人员", .duty, "依照有关法律、行政法规取得执业资质或者资格"⟩⟩
theorem rule_eff5ff5e8164_30 (a b : Evidence) :
    review check_eff5ff5e8164_30 a b =
      (interpret check_eff5ff5e8164_30.first.mode .yes, interpret check_eff5ff5e8164_30.second.mode .yes) ↔
      (a.applies check_eff5ff5e8164_30.first = .yes ∧ a.occurrence check_eff5ff5e8164_30.first = .yes) ∧
      (b.applies check_eff5ff5e8164_30.second = .yes ∧ b.occurrence check_eff5ff5e8164_30.second = .yes) :=
  review_iff check_eff5ff5e8164_30 a b
example : tests check_eff5ff5e8164_30 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第七条（节选）　自治区人民政府应当建立和完善中小企业促进目标责任制度和激励制度，对中小企业促进工作成绩突出的设区的市可以优先安排土地、能耗等要素指标。
同句分段核对义务与可选行为
-/
def check_1d5c2d7c2c8b_7 : Rule :=
  ⟨⟨"自治区人民政府", .duty, "建立和完善中小企业促进目标责任制度和激励制度"⟩, ⟨"对中小企业促进工作成绩突出的设区的市", .option, "优先安排土地、能耗等要素指标"⟩⟩
theorem rule_1d5c2d7c2c8b_7 (a b : Evidence) :
    review check_1d5c2d7c2c8b_7 a b =
      (interpret check_1d5c2d7c2c8b_7.first.mode .yes, interpret check_1d5c2d7c2c8b_7.second.mode .yes) ↔
      (a.applies check_1d5c2d7c2c8b_7.first = .yes ∧ a.occurrence check_1d5c2d7c2c8b_7.first = .yes) ∧
      (b.applies check_1d5c2d7c2c8b_7.second = .yes ∧ b.occurrence check_1d5c2d7c2c8b_7.second = .yes) :=
  review_iff check_1d5c2d7c2c8b_7 a b
example : tests check_1d5c2d7c2c8b_7 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第四十条（节选）　县级以上人民政府应当依托政务服务大厅和一体化政务服务平台，为中小企业办理行政许可以及其他政务服务事项提供便捷服务。
同句分段核对义务与可选行为
-/
def check_1d5c2d7c2c8b_40 : Rule :=
  ⟨⟨"县级以上人民政府", .duty, "依托政务服务大厅和一体化政务服务平台"⟩, ⟨"为中小企业办理行政许", .option, "及其他政务服务事项提供便捷服务"⟩⟩
theorem rule_1d5c2d7c2c8b_40 (a b : Evidence) :
    review check_1d5c2d7c2c8b_40 a b =
      (interpret check_1d5c2d7c2c8b_40.first.mode .yes, interpret check_1d5c2d7c2c8b_40.second.mode .yes) ↔
      (a.applies check_1d5c2d7c2c8b_40.first = .yes ∧ a.occurrence check_1d5c2d7c2c8b_40.first = .yes) ∧
      (b.applies check_1d5c2d7c2c8b_40.second = .yes ∧ b.occurrence check_1d5c2d7c2c8b_40.second = .yes) :=
  review_iff check_1d5c2d7c2c8b_40 a b
example : tests check_1d5c2d7c2c8b_40 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第二十一条（节选）　另行选举时，可以根据在第一次投票时得票多少的顺序确定候选人，也可以按照选举办法规定的程序另行提名、确定候选人。
同句分段核对可选行为与可选行为
-/
def check_d4a1151fe19d_21 : Rule :=
  ⟨⟨"另行选举时，", .option, "根据在第一次投票时得票多少的顺序确定候选人"⟩, ⟨"也", .option, "按照选举办法规定的程序另行提名、确定候选人"⟩⟩
theorem rule_d4a1151fe19d_21 (a b : Evidence) :
    review check_d4a1151fe19d_21 a b =
      (interpret check_d4a1151fe19d_21.first.mode .yes, interpret check_d4a1151fe19d_21.second.mode .yes) ↔
      (a.applies check_d4a1151fe19d_21.first = .yes ∧ a.occurrence check_d4a1151fe19d_21.first = .yes) ∧
      (b.applies check_d4a1151fe19d_21.second = .yes ∧ b.occurrence check_d4a1151fe19d_21.second = .yes) :=
  review_iff check_d4a1151fe19d_21 a b
example : tests check_d4a1151fe19d_21 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第三十六条（节选）　乡、民族乡、镇人民代表大会主席、副主席不得担任国家行政机关的职务；担任国家行政机关职务的，必须向本级人民代表大会辞去主席、副主席的职务。
同句分段核对禁止与义务
-/
def check_d4a1151fe19d_36 : Rule :=
  ⟨⟨"乡、民族乡、镇人民代表大会主席、副主席", .ban, "担任国家行政机关的职务"⟩, ⟨"担任国家行政机关职务的，", .duty, "向本级人民代表大会辞去主席、副主席的职务"⟩⟩
theorem rule_d4a1151fe19d_36 (a b : Evidence) :
    review check_d4a1151fe19d_36 a b =
      (interpret check_d4a1151fe19d_36.first.mode .yes, interpret check_d4a1151fe19d_36.second.mode .yes) ↔
      (a.applies check_d4a1151fe19d_36.first = .yes ∧ a.occurrence check_d4a1151fe19d_36.first = .yes) ∧
      (b.applies check_d4a1151fe19d_36.second = .yes ∧ b.occurrence check_d4a1151fe19d_36.second = .yes) :=
  review_iff check_d4a1151fe19d_36 a b
example : tests check_d4a1151fe19d_36 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第十三条（节选）　村庄规划可以以行政村为单位，也可以以自然村为单位编制。
同句分段核对可选行为与可选行为
-/
def check_0506156c8070_13 : Rule :=
  ⟨⟨"村庄规划", .option, "以行政村为单位"⟩, ⟨"也", .option, "以自然村为单位编制"⟩⟩
theorem rule_0506156c8070_13 (a b : Evidence) :
    review check_0506156c8070_13 a b =
      (interpret check_0506156c8070_13.first.mode .yes, interpret check_0506156c8070_13.second.mode .yes) ↔
      (a.applies check_0506156c8070_13.first = .yes ∧ a.occurrence check_0506156c8070_13.first = .yes) ∧
      (b.applies check_0506156c8070_13.second = .yes ∧ b.occurrence check_0506156c8070_13.second = .yes) :=
  review_iff check_0506156c8070_13 a b
example : tests check_0506156c8070_13 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第二十一条（节选）　在乡、村庄规划区内进行乡镇企业、乡村公共设施、公益事业建设以及村民住宅建设，应当取得乡村建设规划许可证，建设单位或者个人应当按照规划许可证的内容进行建设。
同句分段核对义务与义务
-/
def check_0506156c8070_21 : Rule :=
  ⟨⟨"在乡、村庄规划区内进行乡镇企业、乡村公共设施、公益事业建设以及村民住宅建设，", .duty, "取得乡村建设规划许可证"⟩, ⟨"建设单位或者个人", .duty, "按照规划许可证的内容进行建设"⟩⟩
theorem rule_0506156c8070_21 (a b : Evidence) :
    review check_0506156c8070_21 a b =
      (interpret check_0506156c8070_21.first.mode .yes, interpret check_0506156c8070_21.second.mode .yes) ↔
      (a.applies check_0506156c8070_21.first = .yes ∧ a.occurrence check_0506156c8070_21.first = .yes) ∧
      (b.applies check_0506156c8070_21.second = .yes ∧ b.occurrence check_0506156c8070_21.second = .yes) :=
  review_iff check_0506156c8070_21 a b
example : tests check_0506156c8070_21 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第五十四条（节选）　村民住宅开工十日前，村民应当将开工日期以及承揽该建设工程的施工单位、农村建筑工匠或者其他人员告知村民委员会，村民委员会应当及时将上述信息报乡（镇）人民政府备案。
同句分段核对义务与义务
-/
def check_0506156c8070_54 : Rule :=
  ⟨⟨"村民住宅开工十日前，村民", .duty, "将开工日期以及承揽该建设工程的施工单位、农村建筑工匠或者其他人员告知村民委员会"⟩, ⟨"村民委员会", .duty, "及时将上述信息报乡（镇）人民政府备案"⟩⟩
theorem rule_0506156c8070_54 (a b : Evidence) :
    review check_0506156c8070_54 a b =
      (interpret check_0506156c8070_54.first.mode .yes, interpret check_0506156c8070_54.second.mode .yes) ↔
      (a.applies check_0506156c8070_54.first = .yes ∧ a.occurrence check_0506156c8070_54.first = .yes) ∧
      (b.applies check_0506156c8070_54.second = .yes ∧ b.occurrence check_0506156c8070_54.second = .yes) :=
  review_iff check_0506156c8070_54 a b
example : tests check_0506156c8070_54 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第二十四条（节选）　公共人力资源服务机构不得拒绝接收符合存放政策的流动人员人事档案，对接收的档案应当保证其真实、准确、完整、规范。
同句分段核对禁止与义务
-/
def check_9384ca51bc0b_24 : Rule :=
  ⟨⟨"公共人力资源服务机构", .ban, "拒绝接收符合存放政策的流动人员人事档案"⟩, ⟨"对接收的档案", .duty, "保证其真实、准确、完整、规范"⟩⟩
theorem rule_9384ca51bc0b_24 (a b : Evidence) :
    review check_9384ca51bc0b_24 a b =
      (interpret check_9384ca51bc0b_24.first.mode .yes, interpret check_9384ca51bc0b_24.second.mode .yes) ↔
      (a.applies check_9384ca51bc0b_24.first = .yes ∧ a.occurrence check_9384ca51bc0b_24.first = .yes) ∧
      (b.applies check_9384ca51bc0b_24.second = .yes ∧ b.occurrence check_9384ca51bc0b_24.second = .yes) :=
  review_iff check_9384ca51bc0b_24 a b
example : tests check_9384ca51bc0b_24 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第三十三条（节选）　用人单位发布或者向人力资源服务机构提供的单位基本情况、招聘人数、招聘条件、工作地点、工作岗位、工作内容、用工形式、职业危害、基本劳动报酬、联系方式等招聘信息，应当真实、合法，不得含有民族、种族、性别、宗教信仰等方面的歧视性内容。
同句分段核对义务与禁止
-/
def check_9384ca51bc0b_33 : Rule :=
  ⟨⟨"用人单位发布或者向人力资源服务机构提供的单位基本情况、招聘人数、招聘条件、工作地点、工作岗位、工作内容、用工形式、职业危害、基本劳动报酬、联系方式等招聘信息，", .duty, "真实、合法"⟩, ⟨"", .ban, "含有民族、种族、性别、宗教信仰等方面的歧视性内容"⟩⟩
theorem rule_9384ca51bc0b_33 (a b : Evidence) :
    review check_9384ca51bc0b_33 a b =
      (interpret check_9384ca51bc0b_33.first.mode .yes, interpret check_9384ca51bc0b_33.second.mode .yes) ↔
      (a.applies check_9384ca51bc0b_33.first = .yes ∧ a.occurrence check_9384ca51bc0b_33.first = .yes) ∧
      (b.applies check_9384ca51bc0b_33.second = .yes ∧ b.occurrence check_9384ca51bc0b_33.second = .yes) :=
  review_iff check_9384ca51bc0b_33 a b
example : tests check_9384ca51bc0b_33 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第四十六条（节选）　县级以上人民政府人力资源社会保障行政部门应当对提交的经营情况年度报告进行核查或者抽查，可以依法向社会公示或者引导经营性人力资源服务机构公示年度报告的有关内容，并接受社会监督。
同句分段核对义务与可选行为
-/
def check_9384ca51bc0b_46 : Rule :=
  ⟨⟨"县级以上人民政府人力资源社会保障行政部门", .duty, "对提交的经营情况年度报告进行核查或者抽查"⟩, ⟨"", .option, "依法向社会公示或者引导经营性人力资源服务机构公示年度报告的有关内容，并接受社会监督"⟩⟩
theorem rule_9384ca51bc0b_46 (a b : Evidence) :
    review check_9384ca51bc0b_46 a b =
      (interpret check_9384ca51bc0b_46.first.mode .yes, interpret check_9384ca51bc0b_46.second.mode .yes) ↔
      (a.applies check_9384ca51bc0b_46.first = .yes ∧ a.occurrence check_9384ca51bc0b_46.first = .yes) ∧
      (b.applies check_9384ca51bc0b_46.second = .yes ∧ b.occurrence check_9384ca51bc0b_46.second = .yes) :=
  review_iff check_9384ca51bc0b_46 a b
example : tests check_9384ca51bc0b_46 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第六条（节选）　自治区、设区的市人民代表大会常务委员会应当为代表建议、批评和意见工作提供必要的条件；自治区人民代表大会常务委员会办公厅及代表工作机构和设区的市人民代表大会常务委员会办公室及代表工作机构应当为代表建议、批评和意见工作提供服务。
同句分段核对义务与义务
-/
def check_0dc394c97bb9_6 : Rule :=
  ⟨⟨"自治区、设区的市人民代表大会常务委员会", .duty, "为代表建议、批评和意见工作提供必要的条件"⟩, ⟨"自治区人民代表大会常务委员会办公厅及代表工作机构和设区的市人民代表大会常务委员会办公室及代表工作机构", .duty, "为代表建议、批评和意见工作提供服务"⟩⟩
theorem rule_0dc394c97bb9_6 (a b : Evidence) :
    review check_0dc394c97bb9_6 a b =
      (interpret check_0dc394c97bb9_6.first.mode .yes, interpret check_0dc394c97bb9_6.second.mode .yes) ↔
      (a.applies check_0dc394c97bb9_6.first = .yes ∧ a.occurrence check_0dc394c97bb9_6.first = .yes) ∧
      (b.applies check_0dc394c97bb9_6.second = .yes ∧ b.occurrence check_0dc394c97bb9_6.second = .yes) :=
  review_iff check_0dc394c97bb9_6 a b
example : tests check_0dc394c97bb9_6 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第十二条（节选）　代表建议、批评和意见可以由代表一人或者联名提出，也可以以代表团名义提出。
同句分段核对可选行为与可选行为
-/
def check_0dc394c97bb9_12 : Rule :=
  ⟨⟨"代表建议、批评和意见", .option, "由代表一人或者联名提出"⟩, ⟨"也", .option, "以代表团名义提出"⟩⟩
theorem rule_0dc394c97bb9_12 (a b : Evidence) :
    review check_0dc394c97bb9_12 a b =
      (interpret check_0dc394c97bb9_12.first.mode .yes, interpret check_0dc394c97bb9_12.second.mode .yes) ↔
      (a.applies check_0dc394c97bb9_12.first = .yes ∧ a.occurrence check_0dc394c97bb9_12.first = .yes) ∧
      (b.applies check_0dc394c97bb9_12.second = .yes ∧ b.occurrence check_0dc394c97bb9_12.second = .yes) :=
  review_iff check_0dc394c97bb9_12 a b
example : tests check_0dc394c97bb9_12 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第二十八条（节选）　代表建议、批评和意见由两个以上单位共同承办的，主办单位应当主动与协办单位协商，协办单位应当积极配合。
同句分段核对义务与义务
-/
def check_0dc394c97bb9_28 : Rule :=
  ⟨⟨"代表建议、批评和意见由两个以上单位共同承办的，主办单位", .duty, "主动与协办单位协商"⟩, ⟨"协办单位", .duty, "积极配合"⟩⟩
theorem rule_0dc394c97bb9_28 (a b : Evidence) :
    review check_0dc394c97bb9_28 a b =
      (interpret check_0dc394c97bb9_28.first.mode .yes, interpret check_0dc394c97bb9_28.second.mode .yes) ↔
      (a.applies check_0dc394c97bb9_28.first = .yes ∧ a.occurrence check_0dc394c97bb9_28.first = .yes) ∧
      (b.applies check_0dc394c97bb9_28.second = .yes ∧ b.occurrence check_0dc394c97bb9_28.second = .yes) :=
  review_iff check_0dc394c97bb9_28 a b
example : tests check_0dc394c97bb9_28 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人民代表大会代表议案工作规则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b17f33b2
原文节选
第四条（节选）　自治区人民代表大会闭会期间，自治区人民代表大会常务委员会应当为代表议案处理工作提供必要的条件，有关专门委员会应当做好办理代表议案的具体工作。
同句分段核对义务与义务
-/
def check_e269e9779c04_4 : Rule :=
  ⟨⟨"自治区人民代表大会闭会期间，自治区人民代表大会常务委员会", .duty, "为代表议案处理工作提供必要的条件"⟩, ⟨"有关专门委员会", .duty, "做好办理代表议案的具体工作"⟩⟩
theorem rule_e269e9779c04_4 (a b : Evidence) :
    review check_e269e9779c04_4 a b =
      (interpret check_e269e9779c04_4.first.mode .yes, interpret check_e269e9779c04_4.second.mode .yes) ↔
      (a.applies check_e269e9779c04_4.first = .yes ∧ a.occurrence check_e269e9779c04_4.first = .yes) ∧
      (b.applies check_e269e9779c04_4.second = .yes ∧ b.occurrence check_e269e9779c04_4.second = .yes) :=
  review_iff check_e269e9779c04_4 a b
example : tests check_e269e9779c04_4 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人民代表大会代表议案工作规则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b17f33b2
原文节选
第十三条（节选）　大会秘书处应当对代表议案进行整理、分类、分析；对不符合议案基本要求的，可以建议提案人进行修改、完善或者改作建议、批评和意见提出。
同句分段核对义务与可选行为
-/
def check_e269e9779c04_13 : Rule :=
  ⟨⟨"大会秘书处", .duty, "对代表议案进行整理、分类、分析"⟩, ⟨"对不符合议案基本要求的，", .option, "建议提案人进行修改、完善或者改作建议、批评和意见提出"⟩⟩
theorem rule_e269e9779c04_13 (a b : Evidence) :
    review check_e269e9779c04_13 a b =
      (interpret check_e269e9779c04_13.first.mode .yes, interpret check_e269e9779c04_13.second.mode .yes) ↔
      (a.applies check_e269e9779c04_13.first = .yes ∧ a.occurrence check_e269e9779c04_13.first = .yes) ∧
      (b.applies check_e269e9779c04_13.second = .yes ∧ b.occurrence check_e269e9779c04_13.second = .yes) :=
  review_iff check_e269e9779c04_13 a b
example : tests check_e269e9779c04_13 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181841e13a001842c20c817150c
原文节选
第五条（节选）　专门委员会组成人员人选应当在自治区人大代表中提名，代表资格审查委员会组成人员人选应当在常委会组成人员中提名。
同句分段核对义务与义务
-/
def check_5b669e38535e_5 : Rule :=
  ⟨⟨"专门委员会组成人员人选", .duty, "在自治区人大代表中提名"⟩, ⟨"代表资格审查委员会组成人员人选", .duty, "在常委会组成人员中提名"⟩⟩
theorem rule_5b669e38535e_5 (a b : Evidence) :
    review check_5b669e38535e_5 a b =
      (interpret check_5b669e38535e_5.first.mode .yes, interpret check_5b669e38535e_5.second.mode .yes) ↔
      (a.applies check_5b669e38535e_5.first = .yes ∧ a.occurrence check_5b669e38535e_5.first = .yes) ∧
      (b.applies check_5b669e38535e_5.second = .yes ∧ b.occurrence check_5b669e38535e_5.second = .yes) :=
  review_iff check_5b669e38535e_5 a b
example : tests check_5b669e38535e_5 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第三十六条（节选）　有关专门委员会或者常委会工作机构收到报告后应当及时提出意见，并书面反馈报告机关；报告机关根据所提意见对报告进行修改后，应当在常委会会议举行的十日前送交常委会办事机构。
同句分段核对义务与义务
-/
def check_20a0ab9dc7a3_36 : Rule :=
  ⟨⟨"有关专门委员会或者常委会工作机构收到报告后", .duty, "及时提出意见，并书面反馈报告机关"⟩, ⟨"报告机关根据所提意见对报告进行修改后，", .duty, "在常委会会议举行的十日前送交常委会办事机构"⟩⟩
theorem rule_20a0ab9dc7a3_36 (a b : Evidence) :
    review check_20a0ab9dc7a3_36 a b =
      (interpret check_20a0ab9dc7a3_36.first.mode .yes, interpret check_20a0ab9dc7a3_36.second.mode .yes) ↔
      (a.applies check_20a0ab9dc7a3_36.first = .yes ∧ a.occurrence check_20a0ab9dc7a3_36.first = .yes) ∧
      (b.applies check_20a0ab9dc7a3_36.second = .yes ∧ b.occurrence check_20a0ab9dc7a3_36.second = .yes) :=
  review_iff check_20a0ab9dc7a3_36 a b
example : tests check_20a0ab9dc7a3_36 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第四十四条（节选）　有关专门委员会应当对应询机关研究处理情况进行跟踪监督，可以就有关问题开展调研询问，并提出开展调研询问情况的报告。
同句分段核对义务与可选行为
-/
def check_20a0ab9dc7a3_44 : Rule :=
  ⟨⟨"有关专门委员会", .duty, "对应询机关研究处理情况进行跟踪监督"⟩, ⟨"", .option, "就有关问题开展调研询问，并提出开展调研询问情况的报告"⟩⟩
theorem rule_20a0ab9dc7a3_44 (a b : Evidence) :
    review check_20a0ab9dc7a3_44 a b =
      (interpret check_20a0ab9dc7a3_44.first.mode .yes, interpret check_20a0ab9dc7a3_44.second.mode .yes) ↔
      (a.applies check_20a0ab9dc7a3_44.first = .yes ∧ a.occurrence check_20a0ab9dc7a3_44.first = .yes) ∧
      (b.applies check_20a0ab9dc7a3_44.second = .yes ∧ b.occurrence check_20a0ab9dc7a3_44.second = .yes) :=
  review_iff check_20a0ab9dc7a3_44 a b
example : tests check_20a0ab9dc7a3_44 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第四十七条（节选）　专门委员会应当向主任会议提出答复质询案的情况报告；主任会议认为必要时，可以将答复质询案的情况报告印发常委会会议。
同句分段核对义务与可选行为
-/
def check_20a0ab9dc7a3_47 : Rule :=
  ⟨⟨"专门委员会", .duty, "向主任会议提出答复质询案的情况报告"⟩, ⟨"主任会议认为必要时，", .option, "将答复质询案的情况报告印发常委会会议"⟩⟩
theorem rule_20a0ab9dc7a3_47 (a b : Evidence) :
    review check_20a0ab9dc7a3_47 a b =
      (interpret check_20a0ab9dc7a3_47.first.mode .yes, interpret check_20a0ab9dc7a3_47.second.mode .yes) ↔
      (a.applies check_20a0ab9dc7a3_47.first = .yes ∧ a.occurrence check_20a0ab9dc7a3_47.first = .yes) ∧
      (b.applies check_20a0ab9dc7a3_47.second = .yes ∧ b.occurrence check_20a0ab9dc7a3_47.second = .yes) :=
  review_iff check_20a0ab9dc7a3_47 a b
example : tests check_20a0ab9dc7a3_47 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第十条（节选）　工会工作人员不得担任企业方协商代表；企业负责人、出资人、人力资源部门负责人及其近亲属不得担任职工方协商代表。
同句分段核对禁止与禁止
-/
def check_666f3d3ea3ae_10 : Rule :=
  ⟨⟨"工会工作人员", .ban, "担任企业方协商代表"⟩, ⟨"企业负责人、出资人、人力资源部门负责人及其近亲属", .ban, "担任职工方协商代表"⟩⟩
theorem rule_666f3d3ea3ae_10 (a b : Evidence) :
    review check_666f3d3ea3ae_10 a b =
      (interpret check_666f3d3ea3ae_10.first.mode .yes, interpret check_666f3d3ea3ae_10.second.mode .yes) ↔
      (a.applies check_666f3d3ea3ae_10.first = .yes ∧ a.occurrence check_666f3d3ea3ae_10.first = .yes) ∧
      (b.applies check_666f3d3ea3ae_10.second = .yes ∧ b.occurrence check_666f3d3ea3ae_10.second = .yes) :=
  review_iff check_666f3d3ea3ae_10 a b
example : tests check_666f3d3ea3ae_10 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第三十四条（节选）　企业方应当自工资集体合同生效之日起五日内向本企业全体职工公布工资集体合同；企业工会或者职工方首席代表应当及时将工资集体合同文本报送上级工会。
同句分段核对义务与义务
-/
def check_666f3d3ea3ae_34 : Rule :=
  ⟨⟨"企业方", .duty, "自工资集体合同生效之日起五日内向本企业全体职工公布工资集体合同"⟩, ⟨"企业工会或者职工方首席代表", .duty, "及时将工资集体合同文本报送上级工会"⟩⟩
theorem rule_666f3d3ea3ae_34 (a b : Evidence) :
    review check_666f3d3ea3ae_34 a b =
      (interpret check_666f3d3ea3ae_34.first.mode .yes, interpret check_666f3d3ea3ae_34.second.mode .yes) ↔
      (a.applies check_666f3d3ea3ae_34.first = .yes ∧ a.occurrence check_666f3d3ea3ae_34.first = .yes) ∧
      (b.applies check_666f3d3ea3ae_34.second = .yes ∧ b.occurrence check_666f3d3ea3ae_34.second = .yes) :=
  review_iff check_666f3d3ea3ae_34 a b
example : tests check_666f3d3ea3ae_34 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区企业投资项目承诺制规定》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c327a11c10ab
原文节选
第十六条（节选）　审批与主管不是同一部门的，审批部门应当将审批信息和相关资料告知负责监管的主管部门；负责监管的主管部门应当履行事中事后监督管理职责。
同句分段核对义务与义务
-/
def check_971ee6c30b3c_16 : Rule :=
  ⟨⟨"审批与主管不是同一部门的，审批部门", .duty, "将审批信息和相关资料告知负责监管的主管部门"⟩, ⟨"负责监管的主管部门", .duty, "履行事中事后监督管理职责"⟩⟩
theorem rule_971ee6c30b3c_16 (a b : Evidence) :
    review check_971ee6c30b3c_16 a b =
      (interpret check_971ee6c30b3c_16.first.mode .yes, interpret check_971ee6c30b3c_16.second.mode .yes) ↔
      (a.applies check_971ee6c30b3c_16.first = .yes ∧ a.occurrence check_971ee6c30b3c_16.first = .yes) ∧
      (b.applies check_971ee6c30b3c_16.second = .yes ∧ b.occurrence check_971ee6c30b3c_16.second = .yes) :=
  review_iff check_971ee6c30b3c_16 a b
example : tests check_971ee6c30b3c_16 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第三十二条（节选）　职工（代表）大会通过的决议、决定，对本企业及其全体职工具有普遍约束力，非经职工（代表）大会同意不得修改；如需要修改，应当按法定程序提请职工（代表）大会重新审议通过。
同句分段核对禁止与义务
-/
def check_b25e711425e5_32 : Rule :=
  ⟨⟨"职工（代表）大会通过的决议、决定，对本企业及其全体职工具有普遍约束力，非经职工（代表）大会同意", .ban, "修改"⟩, ⟨"如需要修改，", .duty, "按法定程序提请职工（代表）大会重新审议通过"⟩⟩
theorem rule_b25e711425e5_32 (a b : Evidence) :
    review check_b25e711425e5_32 a b =
      (interpret check_b25e711425e5_32.first.mode .yes, interpret check_b25e711425e5_32.second.mode .yes) ↔
      (a.applies check_b25e711425e5_32.first = .yes ∧ a.occurrence check_b25e711425e5_32.first = .yes) ∧
      (b.applies check_b25e711425e5_32.second = .yes ∧ b.occurrence check_b25e711425e5_32.second = .yes) :=
  review_iff check_b25e711425e5_32 a b
example : tests check_b25e711425e5_32 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第四十二条（节选）　国有独资公司、两个以上的国有企业或者两个以上的其他国有投资主体投资设立的有限责任公司，其董事会成员中应当有职工董事；其他有限责任公司、股份有限公司董事会中可以有职工董事。
同句分段核对义务与可选行为
-/
def check_b25e711425e5_42 : Rule :=
  ⟨⟨"国有独资公司、两个以上的国有企业或者两个以上的其他国有投资主体投资设立的有限责任公司，其董事会成员中", .duty, "有职工董事"⟩, ⟨"其他有限责任公司、股份有限公司董事会中", .option, "有职工董事"⟩⟩
theorem rule_b25e711425e5_42 (a b : Evidence) :
    review check_b25e711425e5_42 a b =
      (interpret check_b25e711425e5_42.first.mode .yes, interpret check_b25e711425e5_42.second.mode .yes) ↔
      (a.applies check_b25e711425e5_42.first = .yes ∧ a.occurrence check_b25e711425e5_42.first = .yes) ∧
      (b.applies check_b25e711425e5_42.second = .yes ∧ b.occurrence check_b25e711425e5_42.second = .yes) :=
  review_iff check_b25e711425e5_42 a b
example : tests check_b25e711425e5_42 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第二十一条（节选）　任何组织和个人不得强制或者变相强制市场主体参加评比达标表彰活动，不得利用评比达标表彰活动向市场主体收费或者变相收费。
同句分段核对禁止与禁止
-/
def check_07de1756cc35_21 : Rule :=
  ⟨⟨"任何组织和个人", .ban, "强制或者变相强制市场主体参加评比达标表彰活动"⟩, ⟨"", .ban, "利用评比达标表彰活动向市场主体收费或者变相收费"⟩⟩
theorem rule_07de1756cc35_21 (a b : Evidence) :
    review check_07de1756cc35_21 a b =
      (interpret check_07de1756cc35_21.first.mode .yes, interpret check_07de1756cc35_21.second.mode .yes) ↔
      (a.applies check_07de1756cc35_21.first = .yes ∧ a.occurrence check_07de1756cc35_21.first = .yes) ∧
      (b.applies check_07de1756cc35_21.second = .yes ∧ b.occurrence check_07de1756cc35_21.second = .yes) :=
  review_iff check_07de1756cc35_21 a b
example : tests check_07de1756cc35_21 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第二十二条（节选）　金融机构对同等申请条件下市场主体的贷款利率和贷款条件应当保持一致，不得对市场主体设置贷款审批歧视性规定。
同句分段核对义务与禁止
-/
def check_07de1756cc35_22 : Rule :=
  ⟨⟨"金融机构对同等申请条件下市场主体的贷款利率和贷款条件", .duty, "保持一致"⟩, ⟨"", .ban, "对市场主体设置贷款审批歧视性规定"⟩⟩
theorem rule_07de1756cc35_22 (a b : Evidence) :
    review check_07de1756cc35_22 a b =
      (interpret check_07de1756cc35_22.first.mode .yes, interpret check_07de1756cc35_22.second.mode .yes) ↔
      (a.applies check_07de1756cc35_22.first = .yes ∧ a.occurrence check_07de1756cc35_22.first = .yes) ∧
      (b.applies check_07de1756cc35_22.second = .yes ∧ b.occurrence check_07de1756cc35_22.second = .yes) :=
  review_iff check_07de1756cc35_22 a b
example : tests check_07de1756cc35_22 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第三十二条（节选）　在公布的办公时间内，不得拒绝提供办事服务，不得限定每日办件数量。
同句分段核对禁止与禁止
-/
def check_07de1756cc35_32 : Rule :=
  ⟨⟨"在公布的办公时间内，", .ban, "拒绝提供办事服务"⟩, ⟨"", .ban, "限定每日办件数量"⟩⟩
theorem rule_07de1756cc35_32 (a b : Evidence) :
    review check_07de1756cc35_32 a b =
      (interpret check_07de1756cc35_32.first.mode .yes, interpret check_07de1756cc35_32.second.mode .yes) ↔
      (a.applies check_07de1756cc35_32.first = .yes ∧ a.occurrence check_07de1756cc35_32.first = .yes) ∧
      (b.applies check_07de1756cc35_32.second = .yes ∧ b.occurrence check_07de1756cc35_32.second = .yes) :=
  review_iff check_07de1756cc35_32 a b
example : tests check_07de1756cc35_32 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第四十九条（节选）　县级以上人民政府及其有关部门可以根据简政便民原则将其实施的行政许可等政务事项委托下级人民政府及其有关部门实施；对于面向个人或者办理量大的政务服务事项，可以将相关事项办理权限或者受理环节依法授权或者委托乡（镇）人民政府、街道办事处或者村（居）民委员会，实行就近办理或者受理。
同句分段核对可选行为与可选行为
-/
def check_07de1756cc35_49 : Rule :=
  ⟨⟨"县级以上人民政府及其有关部门", .option, "根据简政便民原则将其实施的行政许可等政务事项委托下级人民政府及其有关部门实施"⟩, ⟨"对于面向个人或者办理量大的政务服务事项，", .option, "将相关事项办理权限或者受理环节依法授权或者委托乡（镇）人民政府、街道办事处或者村（居）民委员会，实行就近办理或者受理"⟩⟩
theorem rule_07de1756cc35_49 (a b : Evidence) :
    review check_07de1756cc35_49 a b =
      (interpret check_07de1756cc35_49.first.mode .yes, interpret check_07de1756cc35_49.second.mode .yes) ↔
      (a.applies check_07de1756cc35_49.first = .yes ∧ a.occurrence check_07de1756cc35_49.first = .yes) ∧
      (b.applies check_07de1756cc35_49.second = .yes ∧ b.occurrence check_07de1756cc35_49.second = .yes) :=
  review_iff check_07de1756cc35_49 a b
example : tests check_07de1756cc35_49 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第五十一条（节选）　各级人民政府和有关部门工作人员参加或者组织上述活动，应当遵守住宿、交通、就餐等公务管理有关规定，不得接受馈赠。
同句分段核对义务与禁止
-/
def check_07de1756cc35_51 : Rule :=
  ⟨⟨"各级人民政府和有关部门工作人员参加或者组织上述活动，", .duty, "遵守住宿、交通、就餐等公务管理有关规定"⟩, ⟨"", .ban, "接受馈赠"⟩⟩
theorem rule_07de1756cc35_51 (a b : Evidence) :
    review check_07de1756cc35_51 a b =
      (interpret check_07de1756cc35_51.first.mode .yes, interpret check_07de1756cc35_51.second.mode .yes) ↔
      (a.applies check_07de1756cc35_51.first = .yes ∧ a.occurrence check_07de1756cc35_51.first = .yes) ∧
      (b.applies check_07de1756cc35_51.second = .yes ∧ b.occurrence check_07de1756cc35_51.second = .yes) :=
  review_iff check_07de1756cc35_51 a b
example : tests check_07de1756cc35_51 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第六十四条（节选）　市场主体认为政策措施影响公平竞争的，有权向市场监督管理部门举报；市场监督管理部门应当及时受理，并将相关情况通报规章、行政规范性文件和其他政策措施的制定机关。
同句分段核对权利与义务
-/
def check_07de1756cc35_64 : Rule :=
  ⟨⟨"市场主体认为政策措施影响公平竞争的，", .right, "向市场监督管理部门举报"⟩, ⟨"市场监督管理部门", .duty, "及时受理，并将相关情况通报规章、行政规范性文件和其他政策措施的制定机关"⟩⟩
theorem rule_07de1756cc35_64 (a b : Evidence) :
    review check_07de1756cc35_64 a b =
      (interpret check_07de1756cc35_64.first.mode .yes, interpret check_07de1756cc35_64.second.mode .yes) ↔
      (a.applies check_07de1756cc35_64.first = .yes ∧ a.occurrence check_07de1756cc35_64.first = .yes) ∧
      (b.applies check_07de1756cc35_64.second = .yes ∧ b.occurrence check_07de1756cc35_64.second = .yes) :=
  review_iff check_07de1756cc35_64 a b
example : tests check_07de1756cc35_64 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《广西壮族自治区体育场地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283edcae7e56
原文节选
第六条（节选）　新建城区或者居民住宅区应当依照国家规定体育用地指标建设公共体育场地；旧城区的公共体育场地应当在旧城改造中逐步落实。
同句分段核对义务与义务
-/
def check_ad8573023733_6 : Rule :=
  ⟨⟨"新建城区或者居民住宅区", .duty, "依照国家规定体育用地指标建设公共体育场地"⟩, ⟨"旧城区的公共体育场地", .duty, "在旧城改造中逐步落实"⟩⟩
theorem rule_ad8573023733_6 (a b : Evidence) :
    review check_ad8573023733_6 a b =
      (interpret check_ad8573023733_6.first.mode .yes, interpret check_ad8573023733_6.second.mode .yes) ↔
      (a.applies check_ad8573023733_6.first = .yes ∧ a.occurrence check_ad8573023733_6.first = .yes) ∧
      (b.applies check_ad8573023733_6.second = .yes ∧ b.occurrence check_ad8573023733_6.second = .yes) :=
  review_iff check_ad8573023733_6 a b
example : tests check_ad8573023733_6 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区体育市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e101b452ef
原文节选
第十一条（节选）　体育行政部门根据工作需要，可以向市场监督管理部门了解体育经营活动注册登记情况，市场监督管理部门应当及时如实提供有关资料。
同句分段核对可选行为与义务
-/
def check_97341722720b_11 : Rule :=
  ⟨⟨"体育行政部门根据工作需要，", .option, "向市场监督管理部门了解体育经营活动注册登记情况"⟩, ⟨"市场监督管理部门", .duty, "及时如实提供有关资料"⟩⟩
theorem rule_97341722720b_11 (a b : Evidence) :
    review check_97341722720b_11 a b =
      (interpret check_97341722720b_11.first.mode .yes, interpret check_97341722720b_11.second.mode .yes) ↔
      (a.applies check_97341722720b_11.first = .yes ∧ a.occurrence check_97341722720b_11.first = .yes) ∧
      (b.applies check_97341722720b_11.second = .yes ∧ b.occurrence check_97341722720b_11.second = .yes) :=
  review_iff check_97341722720b_11 a b
example : tests check_97341722720b_11 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《广西壮族自治区促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f
原文节选
第十七条（节选）　现场搅拌混凝土、砂浆的，应当遵守环境保护和城市市容环境卫生管理等的规定，采取设置围挡、覆盖、分段作业、洒水抑尘、沉淀池等有效防尘降尘措施，严格控制噪声、废水和粉尘对周围环境的影响，废水排放应当符合国家规定的排放标准。
同句分段核对义务与义务
-/
def check_bb61ac1fccbc_17 : Rule :=
  ⟨⟨"现场搅拌混凝土、砂浆的，", .duty, "遵守环境保护和城市市容环境卫生管理等的规定，采取设置围挡、覆盖、分段作业、洒水抑尘、沉淀池等有效防尘降尘措施，严格控制噪声、废水和粉尘对周围环境的影响"⟩, ⟨"废水排放", .duty, "符合国家规定的排放标准"⟩⟩
theorem rule_bb61ac1fccbc_17 (a b : Evidence) :
    review check_bb61ac1fccbc_17 a b =
      (interpret check_bb61ac1fccbc_17.first.mode .yes, interpret check_bb61ac1fccbc_17.second.mode .yes) ↔
      (a.applies check_bb61ac1fccbc_17.first = .yes ∧ a.occurrence check_bb61ac1fccbc_17.first = .yes) ∧
      (b.applies check_bb61ac1fccbc_17.second = .yes ∧ b.occurrence check_bb61ac1fccbc_17.second = .yes) :=
  review_iff check_bb61ac1fccbc_17 a b
example : tests check_bb61ac1fccbc_17 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f
原文节选
第二十二条（节选）　散装水泥生产企业、预拌混凝土和预拌砂浆生产企业、水泥制品（构件）生产企业，应当建立健全质量控制体系，严格质量和计量管理，出厂的产品应当符合国家规定的质量标准和计量要求，并对出厂的产品质量负责。
同句分段核对义务与义务
-/
def check_bb61ac1fccbc_22 : Rule :=
  ⟨⟨"散装水泥生产企业、预拌混凝土和预拌砂浆生产企业、水泥制品（构件）生产企业，", .duty, "建立健全质量控制体系，严格质量和计量管理"⟩, ⟨"出厂的产品", .duty, "符合国家规定的质量标准和计量要求，并对出厂的产品质量负责"⟩⟩
theorem rule_bb61ac1fccbc_22 (a b : Evidence) :
    review check_bb61ac1fccbc_22 a b =
      (interpret check_bb61ac1fccbc_22.first.mode .yes, interpret check_bb61ac1fccbc_22.second.mode .yes) ↔
      (a.applies check_bb61ac1fccbc_22.first = .yes ∧ a.occurrence check_bb61ac1fccbc_22.first = .yes) ∧
      (b.applies check_bb61ac1fccbc_22.second = .yes ∧ b.occurrence check_bb61ac1fccbc_22.second = .yes) :=
  review_iff check_bb61ac1fccbc_22 a b
example : tests check_bb61ac1fccbc_22 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第三十条（节选）　养老机构应当对入住老年人开展定期评估；遇有特殊情况应当及时评估，并依据评估结果对分级照护服务计划进行动态调整。
同句分段核对义务与义务
-/
def check_9d2660b36a4d_30 : Rule :=
  ⟨⟨"养老机构", .duty, "对入住老年人开展定期评估"⟩, ⟨"遇有特殊情况", .duty, "及时评估，并依据评估结果对分级照护服务计划进行动态调整"⟩⟩
theorem rule_9d2660b36a4d_30 (a b : Evidence) :
    review check_9d2660b36a4d_30 a b =
      (interpret check_9d2660b36a4d_30.first.mode .yes, interpret check_9d2660b36a4d_30.second.mode .yes) ↔
      (a.applies check_9d2660b36a4d_30.first = .yes ∧ a.occurrence check_9d2660b36a4d_30.first = .yes) ∧
      (b.applies check_9d2660b36a4d_30.second = .yes ∧ b.occurrence check_9d2660b36a4d_30.second = .yes) :=
  review_iff check_9d2660b36a4d_30 a b
example : tests check_9d2660b36a4d_30 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第十六条（节选）　号牌应当悬挂在机前、机后指定位置并保持清晰、完整，不得遮挡、污损。
同句分段核对义务与禁止
-/
def check_db16ac8789e5_16 : Rule :=
  ⟨⟨"号牌", .duty, "悬挂在机前、机后指定位置并保持清晰、完整"⟩, ⟨"", .ban, "遮挡、污损"⟩⟩
theorem rule_db16ac8789e5_16 (a b : Evidence) :
    review check_db16ac8789e5_16 a b =
      (interpret check_db16ac8789e5_16.first.mode .yes, interpret check_db16ac8789e5_16.second.mode .yes) ↔
      (a.applies check_db16ac8789e5_16.first = .yes ∧ a.occurrence check_db16ac8789e5_16.first = .yes) ∧
      (b.applies check_db16ac8789e5_16.second = .yes ∧ b.occurrence check_db16ac8789e5_16.second = .yes) :=
  review_iff check_db16ac8789e5_16 a b
example : tests check_db16ac8789e5_16 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第三十七条（节选）　农机监理机构对被暂扣的农业机械应当妥善保管，不得使用。
同句分段核对义务与禁止
-/
def check_db16ac8789e5_37 : Rule :=
  ⟨⟨"农机监理机构对被暂扣的农业机械", .duty, "妥善保管"⟩, ⟨"", .ban, "使用"⟩⟩
theorem rule_db16ac8789e5_37 (a b : Evidence) :
    review check_db16ac8789e5_37 a b =
      (interpret check_db16ac8789e5_37.first.mode .yes, interpret check_db16ac8789e5_37.second.mode .yes) ↔
      (a.applies check_db16ac8789e5_37.first = .yes ∧ a.occurrence check_db16ac8789e5_37.first = .yes) ∧
      (b.applies check_db16ac8789e5_37.second = .yes ∧ b.occurrence check_db16ac8789e5_37.second = .yes) :=
  review_iff check_db16ac8789e5_37 a b
example : tests check_db16ac8789e5_37 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第二十条（节选）　重要农村公路建设项目应当按照国家相关规定开展初步设计和施工图设计，一般农村公路建设项目可以直接进行施工图设计。
同句分段核对义务与可选行为
-/
def check_b794883fe0ab_20 : Rule :=
  ⟨⟨"重要农村公路建设项目", .duty, "按照国家相关规定开展初步设计和施工图设计"⟩, ⟨"一般农村公路建设项目", .option, "直接进行施工图设计"⟩⟩
theorem rule_b794883fe0ab_20 (a b : Evidence) :
    review check_b794883fe0ab_20 a b =
      (interpret check_b794883fe0ab_20.first.mode .yes, interpret check_b794883fe0ab_20.second.mode .yes) ↔
      (a.applies check_b794883fe0ab_20.first = .yes ∧ a.occurrence check_b794883fe0ab_20.first = .yes) ∧
      (b.applies check_b794883fe0ab_20.second = .yes ∧ b.occurrence check_b794883fe0ab_20.second = .yes) :=
  review_iff check_b794883fe0ab_20 a b
example : tests check_b794883fe0ab_20 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第二十六条（节选）　县级以上人民政府交通运输主管部门应当定期组织开展农村公路技术状况评定，相关评定结果应当作为县级人民政府交通运输主管部门编制农村公路年度养护计划的依据。
同句分段核对义务与义务
-/
def check_b794883fe0ab_26 : Rule :=
  ⟨⟨"县级以上人民政府交通运输主管部门", .duty, "定期组织开展农村公路技术状况评定"⟩, ⟨"相关评定结果", .duty, "作为县级人民政府交通运输主管部门编制农村公路年度养护计划的依据"⟩⟩
theorem rule_b794883fe0ab_26 (a b : Evidence) :
    review check_b794883fe0ab_26 a b =
      (interpret check_b794883fe0ab_26.first.mode .yes, interpret check_b794883fe0ab_26.second.mode .yes) ↔
      (a.applies check_b794883fe0ab_26.first = .yes ∧ a.occurrence check_b794883fe0ab_26.first = .yes) ∧
      (b.applies check_b794883fe0ab_26.second = .yes ∧ b.occurrence check_b794883fe0ab_26.second = .yes) :=
  review_iff check_b794883fe0ab_26 a b
example : tests check_b794883fe0ab_26 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第三十五条（节选）　经营者应当按照协议约定组织运营，不得擅自停止或者改变客运线路运营服务。
同句分段核对义务与禁止
-/
def check_b794883fe0ab_35 : Rule :=
  ⟨⟨"经营者", .duty, "按照协议约定组织运营"⟩, ⟨"", .ban, "擅自停止或者改变客运线路运营服务"⟩⟩
theorem rule_b794883fe0ab_35 (a b : Evidence) :
    review check_b794883fe0ab_35 a b =
      (interpret check_b794883fe0ab_35.first.mode .yes, interpret check_b794883fe0ab_35.second.mode .yes) ↔
      (a.applies check_b794883fe0ab_35.first = .yes ∧ a.occurrence check_b794883fe0ab_35.first = .yes) ∧
      (b.applies check_b794883fe0ab_35.second = .yes ∧ b.occurrence check_b794883fe0ab_35.second = .yes) :=
  review_iff check_b794883fe0ab_35 a b
example : tests check_b794883fe0ab_35 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第二十九条（节选）　发生劳动人事争议，当事人可以书面或者口头向调解组织申请调解，也可以由调解组织在征得双方当事人同意后主动开展调解。
同句分段核对可选行为与可选行为
-/
def check_ee0877faad2f_29 : Rule :=
  ⟨⟨"发生劳动人事争议，当事人", .option, "书面或者口头向调解组织申请调解"⟩, ⟨"也", .option, "由调解组织在征得双方当事人同意后主动开展调解"⟩⟩
theorem rule_ee0877faad2f_29 (a b : Evidence) :
    review check_ee0877faad2f_29 a b =
      (interpret check_ee0877faad2f_29.first.mode .yes, interpret check_ee0877faad2f_29.second.mode .yes) ↔
      (a.applies check_ee0877faad2f_29.first = .yes ∧ a.occurrence check_ee0877faad2f_29.first = .yes) ∧
      (b.applies check_ee0877faad2f_29.second = .yes ∧ b.occurrence check_ee0877faad2f_29.second = .yes) :=
  review_iff check_ee0877faad2f_29 a b
example : tests check_ee0877faad2f_29 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第三十八条（节选）　仲裁委员会之间因管辖权发生争议，应当进行协商；协商不成的，应当报请共同的上一级仲裁委员会主管部门指定管辖。
同句分段核对义务与义务
-/
def check_ee0877faad2f_38 : Rule :=
  ⟨⟨"仲裁委员会之间因管辖权发生争议，", .duty, "进行协商"⟩, ⟨"协商不成的，", .duty, "报请共同的上一级仲裁委员会主管部门指定管辖"⟩⟩
theorem rule_ee0877faad2f_38 (a b : Evidence) :
    review check_ee0877faad2f_38 a b =
      (interpret check_ee0877faad2f_38.first.mode .yes, interpret check_ee0877faad2f_38.second.mode .yes) ↔
      (a.applies check_ee0877faad2f_38.first = .yes ∧ a.occurrence check_ee0877faad2f_38.first = .yes) ∧
      (b.applies check_ee0877faad2f_38.second = .yes ∧ b.occurrence check_ee0877faad2f_38.second = .yes) :=
  review_iff check_ee0877faad2f_38 a b
example : tests check_ee0877faad2f_38 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第四十五条（节选）　申请人申请仲裁，仲裁申请书可以通过仲裁委员会指定的互联网渠道或者邮寄、传真等方式提交，也可以当面提交。
同句分段核对可选行为与可选行为
-/
def check_ee0877faad2f_45 : Rule :=
  ⟨⟨"申请人申请仲裁，仲裁申请书", .option, "通过仲裁委员会指定的互联网渠道或者邮寄、传真等方式提交"⟩, ⟨"也", .option, "当面提交"⟩⟩
theorem rule_ee0877faad2f_45 (a b : Evidence) :
    review check_ee0877faad2f_45 a b =
      (interpret check_ee0877faad2f_45.first.mode .yes, interpret check_ee0877faad2f_45.second.mode .yes) ↔
      (a.applies check_ee0877faad2f_45.first = .yes ∧ a.occurrence check_ee0877faad2f_45.first = .yes) ∧
      (b.applies check_ee0877faad2f_45.second = .yes ∧ b.occurrence check_ee0877faad2f_45.second = .yes) :=
  review_iff check_ee0877faad2f_45 a b
example : tests check_ee0877faad2f_45 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第五十条（节选）　仲裁委员会根据当事人申请或者审理案件需要，可以依法调查收集证据，也可以根据需要委托其他仲裁委员会或者其他单位调查取证。
同句分段核对可选行为与可选行为
-/
def check_ee0877faad2f_50 : Rule :=
  ⟨⟨"仲裁委员会根据当事人申请或者审理案件需要，", .option, "依法调查收集证据"⟩, ⟨"也", .option, "根据需要委托其他仲裁委员会或者其他单位调查取证"⟩⟩
theorem rule_ee0877faad2f_50 (a b : Evidence) :
    review check_ee0877faad2f_50 a b =
      (interpret check_ee0877faad2f_50.first.mode .yes, interpret check_ee0877faad2f_50.second.mode .yes) ↔
      (a.applies check_ee0877faad2f_50.first = .yes ∧ a.occurrence check_ee0877faad2f_50.first = .yes) ∧
      (b.applies check_ee0877faad2f_50.second = .yes ∧ b.occurrence check_ee0877faad2f_50.second = .yes) :=
  review_iff check_ee0877faad2f_50 a b
example : tests check_ee0877faad2f_50 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第五十五条（节选）　受送达人被依法限制人身自由的，仲裁委员会可以通过其所在看守所、监狱或者其他执法机关转交仲裁文书，有关单位应当予以配合。
同句分段核对可选行为与义务
-/
def check_ee0877faad2f_55 : Rule :=
  ⟨⟨"受送达人被依法限制人身自由的，仲裁委员会", .option, "通过其所在看守所、监狱或者其他执法机关转交仲裁文书"⟩, ⟨"有关单位", .duty, "予以配合"⟩⟩
theorem rule_ee0877faad2f_55 (a b : Evidence) :
    review check_ee0877faad2f_55 a b =
      (interpret check_ee0877faad2f_55.first.mode .yes, interpret check_ee0877faad2f_55.second.mode .yes) ↔
      (a.applies check_ee0877faad2f_55.first = .yes ∧ a.occurrence check_ee0877faad2f_55.first = .yes) ∧
      (b.applies check_ee0877faad2f_55.second = .yes ∧ b.occurrence check_ee0877faad2f_55.second = .yes) :=
  review_iff check_ee0877faad2f_55 a b
example : tests check_ee0877faad2f_55 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第五十九条（节选）　当事人协议不开庭的，仲裁庭可以根据仲裁申请书、答辩书以及其他材料作出裁决；必要时可以根据案件审理需要询问各方当事人及其仲裁代理人并听取其意见。
同句分段核对可选行为与可选行为
-/
def check_ee0877faad2f_59 : Rule :=
  ⟨⟨"当事人协议不开庭的，仲裁庭", .option, "根据仲裁申请书、答辩书以及其他材料作出裁决"⟩, ⟨"必要时", .option, "根据案件审理需要询问各方当事人及其仲裁代理人并听取其意见"⟩⟩
theorem rule_ee0877faad2f_59 (a b : Evidence) :
    review check_ee0877faad2f_59 a b =
      (interpret check_ee0877faad2f_59.first.mode .yes, interpret check_ee0877faad2f_59.second.mode .yes) ↔
      (a.applies check_ee0877faad2f_59.first = .yes ∧ a.occurrence check_ee0877faad2f_59.first = .yes) ∧
      (b.applies check_ee0877faad2f_59.second = .yes ∧ b.occurrence check_ee0877faad2f_59.second = .yes) :=
  review_iff check_ee0877faad2f_59 a b
example : tests check_ee0877faad2f_59 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第十条（节选）　北海市人民政府有关部门应当设立、公布举报电话，接到举报应当及时处理。
同句分段核对义务与义务
-/
def check_a758dd9a3a8e_10 : Rule :=
  ⟨⟨"北海市人民政府有关部门", .duty, "设立、公布举报电话"⟩, ⟨"接到举报", .duty, "及时处理"⟩⟩
theorem rule_a758dd9a3a8e_10 (a b : Evidence) :
    review check_a758dd9a3a8e_10 a b =
      (interpret check_a758dd9a3a8e_10.first.mode .yes, interpret check_a758dd9a3a8e_10.second.mode .yes) ↔
      (a.applies check_a758dd9a3a8e_10.first = .yes ∧ a.occurrence check_a758dd9a3a8e_10.first = .yes) ∧
      (b.applies check_a758dd9a3a8e_10.second = .yes ∧ b.occurrence check_a758dd9a3a8e_10.second = .yes) :=
  review_iff check_a758dd9a3a8e_10 a b
example : tests check_a758dd9a3a8e_10 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第二十五条（节选）　监督检查部门在监督检查不正当竞争行为时，被检查的经营者、利害关系人和证明人应当在监督检查部门规定的时间内如实提供有关资料或者情况，不得拒绝、拖延或者谎报。
同句分段核对义务与禁止
-/
def check_1249672d3bd7_25 : Rule :=
  ⟨⟨"监督检查部门在监督检查不正当竞争行为时，被检查的经营者、利害关系人和证明人", .duty, "在监督检查部门规定的时间内如实提供有关资料或者情况"⟩, ⟨"", .ban, "拒绝、拖延或者谎报"⟩⟩
theorem rule_1249672d3bd7_25 (a b : Evidence) :
    review check_1249672d3bd7_25 a b =
      (interpret check_1249672d3bd7_25.first.mode .yes, interpret check_1249672d3bd7_25.second.mode .yes) ↔
      (a.applies check_1249672d3bd7_25.first = .yes ∧ a.occurrence check_1249672d3bd7_25.first = .yes) ∧
      (b.applies check_1249672d3bd7_25.second = .yes ∧ b.occurrence check_1249672d3bd7_25.second = .yes) :=
  review_iff check_1249672d3bd7_25 a b
example : tests check_1249672d3bd7_25 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第二十一条（节选）　日常养护责任人应当按照养护技术规范对古树名木进行养护，可以向古树名木主管部门咨询养护知识。
同句分段核对义务与可选行为
-/
def check_84cb87b14cc1_21 : Rule :=
  ⟨⟨"日常养护责任人", .duty, "按照养护技术规范对古树名木进行养护"⟩, ⟨"", .option, "向古树名木主管部门咨询养护知识"⟩⟩
theorem rule_84cb87b14cc1_21 (a b : Evidence) :
    review check_84cb87b14cc1_21 a b =
      (interpret check_84cb87b14cc1_21.first.mode .yes, interpret check_84cb87b14cc1_21.second.mode .yes) ↔
      (a.applies check_84cb87b14cc1_21.first = .yes ∧ a.occurrence check_84cb87b14cc1_21.first = .yes) ∧
      (b.applies check_84cb87b14cc1_21.second = .yes ∧ b.occurrence check_84cb87b14cc1_21.second = .yes) :=
  review_iff check_84cb87b14cc1_21 a b
example : tests check_84cb87b14cc1_21 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ec3030d5dc3
原文节选
第十二条（节选）　执法检查组可以分若干小组开展工作，可以采取听取汇报、召开座谈会、实地检查、抽查、第三方评估、问卷调查、走访、设立专线电话以及查阅有关材料等多种方式进行。
同句分段核对可选行为与可选行为
-/
def check_8472b5f24357_12 : Rule :=
  ⟨⟨"执法检查组", .option, "分若干小组开展工作"⟩, ⟨"", .option, "采取听取汇报、召开座谈会、实地检查、抽查、第三方评估、问卷调查、走访、设立专线电话以及查阅有关材料等多种方式进行"⟩⟩
theorem rule_8472b5f24357_12 (a b : Evidence) :
    review check_8472b5f24357_12 a b =
      (interpret check_8472b5f24357_12.first.mode .yes, interpret check_8472b5f24357_12.second.mode .yes) ↔
      (a.applies check_8472b5f24357_12.first = .yes ∧ a.occurrence check_8472b5f24357_12.first = .yes) ∧
      (b.applies check_8472b5f24357_12.second = .yes ∧ b.occurrence check_8472b5f24357_12.second = .yes) :=
  review_iff check_8472b5f24357_12 a b
example : tests check_8472b5f24357_12 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ec3030d5dc3
原文节选
第十四条（节选）　对于重大涉嫌违法问题或者执法中存在的普遍性、倾向性问题，专门委员会或者工作机构可以听取有关机关的汇报；经主任会议同意，可以责成有关机关依法处理并报告处理结果。
同句分段核对可选行为与可选行为
-/
def check_8472b5f24357_14 : Rule :=
  ⟨⟨"对于重大涉嫌违法问题或者执法中存在的普遍性、倾向性问题，专门委员会或者工作机构", .option, "听取有关机关的汇报"⟩, ⟨"经主任会议同意，", .option, "责成有关机关依法处理并报告处理结果"⟩⟩
theorem rule_8472b5f24357_14 (a b : Evidence) :
    review check_8472b5f24357_14 a b =
      (interpret check_8472b5f24357_14.first.mode .yes, interpret check_8472b5f24357_14.second.mode .yes) ↔
      (a.applies check_8472b5f24357_14.first = .yes ∧ a.occurrence check_8472b5f24357_14.first = .yes) ∧
      (b.applies check_8472b5f24357_14.second = .yes ∧ b.occurrence check_8472b5f24357_14.second = .yes) :=
  review_iff check_8472b5f24357_14 a b
example : tests check_8472b5f24357_14 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ec3030d5dc3
原文节选
第十九条（节选）　“一府一委两院”向常委会报告处理情况或者执行决议情况后，主任会议可以将其提出的研究处理情况报告或者执行决议情况的报告提交常委会会议审议；必要时，常委会可以组织跟踪检查。
同句分段核对可选行为与可选行为
-/
def check_8472b5f24357_19 : Rule :=
  ⟨⟨"“一府一委两院”向常委会报告处理情况或者执行决议情况后，主任会议", .option, "将其提出的研究处理情况报告或者执行决议情况的报告提交常委会会议审议"⟩, ⟨"必要时，常委会", .option, "组织跟踪检查"⟩⟩
theorem rule_8472b5f24357_19 (a b : Evidence) :
    review check_8472b5f24357_19 a b =
      (interpret check_8472b5f24357_19.first.mode .yes, interpret check_8472b5f24357_19.second.mode .yes) ↔
      (a.applies check_8472b5f24357_19.first = .yes ∧ a.occurrence check_8472b5f24357_19.first = .yes) ∧
      (b.applies check_8472b5f24357_19.second = .yes ∧ b.occurrence check_8472b5f24357_19.second = .yes) :=
  review_iff check_8472b5f24357_19 a b
example : tests check_8472b5f24357_19 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第十一条（节选）　有关国家机关和组织依照地方性法规、自治条例、单行条例（以下统称法规）的明确要求对专门事项作出的配套规范性文件，应当报送法规制定机关备案；符合本条例第九条规定的，应当同时报送本级人民代表大会常务委员会备案。
同句分段核对义务与义务
-/
def check_e2d3e0481cbb_11 : Rule :=
  ⟨⟨"有关国家机关和组织依照地方性法规、自治条例、单行条例（以下统称法规）的明确要求对专门事项作出的配套规范性文件，", .duty, "报送法规制定机关备案"⟩, ⟨"符合本条例第九条规定的，", .duty, "同时报送本级人民代表大会常务委员会备案"⟩⟩
theorem rule_e2d3e0481cbb_11 (a b : Evidence) :
    review check_e2d3e0481cbb_11 a b =
      (interpret check_e2d3e0481cbb_11.first.mode .yes, interpret check_e2d3e0481cbb_11.second.mode .yes) ↔
      (a.applies check_e2d3e0481cbb_11.first = .yes ∧ a.occurrence check_e2d3e0481cbb_11.first = .yes) ∧
      (b.applies check_e2d3e0481cbb_11.second = .yes ∧ b.occurrence check_e2d3e0481cbb_11.second = .yes) :=
  review_iff check_e2d3e0481cbb_11 a b
example : tests check_e2d3e0481cbb_11 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第十八条（节选）　县级以上人民政府、监察委员会、人民法院、人民检察院认为本级人民代表大会常务委员会接受备案的规范性文件有本条例第二十三条所列情形之一的，可以书面提出审查要求；设区的市、县级人民代表大会常务委员会认为上一级人民代表大会常务委员会接受备案的规范性文件有本条例第二十三条所列情形之一的，可以向上一级人民代表大会常务委员会书面提出审查要求。
同句分段核对可选行为与可选行为
-/
def check_e2d3e0481cbb_18 : Rule :=
  ⟨⟨"县级以上人民政府、监察委员会、人民法院、人民检察院认为本级人民代表大会常务委员会接受备案的规范性文件有本条例第二十三条所列情形之一的，", .option, "书面提出审查要求"⟩, ⟨"设区的市、县级人民代表大会常务委员会认为上一级人民代表大会常务委员会接受备案的规范性文件有本条例第二十三条所列情形之一的，", .option, "向上一级人民代表大会常务委员会书面提出审查要求"⟩⟩
theorem rule_e2d3e0481cbb_18 (a b : Evidence) :
    review check_e2d3e0481cbb_18 a b =
      (interpret check_e2d3e0481cbb_18.first.mode .yes, interpret check_e2d3e0481cbb_18.second.mode .yes) ↔
      (a.applies check_e2d3e0481cbb_18.first = .yes ∧ a.occurrence check_e2d3e0481cbb_18.first = .yes) ∧
      (b.applies check_e2d3e0481cbb_18.second = .yes ∧ b.occurrence check_e2d3e0481cbb_18.second = .yes) :=
  review_iff check_e2d3e0481cbb_18 a b
example : tests check_e2d3e0481cbb_18 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第二十一条（节选）　选区可以按居住状况划分，也可以按生产单位、事业单位、工作单位划分。
同句分段核对可选行为与可选行为
-/
def check_d618a471594d_21 : Rule :=
  ⟨⟨"选区", .option, "按居住状况划分"⟩, ⟨"也", .option, "按生产单位、事业单位、工作单位划分"⟩⟩
theorem rule_d618a471594d_21 (a b : Evidence) :
    review check_d618a471594d_21 a b =
      (interpret check_d618a471594d_21.first.mode .yes, interpret check_d618a471594d_21.second.mode .yes) ↔
      (a.applies check_d618a471594d_21.first = .yes ∧ a.occurrence check_d618a471594d_21.first = .yes) ∧
      (b.applies check_d618a471594d_21.second = .yes ∧ b.occurrence check_d618a471594d_21.second = .yes) :=
  review_iff check_d618a471594d_21 a b
example : tests check_d618a471594d_21 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第五十二条（节选）　县级的人民代表大会代表可以向本级人民代表大会常务委员会书面提出辞职，乡级的人民代表大会代表可以向本级人民代表大会书面提出辞职。
同句分段核对可选行为与可选行为
-/
def check_d618a471594d_52 : Rule :=
  ⟨⟨"县级的人民代表大会代表", .option, "向本级人民代表大会常务委员会书面提出辞职"⟩, ⟨"乡级的人民代表大会代表", .option, "向本级人民代表大会书面提出辞职"⟩⟩
theorem rule_d618a471594d_52 (a b : Evidence) :
    review check_d618a471594d_52 a b =
      (interpret check_d618a471594d_52.first.mode .yes, interpret check_d618a471594d_52.second.mode .yes) ↔
      (a.applies check_d618a471594d_52.first = .yes ∧ a.occurrence check_d618a471594d_52.first = .yes) ∧
      (b.applies check_d618a471594d_52.second = .yes ∧ b.occurrence check_d618a471594d_52.second = .yes) :=
  review_iff check_d618a471594d_52 a b
example : tests check_d618a471594d_52 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第五十四条（节选）　补选出缺的代表时，代表候选人的名额可以多于应选代表的名额，也可以同应选代表的名额相等。
同句分段核对可选行为与可选行为
-/
def check_d618a471594d_54 : Rule :=
  ⟨⟨"补选出缺的代表时，代表候选人的名额", .option, "多于应选代表的名额"⟩, ⟨"也", .option, "同应选代表的名额相等"⟩⟩
theorem rule_d618a471594d_54 (a b : Evidence) :
    review check_d618a471594d_54 a b =
      (interpret check_d618a471594d_54.first.mode .yes, interpret check_d618a471594d_54.second.mode .yes) ↔
      (a.applies check_d618a471594d_54.first = .yes ∧ a.occurrence check_d618a471594d_54.first = .yes) ∧
      (b.applies check_d618a471594d_54.second = .yes ∧ b.occurrence check_d618a471594d_54.second = .yes) :=
  review_iff check_d618a471594d_54 a b
example : tests check_d618a471594d_54 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第十一条（节选）　自治区人民政府生态环境主管部门接到移出地省级人民政府生态环境主管部门通报的固体废物转移信息后，应当及时通知接受单位所在地设区的市人民政府生态环境主管部门；设区的市人民政府生态环境主管部门应当会同有关部门予以核实，并及时反馈核实情况。
同句分段核对义务与义务
-/
def check_1bb91f5e4999_11 : Rule :=
  ⟨⟨"自治区人民政府生态环境主管部门接到移出地省级人民政府生态环境主管部门通报的固体废物转移信息后，", .duty, "及时通知接受单位所在地设区的市人民政府生态环境主管部门"⟩, ⟨"设区的市人民政府生态环境主管部门", .duty, "会同有关部门予以核实，并及时反馈核实情况"⟩⟩
theorem rule_1bb91f5e4999_11 (a b : Evidence) :
    review check_1bb91f5e4999_11 a b =
      (interpret check_1bb91f5e4999_11.first.mode .yes, interpret check_1bb91f5e4999_11.second.mode .yes) ↔
      (a.applies check_1bb91f5e4999_11.first = .yes ∧ a.occurrence check_1bb91f5e4999_11.first = .yes) ∧
      (b.applies check_1bb91f5e4999_11.second = .yes ∧ b.occurrence check_1bb91f5e4999_11.second = .yes) :=
  review_iff check_1bb91f5e4999_11 a b
example : tests check_1bb91f5e4999_11 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第三十三条（节选）　污泥运输者应当采取密闭、防遗撒、防渗漏等防止污染环境的措施，不得在运输过程中擅自倾倒、堆放、丢弃、遗撒污泥。
同句分段核对义务与禁止
-/
def check_1bb91f5e4999_33 : Rule :=
  ⟨⟨"污泥运输者", .duty, "采取密闭、防遗撒、防渗漏等防止污染环境的措施"⟩, ⟨"", .ban, "在运输过程中擅自倾倒、堆放、丢弃、遗撒污泥"⟩⟩
theorem rule_1bb91f5e4999_33 (a b : Evidence) :
    review check_1bb91f5e4999_33 a b =
      (interpret check_1bb91f5e4999_33.first.mode .yes, interpret check_1bb91f5e4999_33.second.mode .yes) ↔
      (a.applies check_1bb91f5e4999_33.first = .yes ∧ a.occurrence check_1bb91f5e4999_33.first = .yes) ∧
      (b.applies check_1bb91f5e4999_33.second = .yes ∧ b.occurrence check_1bb91f5e4999_33.second = .yes) :=
  review_iff check_1bb91f5e4999_33 a b
example : tests check_1bb91f5e4999_33 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第五条（节选）　县级以上人民政府及其自然资源、林业、水行政主管部门和设区的市设立的管理区、开发区管理委员会、乡镇人民政府、街道办事处应当定期排查土地山林水利权属纠纷情况；对可能发生群体事件影响社会稳定的，应当采取有效措施，防止矛盾激化，并向上级报告。
同句分段核对义务与义务
-/
def check_edea94233596_5 : Rule :=
  ⟨⟨"县级以上人民政府及其自然资源、林业、水行政主管部门和设区的市设立的管理区、开发区管理委员会、乡镇人民政府、街道办事处", .duty, "定期排查土地山林水利权属纠纷情况"⟩, ⟨"对可能发生群体事件影响社会稳定的，", .duty, "采取有效措施，防止矛盾激化，并向上级报告"⟩⟩
theorem rule_edea94233596_5 (a b : Evidence) :
    review check_edea94233596_5 a b =
      (interpret check_edea94233596_5.first.mode .yes, interpret check_edea94233596_5.second.mode .yes) ↔
      (a.applies check_edea94233596_5.first = .yes ∧ a.occurrence check_edea94233596_5.first = .yes) ∧
      (b.applies check_edea94233596_5.second = .yes ∧ b.occurrence check_edea94233596_5.second = .yes) :=
  review_iff check_edea94233596_5 a b
example : tests check_edea94233596_5 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第七条（节选）　权属纠纷当事人以及其他人员不得利用土地山林水利权属纠纷扰乱社会管理秩序，不得阻挠、妨碍权属纠纷调解、处理工作。
同句分段核对禁止与禁止
-/
def check_edea94233596_7 : Rule :=
  ⟨⟨"权属纠纷当事人以及其他人员", .ban, "利用土地山林水利权属纠纷扰乱社会管理秩序"⟩, ⟨"", .ban, "阻挠、妨碍权属纠纷调解、处理工作"⟩⟩
theorem rule_edea94233596_7 (a b : Evidence) :
    review check_edea94233596_7 a b =
      (interpret check_edea94233596_7.first.mode .yes, interpret check_edea94233596_7.second.mode .yes) ↔
      (a.applies check_edea94233596_7.first = .yes ∧ a.occurrence check_edea94233596_7.first = .yes) ∧
      (b.applies check_edea94233596_7.second = .yes ∧ b.occurrence check_edea94233596_7.second = .yes) :=
  review_iff check_edea94233596_7 a b
example : tests check_edea94233596_7 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第九条（节选）　当事人可以向村民委员会、居民委员会及其人民调解委员会申请调解；村民委员会、居民委员会及其人民调解委员会也可以主动调解。
同句分段核对可选行为与可选行为
-/
def check_edea94233596_9 : Rule :=
  ⟨⟨"当事人", .option, "向村民委员会、居民委员会及其人民调解委员会申请调解"⟩, ⟨"村民委员会、居民委员会及其人民调解委员会也", .option, "主动调解"⟩⟩
theorem rule_edea94233596_9 (a b : Evidence) :
    review check_edea94233596_9 a b =
      (interpret check_edea94233596_9.first.mode .yes, interpret check_edea94233596_9.second.mode .yes) ↔
      (a.applies check_edea94233596_9.first = .yes ∧ a.occurrence check_edea94233596_9.first = .yes) ∧
      (b.applies check_edea94233596_9.second = .yes ∧ b.occurrence check_edea94233596_9.second = .yes) :=
  review_iff check_edea94233596_9 a b
example : tests check_edea94233596_9 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第十七条（节选）　个人之间、个人与单位之间、单位之间因水资源使用权引发的纠纷，权属纠纷当事人可以申请县级以上人民政府或者其授权的部门调解，也可以直接向人民法院提起民事诉讼。
同句分段核对可选行为与可选行为
-/
def check_edea94233596_17 : Rule :=
  ⟨⟨"个人之间、个人与单位之间、单位之间因水资源使用权引发的纠纷，权属纠纷当事人", .option, "申请县级以上人民政府或者其授权的部门调解"⟩, ⟨"也", .option, "直接向人民法院提起民事诉讼"⟩⟩
theorem rule_edea94233596_17 (a b : Evidence) :
    review check_edea94233596_17 a b =
      (interpret check_edea94233596_17.first.mode .yes, interpret check_edea94233596_17.second.mode .yes) ↔
      (a.applies check_edea94233596_17.first = .yes ∧ a.occurrence check_edea94233596_17.first = .yes) ∧
      (b.applies check_edea94233596_17.second = .yes ∧ b.occurrence check_edea94233596_17.second = .yes) :=
  review_iff check_edea94233596_17 a b
example : tests check_edea94233596_17 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第二十九条（节选）　土地山林水利权属纠纷调处工作人员与本案有利害关系的，应当回避；权属纠纷当事人也可以申请其回避。
同句分段核对义务与可选行为
-/
def check_edea94233596_29 : Rule :=
  ⟨⟨"土地山林水利权属纠纷调处工作人员与本案有利害关系的，", .duty, "回避"⟩, ⟨"权属纠纷当事人也", .option, "申请其回避"⟩⟩
theorem rule_edea94233596_29 (a b : Evidence) :
    review check_edea94233596_29 a b =
      (interpret check_edea94233596_29.first.mode .yes, interpret check_edea94233596_29.second.mode .yes) ↔
      (a.applies check_edea94233596_29.first = .yes ∧ a.occurrence check_edea94233596_29.first = .yes) ∧
      (b.applies check_edea94233596_29.second = .yes ∧ b.occurrence check_edea94233596_29.second = .yes) :=
  review_iff check_edea94233596_29 a b
example : tests check_edea94233596_29 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第十六条（节选）　自然资源行政主管部门应当建立土地监察工作报告制度，定期向同级人民政府和上一级自然资源行政主管部门报告土地监察工作；上级自然资源行政主管部门应当定期或者不定期地检查督促下级自然资源行政主管部门开展土地监察的各项业务。
同句分段核对义务与义务
-/
def check_0955e979829f_16 : Rule :=
  ⟨⟨"自然资源行政主管部门", .duty, "建立土地监察工作报告制度，定期向同级人民政府和上一级自然资源行政主管部门报告土地监察工作"⟩, ⟨"上级自然资源行政主管部门", .duty, "定期或者不定期地检查督促下级自然资源行政主管部门开展土地监察的各项业务"⟩⟩
theorem rule_0955e979829f_16 (a b : Evidence) :
    review check_0955e979829f_16 a b =
      (interpret check_0955e979829f_16.first.mode .yes, interpret check_0955e979829f_16.second.mode .yes) ↔
      (a.applies check_0955e979829f_16.first = .yes ∧ a.occurrence check_0955e979829f_16.first = .yes) ∧
      (b.applies check_0955e979829f_16.second = .yes ∧ b.occurrence check_0955e979829f_16.second = .yes) :=
  review_iff check_0955e979829f_16 a b
example : tests check_0955e979829f_16 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第二十五条（节选）　自治区人民政府应当将国务院确定的永久基本农田保护任务逐级分解下达，设区的市的永久基本农田一般应当占本行政区域内耕地的百分之八十以上。
同句分段核对义务与义务
-/
def check_0cca74435909_25 : Rule :=
  ⟨⟨"自治区人民政府", .duty, "将国务院确定的永久基本农田保护任务逐级分解下达"⟩, ⟨"设区的市的永久基本农田一般", .duty, "占本行政区域内耕地的百分之八十以上"⟩⟩
theorem rule_0cca74435909_25 (a b : Evidence) :
    review check_0cca74435909_25 a b =
      (interpret check_0cca74435909_25.first.mode .yes, interpret check_0cca74435909_25.second.mode .yes) ↔
      (a.applies check_0cca74435909_25.first = .yes ∧ a.occurrence check_0cca74435909_25.first = .yes) ∧
      (b.applies check_0cca74435909_25.second = .yes ∧ b.occurrence check_0cca74435909_25.second = .yes) :=
  review_iff check_0cca74435909_25 a b
example : tests check_0cca74435909_25 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第五十八条（节选）　县级以上人民政府应当将土壤污染防治情况纳入环境状况和环境保护目标完成情况年度报告，向本级人民代表大会或者人民代表大会常务委员会报告；发生重大土壤污染事件的，应当及时向本级人民代表大会常务委员会报告应对处置情况，依法接受监督，并向社会公开。
同句分段核对义务与义务
-/
def check_47c7ed41ecfb_58 : Rule :=
  ⟨⟨"县级以上人民政府", .duty, "将土壤污染防治情况纳入环境状况和环境保护目标完成情况年度报告，向本级人民代表大会或者人民代表大会常务委员会报告"⟩, ⟨"发生重大土壤污染事件的，", .duty, "及时向本级人民代表大会常务委员会报告应对处置情况，依法接受监督，并向社会公开"⟩⟩
theorem rule_47c7ed41ecfb_58 (a b : Evidence) :
    review check_47c7ed41ecfb_58 a b =
      (interpret check_47c7ed41ecfb_58.first.mode .yes, interpret check_47c7ed41ecfb_58.second.mode .yes) ↔
      (a.applies check_47c7ed41ecfb_58.first = .yes ∧ a.occurrence check_47c7ed41ecfb_58.first = .yes) ∧
      (b.applies check_47c7ed41ecfb_58.second = .yes ∧ b.occurrence check_47c7ed41ecfb_58.second = .yes) :=
  review_iff check_47c7ed41ecfb_58 a b
example : tests check_47c7ed41ecfb_58 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第十条（节选）　地方金融组织应当依法建立金融消费者和投资者适当性制度，不得向金融消费者和投资者推介与其自身需求、风险承受能力等不相符合的金融产品和服务，保障金融消费者和投资者自主选择权。
同句分段核对义务与禁止
-/
def check_5d3eb1b531dd_10 : Rule :=
  ⟨⟨"地方金融组织", .duty, "依法建立金融消费者和投资者适当性制度"⟩, ⟨"", .ban, "向金融消费者和投资者推介与其自身需求、风险承受能力等不相符合的金融产品和服务，保障金融消费者和投资者自主选择权"⟩⟩
theorem rule_5d3eb1b531dd_10 (a b : Evidence) :
    review check_5d3eb1b531dd_10 a b =
      (interpret check_5d3eb1b531dd_10.first.mode .yes, interpret check_5d3eb1b531dd_10.second.mode .yes) ↔
      (a.applies check_5d3eb1b531dd_10.first = .yes ∧ a.occurrence check_5d3eb1b531dd_10.first = .yes) ∧
      (b.applies check_5d3eb1b531dd_10.second = .yes ∧ b.occurrence check_5d3eb1b531dd_10.second = .yes) :=
  review_iff check_5d3eb1b531dd_10 a b
example : tests check_5d3eb1b531dd_10 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第十二条（节选）　广告经营者和广告发布者应当依法查验有关单位和个人提供的相关金融业务许可、授权证明材料，不得发布与许可、授权范围不一致的金融营销宣传内容。
同句分段核对义务与禁止
-/
def check_5d3eb1b531dd_12 : Rule :=
  ⟨⟨"广告经营者和广告发布者", .duty, "依法查验有关单位和个人提供的相关金融业务许可、授权证明材料"⟩, ⟨"", .ban, "发布与许可、授权范围不一致的金融营销宣传内容"⟩⟩
theorem rule_5d3eb1b531dd_12 (a b : Evidence) :
    review check_5d3eb1b531dd_12 a b =
      (interpret check_5d3eb1b531dd_12.first.mode .yes, interpret check_5d3eb1b531dd_12.second.mode .yes) ↔
      (a.applies check_5d3eb1b531dd_12.first = .yes ∧ a.occurrence check_5d3eb1b531dd_12.first = .yes) ∧
      (b.applies check_5d3eb1b531dd_12.second = .yes ∧ b.occurrence check_5d3eb1b531dd_12.second = .yes) :=
  review_iff check_5d3eb1b531dd_12 a b
example : tests check_5d3eb1b531dd_12 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第十九条（节选）　地方金融组织对地方金融监督管理部门依法实施的现场检查应当予以配合，不得拒绝、阻碍。
同句分段核对义务与禁止
-/
def check_5d3eb1b531dd_19 : Rule :=
  ⟨⟨"地方金融组织对地方金融监督管理部门依法实施的现场检查", .duty, "予以配合"⟩, ⟨"", .ban, "拒绝、阻碍"⟩⟩
theorem rule_5d3eb1b531dd_19 (a b : Evidence) :
    review check_5d3eb1b531dd_19 a b =
      (interpret check_5d3eb1b531dd_19.first.mode .yes, interpret check_5d3eb1b531dd_19.second.mode .yes) ↔
      (a.applies check_5d3eb1b531dd_19.first = .yes ∧ a.occurrence check_5d3eb1b531dd_19.first = .yes) ∧
      (b.applies check_5d3eb1b531dd_19.second = .yes ∧ b.occurrence check_5d3eb1b531dd_19.second = .yes) :=
  review_iff check_5d3eb1b531dd_19 a b
example : tests check_5d3eb1b531dd_19 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第十条（节选）　房地产开发经营应当由依法设立并取得资质证书的开发企业进行，无资质证书的开发企业和其他单位及个人不得进行房地产开发经营活动。
同句分段核对义务与禁止
-/
def check_9dd09d1d19e5_10 : Rule :=
  ⟨⟨"房地产开发经营", .duty, "由依法设立并取得资质证书的开发企业进行"⟩, ⟨"无资质证书的开发企业和其他单位及个人", .ban, "进行房地产开发经营活动"⟩⟩
theorem rule_9dd09d1d19e5_10 (a b : Evidence) :
    review check_9dd09d1d19e5_10 a b =
      (interpret check_9dd09d1d19e5_10.first.mode .yes, interpret check_9dd09d1d19e5_10.second.mode .yes) ↔
      (a.applies check_9dd09d1d19e5_10.first = .yes ∧ a.occurrence check_9dd09d1d19e5_10.first = .yes) ∧
      (b.applies check_9dd09d1d19e5_10.second = .yes ∧ b.occurrence check_9dd09d1d19e5_10.second = .yes) :=
  review_iff check_9dd09d1d19e5_10 a b
example : tests check_9dd09d1d19e5_10 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第十一条（节选）　任何单位或者个人不得向开发企业非法收取费用，也不得无偿占用或者强迫压价购买开发企业的商品房。
同句分段核对禁止与禁止
-/
def check_9dd09d1d19e5_11 : Rule :=
  ⟨⟨"任何单位或者个人", .ban, "向开发企业非法收取费用"⟩, ⟨"也", .ban, "无偿占用或者强迫压价购买开发企业的商品房"⟩⟩
theorem rule_9dd09d1d19e5_11 (a b : Evidence) :
    review check_9dd09d1d19e5_11 a b =
      (interpret check_9dd09d1d19e5_11.first.mode .yes, interpret check_9dd09d1d19e5_11.second.mode .yes) ↔
      (a.applies check_9dd09d1d19e5_11.first = .yes ∧ a.occurrence check_9dd09d1d19e5_11.first = .yes) ∧
      (b.applies check_9dd09d1d19e5_11.second = .yes ∧ b.occurrence check_9dd09d1d19e5_11.second = .yes) :=
  review_iff check_9dd09d1d19e5_11 a b
example : tests check_9dd09d1d19e5_11 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第十七条（节选）　开发企业在房地产开发项目建设过程中，不得擅自变更项目性质和规划设计；确需变更的，应当按规定报经原批准机关批准。
同句分段核对禁止与义务
-/
def check_9dd09d1d19e5_17 : Rule :=
  ⟨⟨"开发企业在房地产开发项目建设过程中，", .ban, "擅自变更项目性质和规划设计"⟩, ⟨"确需变更的，", .duty, "按规定报经原批准机关批准"⟩⟩
theorem rule_9dd09d1d19e5_17 (a b : Evidence) :
    review check_9dd09d1d19e5_17 a b =
      (interpret check_9dd09d1d19e5_17.first.mode .yes, interpret check_9dd09d1d19e5_17.second.mode .yes) ↔
      (a.applies check_9dd09d1d19e5_17.first = .yes ∧ a.occurrence check_9dd09d1d19e5_17.first = .yes) ∧
      (b.applies check_9dd09d1d19e5_17.second = .yes ∧ b.occurrence check_9dd09d1d19e5_17.second = .yes) :=
  review_iff check_9dd09d1d19e5_17 a b
example : tests check_9dd09d1d19e5_17 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第四十五条（节选）　各级人民政府应当对所属有关部门履行化解矛盾纠纷工作职责进行监督，有关主管部门应当对本领域的行业调解组织的调解工作进行监督。
同句分段核对义务与义务
-/
def check_e482dc81a3c5_45 : Rule :=
  ⟨⟨"各级人民政府", .duty, "对所属有关部门履行化解矛盾纠纷工作职责进行监督"⟩, ⟨"有关主管部门", .duty, "对本领域的行业调解组织的调解工作进行监督"⟩⟩
theorem rule_e482dc81a3c5_45 (a b : Evidence) :
    review check_e482dc81a3c5_45 a b =
      (interpret check_e482dc81a3c5_45.first.mode .yes, interpret check_e482dc81a3c5_45.second.mode .yes) ↔
      (a.applies check_e482dc81a3c5_45.first = .yes ∧ a.occurrence check_e482dc81a3c5_45.first = .yes) ∧
      (b.applies check_e482dc81a3c5_45.second = .yes ∧ b.occurrence check_e482dc81a3c5_45.second = .yes) :=
  review_iff check_e482dc81a3c5_45 a b
example : tests check_e482dc81a3c5_45 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第二十八条（节选）　数据提供单位应当自收到校核申请之日起五个工作日内校核完毕；情况复杂需要延长校核时间的，经数据提供单位主要负责人批准，可以延长至十个工作日。
同句分段核对义务与可选行为
-/
def check_78b8edc354ce_28 : Rule :=
  ⟨⟨"数据提供单位", .duty, "自收到校核申请之日起五个工作日内校核完毕"⟩, ⟨"情况复杂需要延长校核时间的，经数据提供单位主要负责人批准，", .option, "延长至十个工作日"⟩⟩
theorem rule_78b8edc354ce_28 (a b : Evidence) :
    review check_78b8edc354ce_28 a b =
      (interpret check_78b8edc354ce_28.first.mode .yes, interpret check_78b8edc354ce_28.second.mode .yes) ↔
      (a.applies check_78b8edc354ce_28.first = .yes ∧ a.occurrence check_78b8edc354ce_28.first = .yes) ∧
      (b.applies check_78b8edc354ce_28.second = .yes ∧ b.occurrence check_78b8edc354ce_28.second = .yes) :=
  review_iff check_78b8edc354ce_28 a b
example : tests check_78b8edc354ce_28 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第三十五条（节选）　同级人民政府大数据主管部门应当自收到申请之日起二个工作日内征求数据提供单位意见，数据提供单位应当在五个工作日内反馈。
同句分段核对义务与义务
-/
def check_78b8edc354ce_35 : Rule :=
  ⟨⟨"同级人民政府大数据主管部门", .duty, "自收到申请之日起二个工作日内征求数据提供单位意见"⟩, ⟨"数据提供单位", .duty, "在五个工作日内反馈"⟩⟩
theorem rule_78b8edc354ce_35 (a b : Evidence) :
    review check_78b8edc354ce_35 a b =
      (interpret check_78b8edc354ce_35.first.mode .yes, interpret check_78b8edc354ce_35.second.mode .yes) ↔
      (a.applies check_78b8edc354ce_35.first = .yes ∧ a.occurrence check_78b8edc354ce_35.first = .yes) ∧
      (b.applies check_78b8edc354ce_35.second = .yes ∧ b.occurrence check_78b8edc354ce_35.second = .yes) :=
  review_iff check_78b8edc354ce_35 a b
example : tests check_78b8edc354ce_35 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60
原文节选
第十二条（节选）　义务教育阶段学校不得公布学生学业考试成绩排名，不得强制学生留级、退学。
同句分段核对禁止与禁止
-/
def check_ef1d1c65a24d_12 : Rule :=
  ⟨⟨"义务教育阶段学校", .ban, "公布学生学业考试成绩排名"⟩, ⟨"", .ban, "强制学生留级、退学"⟩⟩
theorem rule_ef1d1c65a24d_12 (a b : Evidence) :
    review check_ef1d1c65a24d_12 a b =
      (interpret check_ef1d1c65a24d_12.first.mode .yes, interpret check_ef1d1c65a24d_12.second.mode .yes) ↔
      (a.applies check_ef1d1c65a24d_12.first = .yes ∧ a.occurrence check_ef1d1c65a24d_12.first = .yes) ∧
      (b.applies check_ef1d1c65a24d_12.second = .yes ∧ b.occurrence check_ef1d1c65a24d_12.second = .yes) :=
  review_iff check_ef1d1c65a24d_12 a b
example : tests check_ef1d1c65a24d_12 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《广西壮族自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60
原文节选
第十四条（节选）　义务教育阶段公办学校的校舍、场地、设施等必须用于教育教学活动，任何单位和个人不得侵占、破坏、平调、私分或者转让。
同句分段核对义务与禁止
-/
def check_ef1d1c65a24d_14 : Rule :=
  ⟨⟨"义务教育阶段公办学校的校舍、场地、设施等", .duty, "用于教育教学活动"⟩, ⟨"任何单位和个人", .ban, "侵占、破坏、平调、私分或者转让"⟩⟩
theorem rule_ef1d1c65a24d_14 (a b : Evidence) :
    review check_ef1d1c65a24d_14 a b =
      (interpret check_ef1d1c65a24d_14.first.mode .yes, interpret check_ef1d1c65a24d_14.second.mode .yes) ↔
      (a.applies check_ef1d1c65a24d_14.first = .yes ∧ a.occurrence check_ef1d1c65a24d_14.first = .yes) ∧
      (b.applies check_ef1d1c65a24d_14.second = .yes ∧ b.occurrence check_ef1d1c65a24d_14.second = .yes) :=
  review_iff check_ef1d1c65a24d_14 a b
example : tests check_ef1d1c65a24d_14 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5fa508f340e
原文节选
第十七条（节选）　调研结束后的二十日内，县级以上人民代表大会代表应当将调研报告提交本级人民代表大会常务委员会办事机构；乡、民族乡、镇人民代表大会代表应当将调研报告提交乡、民族乡、镇人民代表大会主席团。
同句分段核对义务与义务
-/
def check_ffa403c61c12_17 : Rule :=
  ⟨⟨"调研结束后的二十日内，县级以上人民代表大会代表", .duty, "将调研报告提交本级人民代表大会常务委员会办事机构"⟩, ⟨"乡、民族乡、镇人民代表大会代表", .duty, "将调研报告提交乡、民族乡、镇人民代表大会主席团"⟩⟩
theorem rule_ffa403c61c12_17 (a b : Evidence) :
    review check_ffa403c61c12_17 a b =
      (interpret check_ffa403c61c12_17.first.mode .yes, interpret check_ffa403c61c12_17.second.mode .yes) ↔
      (a.applies check_ffa403c61c12_17.first = .yes ∧ a.occurrence check_ffa403c61c12_17.first = .yes) ∧
      (b.applies check_ffa403c61c12_17.second = .yes ∧ b.occurrence check_ffa403c61c12_17.second = .yes) :=
  review_iff check_ffa403c61c12_17 a b
example : tests check_ffa403c61c12_17 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5fa508f340e
原文节选
第二十七条（节选）　代表应当正确处理从事个人职业活动与执行代表职务的关系，不得利用执行代表职务干涉具体司法案件或者招投标等经济活动牟取个人利益。
同句分段核对义务与禁止
-/
def check_ffa403c61c12_27 : Rule :=
  ⟨⟨"代表", .duty, "正确处理从事个人职业活动与执行代表职务的关系"⟩, ⟨"", .ban, "利用执行代表职务干涉具体司法案件或者招投标等经济活动牟取个人利益"⟩⟩
theorem rule_ffa403c61c12_27 (a b : Evidence) :
    review check_ffa403c61c12_27 a b =
      (interpret check_ffa403c61c12_27.first.mode .yes, interpret check_ffa403c61c12_27.second.mode .yes) ↔
      (a.applies check_ffa403c61c12_27.first = .yes ∧ a.occurrence check_ffa403c61c12_27.first = .yes) ∧
      (b.applies check_ffa403c61c12_27.second = .yes ∧ b.occurrence check_ffa403c61c12_27.second = .yes) :=
  review_iff check_ffa403c61c12_27 a b
example : tests check_ffa403c61c12_27 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第四条（节选）　有关部门或者建设单位应当按照有关规定按时足额支付各项补偿费用，不得截留或者挪用。
同句分段核对义务与禁止
-/
def check_88f858509487_4 : Rule :=
  ⟨⟨"有关部门或者建设单位", .duty, "按照有关规定按时足额支付各项补偿费用"⟩, ⟨"", .ban, "截留或者挪用"⟩⟩
theorem rule_88f858509487_4 (a b : Evidence) :
    review check_88f858509487_4 a b =
      (interpret check_88f858509487_4.first.mode .yes, interpret check_88f858509487_4.second.mode .yes) ↔
      (a.applies check_88f858509487_4.first = .yes ∧ a.occurrence check_88f858509487_4.first = .yes) ∧
      (b.applies check_88f858509487_4.second = .yes ∧ b.occurrence check_88f858509487_4.second = .yes) :=
  review_iff check_88f858509487_4 a b
example : tests check_88f858509487_4 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a4740092c
原文节选
第十二条（节选）　农业科研单位和有关学校的农业科研成果通过鉴定后，可以通过农业技术推广机构推广，也可以由该农业科研单位、有关学校直接推广。
同句分段核对可选行为与可选行为
-/
def check_6397d64f1279_12 : Rule :=
  ⟨⟨"农业科研单位和有关学校的农业科研成果通过鉴定后，", .option, "通过农业技术推广机构推广"⟩, ⟨"也", .option, "由该农业科研单位、有关学校直接推广"⟩⟩
theorem rule_6397d64f1279_12 (a b : Evidence) :
    review check_6397d64f1279_12 a b =
      (interpret check_6397d64f1279_12.first.mode .yes, interpret check_6397d64f1279_12.second.mode .yes) ↔
      (a.applies check_6397d64f1279_12.first = .yes ∧ a.occurrence check_6397d64f1279_12.first = .yes) ∧
      (b.applies check_6397d64f1279_12.second = .yes ∧ b.occurrence check_6397d64f1279_12.second = .yes) :=
  review_iff check_6397d64f1279_12 a b
example : tests check_6397d64f1279_12 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267912ab7
原文节选
第四条（节选）　台湾同胞投资者及其兴办的企业，必须遵守国家法律、法规和本办法，不得损害国家利益和社会公共利益。
同句分段核对义务与禁止
-/
def check_60290c8d1d1c_4 : Rule :=
  ⟨⟨"台湾同胞投资者及其兴办的企业，", .duty, "遵守国家法律、法规和本办法"⟩, ⟨"", .ban, "损害国家利益和社会公共利益"⟩⟩
theorem rule_60290c8d1d1c_4 (a b : Evidence) :
    review check_60290c8d1d1c_4 a b =
      (interpret check_60290c8d1d1c_4.first.mode .yes, interpret check_60290c8d1d1c_4.second.mode .yes) ↔
      (a.applies check_60290c8d1d1c_4.first = .yes ∧ a.occurrence check_60290c8d1d1c_4.first = .yes) ∧
      (b.applies check_60290c8d1d1c_4.second = .yes ∧ b.occurrence check_60290c8d1d1c_4.second = .yes) :=
  review_iff check_60290c8d1d1c_4 a b
example : tests check_60290c8d1d1c_4 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267912ab7
原文节选
第五条（节选）　台湾同胞投资者以公司、企业及其他经济组织名义在本自治区投资，应当出具国家规定的有效的证明文件；以个人名义在本自治区投资，应当出具国家规定的能够证明个人身份的文件或者证书。
同句分段核对义务与义务
-/
def check_60290c8d1d1c_5 : Rule :=
  ⟨⟨"台湾同胞投资者以公司、企业及其他经济组织名义在本自治区投资，", .duty, "出具国家规定的有效的证明文件"⟩, ⟨"以个人名义在本自治区投资，", .duty, "出具国家规定的能够证明个人身份的文件或者证书"⟩⟩
theorem rule_60290c8d1d1c_5 (a b : Evidence) :
    review check_60290c8d1d1c_5 a b =
      (interpret check_60290c8d1d1c_5.first.mode .yes, interpret check_60290c8d1d1c_5.second.mode .yes) ↔
      (a.applies check_60290c8d1d1c_5.first = .yes ∧ a.occurrence check_60290c8d1d1c_5.first = .yes) ∧
      (b.applies check_60290c8d1d1c_5.second = .yes ∧ b.occurrence check_60290c8d1d1c_5.second = .yes) :=
  review_iff check_60290c8d1d1c_5 a b
example : tests check_60290c8d1d1c_5 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267912ab7
原文节选
第十六条（节选）　任何部门和单位不得擅自对台湾同胞投资企业另立收费项目或者提高收费标准；不得擅自对台湾同胞投资企业进行检查或者强制其参加各类培训、评比、赞助、产品展览等活动。
同句分段核对禁止与禁止
-/
def check_60290c8d1d1c_16 : Rule :=
  ⟨⟨"任何部门和单位", .ban, "擅自对台湾同胞投资企业另立收费项目或者提高收费标准"⟩, ⟨"", .ban, "擅自对台湾同胞投资企业进行检查或者强制其参加各类培训、评比、赞助、产品展览等活动"⟩⟩
theorem rule_60290c8d1d1c_16 (a b : Evidence) :
    review check_60290c8d1d1c_16 a b =
      (interpret check_60290c8d1d1c_16.first.mode .yes, interpret check_60290c8d1d1c_16.second.mode .yes) ↔
      (a.applies check_60290c8d1d1c_16.first = .yes ∧ a.occurrence check_60290c8d1d1c_16.first = .yes) ∧
      (b.applies check_60290c8d1d1c_16.second = .yes ∧ b.occurrence check_60290c8d1d1c_16.second = .yes) :=
  review_iff check_60290c8d1d1c_16 a b
example : tests check_60290c8d1d1c_16 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267912ab7
原文节选
第十九条（节选）　台湾同胞投资者兴办符合国家、自治区产业政策的企业，或者在贫困地区投资开发资源的项目，产品内销比例可以放宽；对生产所需原材料、零部件不需进口和所得利润不汇往境外的加工业项目，产品可以内销为主。
同句分段核对可选行为与可选行为
-/
def check_60290c8d1d1c_19 : Rule :=
  ⟨⟨"台湾同胞投资者兴办符合国家、自治区产业政策的企业，或者在贫困地区投资开发资源的项目，产品内销比例", .option, "放宽"⟩, ⟨"对生产所需原材料、零部件不需进口和所得利润不汇往境外的加工业项目，产品", .option, "内销为主"⟩⟩
theorem rule_60290c8d1d1c_19 (a b : Evidence) :
    review check_60290c8d1d1c_19 a b =
      (interpret check_60290c8d1d1c_19.first.mode .yes, interpret check_60290c8d1d1c_19.second.mode .yes) ↔
      (a.applies check_60290c8d1d1c_19.first = .yes ∧ a.occurrence check_60290c8d1d1c_19.first = .yes) ∧
      (b.applies check_60290c8d1d1c_19.second = .yes ∧ b.occurrence check_60290c8d1d1c_19.second = .yes) :=
  review_iff check_60290c8d1d1c_19 a b
example : tests check_60290c8d1d1c_19 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第三条（节选）　城市、镇、乡总体规划确定的规划区以外的农垦管区应当制定农垦管区规划，农垦管区规划区内的建设活动应当符合规划要求。
同句分段核对义务与义务
-/
def check_eb01f3285929_3 : Rule :=
  ⟨⟨"城市、镇、乡总体规划确定的规划区以外的农垦管区", .duty, "制定农垦管区规划"⟩, ⟨"农垦管区规划区内的建设活动", .duty, "符合规划要求"⟩⟩
theorem rule_eb01f3285929_3 (a b : Evidence) :
    review check_eb01f3285929_3 a b =
      (interpret check_eb01f3285929_3.first.mode .yes, interpret check_eb01f3285929_3.second.mode .yes) ↔
      (a.applies check_eb01f3285929_3.first = .yes ∧ a.occurrence check_eb01f3285929_3.first = .yes) ∧
      (b.applies check_eb01f3285929_3.second = .yes ∧ b.occurrence check_eb01f3285929_3.second = .yes) :=
  review_iff check_eb01f3285929_3 a b
example : tests check_eb01f3285929_3 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第四十七条（节选）　房屋权属证件记载的用途应当符合建设工程规划许可证或者乡村建设规划许可证确定的使用性质；有关行政主管部门核发的与房屋用途相关的行政许可证件应当与房屋权属证件记载的用途一致。
同句分段核对义务与义务
-/
def check_eb01f3285929_47 : Rule :=
  ⟨⟨"房屋权属证件记载的用途", .duty, "符合建设工程规划许可证或者乡村建设规划许可证确定的使用性质"⟩, ⟨"有关行政主管部门核发的与房屋用途相关的行政许可证件", .duty, "与房屋权属证件记载的用途一致"⟩⟩
theorem rule_eb01f3285929_47 (a b : Evidence) :
    review check_eb01f3285929_47 a b =
      (interpret check_eb01f3285929_47.first.mode .yes, interpret check_eb01f3285929_47.second.mode .yes) ↔
      (a.applies check_eb01f3285929_47.first = .yes ∧ a.occurrence check_eb01f3285929_47.first = .yes) ∧
      (b.applies check_eb01f3285929_47.second = .yes ∧ b.occurrence check_eb01f3285929_47.second = .yes) :=
  review_iff check_eb01f3285929_47 a b
example : tests check_eb01f3285929_47 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第四十八条（节选）　有关机构在依法处置房屋、土地权益前应当向城乡规划主管部门了解有关规划情况，城乡规划主管部门应当予以配合。
同句分段核对义务与义务
-/
def check_eb01f3285929_48 : Rule :=
  ⟨⟨"有关机构在依法处置房屋、土地权益前", .duty, "向城乡规划主管部门了解有关规划情况"⟩, ⟨"城乡规划主管部门", .duty, "予以配合"⟩⟩
theorem rule_eb01f3285929_48 (a b : Evidence) :
    review check_eb01f3285929_48 a b =
      (interpret check_eb01f3285929_48.first.mode .yes, interpret check_eb01f3285929_48.second.mode .yes) ↔
      (a.applies check_eb01f3285929_48.first = .yes ∧ a.occurrence check_eb01f3285929_48.first = .yes) ∧
      (b.applies check_eb01f3285929_48.second = .yes ∧ b.occurrence check_eb01f3285929_48.second = .yes) :=
  review_iff check_eb01f3285929_48 a b
example : tests check_eb01f3285929_48 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第五十条（节选）　建设单位或者个人应当在竣工验收后6个月内向城乡规划主管部门报送有关竣工验收资料，城乡规划主管部门应当出具收到竣工验收资料的证明。
同句分段核对义务与义务
-/
def check_eb01f3285929_50 : Rule :=
  ⟨⟨"建设单位或者个人", .duty, "在竣工验收后6个月内向城乡规划主管部门报送有关竣工验收资料"⟩, ⟨"城乡规划主管部门", .duty, "出具收到竣工验收资料的证明"⟩⟩
theorem rule_eb01f3285929_50 (a b : Evidence) :
    review check_eb01f3285929_50 a b =
      (interpret check_eb01f3285929_50.first.mode .yes, interpret check_eb01f3285929_50.second.mode .yes) ↔
      (a.applies check_eb01f3285929_50.first = .yes ∧ a.occurrence check_eb01f3285929_50.first = .yes) ∧
      (b.applies check_eb01f3285929_50.second = .yes ∧ b.occurrence check_eb01f3285929_50.second = .yes) :=
  review_iff check_eb01f3285929_50 a b
example : tests check_eb01f3285929_50 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第五十一条（节选）　县级以上人民政府及其城乡规划主管部门应当依法加强对城乡规划编制、审查、审批、实施、修改的监督检查；自治区农垦主管部门及其建设规划管理机构应当加强对农垦管区各项规划实施的监督检查。
同句分段核对义务与义务
-/
def check_eb01f3285929_51 : Rule :=
  ⟨⟨"县级以上人民政府及其城乡规划主管部门", .duty, "依法加强对城乡规划编制、审查、审批、实施、修改的监督检查"⟩, ⟨"自治区农垦主管部门及其建设规划管理机构", .duty, "加强对农垦管区各项规划实施的监督检查"⟩⟩
theorem rule_eb01f3285929_51 (a b : Evidence) :
    review check_eb01f3285929_51 a b =
      (interpret check_eb01f3285929_51.first.mode .yes, interpret check_eb01f3285929_51.second.mode .yes) ↔
      (a.applies check_eb01f3285929_51.first = .yes ∧ a.occurrence check_eb01f3285929_51.first = .yes) ∧
      (b.applies check_eb01f3285929_51.second = .yes ∧ b.occurrence check_eb01f3285929_51.second = .yes) :=
  review_iff check_eb01f3285929_51 a b
example : tests check_eb01f3285929_51 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda
原文节选
第十二条（节选）　居民委员会每届任期五年，届满应当及时举行换届选举，其成员可以连选连任。
同句分段核对义务与可选行为
-/
def check_f322ead241b9_12 : Rule :=
  ⟨⟨"居民委员会每届任期五年，届满", .duty, "及时举行换届选举"⟩, ⟨"其成员", .option, "连选连任"⟩⟩
theorem rule_f322ead241b9_12 (a b : Evidence) :
    review check_f322ead241b9_12 a b =
      (interpret check_f322ead241b9_12.first.mode .yes, interpret check_f322ead241b9_12.second.mode .yes) ↔
      (a.applies check_f322ead241b9_12.first = .yes ∧ a.occurrence check_f322ead241b9_12.first = .yes) ∧
      (b.applies check_f322ead241b9_12.second = .yes ∧ b.occurrence check_f322ead241b9_12.second = .yes) :=
  review_iff check_f322ead241b9_12 a b
example : tests check_f322ead241b9_12 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda
原文节选
第十四条（节选）　召集居民会议，应当提前十日通知居民；遇有特殊情况的，可以临时通知居民。
同句分段核对义务与可选行为
-/
def check_f322ead241b9_14 : Rule :=
  ⟨⟨"召集居民会议，", .duty, "提前十日通知居民"⟩, ⟨"遇有特殊情况的，", .option, "临时通知居民"⟩⟩
theorem rule_f322ead241b9_14 (a b : Evidence) :
    review check_f322ead241b9_14 a b =
      (interpret check_f322ead241b9_14.first.mode .yes, interpret check_f322ead241b9_14.second.mode .yes) ↔
      (a.applies check_f322ead241b9_14.first = .yes ∧ a.occurrence check_f322ead241b9_14.first = .yes) ∧
      (b.applies check_f322ead241b9_14.second = .yes ∧ b.occurrence check_f322ead241b9_14.second = .yes) :=
  review_iff check_f322ead241b9_14 a b
example : tests check_f322ead241b9_14 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda
原文节选
第十五条（节选）　召开居民代表会议，居民委员会应当提前三日将拟讨论决定的事项通知居民代表会议组成人员，重要事项应当提供相关材料。
同句分段核对义务与义务
-/
def check_f322ead241b9_15 : Rule :=
  ⟨⟨"召开居民代表会议，居民委员会", .duty, "提前三日将拟讨论决定的事项通知居民代表会议组成人员"⟩, ⟨"重要事项", .duty, "提供相关材料"⟩⟩
theorem rule_f322ead241b9_15 (a b : Evidence) :
    review check_f322ead241b9_15 a b =
      (interpret check_f322ead241b9_15.first.mode .yes, interpret check_f322ead241b9_15.second.mode .yes) ↔
      (a.applies check_f322ead241b9_15.first = .yes ∧ a.occurrence check_f322ead241b9_15.first = .yes) ∧
      (b.applies check_f322ead241b9_15.second = .yes ∧ b.occurrence check_f322ead241b9_15.second = .yes) :=
  review_iff check_f322ead241b9_15 a b
example : tests check_f322ead241b9_15 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
