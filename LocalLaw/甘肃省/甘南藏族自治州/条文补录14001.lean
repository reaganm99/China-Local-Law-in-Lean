import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第二十二条（节选）　物业服务人应当提供二十四小时服务，根据物业服务区域面积、业主规模配备合理的保洁、保安、水暖电维护维修等工作人员，开展法律教育、职业道德教育和技能培训，提高从业人员素质和技能水平。
同一义务下的连续要求记录
-/
def check_594403bd1123_22 : Rule :=
  ⟨"物业服务人", ["提供二十四小时服务", "根据物业服务区域面积、业主规模配备合理的保洁、保安、水暖电维护维修等工作人员", "开展法律教育、职业道德教育和技能培训", "提高从业人员素质和技能水平"]⟩
theorem rule_594403bd1123_22 (e : Evidence) :
    complete check_594403bd1123_22 e = true ↔ e.sameCase = true ∧ e.context check_594403bd1123_22.subject = .yes ∧
      (∃ a ∈ check_594403bd1123_22.actions, documented check_594403bd1123_22 e a = true) ∧
      ∀ a ∈ check_594403bd1123_22.actions, e.applicable a = .no ∨ documented check_594403bd1123_22 e a = true :=
  complete_iff check_594403bd1123_22 e
set_option maxRecDepth 4096 in
example : tests check_594403bd1123_22 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第三十二条（节选）　自治州、县（市）人民政府住房和城乡建设管理部门应当建立物业服务人信用管理制度，并做好与甘肃省信用管理平台的衔接。
同一义务下的连续要求记录
-/
def check_594403bd1123_32 : Rule :=
  ⟨"自治州、县（市）人民政府住房和城乡建设管理部门", ["建立物业服务人信用管理制度", "并做好与甘肃省信用管理平台的衔接"]⟩
theorem rule_594403bd1123_32 (e : Evidence) :
    complete check_594403bd1123_32 e = true ↔ e.sameCase = true ∧ e.context check_594403bd1123_32.subject = .yes ∧
      (∃ a ∈ check_594403bd1123_32.actions, documented check_594403bd1123_32 e a = true) ∧
      ∀ a ∈ check_594403bd1123_32.actions, e.applicable a = .no ∨ documented check_594403bd1123_32 e a = true :=
  complete_iff check_594403bd1123_32 e
set_option maxRecDepth 4096 in
example : tests check_594403bd1123_32 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第三十四条（节选）　自治州、县（市）人民政府住房和城乡建设管理部门应当建立物业服务投诉快速处置机制，公布举报电话、举报平台。
同一义务下的连续要求记录
-/
def check_594403bd1123_34 : Rule :=
  ⟨"自治州、县（市）人民政府住房和城乡建设管理部门", ["建立物业服务投诉快速处置机制", "公布举报电话、举报平台"]⟩
theorem rule_594403bd1123_34 (e : Evidence) :
    complete check_594403bd1123_34 e = true ↔ e.sameCase = true ∧ e.context check_594403bd1123_34.subject = .yes ∧
      (∃ a ∈ check_594403bd1123_34.actions, documented check_594403bd1123_34 e a = true) ∧
      ∀ a ∈ check_594403bd1123_34.actions, e.applicable a = .no ∨ documented check_594403bd1123_34 e a = true :=
  complete_iff check_594403bd1123_34 e
set_option maxRecDepth 4096 in
example : tests check_594403bd1123_34 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第八条（节选）　自治州、县（市）人民政府应当鼓励和支持公共文化服务与学校教育相结合，充分发挥公共文化服务的社会教育功能，提高青少年思想政治和科学文化素质。
同一义务下的连续要求记录
-/
def check_0d34c929c5ad_8 : Rule :=
  ⟨"自治州、县（市）人民政府", ["鼓励和支持公共文化服务与学校教育相结合", "充分发挥公共文化服务的社会教育功能", "提高青少年思想政治和科学文化素质"]⟩
theorem rule_0d34c929c5ad_8 (e : Evidence) :
    complete check_0d34c929c5ad_8 e = true ↔ e.sameCase = true ∧ e.context check_0d34c929c5ad_8.subject = .yes ∧
      (∃ a ∈ check_0d34c929c5ad_8.actions, documented check_0d34c929c5ad_8 e a = true) ∧
      ∀ a ∈ check_0d34c929c5ad_8.actions, e.applicable a = .no ∨ documented check_0d34c929c5ad_8 e a = true :=
  complete_iff check_0d34c929c5ad_8 e
set_option maxRecDepth 4096 in
example : tests check_0d34c929c5ad_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第二十四条（节选）　自治州、县（市）、乡（镇）人民政府应当按照公共文化设施的功能、任务和服务人口规模，合理设置公共文化服务岗位，配备相应专业人员。
同一义务下的连续要求记录
-/
def check_0d34c929c5ad_24 : Rule :=
  ⟨"自治州、县（市）、乡（镇）人民政府", ["按照公共文化设施的功能、任务和服务人口规模", "合理设置公共文化服务岗位", "配备相应专业人员"]⟩
theorem rule_0d34c929c5ad_24 (e : Evidence) :
    complete check_0d34c929c5ad_24 e = true ↔ e.sameCase = true ∧ e.context check_0d34c929c5ad_24.subject = .yes ∧
      (∃ a ∈ check_0d34c929c5ad_24.actions, documented check_0d34c929c5ad_24 e a = true) ∧
      ∀ a ∈ check_0d34c929c5ad_24.actions, e.applicable a = .no ∨ documented check_0d34c929c5ad_24 e a = true :=
  complete_iff check_0d34c929c5ad_24 e
set_option maxRecDepth 4096 in
example : tests check_0d34c929c5ad_24 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第二十五条（节选）　自治州、县（市）人民政府及有关部门应当促进优秀民族民间文化产品的创作生产，鼓励和支持自治州行政区域内具有特色的藏戏、洮砚、唐卡、弹唱、民歌、锅庄舞等公共文化服务活动，促进优秀传统文化的传承和创新。
同一义务下的连续要求记录
-/
def check_0d34c929c5ad_25 : Rule :=
  ⟨"自治州、县（市）人民政府及有关部门", ["促进优秀民族民间文化产品的创作生产", "鼓励和支持自治州行政区域内具有特色的藏戏、洮砚、唐卡、弹唱、民歌、锅庄舞等公共文化服务活动", "促进优秀传统文化的传承和创新"]⟩
theorem rule_0d34c929c5ad_25 (e : Evidence) :
    complete check_0d34c929c5ad_25 e = true ↔ e.sameCase = true ∧ e.context check_0d34c929c5ad_25.subject = .yes ∧
      (∃ a ∈ check_0d34c929c5ad_25.actions, documented check_0d34c929c5ad_25 e a = true) ∧
      ∀ a ∈ check_0d34c929c5ad_25.actions, e.applicable a = .no ∨ documented check_0d34c929c5ad_25 e a = true :=
  complete_iff check_0d34c929c5ad_25 e
set_option maxRecDepth 4096 in
example : tests check_0d34c929c5ad_25 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第二十八条（节选）　自治州、县（市）人民政府应当建立健全公共文化产品遴选、采购、推介、供给机制，创新公共文化服务方式，提高公共文化服务质量。
同一义务下的连续要求记录
-/
def check_0d34c929c5ad_28 : Rule :=
  ⟨"自治州、县（市）人民政府", ["建立健全公共文化产品遴选、采购、推介、供给机制", "创新公共文化服务方式", "提高公共文化服务质量"]⟩
theorem rule_0d34c929c5ad_28 (e : Evidence) :
    complete check_0d34c929c5ad_28 e = true ↔ e.sameCase = true ∧ e.context check_0d34c929c5ad_28.subject = .yes ∧
      (∃ a ∈ check_0d34c929c5ad_28.actions, documented check_0d34c929c5ad_28 e a = true) ∧
      ∀ a ∈ check_0d34c929c5ad_28.actions, e.applicable a = .no ∨ documented check_0d34c929c5ad_28 e a = true :=
  complete_iff check_0d34c929c5ad_28 e
set_option maxRecDepth 4096 in
example : tests check_0d34c929c5ad_28 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第三十条（节选）　自治州、县（市）人民政府应当加强农牧村图书、报刊、戏曲、电影、广播电视节目、影视节目译制、网络信息内容、体育健身活动等公共文化产品的生产和供给，促进城乡公共文化服务均等化。
同一义务下的连续要求记录
-/
def check_0d34c929c5ad_30 : Rule :=
  ⟨"自治州、县（市）人民政府", ["加强农牧村图书、报刊、戏曲、电影、广播电视节目、影视节目译制、网络信息内容、体育健身活动等公共文化产品的生产和供给", "促进城乡公共文化服务均等化"]⟩
theorem rule_0d34c929c5ad_30 (e : Evidence) :
    complete check_0d34c929c5ad_30 e = true ↔ e.sameCase = true ∧ e.context check_0d34c929c5ad_30.subject = .yes ∧
      (∃ a ∈ check_0d34c929c5ad_30.actions, documented check_0d34c929c5ad_30 e a = true) ∧
      ∀ a ∈ check_0d34c929c5ad_30.actions, e.applicable a = .no ∨ documented check_0d34c929c5ad_30 e a = true :=
  complete_iff check_0d34c929c5ad_30 e
set_option maxRecDepth 4096 in
example : tests check_0d34c929c5ad_30 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第三十一条（节选）　自治州、县（市）人民政府应当根据国家基本公共文化服务指导标准和省基本公共文化服务实施标准，结合当地经济社会发展水平和文化特色，制定公布本行政区域基本公共文化服务目录并组织实施。
同一义务下的连续要求记录
-/
def check_0d34c929c5ad_31 : Rule :=
  ⟨"自治州、县（市）人民政府", ["根据国家基本公共文化服务指导标准和省基本公共文化服务实施标准", "结合当地经济社会发展水平和文化特色", "制定公布本行政区域基本公共文化服务目录并组织实施"]⟩
theorem rule_0d34c929c5ad_31 (e : Evidence) :
    complete check_0d34c929c5ad_31 e = true ↔ e.sameCase = true ∧ e.context check_0d34c929c5ad_31.subject = .yes ∧
      (∃ a ∈ check_0d34c929c5ad_31.actions, documented check_0d34c929c5ad_31 e a = true) ∧
      ∀ a ∈ check_0d34c929c5ad_31.actions, e.applicable a = .no ∨ documented check_0d34c929c5ad_31 e a = true :=
  complete_iff check_0d34c929c5ad_31 e
set_option maxRecDepth 4096 in
example : tests check_0d34c929c5ad_31 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第三十五条（节选）　自治州、县（市）、乡（镇）人民政府应当根据未成年人、老年人、残疾人、流动人口等群体的特点与需求，配备必要的设施，采取多种形式，提供便利可及的公共文化服务。
同一义务下的连续要求记录
-/
def check_0d34c929c5ad_35 : Rule :=
  ⟨"自治州、县（市）、乡（镇）人民政府", ["根据未成年人、老年人、残疾人、流动人口等群体的特点与需求", "配备必要的设施", "采取多种形式", "提供便利可及的公共文化服务"]⟩
theorem rule_0d34c929c5ad_35 (e : Evidence) :
    complete check_0d34c929c5ad_35 e = true ↔ e.sameCase = true ∧ e.context check_0d34c929c5ad_35.subject = .yes ∧
      (∃ a ∈ check_0d34c929c5ad_35.actions, documented check_0d34c929c5ad_35 e a = true) ∧
      ∀ a ∈ check_0d34c929c5ad_35.actions, e.applicable a = .no ∨ documented check_0d34c929c5ad_35 e a = true :=
  complete_iff check_0d34c929c5ad_35 e
set_option maxRecDepth 4096 in
example : tests check_0d34c929c5ad_35 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第三十六条（节选）　自治州、县（市）人民政府及其有关部门应当扶持、规范民间文艺团队健康发展，引导民间文艺团队参与公共文化服务。
同一义务下的连续要求记录
-/
def check_0d34c929c5ad_36 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门", ["扶持、规范民间文艺团队健康发展", "引导民间文艺团队参与公共文化服务"]⟩
theorem rule_0d34c929c5ad_36 (e : Evidence) :
    complete check_0d34c929c5ad_36 e = true ↔ e.sameCase = true ∧ e.context check_0d34c929c5ad_36.subject = .yes ∧
      (∃ a ∈ check_0d34c929c5ad_36.actions, documented check_0d34c929c5ad_36 e a = true) ∧
      ∀ a ∈ check_0d34c929c5ad_36.actions, e.applicable a = .no ∨ documented check_0d34c929c5ad_36 e a = true :=
  complete_iff check_0d34c929c5ad_36 e
set_option maxRecDepth 4096 in
example : tests check_0d34c929c5ad_36 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第二十二条（节选）　自治州、县（市）人民政府住房和城乡建设主管部门应当建立城镇供热用热诚信管理体系，将供热单位、热用户失信行为纳入信用记录，对严重违法失信行为依法予以曝光，并会同有关部门实施联合惩戒。
同一义务下的连续要求记录
-/
def check_8b75c0677101_22 : Rule :=
  ⟨"自治州、县（市）人民政府住房和城乡建设主管部门", ["建立城镇供热用热诚信管理体系", "将供热单位、热用户失信行为纳入信用记录", "对严重违法失信行为依法予以曝光", "并会同有关部门实施联合惩戒"]⟩
theorem rule_8b75c0677101_22 (e : Evidence) :
    complete check_8b75c0677101_22 e = true ↔ e.sameCase = true ∧ e.context check_8b75c0677101_22.subject = .yes ∧
      (∃ a ∈ check_8b75c0677101_22.actions, documented check_8b75c0677101_22 e a = true) ∧
      ∀ a ∈ check_8b75c0677101_22.actions, e.applicable a = .no ∨ documented check_8b75c0677101_22 e a = true :=
  complete_iff check_8b75c0677101_22 e
set_option maxRecDepth 4096 in
example : tests check_8b75c0677101_22 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第九条（节选）　自治州人民政府应当促进洮河流域生态保护补偿机制落实，建立市场化、多元化的洮河流域生态保护补偿制度。
同一义务下的连续要求记录
-/
def check_276f5d20afaa_9 : Rule :=
  ⟨"自治州人民政府", ["促进洮河流域生态保护补偿机制落实", "建立市场化、多元化的洮河流域生态保护补偿制度"]⟩
theorem rule_276f5d20afaa_9 (e : Evidence) :
    complete check_276f5d20afaa_9 e = true ↔ e.sameCase = true ∧ e.context check_276f5d20afaa_9.subject = .yes ∧
      (∃ a ∈ check_276f5d20afaa_9.actions, documented check_276f5d20afaa_9 e a = true) ∧
      ∀ a ∈ check_276f5d20afaa_9.actions, e.applicable a = .no ∨ documented check_276f5d20afaa_9 e a = true :=
  complete_iff check_276f5d20afaa_9 e
set_option maxRecDepth 4096 in
example : tests check_276f5d20afaa_9 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第十条（节选）　自治州、洮河流域县（市）人民政府应当加强生态保护宣传教育，鼓励群众性自治组织、社会组织、环保志愿者开展生态保护法律法规和生态保护知识的宣传，增强流域公众生态保护意识。
同一义务下的连续要求记录
-/
def check_276f5d20afaa_10 : Rule :=
  ⟨"自治州、洮河流域县（市）人民政府", ["加强生态保护宣传教育", "鼓励群众性自治组织、社会组织、环保志愿者开展生态保护法律法规和生态保护知识的宣传", "增强流域公众生态保护意识"]⟩
theorem rule_276f5d20afaa_10 (e : Evidence) :
    complete check_276f5d20afaa_10 e = true ↔ e.sameCase = true ∧ e.context check_276f5d20afaa_10.subject = .yes ∧
      (∃ a ∈ check_276f5d20afaa_10.actions, documented check_276f5d20afaa_10 e a = true) ∧
      ∀ a ∈ check_276f5d20afaa_10.actions, e.applicable a = .no ∨ documented check_276f5d20afaa_10 e a = true :=
  complete_iff check_276f5d20afaa_10 e
set_option maxRecDepth 4096 in
example : tests check_276f5d20afaa_10 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第十五条（节选）　自治州、洮河流域县（市）人民政府应当落实生态保护红线、环境质量底线、资源利用上线和生态环境准入清单的要求，实施生态环境分区管控。
同一义务下的连续要求记录
-/
def check_276f5d20afaa_15 : Rule :=
  ⟨"自治州、洮河流域县（市）人民政府", ["落实生态保护红线、环境质量底线、资源利用上线和生态环境准入清单的要求", "实施生态环境分区管控"]⟩
theorem rule_276f5d20afaa_15 (e : Evidence) :
    complete check_276f5d20afaa_15 e = true ↔ e.sameCase = true ∧ e.context check_276f5d20afaa_15.subject = .yes ∧
      (∃ a ∈ check_276f5d20afaa_15.actions, documented check_276f5d20afaa_15 e a = true) ∧
      ∀ a ∈ check_276f5d20afaa_15.actions, e.applicable a = .no ∨ documented check_276f5d20afaa_15 e a = true :=
  complete_iff check_276f5d20afaa_15 e
set_option maxRecDepth 4096 in
example : tests check_276f5d20afaa_15 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第二十六条（节选）　自治州、洮河流域县（市）人民政府应当实施水资源刚性约束制度，坚持以水定城、以水定地、以水定人、以水定产。
同一义务下的连续要求记录
-/
def check_276f5d20afaa_26 : Rule :=
  ⟨"自治州、洮河流域县（市）人民政府", ["实施水资源刚性约束制度", "坚持以水定城、以水定地、以水定人、以水定产"]⟩
theorem rule_276f5d20afaa_26 (e : Evidence) :
    complete check_276f5d20afaa_26 e = true ↔ e.sameCase = true ∧ e.context check_276f5d20afaa_26.subject = .yes ∧
      (∃ a ∈ check_276f5d20afaa_26.actions, documented check_276f5d20afaa_26 e a = true) ∧
      ∀ a ∈ check_276f5d20afaa_26.actions, e.applicable a = .no ∨ documented check_276f5d20afaa_26 e a = true :=
  complete_iff check_276f5d20afaa_26 e
set_option maxRecDepth 4096 in
example : tests check_276f5d20afaa_26 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第三十条（节选）　自治州、卓尼县、临潭县人民政府应当落实省人民政府九甸峡库区规范化管理建设要求，根据专项规划，按照规定合理预留水库库容，加强九甸峡库区生态的保护与修复，保护良好生态功能，增强生态产品供给能力和生态系统服务功能。
同一义务下的连续要求记录
-/
def check_276f5d20afaa_30 : Rule :=
  ⟨"自治州、卓尼县、临潭县人民政府", ["落实省人民政府九甸峡库区规范化管理建设要求", "根据专项规划", "按照规定合理预留水库库容", "加强九甸峡库区生态的保护与修复", "保护良好生态功能", "增强生态产品供给能力和生态系统服务功能"]⟩
theorem rule_276f5d20afaa_30 (e : Evidence) :
    complete check_276f5d20afaa_30 e = true ↔ e.sameCase = true ∧ e.context check_276f5d20afaa_30.subject = .yes ∧
      (∃ a ∈ check_276f5d20afaa_30.actions, documented check_276f5d20afaa_30 e a = true) ∧
      ∀ a ∈ check_276f5d20afaa_30.actions, e.applicable a = .no ∨ documented check_276f5d20afaa_30 e a = true :=
  complete_iff check_276f5d20afaa_30 e
set_option maxRecDepth 4096 in
example : tests check_276f5d20afaa_30 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第三十四条（节选）　自治州、洮河流域县（市）人民政府应当采取有效措施，加大对洮河流域的水污染防治、监管力度，预防、控制和减少水生态环境污染。
同一义务下的连续要求记录
-/
def check_276f5d20afaa_34 : Rule :=
  ⟨"自治州、洮河流域县（市）人民政府", ["采取有效措施", "加大对洮河流域的水污染防治、监管力度", "预防、控制和减少水生态环境污染"]⟩
theorem rule_276f5d20afaa_34 (e : Evidence) :
    complete check_276f5d20afaa_34 e = true ↔ e.sameCase = true ∧ e.context check_276f5d20afaa_34.subject = .yes ∧
      (∃ a ∈ check_276f5d20afaa_34.actions, documented check_276f5d20afaa_34 e a = true) ∧
      ∀ a ∈ check_276f5d20afaa_34.actions, e.applicable a = .no ∨ documented check_276f5d20afaa_34 e a = true :=
  complete_iff check_276f5d20afaa_34 e
set_option maxRecDepth 4096 in
example : tests check_276f5d20afaa_34 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第三十八条（节选）　自治州人民政府生态环境主管部门及其派出机构和洮河流域县（市）人民政府应当加强饮用水水源地保护，建设备用水源地。
同一义务下的连续要求记录
-/
def check_276f5d20afaa_38 : Rule :=
  ⟨"自治州人民政府生态环境主管部门及其派出机构和洮河流域县（市）人民政府", ["加强饮用水水源地保护", "建设备用水源地"]⟩
theorem rule_276f5d20afaa_38 (e : Evidence) :
    complete check_276f5d20afaa_38 e = true ↔ e.sameCase = true ∧ e.context check_276f5d20afaa_38.subject = .yes ∧
      (∃ a ∈ check_276f5d20afaa_38.actions, documented check_276f5d20afaa_38 e a = true) ∧
      ∀ a ∈ check_276f5d20afaa_38.actions, e.applicable a = .no ∨ documented check_276f5d20afaa_38 e a = true :=
  complete_iff check_276f5d20afaa_38 e
set_option maxRecDepth 4096 in
example : tests check_276f5d20afaa_38 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第四十九条（节选）　自治州、洮河流域县（市）人民政府应当协同推进乡村振兴战略、新型城镇化战略，统筹城乡基础设施建设和产业发展，改善城乡人居环境，健全基本公共服务体系，促进洮河流域城乡融合发展。
同一义务下的连续要求记录
-/
def check_276f5d20afaa_49 : Rule :=
  ⟨"自治州、洮河流域县（市）人民政府", ["协同推进乡村振兴战略、新型城镇化战略", "统筹城乡基础设施建设和产业发展", "改善城乡人居环境", "健全基本公共服务体系", "促进洮河流域城乡融合发展"]⟩
theorem rule_276f5d20afaa_49 (e : Evidence) :
    complete check_276f5d20afaa_49 e = true ↔ e.sameCase = true ∧ e.context check_276f5d20afaa_49.subject = .yes ∧
      (∃ a ∈ check_276f5d20afaa_49.actions, documented check_276f5d20afaa_49 e a = true) ∧
      ∀ a ∈ check_276f5d20afaa_49.actions, e.applicable a = .no ∨ documented check_276f5d20afaa_49 e a = true :=
  complete_iff check_276f5d20afaa_49 e
set_option maxRecDepth 4096 in
example : tests check_276f5d20afaa_49 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第五十一条（节选）　自治州、洮河流域县（市）人民政府应当推进碳达峰、碳中和行动，实施碳排放、能耗总量和强度控制以及空气质量达标协同管理。
同一义务下的连续要求记录
-/
def check_276f5d20afaa_51 : Rule :=
  ⟨"自治州、洮河流域县（市）人民政府", ["推进碳达峰、碳中和行动", "实施碳排放、能耗总量和强度控制以及空气质量达标协同管理"]⟩
theorem rule_276f5d20afaa_51 (e : Evidence) :
    complete check_276f5d20afaa_51 e = true ↔ e.sameCase = true ∧ e.context check_276f5d20afaa_51.subject = .yes ∧
      (∃ a ∈ check_276f5d20afaa_51.actions, documented check_276f5d20afaa_51 e a = true) ∧
      ∀ a ∈ check_276f5d20afaa_51.actions, e.applicable a = .no ∨ documented check_276f5d20afaa_51 e a = true :=
  complete_iff check_276f5d20afaa_51 e
set_option maxRecDepth 4096 in
example : tests check_276f5d20afaa_51 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第五十三条（节选）　自治州、洮河流域县（市）人民政府应当鼓励、支持洮河流域科技创新，引导社会资金参与科技成果开发和推广应用，提升洮河流域科技创新能力。
同一义务下的连续要求记录
-/
def check_276f5d20afaa_53 : Rule :=
  ⟨"自治州、洮河流域县（市）人民政府", ["鼓励、支持洮河流域科技创新", "引导社会资金参与科技成果开发和推广应用", "提升洮河流域科技创新能力"]⟩
theorem rule_276f5d20afaa_53 (e : Evidence) :
    complete check_276f5d20afaa_53 e = true ↔ e.sameCase = true ∧ e.context check_276f5d20afaa_53.subject = .yes ∧
      (∃ a ∈ check_276f5d20afaa_53.actions, documented check_276f5d20afaa_53 e a = true) ∧
      ∀ a ∈ check_276f5d20afaa_53.actions, e.applicable a = .no ∨ documented check_276f5d20afaa_53 e a = true :=
  complete_iff check_276f5d20afaa_53 e
set_option maxRecDepth 4096 in
example : tests check_276f5d20afaa_53 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第七条（节选）　自治州、县（市）人民政府应当对在黄河文化保护传承弘扬工作中做出突出贡献的单位和个人，按照国家有关规定予以表彰和奖励。
同一义务下的连续要求记录
-/
def check_730c99375a64_7 : Rule :=
  ⟨"自治州、县（市）人民政府", ["对在黄河文化保护传承弘扬工作中做出突出贡献的单位和个人", "按照国家有关规定予以表彰和奖励"]⟩
theorem rule_730c99375a64_7 (e : Evidence) :
    complete check_730c99375a64_7 e = true ↔ e.sameCase = true ∧ e.context check_730c99375a64_7.subject = .yes ∧
      (∃ a ∈ check_730c99375a64_7.actions, documented check_730c99375a64_7 e a = true) ∧
      ∀ a ∈ check_730c99375a64_7.actions, e.applicable a = .no ∨ documented check_730c99375a64_7 e a = true :=
  complete_iff check_730c99375a64_7 e
set_option maxRecDepth 4096 in
example : tests check_730c99375a64_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第九条（节选）　自治州、县（市）人民政府及其有关部门应当将黄河文化资源保护与生态环境保护修复、河道岸线治理管护、文化和旅游融合发展以及城乡区域统筹协调相结合，加强黄河文化的系统性、整体性保护。
同一义务下的连续要求记录
-/
def check_730c99375a64_9 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门", ["将黄河文化资源保护与生态环境保护修复、河道岸线治理管护、文化和旅游融合发展以及城乡区域统筹协调相结合", "加强黄河文化的系统性、整体性保护"]⟩
theorem rule_730c99375a64_9 (e : Evidence) :
    complete check_730c99375a64_9 e = true ↔ e.sameCase = true ∧ e.context check_730c99375a64_9.subject = .yes ∧
      (∃ a ∈ check_730c99375a64_9.actions, documented check_730c99375a64_9 e a = true) ∧
      ∀ a ∈ check_730c99375a64_9.actions, e.applicable a = .no ∨ documented check_730c99375a64_9 e a = true :=
  complete_iff check_730c99375a64_9 e
set_option maxRecDepth 4096 in
example : tests check_730c99375a64_9 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第十四条（节选）　自治州、县（市）人民政府及其有关部门应当加强对古河道、古堤防、古灌溉工程、古渡口等水文化遗产的保护，将黄河水文化元素融入城乡建设和水利工程等基础设施建设，传承弘扬优秀水文化。
同一义务下的连续要求记录
-/
def check_730c99375a64_14 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门", ["加强对古河道、古堤防、古灌溉工程、古渡口等水文化遗产的保护", "将黄河水文化元素融入城乡建设和水利工程等基础设施建设", "传承弘扬优秀水文化"]⟩
theorem rule_730c99375a64_14 (e : Evidence) :
    complete check_730c99375a64_14 e = true ↔ e.sameCase = true ∧ e.context check_730c99375a64_14.subject = .yes ∧
      (∃ a ∈ check_730c99375a64_14.actions, documented check_730c99375a64_14 e a = true) ∧
      ∀ a ∈ check_730c99375a64_14.actions, e.applicable a = .no ∨ documented check_730c99375a64_14 e a = true :=
  complete_iff check_730c99375a64_14 e
set_option maxRecDepth 4096 in
example : tests check_730c99375a64_14 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第十六条（节选）　自治州、县（市）人民政府及其有关部门应当以黄河上游玛曲、碌曲为核心承载区，加强玛曲阿万仓、碌曲尕海、卓尼大峪沟、夏河甘加、合作美仁草原、临潭冶力关、迭部扎尕那、舟曲拉尕山等兼具黄河文化特质标志性生态文化景观与本土游牧相关的口头文学、传统技艺、牧场迁徙、衣食住行遗存的保护。
同一义务下的连续要求记录
-/
def check_730c99375a64_16 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门", ["以黄河上游玛曲、碌曲为核心承载区", "加强玛曲阿万仓、碌曲尕海、卓尼大峪沟、夏河甘加、合作美仁草原、临潭冶力关、迭部扎尕那、舟曲拉尕山等兼具黄河文化特质标志性生态文化景观与本土游牧相关的口头文学、传统技艺、牧场迁徙、衣食住行遗存的保护"]⟩
theorem rule_730c99375a64_16 (e : Evidence) :
    complete check_730c99375a64_16 e = true ↔ e.sameCase = true ∧ e.context check_730c99375a64_16.subject = .yes ∧
      (∃ a ∈ check_730c99375a64_16.actions, documented check_730c99375a64_16 e a = true) ∧
      ∀ a ∈ check_730c99375a64_16.actions, e.applicable a = .no ∨ documented check_730c99375a64_16 e a = true :=
  complete_iff check_730c99375a64_16 e
set_option maxRecDepth 4096 in
example : tests check_730c99375a64_16 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第十七条（节选）　自治州、县（市）人民政府及其有关部门应当加强对反映黄河文化特征的地名文化遗产的保护，注重保持地名的稳定性和延续性。
同一义务下的连续要求记录
-/
def check_730c99375a64_17 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门", ["加强对反映黄河文化特征的地名文化遗产的保护", "注重保持地名的稳定性和延续性"]⟩
theorem rule_730c99375a64_17 (e : Evidence) :
    complete check_730c99375a64_17 e = true ↔ e.sameCase = true ∧ e.context check_730c99375a64_17.subject = .yes ∧
      (∃ a ∈ check_730c99375a64_17.actions, documented check_730c99375a64_17 e a = true) ∧
      ∀ a ∈ check_730c99375a64_17.actions, e.applicable a = .no ∨ documented check_730c99375a64_17 e a = true :=
  complete_iff check_730c99375a64_17 e
set_option maxRecDepth 4096 in
example : tests check_730c99375a64_17 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第三十四条（节选）　自治州、县（市）人民政府应当加强黄河文化国际传播能力建设，支持文化机构、学术团体、企业等开展国际文化合作。
同一义务下的连续要求记录
-/
def check_730c99375a64_34 : Rule :=
  ⟨"自治州、县（市）人民政府", ["加强黄河文化国际传播能力建设", "支持文化机构、学术团体、企业等开展国际文化合作"]⟩
theorem rule_730c99375a64_34 (e : Evidence) :
    complete check_730c99375a64_34 e = true ↔ e.sameCase = true ∧ e.context check_730c99375a64_34.subject = .yes ∧
      (∃ a ∈ check_730c99375a64_34.actions, documented check_730c99375a64_34 e a = true) ∧
      ∀ a ∈ check_730c99375a64_34.actions, e.applicable a = .no ∨ documented check_730c99375a64_34 e a = true :=
  complete_iff check_730c99375a64_34 e
set_option maxRecDepth 4096 in
example : tests check_730c99375a64_34 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第四十二条（节选）　自治州人民政府有关部门应当加强与三市（州）人民政府有关部门的执法协作，建立跨区域执法协调机制，健全信息共享、线索互移、联合调查等协作方式，实现跨区域联合执法。
同一义务下的连续要求记录
-/
def check_730c99375a64_42 : Rule :=
  ⟨"自治州人民政府有关部门", ["加强与三市（州）人民政府有关部门的执法协作", "建立跨区域执法协调机制", "健全信息共享、线索互移、联合调查等协作方式", "实现跨区域联合执法"]⟩
theorem rule_730c99375a64_42 (e : Evidence) :
    complete check_730c99375a64_42 e = true ↔ e.sameCase = true ∧ e.context check_730c99375a64_42.subject = .yes ∧
      (∃ a ∈ check_730c99375a64_42.actions, documented check_730c99375a64_42 e a = true) ∧
      ∀ a ∈ check_730c99375a64_42.actions, e.applicable a = .no ∨ documented check_730c99375a64_42 e a = true :=
  complete_iff check_730c99375a64_42 e
set_option maxRecDepth 4096 in
example : tests check_730c99375a64_42 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第四十四条（节选）　自治州、县（市）人民政府应当根据黄河文化保护传承弘扬规划，建立符合本地实际的保护传承弘扬机制，加强统筹协调，推动黄河文化保护传承弘扬体系建设。
同一义务下的连续要求记录
-/
def check_730c99375a64_44 : Rule :=
  ⟨"自治州、县（市）人民政府", ["根据黄河文化保护传承弘扬规划", "建立符合本地实际的保护传承弘扬机制", "加强统筹协调", "推动黄河文化保护传承弘扬体系建设"]⟩
theorem rule_730c99375a64_44 (e : Evidence) :
    complete check_730c99375a64_44 e = true ↔ e.sameCase = true ∧ e.context check_730c99375a64_44.subject = .yes ∧
      (∃ a ∈ check_730c99375a64_44.actions, documented check_730c99375a64_44 e a = true) ∧
      ∀ a ∈ check_730c99375a64_44.actions, e.applicable a = .no ∨ documented check_730c99375a64_44 e a = true :=
  complete_iff check_730c99375a64_44 e
set_option maxRecDepth 4096 in
example : tests check_730c99375a64_44 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第四十七条（节选）　自治州、县（市）人民政府及其有关部门应当在技术、场地、资金等方面给予支持，保证优质公共文化服务的提供。
同一义务下的连续要求记录
-/
def check_730c99375a64_47 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门", ["在技术、场地、资金等方面给予支持", "保证优质公共文化服务的提供"]⟩
theorem rule_730c99375a64_47 (e : Evidence) :
    complete check_730c99375a64_47 e = true ↔ e.sameCase = true ∧ e.context check_730c99375a64_47.subject = .yes ∧
      (∃ a ∈ check_730c99375a64_47.actions, documented check_730c99375a64_47 e a = true) ∧
      ∀ a ∈ check_730c99375a64_47.actions, e.applicable a = .no ∨ documented check_730c99375a64_47 e a = true :=
  complete_iff check_730c99375a64_47 e
set_option maxRecDepth 4096 in
example : tests check_730c99375a64_47 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第五十条（节选）　新闻媒体应当采取多种形式开展黄河文化宣传报道，加强舆论引导和监督。
同一义务下的连续要求记录
-/
def check_730c99375a64_50 : Rule :=
  ⟨"新闻媒体", ["采取多种形式开展黄河文化宣传报道", "加强舆论引导和监督"]⟩
theorem rule_730c99375a64_50 (e : Evidence) :
    complete check_730c99375a64_50 e = true ↔ e.sameCase = true ∧ e.context check_730c99375a64_50.subject = .yes ∧
      (∃ a ∈ check_730c99375a64_50.actions, documented check_730c99375a64_50 e a = true) ∧
      ∀ a ∈ check_730c99375a64_50.actions, e.applicable a = .no ∨ documented check_730c99375a64_50 e a = true :=
  complete_iff check_730c99375a64_50 e
set_option maxRecDepth 4096 in
example : tests check_730c99375a64_50 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
