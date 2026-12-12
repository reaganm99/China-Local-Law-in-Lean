import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第四十一条（节选）　市、县（市、区）人民政府及其有关部门应当优化国土空间格局，深度融入厦漳泉都市圈建设，加快推进两岸（厦泉金）合作发展区泉州片区建设，健全生态保护与产业发展协同机制，构建沿海经济人口聚集、山区生态重点保护、山海协同联动的一体化发展格局。
层级履行核对
-/
def check_57af5347c9e1_41 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "优化国土空间格局，深度融入厦漳泉都市圈建设，加快推进两岸（厦泉金）合作发展区泉州片区建设，健全生态保护与产业发展协同机制，构建沿海经济人口聚集、山区生态重点保护、山海协同联动的一体化发展格局"⟩
theorem rule_57af5347c9e1_41 (e : Evidence) :
    review check_57af5347c9e1_41 e = .differentLevel ↔
    (e check_57af5347c9e1_41).area = .yes ∧ ∃ k, (e check_57af5347c9e1_41).category = some k ∧
      k ∉ check_57af5347c9e1_41.named := other_level_iff check_57af5347c9e1_41 e
example : tests check_57af5347c9e1_41 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《泉州市华侨历史遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6
原文节选
第十六条（节选）　县（市、区）人民政府应当对列入保护名录的不可移动华侨历史遗存设置保护标志。
层级履行核对
-/
def check_498a603c3610_16 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "对列入保护名录的不可移动华侨历史遗存设置保护标志"⟩
theorem rule_498a603c3610_16 (e : Evidence) :
    review check_498a603c3610_16 e = .differentLevel ↔
    (e check_498a603c3610_16).area = .yes ∧ ∃ k, (e check_498a603c3610_16).category = some k ∧
      k ∉ check_498a603c3610_16.named := other_level_iff check_498a603c3610_16 e
example : tests check_498a603c3610_16 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第三十条（节选）　市、县（市、区）人民政府应当建立保护补偿制度，通过资金补贴或者其他政策措施，对单位和个人因历史文化名城保护而受到的损失，给予适当补偿。
层级履行核对
-/
def check_5233eeaf1b03_30 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立保护补偿制度，通过资金补贴或者其他政策措施，对单位和个人因历史文化名城保护而受到的损失，给予适当补偿"⟩
theorem rule_5233eeaf1b03_30 (e : Evidence) :
    review check_5233eeaf1b03_30 e = .differentLevel ↔
    (e check_5233eeaf1b03_30).area = .yes ∧ ∃ k, (e check_5233eeaf1b03_30).category = some k ∧
      k ∉ check_5233eeaf1b03_30.named := other_level_iff check_5233eeaf1b03_30 e
example : tests check_5233eeaf1b03_30 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当按照保护规划的要求，逐步改善历史文化名城道路、供水、排水、排污、电力、消防等基础设施，完善周边停车场、游客服务中心等配套设施。
层级履行核对
-/
def check_5233eeaf1b03_37 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "按照保护规划的要求，逐步改善历史文化名城道路、供水、排水、排污、电力、消防等基础设施，完善周边停车场、游客服务中心等配套设施"⟩
theorem rule_5233eeaf1b03_37 (e : Evidence) :
    review check_5233eeaf1b03_37 e = .differentLevel ↔
    (e check_5233eeaf1b03_37).area = .yes ∧ ∃ k, (e check_5233eeaf1b03_37).category = some k ∧
      k ∉ check_5233eeaf1b03_37.named := other_level_iff check_5233eeaf1b03_37 e
example : tests check_5233eeaf1b03_37 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《泉州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad
原文节选
第十四条（节选）　市、县（市、区）人民政府应当合理规划滨海旅游发展空间和海上看泉州线路，推进滨海岸线和景观带建设，深度开发海上观光、沿海特色民俗服饰体验、海洋科普研学、渔家体验等滨海文化旅游产品，完善码头等滨海文化旅游配套设施，开发高品位滨海休闲旅游度假区，打造滨海度假文化旅游目的地。
层级履行核对
-/
def check_046eb2027b2f_14 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "合理规划滨海旅游发展空间和海上看泉州线路，推进滨海岸线和景观带建设，深度开发海上观光、沿海特色民俗服饰体验、海洋科普研学、渔家体验等滨海文化旅游产品，完善码头等滨海文化旅游配套设施，开发高品位滨海休闲旅游度假区，打造滨海度假文化旅游目的地"⟩
theorem rule_046eb2027b2f_14 (e : Evidence) :
    review check_046eb2027b2f_14 e = .differentLevel ↔
    (e check_046eb2027b2f_14).area = .yes ∧ ∃ k, (e check_046eb2027b2f_14).category = some k ∧
      k ∉ check_046eb2027b2f_14.named := other_level_iff check_046eb2027b2f_14 e
example : tests check_046eb2027b2f_14 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《泉州市晋江洛阳江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18553dde3696c
原文节选
第二十二条（节选）　县（市、区）人民政府应当对流域内水体进行排查，向社会公布黑臭水体名称、治理责任人及达标期限，采取措施综合整治，每半年向社会公开治理情况。
层级履行核对
-/
def check_4a1070bdf27d_22 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "对流域内水体进行排查，向社会公布黑臭水体名称、治理责任人及达标期限，采取措施综合整治，每半年向社会公开治理情况"⟩
theorem rule_4a1070bdf27d_22 (e : Evidence) :
    review check_4a1070bdf27d_22 e = .differentLevel ↔
    (e check_4a1070bdf27d_22).area = .yes ∧ ∃ k, (e check_4a1070bdf27d_22).category = some k ∧
      k ∉ check_4a1070bdf27d_22.named := other_level_iff check_4a1070bdf27d_22 e
example : tests check_4a1070bdf27d_22 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文节选
第十八条（节选）　市、县（市、区）人民政府应当优化停车换乘系统的规划设计，在城市中心区外围的公共交通枢纽建设公益性停车场，引导机动车驾驶人换乘公共交通进入城市中心区。
层级履行核对
-/
def check_e27151783690_18 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "优化停车换乘系统的规划设计，在城市中心区外围的公共交通枢纽建设公益性停车场，引导机动车驾驶人换乘公共交通进入城市中心区"⟩
theorem rule_e27151783690_18 (e : Evidence) :
    review check_e27151783690_18 e = .differentLevel ↔
    (e check_e27151783690_18).area = .yes ∧ ∃ k, (e check_e27151783690_18).category = some k ∧
      k ∉ check_e27151783690_18.named := other_level_iff check_e27151783690_18 e
example : tests check_e27151783690_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《泉州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb0fe63bf8
原文节选
第二十七条（节选）　市、县（市、区）人民政府及有关部门应当重视海丝史迹的研究及其人才培养和学术交流；
层级履行核对
-/
def check_65606d3832da_27 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "重视海丝史迹的研究及其人才培养和学术交流"⟩
theorem rule_65606d3832da_27 (e : Evidence) :
    review check_65606d3832da_27 e = .differentLevel ↔
    (e check_65606d3832da_27).area = .yes ∧ ∃ k, (e check_65606d3832da_27).category = some k ∧
      k ∉ check_65606d3832da_27.named := other_level_iff check_65606d3832da_27 e
example : tests check_65606d3832da_27 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

end LocalLaw.Supplement
