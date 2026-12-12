import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《白银市农作物秸秆露天禁烧和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0426428225f9f
原文节选
第十七条（节选）　市、县（区）人民政府应当对在农作物秸秆露天禁烧和利用工作中成绩显著的单位和个人，按照国家规定给予表彰和奖励。
层级履行核对
-/
def check_16ae6e7e3757_17 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对在农作物秸秆露天禁烧和利用工作中成绩显著的单位和个人，按照国家规定给予表彰和奖励"⟩
theorem rule_16ae6e7e3757_17 (e : Evidence) :
    review check_16ae6e7e3757_17 e = .differentLevel ↔
    (e check_16ae6e7e3757_17).area = .yes ∧ ∃ k, (e check_16ae6e7e3757_17).category = some k ∧
      k ∉ check_16ae6e7e3757_17.named := other_level_iff check_16ae6e7e3757_17 e
example : tests check_16ae6e7e3757_17 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《白银市城镇再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79
原文节选
第十条（节选）　市、县（区）人民政府应当加大投入，建立健全城镇再生水利用设施建设和运营的多元化投融资机制，鼓励和引导各类社会资本依法参与再生水利用设施的投资、建设与运营，拓宽融资渠道，创新合作方式，在符合相关规定的前提下，支持符合条件的再生水利用项目通过多种方式筹措资金。
层级履行核对
-/
def check_fb37517ae2c8_10 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "加大投入，建立健全城镇再生水利用设施建设和运营的多元化投融资机制，鼓励和引导各类社会资本依法参与再生水利用设施的投资、建设与运营，拓宽融资渠道，创新合作方式，在符合相关规定的前提下，支持符合条件的再生水利用项目通过多种方式筹措资金"⟩
theorem rule_fb37517ae2c8_10 (e : Evidence) :
    review check_fb37517ae2c8_10 e = .differentLevel ↔
    (e check_fb37517ae2c8_10).area = .yes ∧ ∃ k, (e check_fb37517ae2c8_10).category = some k ∧
      k ∉ check_fb37517ae2c8_10.named := other_level_iff check_fb37517ae2c8_10 e
example : tests check_fb37517ae2c8_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《白银市城镇再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79
原文节选
第十八条（节选）　市、县（区）人民政府应当在生态环境修复项目中统筹利用城镇再生水资源，推进碳汇造林、近城市林草绿化、矿山生态修复等项目优先使用再生水。
层级履行核对
-/
def check_fb37517ae2c8_18 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "在生态环境修复项目中统筹利用城镇再生水资源，推进碳汇造林、近城市林草绿化、矿山生态修复等项目优先使用再生水"⟩
theorem rule_fb37517ae2c8_18 (e : Evidence) :
    review check_fb37517ae2c8_18 e = .differentLevel ↔
    (e check_fb37517ae2c8_18).area = .yes ∧ ∃ k, (e check_fb37517ae2c8_18).category = some k ∧
      k ∉ check_fb37517ae2c8_18.named := other_level_iff check_fb37517ae2c8_18 e
example : tests check_fb37517ae2c8_18 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《白银市城镇再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79
原文节选
第十九条（节选）　市、县（区）人民政府水行政主管部门应当对再生水利用量以及指标完成情况实施动态监管，定期开展统计分析，并将结果纳入水资源管理考核体系。
层级履行核对
-/
def check_fb37517ae2c8_19 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "水行政主管部门"), false, .duty, "对再生水利用量以及指标完成情况实施动态监管，定期开展统计分析，并将结果纳入水资源管理考核体系"⟩
theorem rule_fb37517ae2c8_19 (e : Evidence) :
    review check_fb37517ae2c8_19 e = .differentLevel ↔
    (e check_fb37517ae2c8_19).area = .yes ∧ ∃ k, (e check_fb37517ae2c8_19).category = some k ∧
      k ∉ check_fb37517ae2c8_19.named := other_level_iff check_fb37517ae2c8_19 e
example : tests check_fb37517ae2c8_19 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第七条（节选）　市、县（区）人民政府应当对在黄河文化保护传承弘扬工作中做出突出贡献的单位和个人，按照国家有关规定予以表彰和奖励。
层级履行核对
-/
def check_4f6fbe856662_7 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对在黄河文化保护传承弘扬工作中做出突出贡献的单位和个人，按照国家有关规定予以表彰和奖励"⟩
theorem rule_4f6fbe856662_7 (e : Evidence) :
    review check_4f6fbe856662_7 e = .differentLevel ↔
    (e check_4f6fbe856662_7).area = .yes ∧ ∃ k, (e check_4f6fbe856662_7).category = some k ∧
      k ∉ check_4f6fbe856662_7.named := other_level_iff check_4f6fbe856662_7 e
example : tests check_4f6fbe856662_7 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第九条（节选）　市、县（区）人民政府及其有关部门应当将黄河文化资源保护与生态环境保护修复、河道岸线治理管护、文化和旅游融合发展以及城乡区域统筹协调相结合，加强黄河文化的系统性、整体性保护。
层级履行核对
-/
def check_4f6fbe856662_9 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "将黄河文化资源保护与生态环境保护修复、河道岸线治理管护、文化和旅游融合发展以及城乡区域统筹协调相结合，加强黄河文化的系统性、整体性保护"⟩
theorem rule_4f6fbe856662_9 (e : Evidence) :
    review check_4f6fbe856662_9 e = .differentLevel ↔
    (e check_4f6fbe856662_9).area = .yes ∧ ∃ k, (e check_4f6fbe856662_9).category = some k ∧
      k ∉ check_4f6fbe856662_9.named := other_level_iff check_4f6fbe856662_9 e
example : tests check_4f6fbe856662_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第十七条（节选）　市、县（区）人民政府应当履行长城保护职责，弘扬长城精神，发挥长城在爱国主义教育中的作用，依法组织开展资源调查建档、保护范围划定及标志设置、本体修缮加固与环境整治、安全巡查与隐患排查、建设活动管控以及文化价值挖掘阐释等工作。
层级履行核对
-/
def check_4f6fbe856662_17 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "履行长城保护职责，弘扬长城精神，发挥长城在爱国主义教育中的作用，依法组织开展资源调查建档、保护范围划定及标志设置、本体修缮加固与环境整治、安全巡查与隐患排查、建设活动管控以及文化价值挖掘阐释等工作"⟩
theorem rule_4f6fbe856662_17 (e : Evidence) :
    review check_4f6fbe856662_17 e = .differentLevel ↔
    (e check_4f6fbe856662_17).area = .yes ∧ ∃ k, (e check_4f6fbe856662_17).category = some k ∧
      k ∉ check_4f6fbe856662_17.named := other_level_iff check_4f6fbe856662_17 e
example : tests check_4f6fbe856662_17 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第二十一条（节选）　市、县（区）人民政府及其有关部门应当系统推进历史文化保护与城市更新、乡村振兴协调发展，改善历史文化名城名村、历史文化街区的基础设施、公共服务设施和人居环境，保持和强化其历史风貌完整性。
层级履行核对
-/
def check_4f6fbe856662_21 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "系统推进历史文化保护与城市更新、乡村振兴协调发展，改善历史文化名城名村、历史文化街区的基础设施、公共服务设施和人居环境，保持和强化其历史风貌完整性"⟩
theorem rule_4f6fbe856662_21 (e : Evidence) :
    review check_4f6fbe856662_21 e = .differentLevel ↔
    (e check_4f6fbe856662_21).area = .yes ∧ ∃ k, (e check_4f6fbe856662_21).category = some k ∧
      k ∉ check_4f6fbe856662_21.named := other_level_iff check_4f6fbe856662_21 e
example : tests check_4f6fbe856662_21 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第二十四条（节选）　市、县（区）人民政府应当按照真实性、整体性和传承性保护的要求，结合黄河文化的历史脉络与地域特征，推进黄河文化资源的创造性转化与创新性发展，赋能城市发展、促进乡村振兴、丰富人民精神文化生活。
层级履行核对
-/
def check_4f6fbe856662_24 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "按照真实性、整体性和传承性保护的要求，结合黄河文化的历史脉络与地域特征，推进黄河文化资源的创造性转化与创新性发展，赋能城市发展、促进乡村振兴、丰富人民精神文化生活"⟩
theorem rule_4f6fbe856662_24 (e : Evidence) :
    review check_4f6fbe856662_24 e = .differentLevel ↔
    (e check_4f6fbe856662_24).area = .yes ∧ ∃ k, (e check_4f6fbe856662_24).category = some k ∧
      k ∉ check_4f6fbe856662_24.named := other_level_iff check_4f6fbe856662_24 e
example : tests check_4f6fbe856662_24 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第三十条（节选）　市、县（区）人民政府应当整合黄河文化资源，按照相关规划和规定要求，依法推进落实黄河国家文化公园白银段建设任务，突出红色文化、工矿文化、民俗文化等特色黄河文化资源，构建黄河文化标识体系，推进文化白银建设。
层级履行核对
-/
def check_4f6fbe856662_30 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "整合黄河文化资源，按照相关规划和规定要求，依法推进落实黄河国家文化公园白银段建设任务，突出红色文化、工矿文化、民俗文化等特色黄河文化资源，构建黄河文化标识体系，推进文化白银建设"⟩
theorem rule_4f6fbe856662_30 (e : Evidence) :
    review check_4f6fbe856662_30 e = .differentLevel ↔
    (e check_4f6fbe856662_30).area = .yes ∧ ∃ k, (e check_4f6fbe856662_30).category = some k ∧
      k ∉ check_4f6fbe856662_30.named := other_level_iff check_4f6fbe856662_30 e
example : tests check_4f6fbe856662_30 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第三十二条（节选）　市、县（区）人民政府及其有关部门应当将黄河文化保护传承弘扬与乡村振兴战略相结合，挖掘和整合农耕文化资源，支持传统民居、特色村镇、和美乡村和黄河风情带建设，推动开展以农事体验、节气节庆、田园观光等为主题的乡村文化旅游活动，培育、打造具有农耕特色的黄河文化富民产业。
层级履行核对
-/
def check_4f6fbe856662_32 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "将黄河文化保护传承弘扬与乡村振兴战略相结合，挖掘和整合农耕文化资源，支持传统民居、特色村镇、和美乡村和黄河风情带建设，推动开展以农事体验、节气节庆、田园观光等为主题的乡村文化旅游活动，培育、打造具有农耕特色的黄河文化富民产业"⟩
theorem rule_4f6fbe856662_32 (e : Evidence) :
    review check_4f6fbe856662_32 e = .differentLevel ↔
    (e check_4f6fbe856662_32).area = .yes ∧ ∃ k, (e check_4f6fbe856662_32).category = some k ∧
      k ∉ check_4f6fbe856662_32.named := other_level_iff check_4f6fbe856662_32 e
example : tests check_4f6fbe856662_32 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

end LocalLaw.Supplement
