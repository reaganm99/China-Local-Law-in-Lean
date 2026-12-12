import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文节选
第六条（节选）　市、县（区）人民政府应当将茶产业发展作为财政支持领域，依法安排相关资金和项目，重点支持茶树种质资源保护和利用、生态茶园建设、产品质量提升、流通体系建设、品牌建设、茶文化推广、科技研发和人才培养等。
层级履行核对
-/
def check_11821b26a3c3_6 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "将茶产业发展作为财政支持领域，依法安排相关资金和项目，重点支持茶树种质资源保护和利用、生态茶园建设、产品质量提升、流通体系建设、品牌建设、茶文化推广、科技研发和人才培养等"⟩
theorem rule_11821b26a3c3_6 (e : Evidence) :
    review check_11821b26a3c3_6 e = .differentLevel ↔
    (e check_11821b26a3c3_6).area = .yes ∧ ∃ k, (e check_11821b26a3c3_6).category = some k ∧
      k ∉ check_11821b26a3c3_6.named := other_level_iff check_11821b26a3c3_6 e
example : tests check_11821b26a3c3_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文节选
第三十条（节选）　市、县（区）人民政府市场监督管理主管部门应当依法对本行政区域内商品茶进行定期或者不定期的抽样检验。
层级履行核对
-/
def check_11821b26a3c3_30 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "市场监督管理主管部门"), false, .duty, "依法对本行政区域内商品茶进行定期或者不定期的抽样检验"⟩
theorem rule_11821b26a3c3_30 (e : Evidence) :
    review check_11821b26a3c3_30 e = .differentLevel ↔
    (e check_11821b26a3c3_30).area = .yes ∧ ∃ k, (e check_11821b26a3c3_30).category = some k ∧
      k ∉ check_11821b26a3c3_30.named := other_level_iff check_11821b26a3c3_30 e
example : tests check_11821b26a3c3_30 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文节选
第四条（节选）　市、县（区）人民政府负责本行政区域内历史文化名城的保护和监督管理工作，定期对历史文化名城的保护状况开展评估。
层级职责核对
-/
def check_c36883064121_4 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .assignment, "本行政区域内历史文化名城的保护和监督管理工作，定期对历史文化名城的保护状况开展评估"⟩
theorem rule_c36883064121_4 (e : Evidence) :
    review check_c36883064121_4 e = .differentLevel ↔
    (e check_c36883064121_4).area = .yes ∧ ∃ k, (e check_c36883064121_4).category = some k ∧
      k ∉ check_c36883064121_4.named := other_level_iff check_c36883064121_4 e
example : tests check_c36883064121_4 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第十条（节选）　市、县（区）人民政府应当完善旅游投资和经营环境，鼓励投资者参与本地旅游资源开发和基础设施建设，支持社会力量依法投资旅游产业，公平参与旅游业发展。
层级履行核对
-/
def check_2b4f352f131a_10 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "完善旅游投资和经营环境，鼓励投资者参与本地旅游资源开发和基础设施建设，支持社会力量依法投资旅游产业，公平参与旅游业发展"⟩
theorem rule_2b4f352f131a_10 (e : Evidence) :
    review check_2b4f352f131a_10 e = .differentLevel ↔
    (e check_2b4f352f131a_10).area = .yes ∧ ∃ k, (e check_2b4f352f131a_10).category = some k ∧
      k ∉ check_2b4f352f131a_10.named := other_level_iff check_2b4f352f131a_10 e
example : tests check_2b4f352f131a_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第二十三条（节选）　市、县（区）人民政府应当坚持弘扬社会主义核心价值观，充分发挥丰富的本地民俗活动优势，鼓励开发多元化文化旅游产品，培育具有国内外影响力的文化旅游项目，打造具有潮州特色的潮州大锣鼓、潮州弦诗乐、舞龙、舞狮、龙舟、布马舞、英歌舞、游旱龙等传统特色表演项目，推动民俗表演与文化旅游融合发展。
层级履行核对
-/
def check_2b4f352f131a_23 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "坚持弘扬社会主义核心价值观，充分发挥丰富的本地民俗活动优势，鼓励开发多元化文化旅游产品，培育具有国内外影响力的文化旅游项目，打造具有潮州特色的潮州大锣鼓、潮州弦诗乐、舞龙、舞狮、龙舟、布马舞、英歌舞、游旱龙等传统特色表演项目，推动民俗表演与文化旅游融合发展"⟩
theorem rule_2b4f352f131a_23 (e : Evidence) :
    review check_2b4f352f131a_23 e = .differentLevel ↔
    (e check_2b4f352f131a_23).area = .yes ∧ ∃ k, (e check_2b4f352f131a_23).category = some k ∧
      k ∉ check_2b4f352f131a_23.named := other_level_iff check_2b4f352f131a_23 e
example : tests check_2b4f352f131a_23 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第三十四条（节选）　市、县（区）人民政府和有关部门应当完善景区无障碍设施，及时维修和保护无障碍设施，为残疾人平等参与旅游生活创造条件。
层级履行核对
-/
def check_2b4f352f131a_34 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "完善景区无障碍设施，及时维修和保护无障碍设施，为残疾人平等参与旅游生活创造条件"⟩
theorem rule_2b4f352f131a_34 (e : Evidence) :
    review check_2b4f352f131a_34 e = .differentLevel ↔
    (e check_2b4f352f131a_34).area = .yes ∧ ∃ k, (e check_2b4f352f131a_34).category = some k ∧
      k ∉ check_2b4f352f131a_34.named := other_level_iff check_2b4f352f131a_34 e
example : tests check_2b4f352f131a_34 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《潮州市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9569dd383537
原文节选
第十一条（节选）　市、县（区）人民政府文化和旅游主管部门应当将符合条件的潮剧资源项目依法列入本级非物质文化遗产代表性项目名录予以保护。
层级履行核对
-/
def check_6261a15caed8_11 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "文化和旅游主管部门"), false, .duty, "将符合条件的潮剧资源项目依法列入本级非物质文化遗产代表性项目名录予以保护"⟩
theorem rule_6261a15caed8_11 (e : Evidence) :
    review check_6261a15caed8_11 e = .differentLevel ↔
    (e check_6261a15caed8_11).area = .yes ∧ ∃ k, (e check_6261a15caed8_11).category = some k ∧
      k ∉ check_6261a15caed8_11.named := other_level_iff check_6261a15caed8_11 e
example : tests check_6261a15caed8_11 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《潮州市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9569dd383537
原文节选
第十三条（节选）　市、县（区）人民政府应当支持国有潮剧院团（演出团体）按规定引进潮剧专业相关人才，或者通过专家评估和专业技能考核等方式聘用潮剧特殊人才；
层级履行核对
-/
def check_6261a15caed8_13 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "支持国有潮剧院团（演出团体）按规定引进潮剧专业相关人才，或者通过专家评估和专业技能考核等方式聘用潮剧特殊人才"⟩
theorem rule_6261a15caed8_13 (e : Evidence) :
    review check_6261a15caed8_13 e = .differentLevel ↔
    (e check_6261a15caed8_13).area = .yes ∧ ∃ k, (e check_6261a15caed8_13).category = some k ∧
      k ∉ check_6261a15caed8_13.named := other_level_iff check_6261a15caed8_13 e
example : tests check_6261a15caed8_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《潮州市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9569dd383537
原文节选
第二十三条（节选）　市人民政府文化和旅游主管部门应当加强与汕头市、揭阳市相关部门之间的工作协作，通过区域会商、信息共享、联动执法等方式，提高区域潮剧保护传承水平。
层级履行核对
-/
def check_6261a15caed8_23 : Rule :=
  ⟨"市人民政府", [.city], (some "文化和旅游主管部门"), false, .duty, "加强与汕头市、揭阳市相关部门之间的工作协作，通过区域会商、信息共享、联动执法等方式，提高区域潮剧保护传承水平"⟩
theorem rule_6261a15caed8_23 (e : Evidence) :
    review check_6261a15caed8_23 e = .differentLevel ↔
    (e check_6261a15caed8_23).area = .yes ∧ ∃ k, (e check_6261a15caed8_23).category = some k ∧
      k ∉ check_6261a15caed8_23.named := other_level_iff check_6261a15caed8_23 e
example : tests check_6261a15caed8_23 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《潮州市生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cf511473b45
原文节选
第十七条（节选）　市、县（区）人民政府及相关部门应当落实国家、省关于海洋和内河禁渔的规定，禁渔区和禁渔期内，禁止所有捕捞作业；
层级履行核对
-/
def check_6de722df97af_17 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "相关部门"), true, .duty, "落实国家、省关于海洋和内河禁渔的规定，禁渔区和禁渔期内，禁止所有捕捞作业"⟩
theorem rule_6de722df97af_17 (e : Evidence) :
    review check_6de722df97af_17 e = .differentLevel ↔
    (e check_6de722df97af_17).area = .yes ∧ ∃ k, (e check_6de722df97af_17).category = some k ∧
      k ∉ check_6de722df97af_17.named := other_level_iff check_6de722df97af_17 e
example : tests check_6de722df97af_17 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文节选
第三十八条（节选）　市、县（区）人民政府应当立足本地红色文化资源，打造红色文化品牌，开展对外交流与合作，推动红色文化资源的保护利用。
层级履行核对
-/
def check_c27a8ab3f674_38 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "立足本地红色文化资源，打造红色文化品牌，开展对外交流与合作，推动红色文化资源的保护利用"⟩
theorem rule_c27a8ab3f674_38 (e : Evidence) :
    review check_c27a8ab3f674_38 e = .differentLevel ↔
    (e check_c27a8ab3f674_38).area = .yes ∧ ∃ k, (e check_c27a8ab3f674_38).category = some k ∧
      k ∉ check_c27a8ab3f674_38.named := other_level_iff check_c27a8ab3f674_38 e
example : tests check_c27a8ab3f674_38 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
