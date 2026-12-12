import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《信阳市信阳毛尖茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb1b798e4534c
原文节选
第三十条（节选）　县、区人民政府应当对具有一定历史价值、纪念意义或者重要科研价值的古茶树、古茶园、茶社创始人故居等历史遗存开展调查、登记，划定保护范围，设置保护标志，并向社会公布。
层级履行核对
-/
def check_c7aa218003b2_30 : Rule :=
  ⟨"县、区人民政府", [.county, .district], none, false, .duty, "对具有一定历史价值、纪念意义或者重要科研价值的古茶树、古茶园、茶社创始人故居等历史遗存开展调查、登记，划定保护范围，设置保护标志，并向社会公布"⟩
theorem rule_c7aa218003b2_30 (e : Evidence) :
    review check_c7aa218003b2_30 e = .differentLevel ↔
    (e check_c7aa218003b2_30).area = .yes ∧ ∃ k, (e check_c7aa218003b2_30).category = some k ∧
      k ∉ check_c7aa218003b2_30.named := other_level_iff check_c7aa218003b2_30 e
example : tests check_c7aa218003b2_30 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文节选
第十五条（节选）　市、县人民政府应当合理利用道路、广场等地上、地下空间资源，以及公共绿地、人防工程地下空间，建设停车楼、地下停车场、机械式立体停车库等集约化的公共停车场。
层级履行核对
-/
def check_878f8b2750ab_15 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "合理利用道路、广场等地上、地下空间资源，以及公共绿地、人防工程地下空间，建设停车楼、地下停车场、机械式立体停车库等集约化的公共停车场"⟩
theorem rule_878f8b2750ab_15 (e : Evidence) :
    review check_878f8b2750ab_15 e = .differentLevel ↔
    (e check_878f8b2750ab_15).area = .yes ∧ ∃ k, (e check_878f8b2750ab_15).category = some k ∧
      k ∉ check_878f8b2750ab_15.named := other_level_iff check_878f8b2750ab_15 e
example : tests check_878f8b2750ab_15 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第二十四条（节选）　市、县、区人民政府应当建设覆盖城乡的公共法律服务体系，整合优化律师、公证、法律援助、司法鉴定、人民调解、仲裁等各类法律服务资源，增强基层法律服务供给能力。
层级履行核对
-/
def check_dc728825f41d_24 : Rule :=
  ⟨"市、县、区人民政府", [.city, .county, .district], none, false, .duty, "建设覆盖城乡的公共法律服务体系，整合优化律师、公证、法律援助、司法鉴定、人民调解、仲裁等各类法律服务资源，增强基层法律服务供给能力"⟩
theorem rule_dc728825f41d_24 (e : Evidence) :
    review check_dc728825f41d_24 e = .differentLevel ↔
    (e check_dc728825f41d_24).area = .yes ∧ ∃ k, (e check_dc728825f41d_24).category = some k ∧
      k ∉ check_dc728825f41d_24.named := other_level_iff check_dc728825f41d_24 e
example : tests check_dc728825f41d_24 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第二十六条（节选）　市、县、区人民政府应当完善政务信息系统数据资源共享交换机制，依托一体化政务服务平台，优化街道（乡镇）、居（村）分站点或者子栏目服务功能。
层级履行核对
-/
def check_dc728825f41d_26 : Rule :=
  ⟨"市、县、区人民政府", [.city, .county, .district], none, false, .duty, "完善政务信息系统数据资源共享交换机制，依托一体化政务服务平台，优化街道（乡镇）、居（村）分站点或者子栏目服务功能"⟩
theorem rule_dc728825f41d_26 (e : Evidence) :
    review check_dc728825f41d_26 e = .differentLevel ↔
    (e check_dc728825f41d_26).area = .yes ∧ ∃ k, (e check_dc728825f41d_26).category = some k ∧
      k ∉ check_dc728825f41d_26.named := other_level_iff check_dc728825f41d_26 e
example : tests check_dc728825f41d_26 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文节选
第十五条（节选）　市、县（区）人民政府应当根据国家规定，结合本市、县（区）实际，制定本市、县（区）的城市容貌标准。
层级履行核对
-/
def check_e96b4b3ef705_15 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "根据国家规定，结合本市、县（区）实际，制定本市、县（区）的城市容貌标准"⟩
theorem rule_e96b4b3ef705_15 (e : Evidence) :
    review check_e96b4b3ef705_15 e = .differentLevel ↔
    (e check_e96b4b3ef705_15).area = .yes ∧ ∃ k, (e check_e96b4b3ef705_15).category = some k ∧
      k ∉ check_e96b4b3ef705_15.named := other_level_iff check_e96b4b3ef705_15 e
example : tests check_e96b4b3ef705_15 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文节选
第二十四条（节选）　市、县（区）人民政府应当科学规划和合理布局集贸市场，完善配套设施，引导农产品等经营者进入经营场所从事经营活动。
层级履行核对
-/
def check_e96b4b3ef705_24 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "科学规划和合理布局集贸市场，完善配套设施，引导农产品等经营者进入经营场所从事经营活动"⟩
theorem rule_e96b4b3ef705_24 (e : Evidence) :
    review check_e96b4b3ef705_24 e = .differentLevel ↔
    (e check_e96b4b3ef705_24).area = .yes ∧ ∃ k, (e check_e96b4b3ef705_24).category = some k ∧
      k ∉ check_e96b4b3ef705_24.named := other_level_iff check_e96b4b3ef705_24 e
example : tests check_e96b4b3ef705_24 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
原文节选
第九条（节选）　市、县、区人民政府应当对在城市绿化工作中成绩显著的单位和个人给予奖励。
层级履行核对
-/
def check_413eaeab29a8_9 : Rule :=
  ⟨"市、县、区人民政府", [.city, .county, .district], none, false, .duty, "对在城市绿化工作中成绩显著的单位和个人给予奖励"⟩
theorem rule_413eaeab29a8_9 (e : Evidence) :
    review check_413eaeab29a8_9 e = .differentLevel ↔
    (e check_413eaeab29a8_9).area = .yes ∧ ∃ k, (e check_413eaeab29a8_9).category = some k ∧
      k ∉ check_413eaeab29a8_9.named := other_level_iff check_413eaeab29a8_9 e
example : tests check_413eaeab29a8_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《信阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3
原文节选
第二十三条（节选）　市、县（区）人民政府可以根据扬尘污染防治的需要，通过制定规划划定禁止开采和加工珍珠岩、砂、石等的区域。
层级权限核对
-/
def check_ea33ca1693db_23 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .power, "根据扬尘污染防治的需要，通过制定规划划定禁止开采和加工珍珠岩、砂、石等的区域"⟩
theorem rule_ea33ca1693db_23 (e : Evidence) :
    review check_ea33ca1693db_23 e = .differentLevel ↔
    (e check_ea33ca1693db_23).area = .yes ∧ ∃ k, (e check_ea33ca1693db_23).category = some k ∧
      k ∉ check_ea33ca1693db_23.named := other_level_iff check_ea33ca1693db_23 e
example : tests check_ea33ca1693db_23 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《信阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594d384dd2c9a
原文节选
第十一条（节选）　市、县、区人民政府应当根据省统一制定的政务服务事项实施清单，结合本地实际作出有利于申请人的合理优化调整后，向社会公布实施。
层级履行核对
-/
def check_1b4553b9c3f5_11 : Rule :=
  ⟨"市、县、区人民政府", [.city, .county, .district], none, false, .duty, "根据省统一制定的政务服务事项实施清单，结合本地实际作出有利于申请人的合理优化调整后，向社会公布实施"⟩
theorem rule_1b4553b9c3f5_11 (e : Evidence) :
    review check_1b4553b9c3f5_11 e = .differentLevel ↔
    (e check_1b4553b9c3f5_11).area = .yes ∧ ∃ k, (e check_1b4553b9c3f5_11).category = some k ∧
      k ∉ check_1b4553b9c3f5_11.named := other_level_iff check_1b4553b9c3f5_11 e
example : tests check_1b4553b9c3f5_11 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《信阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594d384dd2c9a
原文节选
第三十二条（节选）　市人民政府应当归并非紧急类政务服务热线，完善12345政务服务热线平台，实行集中受理、分类处置、分级负责、归口办理、限时办结、及时反馈、监督考核的工作机制。
层级履行核对
-/
def check_1b4553b9c3f5_32 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "归并非紧急类政务服务热线，完善12345政务服务热线平台，实行集中受理、分类处置、分级负责、归口办理、限时办结、及时反馈、监督考核的工作机制"⟩
theorem rule_1b4553b9c3f5_32 (e : Evidence) :
    review check_1b4553b9c3f5_32 e = .differentLevel ↔
    (e check_1b4553b9c3f5_32).area = .yes ∧ ∃ k, (e check_1b4553b9c3f5_32).category = some k ∧
      k ∉ check_1b4553b9c3f5_32.named := other_level_iff check_1b4553b9c3f5_32 e
example : tests check_1b4553b9c3f5_32 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《信阳市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b59b4a063af
原文节选
第十四条（节选）　市、县、区人民政府应当依托大别山生态休闲旅游带、淮河生态文化旅游带、茶文化休闲度假区，支持在重点旅游景区（景点）、旅游度假区、特色旅游村、康养旅游基地、风景廊道等周边发展民宿，打造民宿集聚区，促进民宿集群化发展。
层级履行核对
-/
def check_ab519164291f_14 : Rule :=
  ⟨"市、县、区人民政府", [.city, .county, .district], none, false, .duty, "依托大别山生态休闲旅游带、淮河生态文化旅游带、茶文化休闲度假区，支持在重点旅游景区（景点）、旅游度假区、特色旅游村、康养旅游基地、风景廊道等周边发展民宿，打造民宿集聚区，促进民宿集群化发展"⟩
theorem rule_ab519164291f_14 (e : Evidence) :
    review check_ab519164291f_14 e = .differentLevel ↔
    (e check_ab519164291f_14).area = .yes ∧ ∃ k, (e check_ab519164291f_14).category = some k ∧
      k ∉ check_ab519164291f_14.named := other_level_iff check_ab519164291f_14 e
example : tests check_ab519164291f_14 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
原文节选
第十七条（节选）　市、县人民政府水行政主管部门应当做好水土保持、水土流失状况和入库水量监测工作，合理调配水资源，优先保证饮用水的供应。
层级履行核对
-/
def check_d080b10cadfd_17 : Rule :=
  ⟨"市、县人民政府", [.city, .county], (some "水行政主管部门"), false, .duty, "做好水土保持、水土流失状况和入库水量监测工作，合理调配水资源，优先保证饮用水的供应"⟩
theorem rule_d080b10cadfd_17 (e : Evidence) :
    review check_d080b10cadfd_17 e = .differentLevel ↔
    (e check_d080b10cadfd_17).area = .yes ∧ ∃ k, (e check_d080b10cadfd_17).category = some k ∧
      k ∉ check_d080b10cadfd_17.named := other_level_iff check_d080b10cadfd_17 e
example : tests check_d080b10cadfd_17 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
