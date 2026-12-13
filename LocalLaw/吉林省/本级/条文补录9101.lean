import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文节选
第二十一条（节选）　民族乡人民代表大会主席团应当有一定比例的本民族代表。
义务履行逐份记录核对
-/
def check_337714c0de42_21 : Rule :=
  ⟨"民族乡人民代表大会主席团", .duty, "有一定比例的本民族代表"⟩
theorem rule_337714c0de42_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_337714c0de42_21 s allSeen xs = positive check_337714c0de42_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_337714c0de42_21 x) ∧
    (review check_337714c0de42_21 s allSeen xs = negative check_337714c0de42_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_337714c0de42_21 xs = .no) :=
  ⟨positive_iff check_337714c0de42_21 s allSeen xs, negative_iff check_337714c0de42_21 s allSeen xs⟩
example : tests check_337714c0de42_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林省人民代表大会常务委员会批准民族自治地方自治条例和单行条例工作程序的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975dd01e807091
原文节选
第四条（节选）　省人大常委会应当将批准民族自治地方报请的自治条例、单行条例工作列入年度工作要点。
义务履行逐份记录核对
-/
def check_43fe1e81f13c_4 : Rule :=
  ⟨"省人大常委会", .duty, "将批准民族自治地方报请的自治条例、单行条例工作列入年度工作要点"⟩
theorem rule_43fe1e81f13c_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_43fe1e81f13c_4 s allSeen xs = positive check_43fe1e81f13c_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_43fe1e81f13c_4 x) ∧
    (review check_43fe1e81f13c_4 s allSeen xs = negative check_43fe1e81f13c_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_43fe1e81f13c_4 xs = .no) :=
  ⟨positive_iff check_43fe1e81f13c_4 s allSeen xs, negative_iff check_43fe1e81f13c_4 s allSeen xs⟩
example : tests check_43fe1e81f13c_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林省人民代表大会常务委员会批准民族自治地方自治条例和单行条例工作程序的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975dd01e807091
原文节选
第五条（节选）　民族自治地方人大常委会应当于每年第四季度将下一年度的立法项目报送省人大民族侨务外事委员会。
义务履行逐份记录核对
-/
def check_43fe1e81f13c_5 : Rule :=
  ⟨"民族自治地方人大常委会", .duty, "于每年第四季度将下一年度的立法项目报送省人大民族侨务外事委员会"⟩
theorem rule_43fe1e81f13c_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_43fe1e81f13c_5 s allSeen xs = positive check_43fe1e81f13c_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_43fe1e81f13c_5 x) ∧
    (review check_43fe1e81f13c_5 s allSeen xs = negative check_43fe1e81f13c_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_43fe1e81f13c_5 xs = .no) :=
  ⟨positive_iff check_43fe1e81f13c_5 s allSeen xs, negative_iff check_43fe1e81f13c_5 s allSeen xs⟩
example : tests check_43fe1e81f13c_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第四十一条（节选）　常务委员会组成人员应当按表决器。
义务履行逐份记录核对
-/
def check_f38deb8c9401_41 : Rule :=
  ⟨"常务委员会组成人员", .duty, "按表决器"⟩
theorem rule_f38deb8c9401_41 (s allSeen : Fact) (xs : List Entry) :
    (review check_f38deb8c9401_41 s allSeen xs = positive check_f38deb8c9401_41.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f38deb8c9401_41 x) ∧
    (review check_f38deb8c9401_41 s allSeen xs = negative check_f38deb8c9401_41.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f38deb8c9401_41 xs = .no) :=
  ⟨positive_iff check_f38deb8c9401_41 s allSeen xs, negative_iff check_f38deb8c9401_41 s allSeen xs⟩
example : tests check_f38deb8c9401_41 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第十二条（节选）　任何单位、组织和个人有权对优化营商环境工作反映情况或者提出意见建议，并对损害营商环境的行为进行投诉举报。
权利行使逐份记录核对
-/
def check_f3f86511181f_12 : Rule :=
  ⟨"任何单位、组织和个人", .right, "对优化营商环境工作反映情况或者提出意见建议，并对损害营商环境的行为进行投诉举报"⟩
theorem rule_f3f86511181f_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_f3f86511181f_12 s allSeen xs = positive check_f3f86511181f_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f3f86511181f_12 x) ∧
    (review check_f3f86511181f_12 s allSeen xs = negative check_f3f86511181f_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f3f86511181f_12 xs = .no) :=
  ⟨positive_iff check_f3f86511181f_12 s allSeen xs, negative_iff check_f3f86511181f_12 s allSeen xs⟩
example : tests check_f3f86511181f_12 =
    [.outside, .pending, .exercised, .exercised, .notExercised, .pending, .pending, .notExercised, .pending,
     .notExercised, .pending, .pending, .exercised, .exercised, .notExercised] := by rfl

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文节选
第二十七条（节选）　国家机关、社会团体、企业事业单位应当为职工开展健身活动提供场地、设施等必要条件。
义务履行逐份记录核对
-/
def check_1924b68527be_27 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位", .duty, "为职工开展健身活动提供场地、设施等必要条件"⟩
theorem rule_1924b68527be_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_1924b68527be_27 s allSeen xs = positive check_1924b68527be_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1924b68527be_27 x) ∧
    (review check_1924b68527be_27 s allSeen xs = negative check_1924b68527be_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1924b68527be_27 xs = .no) :=
  ⟨positive_iff check_1924b68527be_27 s allSeen xs, negative_iff check_1924b68527be_27 s allSeen xs⟩
example : tests check_1924b68527be_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第二十四条（节选）　各级农业机械技术推广机构，应当有计划地对农业机械技术推广人员进行职业技能培训和农业机械新技术培训。
义务履行逐份记录核对
-/
def check_5659c0141131_24 : Rule :=
  ⟨"各级农业机械技术推广机构", .duty, "有计划地对农业机械技术推广人员进行职业技能培训和农业机械新技术培训"⟩
theorem rule_5659c0141131_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_5659c0141131_24 s allSeen xs = positive check_5659c0141131_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5659c0141131_24 x) ∧
    (review check_5659c0141131_24 s allSeen xs = negative check_5659c0141131_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5659c0141131_24 xs = .no) :=
  ⟨positive_iff check_5659c0141131_24 s allSeen xs, negative_iff check_5659c0141131_24 s allSeen xs⟩
example : tests check_5659c0141131_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第二十八条（节选）　县级人民政府应保证其必要的工作条件和经费。
义务履行逐份记录核对
-/
def check_0499cfb75e65_28 : Rule :=
  ⟨"县级人民政府", .duty, "保证其必要的工作条件和经费"⟩
theorem rule_0499cfb75e65_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_0499cfb75e65_28 s allSeen xs = positive check_0499cfb75e65_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0499cfb75e65_28 x) ∧
    (review check_0499cfb75e65_28 s allSeen xs = negative check_0499cfb75e65_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0499cfb75e65_28 xs = .no) :=
  ⟨positive_iff check_0499cfb75e65_28 s allSeen xs, negative_iff check_0499cfb75e65_28 s allSeen xs⟩
example : tests check_0499cfb75e65_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第三十三条（节选）　农村水利工程管理单位应当搞好工程绿化，防止水土流失。
义务履行逐份记录核对
-/
def check_0499cfb75e65_33 : Rule :=
  ⟨"农村水利工程管理单位", .duty, "搞好工程绿化，防止水土流失"⟩
theorem rule_0499cfb75e65_33 (s allSeen : Fact) (xs : List Entry) :
    (review check_0499cfb75e65_33 s allSeen xs = positive check_0499cfb75e65_33.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0499cfb75e65_33 x) ∧
    (review check_0499cfb75e65_33 s allSeen xs = negative check_0499cfb75e65_33.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0499cfb75e65_33 xs = .no) :=
  ⟨positive_iff check_0499cfb75e65_33 s allSeen xs, negative_iff check_0499cfb75e65_33 s allSeen xs⟩
example : tests check_0499cfb75e65_33 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第二十五条（节选）　集体经济组织应建立健全固定资产登记和保管使用制度。
义务履行逐份记录核对
-/
def check_4837add5bd72_25 : Rule :=
  ⟨"集体经济组织", .duty, "建立健全固定资产登记和保管使用制度"⟩
theorem rule_4837add5bd72_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_4837add5bd72_25 s allSeen xs = positive check_4837add5bd72_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4837add5bd72_25 x) ∧
    (review check_4837add5bd72_25 s allSeen xs = negative check_4837add5bd72_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4837add5bd72_25 xs = .no) :=
  ⟨positive_iff check_4837add5bd72_25 s allSeen xs, negative_iff check_4837add5bd72_25 s allSeen xs⟩
example : tests check_4837add5bd72_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第四十八条（节选）　市（州）、县（市、区）人民政府有关部门应当对本行政区域内历史文化名城、名镇、名村以及历史文化街区、历史地段、历史建筑保护情况进行日常巡查。
义务履行逐份记录核对
-/
def check_cb72b751a051_48 : Rule :=
  ⟨"市（州）、县（市、区）人民政府有关部门", .duty, "对本行政区域内历史文化名城、名镇、名村以及历史文化街区、历史地段、历史建筑保护情况进行日常巡查"⟩
theorem rule_cb72b751a051_48 (s allSeen : Fact) (xs : List Entry) :
    (review check_cb72b751a051_48 s allSeen xs = positive check_cb72b751a051_48.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cb72b751a051_48 x) ∧
    (review check_cb72b751a051_48 s allSeen xs = negative check_cb72b751a051_48.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cb72b751a051_48 xs = .no) :=
  ⟨positive_iff check_cb72b751a051_48 s allSeen xs, negative_iff check_cb72b751a051_48 s allSeen xs⟩
example : tests check_cb72b751a051_48 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01377d55b15b2
原文节选
第二十条（节选）　工会应当关心劳动模范和先进生产（工作）者的工作、学习和生活，推动健全完善劳动模范和先进生产（工作）者管理制度。
义务履行逐份记录核对
-/
def check_bef7a32f49c4_20 : Rule :=
  ⟨"工会", .duty, "关心劳动模范和先进生产（工作）者的工作、学习和生活，推动健全完善劳动模范和先进生产（工作）者管理制度"⟩
theorem rule_bef7a32f49c4_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_bef7a32f49c4_20 s allSeen xs = positive check_bef7a32f49c4_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bef7a32f49c4_20 x) ∧
    (review check_bef7a32f49c4_20 s allSeen xs = negative check_bef7a32f49c4_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bef7a32f49c4_20 xs = .no) :=
  ⟨positive_iff check_bef7a32f49c4_20 s allSeen xs, negative_iff check_bef7a32f49c4_20 s allSeen xs⟩
example : tests check_bef7a32f49c4_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
原文节选
第十六条（节选）　村民会议可以制定和修改村民自治章程、村规民约，并报乡、民族乡、镇的人民政府备案。
可选行为逐份记录核对
-/
def check_0b03233960e6_16 : Rule :=
  ⟨"村民会议", .permission, "制定和修改村民自治章程、村规民约，并报乡、民族乡、镇的人民政府备案"⟩
theorem rule_0b03233960e6_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_0b03233960e6_16 s allSeen xs = positive check_0b03233960e6_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0b03233960e6_16 x) ∧
    (review check_0b03233960e6_16 s allSeen xs = negative check_0b03233960e6_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0b03233960e6_16 xs = .no) :=
  ⟨positive_iff check_0b03233960e6_16 s allSeen xs, negative_iff check_0b03233960e6_16 s allSeen xs⟩
example : tests check_0b03233960e6_16 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《吉林省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666823e2d77bf
原文节选
第二十六条（节选）　各类文化服务机构应当发挥自身优势，支持和帮助未成年人的父母或者其他监护人开展家庭亲子阅读。
义务履行逐份记录核对
-/
def check_2c2c9f7ed72f_26 : Rule :=
  ⟨"各类文化服务机构", .duty, "发挥自身优势，支持和帮助未成年人的父母或者其他监护人开展家庭亲子阅读"⟩
theorem rule_2c2c9f7ed72f_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_2c2c9f7ed72f_26 s allSeen xs = positive check_2c2c9f7ed72f_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2c2c9f7ed72f_26 x) ∧
    (review check_2c2c9f7ed72f_26 s allSeen xs = negative check_2c2c9f7ed72f_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2c2c9f7ed72f_26 xs = .no) :=
  ⟨positive_iff check_2c2c9f7ed72f_26 s allSeen xs, negative_iff check_2c2c9f7ed72f_26 s allSeen xs⟩
example : tests check_2c2c9f7ed72f_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林省少数民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea618829dd
原文节选
第五条（节选）　各级教育行政部门应当有少数民族教育工作机构或者安排专（兼）职人员，具体负责少数民族教育工作。
义务履行逐份记录核对
-/
def check_6fad89b6f5e2_5 : Rule :=
  ⟨"各级教育行政部门", .duty, "有少数民族教育工作机构或者安排专（兼）职人员，具体负责少数民族教育工作"⟩
theorem rule_6fad89b6f5e2_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_6fad89b6f5e2_5 s allSeen xs = positive check_6fad89b6f5e2_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6fad89b6f5e2_5 x) ∧
    (review check_6fad89b6f5e2_5 s allSeen xs = negative check_6fad89b6f5e2_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6fad89b6f5e2_5 xs = .no) :=
  ⟨positive_iff check_6fad89b6f5e2_5 s allSeen xs, negative_iff check_6fad89b6f5e2_5 s allSeen xs⟩
example : tests check_6fad89b6f5e2_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第二十一条（节选）　现有的宾馆、度假村、疗养院、饭店等企事业单位必须按照当地县级人民政府规定的限期安装污水污物处理设施，防止污水污物直接进入水体。
义务履行逐份记录核对
-/
def check_bed2be018281_21 : Rule :=
  ⟨"现有的宾馆、度假村、疗养院、饭店等企事业单位", .duty, "按照当地县级人民政府规定的限期安装污水污物处理设施，防止污水污物直接进入水体"⟩
theorem rule_bed2be018281_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_bed2be018281_21 s allSeen xs = positive check_bed2be018281_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bed2be018281_21 x) ∧
    (review check_bed2be018281_21 s allSeen xs = negative check_bed2be018281_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bed2be018281_21 xs = .no) :=
  ⟨positive_iff check_bed2be018281_21 s allSeen xs, negative_iff check_bed2be018281_21 s allSeen xs⟩
example : tests check_bed2be018281_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第七条（节选）　各级人民政府应组织全民植树造林，绿化美化环境和保护森林资源的活动。
义务履行逐份记录核对
-/
def check_686679d1da66_7 : Rule :=
  ⟨"各级人民政府", .duty, "组织全民植树造林，绿化美化环境和保护森林资源的活动"⟩
theorem rule_686679d1da66_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_686679d1da66_7 s allSeen xs = positive check_686679d1da66_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_686679d1da66_7 x) ∧
    (review check_686679d1da66_7 s allSeen xs = negative check_686679d1da66_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_686679d1da66_7 xs = .no) :=
  ⟨positive_iff check_686679d1da66_7 s allSeen xs, negative_iff check_686679d1da66_7 s allSeen xs⟩
example : tests check_686679d1da66_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第四十二条（节选）　采伐林木的单位或个人，必须在采伐当年或翌年春季完成更新造林任务。
义务履行逐份记录核对
-/
def check_686679d1da66_42 : Rule :=
  ⟨"采伐林木的单位或个人", .duty, "在采伐当年或翌年春季完成更新造林任务"⟩
theorem rule_686679d1da66_42 (s allSeen : Fact) (xs : List Entry) :
    (review check_686679d1da66_42 s allSeen xs = positive check_686679d1da66_42.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_686679d1da66_42 x) ∧
    (review check_686679d1da66_42 s allSeen xs = negative check_686679d1da66_42.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_686679d1da66_42 xs = .no) :=
  ⟨positive_iff check_686679d1da66_42 s allSeen xs, negative_iff check_686679d1da66_42 s allSeen xs⟩
example : tests check_686679d1da66_42 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第二十七条（节选）　港口、水库、城市园林等单位，应当将其管理的水域中的通航水域与浴场相分离。
义务履行逐份记录核对
-/
def check_b768892dad70_27 : Rule :=
  ⟨"港口、水库、城市园林等单位", .duty, "将其管理的水域中的通航水域与浴场相分离"⟩
theorem rule_b768892dad70_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_b768892dad70_27 s allSeen xs = positive check_b768892dad70_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b768892dad70_27 x) ∧
    (review check_b768892dad70_27 s allSeen xs = negative check_b768892dad70_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b768892dad70_27 xs = .no) :=
  ⟨positive_iff check_b768892dad70_27 s allSeen xs, negative_iff check_b768892dad70_27 s allSeen xs⟩
example : tests check_b768892dad70_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第七十一条（节选）　省人民政府市场监督管理部门可以根据消费者维权实际需要，依据消费者权益保护法律、法规和本条例，制定相关实施细则。
可选行为逐份记录核对
-/
def check_e9cd50e8c94a_71 : Rule :=
  ⟨"省人民政府市场监督管理部门", .permission, "根据消费者维权实际需要，依据消费者权益保护法律、法规和本条例，制定相关实施细则"⟩
theorem rule_e9cd50e8c94a_71 (s allSeen : Fact) (xs : List Entry) :
    (review check_e9cd50e8c94a_71 s allSeen xs = positive check_e9cd50e8c94a_71.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e9cd50e8c94a_71 x) ∧
    (review check_e9cd50e8c94a_71 s allSeen xs = negative check_e9cd50e8c94a_71.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e9cd50e8c94a_71 xs = .no) :=
  ⟨positive_iff check_e9cd50e8c94a_71 s allSeen xs, negative_iff check_e9cd50e8c94a_71 s allSeen xs⟩
example : tests check_e9cd50e8c94a_71 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《吉林省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288de91e4446
原文节选
第十一条（节选）　生产、经营清真食品的企业和个人，应当将清真标识悬挂在生产、经营场所的醒目位置。
义务履行逐份记录核对
-/
def check_218f4dce1bfa_11 : Rule :=
  ⟨"生产、经营清真食品的企业和个人", .duty, "将清真标识悬挂在生产、经营场所的醒目位置"⟩
theorem rule_218f4dce1bfa_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_218f4dce1bfa_11 s allSeen xs = positive check_218f4dce1bfa_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_218f4dce1bfa_11 x) ∧
    (review check_218f4dce1bfa_11 s allSeen xs = negative check_218f4dce1bfa_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_218f4dce1bfa_11 xs = .no) :=
  ⟨positive_iff check_218f4dce1bfa_11 s allSeen xs, negative_iff check_218f4dce1bfa_11 s allSeen xs⟩
example : tests check_218f4dce1bfa_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第三十二条（节选）　业主大会应当在业主大会议事规则中约定车位、摊位等特定空间是否计入用于确定业主投票权数的专有部分面积。
义务履行逐份记录核对
-/
def check_98bb4f2a7df6_32 : Rule :=
  ⟨"业主大会", .duty, "在业主大会议事规则中约定车位、摊位等特定空间是否计入用于确定业主投票权数的专有部分面积"⟩
theorem rule_98bb4f2a7df6_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_98bb4f2a7df6_32 s allSeen xs = positive check_98bb4f2a7df6_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_98bb4f2a7df6_32 x) ∧
    (review check_98bb4f2a7df6_32 s allSeen xs = negative check_98bb4f2a7df6_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_98bb4f2a7df6_32 xs = .no) :=
  ⟨positive_iff check_98bb4f2a7df6_32 s allSeen xs, negative_iff check_98bb4f2a7df6_32 s allSeen xs⟩
example : tests check_98bb4f2a7df6_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第七十三条（节选）　物业服务人应当按照法律、法规规定和物业服务合同约定履行维修、养护、管理义务，承担因管理服务不当致使物业共用部位、共用设施设备毁损或者灭失的责任。
义务履行逐份记录核对
-/
def check_98bb4f2a7df6_73 : Rule :=
  ⟨"物业服务人", .duty, "按照法律、法规规定和物业服务合同约定履行维修、养护、管理义务，承担因管理服务不当致使物业共用部位、共用设施设备毁损或者灭失的责任"⟩
theorem rule_98bb4f2a7df6_73 (s allSeen : Fact) (xs : List Entry) :
    (review check_98bb4f2a7df6_73 s allSeen xs = positive check_98bb4f2a7df6_73.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_98bb4f2a7df6_73 x) ∧
    (review check_98bb4f2a7df6_73 s allSeen xs = negative check_98bb4f2a7df6_73.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_98bb4f2a7df6_73 xs = .no) :=
  ⟨positive_iff check_98bb4f2a7df6_73 s allSeen xs, negative_iff check_98bb4f2a7df6_73 s allSeen xs⟩
example : tests check_98bb4f2a7df6_73 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第一百二十四条（节选）　省人民政府物业主管部门可以根据物业管理的实际需要，依据相关法律、法规和本条例，就相关方面制定具体规定。
可选行为逐份记录核对
-/
def check_98bb4f2a7df6_124 : Rule :=
  ⟨"省人民政府物业主管部门", .permission, "根据物业管理的实际需要，依据相关法律、法规和本条例，就相关方面制定具体规定"⟩
theorem rule_98bb4f2a7df6_124 (s allSeen : Fact) (xs : List Entry) :
    (review check_98bb4f2a7df6_124 s allSeen xs = positive check_98bb4f2a7df6_124.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_98bb4f2a7df6_124 x) ∧
    (review check_98bb4f2a7df6_124 s allSeen xs = negative check_98bb4f2a7df6_124.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_98bb4f2a7df6_124 xs = .no) :=
  ⟨positive_iff check_98bb4f2a7df6_124 s allSeen xs, negative_iff check_98bb4f2a7df6_124 s allSeen xs⟩
example : tests check_98bb4f2a7df6_124 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《吉林省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e305292204
原文节选
第十一条（节选）　集中式供水单位应当在卫生许可有效期满前六个月，向作出行政许可的机关提出延续许可的申请。
义务履行逐份记录核对
-/
def check_b95ea75c776f_11 : Rule :=
  ⟨"集中式供水单位", .duty, "在卫生许可有效期满前六个月，向作出行政许可的机关提出延续许可的申请"⟩
theorem rule_b95ea75c776f_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_b95ea75c776f_11 s allSeen xs = positive check_b95ea75c776f_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b95ea75c776f_11 x) ∧
    (review check_b95ea75c776f_11 s allSeen xs = negative check_b95ea75c776f_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b95ea75c776f_11 xs = .no) :=
  ⟨positive_iff check_b95ea75c776f_11 s allSeen xs, negative_iff check_b95ea75c776f_11 s allSeen xs⟩
example : tests check_b95ea75c776f_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林省矿产资源储量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e3a970cec
原文节选
第二十一条（节选）　各级地质矿产主管部门应在矿产资源储量登记基础上对矿产资源储量的增量、减量和存量及相关信息进行年度统计。
义务履行逐份记录核对
-/
def check_958672ca2485_21 : Rule :=
  ⟨"各级地质矿产主管部门", .duty, "在矿产资源储量登记基础上对矿产资源储量的增量、减量和存量及相关信息进行年度统计"⟩
theorem rule_958672ca2485_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_958672ca2485_21 s allSeen xs = positive check_958672ca2485_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_958672ca2485_21 x) ∧
    (review check_958672ca2485_21 s allSeen xs = negative check_958672ca2485_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_958672ca2485_21 xs = .no) :=
  ⟨positive_iff check_958672ca2485_21 s allSeen xs, negative_iff check_958672ca2485_21 s allSeen xs⟩
example : tests check_958672ca2485_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第十一条（节选）　企业事业单位、社会组织和科学技术人员应当增强知识产权意识，提升知识产权质量，提高创造、运用、保护、管理和服务知识产权的能力。
义务履行逐份记录核对
-/
def check_513a1b55672b_11 : Rule :=
  ⟨"企业事业单位、社会组织和科学技术人员", .duty, "增强知识产权意识，提升知识产权质量，提高创造、运用、保护、管理和服务知识产权的能力"⟩
theorem rule_513a1b55672b_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_513a1b55672b_11 s allSeen xs = positive check_513a1b55672b_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_513a1b55672b_11 x) ∧
    (review check_513a1b55672b_11 s allSeen xs = negative check_513a1b55672b_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_513a1b55672b_11 xs = .no) :=
  ⟨positive_iff check_513a1b55672b_11 s allSeen xs, negative_iff check_513a1b55672b_11 s allSeen xs⟩
example : tests check_513a1b55672b_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第四十八条（节选）　各级科学技术协会和各类科学技术社会团体应当按照章程，在促进学术交流、推进学科建设、推动科技创新、建设智库网络、助力科技经济融合、开展科学技术普及活动、培养专门人才、开展咨询服务、加强科学技术人员自律和维护科学技术人员合法权益等方面，发挥积极作用。
义务履行逐份记录核对
-/
def check_513a1b55672b_48 : Rule :=
  ⟨"各级科学技术协会和各类科学技术社会团体", .duty, "按照章程，在促进学术交流、推进学科建设、推动科技创新、建设智库网络、助力科技经济融合、开展科学技术普及活动、培养专门人才、开展咨询服务、加强科学技术人员自律和维护科学技术人员合法权益等方面，发挥积极作用"⟩
theorem rule_513a1b55672b_48 (s allSeen : Fact) (xs : List Entry) :
    (review check_513a1b55672b_48 s allSeen xs = positive check_513a1b55672b_48.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_513a1b55672b_48 x) ∧
    (review check_513a1b55672b_48 s allSeen xs = negative check_513a1b55672b_48.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_513a1b55672b_48 xs = .no) :=
  ⟨positive_iff check_513a1b55672b_48 s allSeen xs, negative_iff check_513a1b55672b_48 s allSeen xs⟩
example : tests check_513a1b55672b_48 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文节选
第四条（节选）　各级人民政府应把绿化建设纳入国民经济和社会发展计划。
义务履行逐份记录核对
-/
def check_7d0bac280339_4 : Rule :=
  ⟨"各级人民政府", .duty, "把绿化建设纳入国民经济和社会发展计划"⟩
theorem rule_7d0bac280339_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_7d0bac280339_4 s allSeen xs = positive check_7d0bac280339_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7d0bac280339_4 x) ∧
    (review check_7d0bac280339_4 s allSeen xs = negative check_7d0bac280339_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7d0bac280339_4 xs = .no) :=
  ⟨positive_iff check_7d0bac280339_4 s allSeen xs, negative_iff check_7d0bac280339_4 s allSeen xs⟩
example : tests check_7d0bac280339_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文节选
第二十三条（节选）　煤炭、电力、水利、石油、冶金、轻工、农业、铁路、公路等部门，应按有关规定自行提取一定数额的绿化资金，用于本行业绿化。
义务履行逐份记录核对
-/
def check_7d0bac280339_23 : Rule :=
  ⟨"煤炭、电力、水利、石油、冶金、轻工、农业、铁路、公路等部门", .duty, "按有关规定自行提取一定数额的绿化资金，用于本行业绿化"⟩
theorem rule_7d0bac280339_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_7d0bac280339_23 s allSeen xs = positive check_7d0bac280339_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7d0bac280339_23 x) ∧
    (review check_7d0bac280339_23 s allSeen xs = negative check_7d0bac280339_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7d0bac280339_23 xs = .no) :=
  ⟨positive_iff check_7d0bac280339_23 s allSeen xs, negative_iff check_7d0bac280339_23 s allSeen xs⟩
example : tests check_7d0bac280339_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a8ea50e04bf
原文节选
第十五条（节选）　学校可以在教职工总额中安排一定比例或者通过流动岗位等形式，用于面向社会和企业聘用经营管理人员、专业技术人员、高技能人才等担任兼职教师。
可选行为逐份记录核对
-/
def check_0cf2fb8e93ea_15 : Rule :=
  ⟨"学校", .permission, "在教职工总额中安排一定比例或者通过流动岗位等形式，用于面向社会和企业聘用经营管理人员、专业技术人员、高技能人才等担任兼职教师"⟩
theorem rule_0cf2fb8e93ea_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_0cf2fb8e93ea_15 s allSeen xs = positive check_0cf2fb8e93ea_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0cf2fb8e93ea_15 x) ∧
    (review check_0cf2fb8e93ea_15 s allSeen xs = negative check_0cf2fb8e93ea_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0cf2fb8e93ea_15 xs = .no) :=
  ⟨positive_iff check_0cf2fb8e93ea_15 s allSeen xs, negative_iff check_0cf2fb8e93ea_15 s allSeen xs⟩
example : tests check_0cf2fb8e93ea_15 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第二十七条（节选）　道路运输经营者应当服从调度。
义务履行逐份记录核对
-/
def check_116a26f32e0c_27 : Rule :=
  ⟨"道路运输经营者", .duty, "服从调度"⟩
theorem rule_116a26f32e0c_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_116a26f32e0c_27 s allSeen xs = positive check_116a26f32e0c_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_116a26f32e0c_27 x) ∧
    (review check_116a26f32e0c_27 s allSeen xs = negative check_116a26f32e0c_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_116a26f32e0c_27 xs = .no) :=
  ⟨positive_iff check_116a26f32e0c_27 s allSeen xs, negative_iff check_116a26f32e0c_27 s allSeen xs⟩
example : tests check_116a26f32e0c_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第三十一条（节选）　企业事业单位、住宅小区管理单位应当根据实际情况，采取与经营快递业务的企业签订合同、设置快件收寄投递专门场所等方式，为开展快递服务提供必要的便利。
义务履行逐份记录核对
-/
def check_efd5e265efff_31 : Rule :=
  ⟨"企业事业单位、住宅小区管理单位", .duty, "根据实际情况，采取与经营快递业务的企业签订合同、设置快件收寄投递专门场所等方式，为开展快递服务提供必要的便利"⟩
theorem rule_efd5e265efff_31 (s allSeen : Fact) (xs : List Entry) :
    (review check_efd5e265efff_31 s allSeen xs = positive check_efd5e265efff_31.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_efd5e265efff_31 x) ∧
    (review check_efd5e265efff_31 s allSeen xs = negative check_efd5e265efff_31.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_efd5e265efff_31 xs = .no) :=
  ⟨positive_iff check_efd5e265efff_31 s allSeen xs, negative_iff check_efd5e265efff_31 s allSeen xs⟩
example : tests check_efd5e265efff_31 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第四十一条（节选）　本省行政区域内的有关单位和个人应按照有关规定，交纳水利建设基金和省批准的其他有关费用，资金的征收和使用按照国家和省有关规定执行。
义务履行逐份记录核对
-/
def check_b7f3355d82a7_41 : Rule :=
  ⟨"本省行政区域内的有关单位和个人", .duty, "按照有关规定，交纳水利建设基金和省批准的其他有关费用，资金的征收和使用按照国家和省有关规定执行"⟩
theorem rule_b7f3355d82a7_41 (s allSeen : Fact) (xs : List Entry) :
    (review check_b7f3355d82a7_41 s allSeen xs = positive check_b7f3355d82a7_41.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b7f3355d82a7_41 x) ∧
    (review check_b7f3355d82a7_41 s allSeen xs = negative check_b7f3355d82a7_41.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b7f3355d82a7_41 xs = .no) :=
  ⟨positive_iff check_b7f3355d82a7_41 s allSeen xs, negative_iff check_b7f3355d82a7_41 s allSeen xs⟩
example : tests check_b7f3355d82a7_41 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《长春经济技术开发区劳动管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f26a4b323c
原文节选
第六条（节选）　开发区内的企业招聘的就业人员，应视具体情况进行岗位培训。
义务履行逐份记录核对
-/
def check_c55ebd8bb030_6 : Rule :=
  ⟨"开发区内的企业招聘的就业人员", .duty, "视具体情况进行岗位培训"⟩
theorem rule_c55ebd8bb030_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_c55ebd8bb030_6 s allSeen xs = positive check_c55ebd8bb030_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c55ebd8bb030_6 x) ∧
    (review check_c55ebd8bb030_6 s allSeen xs = negative check_c55ebd8bb030_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c55ebd8bb030_6 xs = .no) :=
  ⟨positive_iff check_c55ebd8bb030_6 s allSeen xs, negative_iff check_c55ebd8bb030_6 s allSeen xs⟩
example : tests check_c55ebd8bb030_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
