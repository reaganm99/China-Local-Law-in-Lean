import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《福建省人民代表大会代表建议、批评和意见办理工作规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665a338f06ddb
原文节选
第七条（节选）　有关机关和组织应当为代表建议、批评和意见办理工作提供便利。代表所在单位应当为代表建议、批评和意见办理工作提供保障。
两项义务分句核对
-/
def check_99fcf72dac5d_7 : Rule :=
  ⟨⟨"有关机关和组织", .must, "为代表建议、批评和意见办理工作提供便利"⟩, ⟨"代表所在单位", .must, "为代表建议、批评和意见办理工作提供保障"⟩⟩
theorem rule_99fcf72dac5d_7 (e : Evidence) :
    review check_99fcf72dac5d_7 e = (.satisfied, .satisfied) ↔
      (e.applies true check_99fcf72dac5d_7.first = .yes ∧ e.happened true check_99fcf72dac5d_7.first = desired .must) ∧
      (e.applies false check_99fcf72dac5d_7.second = .yes ∧ e.happened false check_99fcf72dac5d_7.second = desired .must) :=
  both_iff check_99fcf72dac5d_7 e
example : tests check_99fcf72dac5d_7 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第四十五条（节选）　消防部门应当按季度向当地供水主管部门报送消防水量。供水单位应当确保市政公共消防用水，消防用水费用由当地人民政府承担。
两项义务分句核对
-/
def check_0188c5294eeb_45 : Rule :=
  ⟨⟨"消防部门", .must, "按季度向当地供水主管部门报送消防水量"⟩, ⟨"供水单位", .must, "确保市政公共消防用水，消防用水费用由当地人民政府承担"⟩⟩
theorem rule_0188c5294eeb_45 (e : Evidence) :
    review check_0188c5294eeb_45 e = (.satisfied, .satisfied) ↔
      (e.applies true check_0188c5294eeb_45.first = .yes ∧ e.happened true check_0188c5294eeb_45.first = desired .must) ∧
      (e.applies false check_0188c5294eeb_45.second = .yes ∧ e.happened false check_0188c5294eeb_45.second = desired .must) :=
  both_iff check_0188c5294eeb_45 e
example : tests check_0188c5294eeb_45 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第二十三条（节选）　企业事业单位和其他生产经营者应当取得排污许可证而未取得的，不得排放大气污染物。
先义务后禁止分句核对
-/
def check_451fcd34a361_23 : Rule :=
  ⟨⟨"企业事业单位和其他生产经营者", .must, "取得排污许可证而未取得的"⟩, ⟨"企业事业单位和其他生产经营者", .mustNot, "排放大气污染物"⟩⟩
theorem rule_451fcd34a361_23 (e : Evidence) :
    review check_451fcd34a361_23 e = (.satisfied, .satisfied) ↔
      (e.applies true check_451fcd34a361_23.first = .yes ∧ e.happened true check_451fcd34a361_23.first = desired .must) ∧
      (e.applies false check_451fcd34a361_23.second = .yes ∧ e.happened false check_451fcd34a361_23.second = desired .mustNot) :=
  both_iff check_451fcd34a361_23 e
example : tests check_451fcd34a361_23 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第五条（节选）　新闻媒体应当广泛宣传见义勇为先进事迹，及时报道奖励和保护见义勇为人员的有关活动。机关、团体、企业事业单位和其他组织应当对本单位的见义勇为人员予以奖励和保护。
两项义务分句核对
-/
def check_0f8ef197873c_5 : Rule :=
  ⟨⟨"新闻媒体", .must, "广泛宣传见义勇为先进事迹，及时报道奖励和保护见义勇为人员的有关活动"⟩, ⟨"机关、团体、企业事业单位和其他组织", .must, "对本单位的见义勇为人员予以奖励和保护"⟩⟩
theorem rule_0f8ef197873c_5 (e : Evidence) :
    review check_0f8ef197873c_5 e = (.satisfied, .satisfied) ↔
      (e.applies true check_0f8ef197873c_5.first = .yes ∧ e.happened true check_0f8ef197873c_5.first = desired .must) ∧
      (e.applies false check_0f8ef197873c_5.second = .yes ∧ e.happened false check_0f8ef197873c_5.second = desired .must) :=
  both_iff check_0f8ef197873c_5 e
example : tests check_0f8ef197873c_5 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第十四条（节选）　学生应当遵守学校的规章制度和纪律，服从学校的教育和管理，不得从事危及自身或者他人人身、财产安全的活动。
先义务后禁止分句核对
-/
def check_b5496b09eb24_14 : Rule :=
  ⟨⟨"学生", .must, "遵守学校的规章制度和纪律，服从学校的教育和管理"⟩, ⟨"学生", .mustNot, "从事危及自身或者他人人身、财产安全的活动"⟩⟩
theorem rule_b5496b09eb24_14 (e : Evidence) :
    review check_b5496b09eb24_14 e = (.satisfied, .satisfied) ↔
      (e.applies true check_b5496b09eb24_14.first = .yes ∧ e.happened true check_b5496b09eb24_14.first = desired .must) ∧
      (e.applies false check_b5496b09eb24_14.second = .yes ∧ e.happened false check_b5496b09eb24_14.second = desired .mustNot) :=
  both_iff check_b5496b09eb24_14 e
example : tests check_b5496b09eb24_14 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《福建省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249905357086
原文节选
第十条（节选）　父母或者其他监护人应当引导、陪伴未成年人参加有益身心健康的活动，保障未成年人的睡眠、娱乐和体育锻炼时间，不得加重其学习负担。
先义务后禁止分句核对
-/
def check_a6192947366f_10 : Rule :=
  ⟨⟨"父母或者其他监护人", .must, "引导、陪伴未成年人参加有益身心健康的活动，保障未成年人的睡眠、娱乐和体育锻炼时间"⟩, ⟨"父母或者其他监护人", .mustNot, "加重其学习负担"⟩⟩
theorem rule_a6192947366f_10 (e : Evidence) :
    review check_a6192947366f_10 e = (.satisfied, .satisfied) ↔
      (e.applies true check_a6192947366f_10.first = .yes ∧ e.happened true check_a6192947366f_10.first = desired .must) ∧
      (e.applies false check_a6192947366f_10.second = .yes ∧ e.happened false check_a6192947366f_10.second = desired .mustNot) :=
  both_iff check_a6192947366f_10 e
example : tests check_a6192947366f_10 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《福建省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5f866f78
原文节选
第十三条（节选）　县级以上地方人民政府市场监督管理、国有资产监督管理、经济和信息化、税务等有关部门应当按照各自职责，对管理或者服务的生产经营者进行法治宣传教育和培训，增强其诚信守法、依法经营、依法维权的意识和能力。生产经营者应当对从业人员开展法治宣传教育，增强其法治意识。
两项义务分句核对
-/
def check_a256317e1ab8_13 : Rule :=
  ⟨⟨"县级以上地方人民政府市场监督管理、国有资产监督管理、经济和信息化、税务等有关部门", .must, "按照各自职责，对管理或者服务的生产经营者进行法治宣传教育和培训，增强其诚信守法、依法经营、依法维权的意识和能力"⟩, ⟨"生产经营者", .must, "对从业人员开展法治宣传教育，增强其法治意识"⟩⟩
theorem rule_a256317e1ab8_13 (e : Evidence) :
    review check_a256317e1ab8_13 e = (.satisfied, .satisfied) ↔
      (e.applies true check_a256317e1ab8_13.first = .yes ∧ e.happened true check_a256317e1ab8_13.first = desired .must) ∧
      (e.applies false check_a256317e1ab8_13.second = .yes ∧ e.happened false check_a256317e1ab8_13.second = desired .must) :=
  both_iff check_a256317e1ab8_13 e
example : tests check_a256317e1ab8_13 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《福建省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6753008d634f
原文节选
第十二条（节选）　沿海设区的市、县（市、区）人民政府应当落实产业结构调整指导目录，根据国家产业政策和生态环境保护要求，结合本地区海洋产业发展实际，优化海洋产业发展环境，促进一二三产业融合发展，培育新产业、新业态、新模式。设区的市、县（市、区）人民政府应当根据当地比较优势发展海洋产业，打造海洋特色品牌，培育海洋产业龙头企业，推动传统海洋产业转型发展，壮大海洋新兴产业。
两项义务分句核对
-/
def check_94ce44fbded7_12 : Rule :=
  ⟨⟨"沿海设区的市、县（市、区）人民政府", .must, "落实产业结构调整指导目录，根据国家产业政策和生态环境保护要求，结合本地区海洋产业发展实际，优化海洋产业发展环境，促进一二三产业融合发展，培育新产业、新业态、新模式"⟩, ⟨"设区的市、县（市、区）人民政府", .must, "根据当地比较优势发展海洋产业，打造海洋特色品牌，培育海洋产业龙头企业，推动传统海洋产业转型发展，壮大海洋新兴产业"⟩⟩
theorem rule_94ce44fbded7_12 (e : Evidence) :
    review check_94ce44fbded7_12 e = (.satisfied, .satisfied) ↔
      (e.applies true check_94ce44fbded7_12.first = .yes ∧ e.happened true check_94ce44fbded7_12.first = desired .must) ∧
      (e.applies false check_94ce44fbded7_12.second = .yes ∧ e.happened false check_94ce44fbded7_12.second = desired .must) :=
  both_iff check_94ce44fbded7_12 e
example : tests check_94ce44fbded7_12 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第三十六条（节选）　企业事业单位和其他生产经营者应当执行国家和本省污染物排放标准，遵守本单位的重点污染物排放总量控制指标，不得超过国家和本省规定的污染物排放标准或者超过重点污染物排放总量控制指标排放污染物。
先义务后禁止分句核对
-/
def check_476cf185ee3b_36 : Rule :=
  ⟨⟨"企业事业单位和其他生产经营者", .must, "执行国家和本省污染物排放标准，遵守本单位的重点污染物排放总量控制指标"⟩, ⟨"企业事业单位和其他生产经营者", .mustNot, "超过国家和本省规定的污染物排放标准或者超过重点污染物排放总量控制指标排放污染物"⟩⟩
theorem rule_476cf185ee3b_36 (e : Evidence) :
    review check_476cf185ee3b_36 e = (.satisfied, .satisfied) ↔
      (e.applies true check_476cf185ee3b_36.first = .yes ∧ e.happened true check_476cf185ee3b_36.first = desired .must) ∧
      (e.applies false check_476cf185ee3b_36.second = .yes ∧ e.happened false check_476cf185ee3b_36.second = desired .mustNot) :=
  both_iff check_476cf185ee3b_36 e
example : tests check_476cf185ee3b_36 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第十三条（节选）　包车客运经营者应当持有包车票或者包车合同，凭车籍所在地县级以上道路运输管理机构核发的包车客运标志牌，按照约定的时间、起讫地和线路运营，不得招揽包车合同外的旅客乘车。
先义务后禁止分句核对
-/
def check_5a4237eca946_13 : Rule :=
  ⟨⟨"包车客运经营者", .must, "持有包车票或者包车合同，凭车籍所在地县级以上道路运输管理机构核发的包车客运标志牌，按照约定的时间、起讫地和线路运营"⟩, ⟨"包车客运经营者", .mustNot, "招揽包车合同外的旅客乘车"⟩⟩
theorem rule_5a4237eca946_13 (e : Evidence) :
    review check_5a4237eca946_13 e = (.satisfied, .satisfied) ↔
      (e.applies true check_5a4237eca946_13.first = .yes ∧ e.happened true check_5a4237eca946_13.first = desired .must) ∧
      (e.applies false check_5a4237eca946_13.second = .yes ∧ e.happened false check_5a4237eca946_13.second = desired .mustNot) :=
  both_iff check_5a4237eca946_13 e
example : tests check_5a4237eca946_13 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
