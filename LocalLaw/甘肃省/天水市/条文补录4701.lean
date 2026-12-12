import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《天水市伏羲文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bef6b7d59695d
原文节选
第二十一条（节选）　市、县（区）人民政府应当建立伏羲功绩、祭典礼仪及伏羲文化研究等伏羲文化保护传承展示区，搭建伏羲文化产业发展平台，促进伏羲文化与文旅康养等产业融合发展。
层级履行核对
-/
def check_ca3df2e419b8_21 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "建立伏羲功绩、祭典礼仪及伏羲文化研究等伏羲文化保护传承展示区，搭建伏羲文化产业发展平台，促进伏羲文化与文旅康养等产业融合发展"⟩
theorem rule_ca3df2e419b8_21 (e : Evidence) :
    review check_ca3df2e419b8_21 e = .differentLevel ↔
    (e check_ca3df2e419b8_21).area = .yes ∧ ∃ k, (e check_ca3df2e419b8_21).category = some k ∧
      k ∉ check_ca3df2e419b8_21.named := other_level_iff check_ca3df2e419b8_21 e
example : tests check_ca3df2e419b8_21 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天水市武山旋鼓舞保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ae7ed4328f1
原文节选
第十五条（节选）　市、县（区）人民政府应当在旅游景区（景点）、传统节日、文化和自然遗产日，或者根据当地习俗，组织开展武山旋鼓舞宣传、展示、展演活动。
层级履行核对
-/
def check_d69c52f8a0f0_15 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "在旅游景区（景点）、传统节日、文化和自然遗产日，或者根据当地习俗，组织开展武山旋鼓舞宣传、展示、展演活动"⟩
theorem rule_d69c52f8a0f0_15 (e : Evidence) :
    review check_d69c52f8a0f0_15 e = .differentLevel ↔
    (e check_d69c52f8a0f0_15).area = .yes ∧ ∃ k, (e check_d69c52f8a0f0_15).category = some k ∧
      k ∉ check_d69c52f8a0f0_15.named := other_level_iff check_d69c52f8a0f0_15 e
example : tests check_d69c52f8a0f0_15 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第六条（节选）　市、县（区）人民政府应当加强与渭河上下游相邻市、县（区）的沟通协作，协调解决跨地区的重大事项，共同促进渭河流域生态保护和高质量发展工作。
层级履行核对
-/
def check_0deb042d1e21_6 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "加强与渭河上下游相邻市、县（区）的沟通协作，协调解决跨地区的重大事项，共同促进渭河流域生态保护和高质量发展工作"⟩
theorem rule_0deb042d1e21_6 (e : Evidence) :
    review check_0deb042d1e21_6 e = .differentLevel ↔
    (e check_0deb042d1e21_6).area = .yes ∧ ∃ k, (e check_0deb042d1e21_6).category = some k ∧
      k ∉ check_0deb042d1e21_6.named := other_level_iff check_0deb042d1e21_6 e
example : tests check_0deb042d1e21_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第二十六条（节选）　市、县（区）人民政府应当因地制宜组织开展淤地坝建设，排查风险隐患，实施病险淤地坝除险加固和老旧淤地坝提升改造，建设安全监测和预警设施，将淤地坝工程防汛纳入地方防汛责任体系，落实管护责任，提高养护水平，减少下游河道淤积。
层级履行核对
-/
def check_0deb042d1e21_26 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "因地制宜组织开展淤地坝建设，排查风险隐患，实施病险淤地坝除险加固和老旧淤地坝提升改造，建设安全监测和预警设施，将淤地坝工程防汛纳入地方防汛责任体系，落实管护责任，提高养护水平，减少下游河道淤积"⟩
theorem rule_0deb042d1e21_26 (e : Evidence) :
    review check_0deb042d1e21_26 e = .differentLevel ↔
    (e check_0deb042d1e21_26).area = .yes ∧ ∃ k, (e check_0deb042d1e21_26).category = some k ∧
      k ∉ check_0deb042d1e21_26.named := other_level_iff check_0deb042d1e21_26 e
example : tests check_0deb042d1e21_26 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第五十七条（节选）　市、县（区）人民政府应当科学规划乡村布局，统筹生态保护与乡村发展，加强农村基础设施建设，建立健全基本公共服务体系，鼓励使用绿色低碳能源，建设生态宜居美丽乡村，促进城乡融合发展。
层级履行核对
-/
def check_0deb042d1e21_57 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "科学规划乡村布局，统筹生态保护与乡村发展，加强农村基础设施建设，建立健全基本公共服务体系，鼓励使用绿色低碳能源，建设生态宜居美丽乡村，促进城乡融合发展"⟩
theorem rule_0deb042d1e21_57 (e : Evidence) :
    review check_0deb042d1e21_57 e = .differentLevel ↔
    (e check_0deb042d1e21_57).area = .yes ∧ ∃ k, (e check_0deb042d1e21_57).category = some k ∧
      k ∉ check_0deb042d1e21_57.named := other_level_iff check_0deb042d1e21_57 e
example : tests check_0deb042d1e21_57 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第六十条（节选）　市、县（区）人民政府应当坚持新发展理念，加快发展方式绿色转型，大力推进现代商贸、物流、文旅、金融等产业发展，提升服务质量，发展特色商业和消费新业态新模式。
层级履行核对
-/
def check_0deb042d1e21_60 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "坚持新发展理念，加快发展方式绿色转型，大力推进现代商贸、物流、文旅、金融等产业发展，提升服务质量，发展特色商业和消费新业态新模式"⟩
theorem rule_0deb042d1e21_60 (e : Evidence) :
    review check_0deb042d1e21_60 e = .differentLevel ↔
    (e check_0deb042d1e21_60).area = .yes ∧ ∃ k, (e check_0deb042d1e21_60).category = some k ∧
      k ∉ check_0deb042d1e21_60.named := other_level_iff check_0deb042d1e21_60 e
example : tests check_0deb042d1e21_60 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天水市花牛苹果产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a93495b14f9d
原文节选
第二十一条（节选）　市、县（区）人民政府及其有关部门应当构建花牛苹果全产业链社会化服务体系，为生产经营者提供政策咨询、技术指导、市场信息、检验检测、品牌策划、法律援助、权益保障等公共服务。
层级履行核对
-/
def check_355c0388731a_21 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "构建花牛苹果全产业链社会化服务体系，为生产经营者提供政策咨询、技术指导、市场信息、检验检测、品牌策划、法律援助、权益保障等公共服务"⟩
theorem rule_355c0388731a_21 (e : Evidence) :
    review check_355c0388731a_21 e = .differentLevel ↔
    (e check_355c0388731a_21).area = .yes ∧ ∃ k, (e check_355c0388731a_21).category = some k ∧
      k ∉ check_355c0388731a_21.named := other_level_iff check_355c0388731a_21 e
example : tests check_355c0388731a_21 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

end LocalLaw.Supplement
